.class public Lorg/mozilla/javascript/InterfaceAdapter;
.super Ljava/lang/Object;
.source "InterfaceAdapter.java"


# instance fields
.field private final proxyHelper:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Lorg/mozilla/javascript/ContextFactory;Ljava/lang/Class;)V
    .locals 3
    .param p1, "cf"    # Lorg/mozilla/javascript/ContextFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ContextFactory;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 97
    .local p2, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    sget-object v0, Lorg/mozilla/javascript/VMBridge;->instance:Lorg/mozilla/javascript/VMBridge;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/VMBridge;->getInterfaceProxyHelper(Lorg/mozilla/javascript/ContextFactory;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/InterfaceAdapter;->proxyHelper:Ljava/lang/Object;

    .line 99
    return-void
.end method

.method static create(Lorg/mozilla/javascript/Context;Ljava/lang/Class;Lorg/mozilla/javascript/ScriptableObject;)Ljava/lang/Object;
    .locals 13
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "object"    # Lorg/mozilla/javascript/ScriptableObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/mozilla/javascript/ScriptableObject;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 28
    .local p1, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/Class;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 30
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->getTopCallScope(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 31
    .local v0, "topScope":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0}, Lorg/mozilla/javascript/ClassCache;->get(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ClassCache;

    move-result-object v7

    .line 33
    .local v7, "cache":Lorg/mozilla/javascript/ClassCache;
    invoke-virtual {v7, p1}, Lorg/mozilla/javascript/ClassCache;->getInterfaceAdapter(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/InterfaceAdapter;

    .line 34
    .local v1, "adapter":Lorg/mozilla/javascript/InterfaceAdapter;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getFactory()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v8

    .line 35
    .local v8, "cf":Lorg/mozilla/javascript/ContextFactory;
    if-nez v1, :cond_7

    .line 36
    instance-of v2, p2, Lorg/mozilla/javascript/Callable;

    if-eqz v2, :cond_6

    .line 37
    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    .line 42
    .local v2, "methods":[Ljava/lang/reflect/Method;
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 43
    .local v3, "functionalMethodNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 44
    .local v4, "defaultMethodNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    array-length v5, v2

    const/4 v6, 0x0

    move v9, v6

    :goto_0
    const/4 v10, 0x1

    if-ge v9, v5, :cond_2

    aget-object v11, v2, v9

    .line 47
    .local v11, "method":Ljava/lang/reflect/Method;
    invoke-static {v11}, Lorg/mozilla/javascript/InterfaceAdapter;->isFunctionalMethodCandidate(Ljava/lang/reflect/Method;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 48
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 49
    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v12

    if-le v12, v10, :cond_1

    .line 50
    goto :goto_1

    .line 53
    :cond_0
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 44
    .end local v11    # "method":Ljava/lang/reflect/Method;
    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 57
    :cond_2
    :goto_1
    nop

    .line 58
    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v5

    if-eq v5, v10, :cond_4

    .line 59
    invoke-virtual {v3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 60
    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v5

    if-ne v5, v10, :cond_3

    goto :goto_2

    :cond_3
    goto :goto_3

    :cond_4
    :goto_2
    move v6, v10

    :goto_3
    move v5, v6

    .line 62
    .local v5, "canConvert":Z
    if-nez v5, :cond_6

    .line 63
    invoke-virtual {v3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v4}, Ljava/util/HashSet;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 64
    nop

    .line 65
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 64
    const-string v9, "msg.no.empty.interface.conversion"

    invoke-static {v9, v6}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v6

    throw v6

    .line 67
    :cond_5
    nop

    .line 68
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 67
    const-string v9, "msg.no.function.interface.conversion"

    invoke-static {v9, v6}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v6

    throw v6

    .line 72
    .end local v2    # "methods":[Ljava/lang/reflect/Method;
    .end local v3    # "functionalMethodNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v4    # "defaultMethodNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v5    # "canConvert":Z
    :cond_6
    new-instance v2, Lorg/mozilla/javascript/InterfaceAdapter;

    invoke-direct {v2, v8, p1}, Lorg/mozilla/javascript/InterfaceAdapter;-><init>(Lorg/mozilla/javascript/ContextFactory;Ljava/lang/Class;)V

    move-object v1, v2

    .line 73
    invoke-virtual {v7, p1, v1}, Lorg/mozilla/javascript/ClassCache;->cacheInterfaceAdapter(Ljava/lang/Class;Ljava/lang/Object;)V

    move-object v9, v1

    goto :goto_4

    .line 35
    :cond_7
    move-object v9, v1

    .line 75
    .end local v1    # "adapter":Lorg/mozilla/javascript/InterfaceAdapter;
    .local v9, "adapter":Lorg/mozilla/javascript/InterfaceAdapter;
    :goto_4
    sget-object v1, Lorg/mozilla/javascript/VMBridge;->instance:Lorg/mozilla/javascript/VMBridge;

    iget-object v2, v9, Lorg/mozilla/javascript/InterfaceAdapter;->proxyHelper:Ljava/lang/Object;

    move-object v3, v8

    move-object v4, v9

    move-object v5, p2

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/VMBridge;->newInterfaceProxy(Ljava/lang/Object;Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/InterfaceAdapter;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 28
    .end local v0    # "topScope":Lorg/mozilla/javascript/Scriptable;
    .end local v7    # "cache":Lorg/mozilla/javascript/ClassCache;
    .end local v8    # "cf":Lorg/mozilla/javascript/ContextFactory;
    .end local v9    # "adapter":Lorg/mozilla/javascript/InterfaceAdapter;
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static isFunctionalMethodCandidate(Ljava/lang/reflect/Method;)Z
    .locals 2
    .param p0, "method"    # Ljava/lang/reflect/Method;

    .line 86
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "equals"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 87
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hashCode"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 88
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v0

    return v0

    .line 91
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public invoke(Lorg/mozilla/javascript/ContextFactory;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p1, "cf"    # Lorg/mozilla/javascript/ContextFactory;
    .param p2, "target"    # Ljava/lang/Object;
    .param p3, "topScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObject"    # Ljava/lang/Object;
    .param p5, "method"    # Ljava/lang/reflect/Method;
    .param p6, "args"    # [Ljava/lang/Object;

    .line 108
    new-instance v7, Lorg/mozilla/javascript/InterfaceAdapter$$ExternalSyntheticLambda0;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/InterfaceAdapter$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/InterfaceAdapter;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    invoke-virtual {p1, v7}, Lorg/mozilla/javascript/ContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method invokeImpl(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "target"    # Ljava/lang/Object;
    .param p3, "topScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObject"    # Ljava/lang/Object;
    .param p5, "method"    # Ljava/lang/reflect/Method;
    .param p6, "args"    # [Ljava/lang/Object;

    .line 119
    instance-of v0, p2, Lorg/mozilla/javascript/Callable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 120
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/Callable;

    .local v0, "function":Lorg/mozilla/javascript/Callable;
    goto :goto_0

    .line 122
    .end local v0    # "function":Lorg/mozilla/javascript/Callable;
    :cond_0
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    .line 123
    .local v0, "s":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    .line 124
    .local v2, "methodName":Ljava/lang/String;
    invoke-static {v0, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 125
    .local v3, "value":Ljava/lang/Object;
    sget-object v4, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v3, v4, :cond_2

    .line 129
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    .line 130
    const-string v5, "msg.undefined.function.interface"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 129
    invoke-static {v4}, Lorg/mozilla/javascript/Context;->reportWarning(Ljava/lang/String;)V

    .line 132
    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    .line 133
    .local v4, "resultType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v5, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_1

    .line 134
    return-object v1

    .line 136
    :cond_1
    invoke-static {v1, v4}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 138
    .end local v4    # "resultType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_2
    instance-of v4, v3, Lorg/mozilla/javascript/Callable;

    if-eqz v4, :cond_7

    .line 141
    move-object v4, v3

    check-cast v4, Lorg/mozilla/javascript/Callable;

    move-object v0, v4

    .line 143
    .end local v2    # "methodName":Ljava/lang/String;
    .end local v3    # "value":Ljava/lang/Object;
    .local v0, "function":Lorg/mozilla/javascript/Callable;
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getWrapFactory()Lorg/mozilla/javascript/WrapFactory;

    move-result-object v2

    .line 144
    .local v2, "wf":Lorg/mozilla/javascript/WrapFactory;
    if-nez p6, :cond_3

    .line 145
    sget-object p6, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_2

    .line 147
    :cond_3
    const/4 v3, 0x0

    .local v3, "i":I
    array-length v4, p6

    .local v4, "N":I
    :goto_1
    if-eq v3, v4, :cond_5

    .line 148
    aget-object v5, p6, v3

    .line 150
    .local v5, "arg":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/String;

    if-nez v6, :cond_4

    instance-of v6, v5, Ljava/lang/Number;

    if-nez v6, :cond_4

    instance-of v6, v5, Ljava/lang/Boolean;

    if-nez v6, :cond_4

    .line 151
    invoke-virtual {v2, p1, p3, v5, v1}, Lorg/mozilla/javascript/WrapFactory;->wrap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, p6, v3

    .line 147
    .end local v5    # "arg":Ljava/lang/Object;
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 155
    .end local v3    # "i":I
    .end local v4    # "N":I
    :cond_5
    :goto_2
    invoke-virtual {v2, p1, p3, p4, v1}, Lorg/mozilla/javascript/WrapFactory;->wrapAsJavaObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 157
    .local v1, "thisObj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v0, p1, p3, v1, p6}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 158
    .local v3, "result":Ljava/lang/Object;
    invoke-virtual {p5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    .line 159
    .local v4, "javaResultType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v5, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_6

    .line 160
    const/4 v3, 0x0

    goto :goto_3

    .line 162
    :cond_6
    invoke-static {v3, v4}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    .line 164
    :goto_3
    return-object v3

    .line 139
    .end local v1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "javaResultType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local v0, "s":Lorg/mozilla/javascript/Scriptable;
    .local v2, "methodName":Ljava/lang/String;
    .local v3, "value":Ljava/lang/Object;
    :cond_7
    const-string v1, "msg.not.function.interface"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1
.end method

.method synthetic lambda$invoke$0$org-mozilla-javascript-InterfaceAdapter(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;
    .locals 7
    .param p1, "target"    # Ljava/lang/Object;
    .param p2, "topScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObject"    # Ljava/lang/Object;
    .param p4, "method"    # Ljava/lang/reflect/Method;
    .param p5, "args"    # [Ljava/lang/Object;
    .param p6, "cx"    # Lorg/mozilla/javascript/Context;

    .line 108
    move-object v0, p0

    move-object v1, p6

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/InterfaceAdapter;->invokeImpl(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
