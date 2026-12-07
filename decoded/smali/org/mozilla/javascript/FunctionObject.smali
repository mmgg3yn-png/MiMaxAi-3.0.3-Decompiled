.class public Lorg/mozilla/javascript/FunctionObject;
.super Lorg/mozilla/javascript/BaseFunction;
.source "FunctionObject.java"


# static fields
.field public static final JAVA_BOOLEAN_TYPE:I = 0x3

.field public static final JAVA_DOUBLE_TYPE:I = 0x4

.field public static final JAVA_INT_TYPE:I = 0x2

.field public static final JAVA_OBJECT_TYPE:I = 0x6

.field public static final JAVA_SCRIPTABLE_TYPE:I = 0x5

.field public static final JAVA_STRING_TYPE:I = 0x1

.field public static final JAVA_UNSUPPORTED_TYPE:I = 0x0

.field private static final VARARGS_CTOR:S = -0x2s

.field private static final VARARGS_METHOD:S = -0x1s

.field private static sawSecurityException:Z = false

.field private static final serialVersionUID:J = -0x4a002e39945f012bL


# instance fields
.field private functionName:Ljava/lang/String;

.field private transient hasVoidReturn:Z

.field private isStatic:Z

.field member:Lorg/mozilla/javascript/MemberBox;

.field private parmsLength:I

.field private transient returnTypeTag:I

.field private transient typeTags:[B


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/reflect/Member;Lorg/mozilla/javascript/Scriptable;)V
    .locals 9
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "methodOrConstructor"    # Ljava/lang/reflect/Member;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 82
    invoke-direct {p0}, Lorg/mozilla/javascript/BaseFunction;-><init>()V

    .line 83
    instance-of v0, p2, Ljava/lang/reflect/Constructor;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 84
    new-instance v0, Lorg/mozilla/javascript/MemberBox;

    move-object v2, p2

    check-cast v2, Ljava/lang/reflect/Constructor;

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Constructor;)V

    iput-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    .line 85
    iput-boolean v1, p0, Lorg/mozilla/javascript/FunctionObject;->isStatic:Z

    goto :goto_0

    .line 87
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/MemberBox;

    move-object v2, p2

    check-cast v2, Ljava/lang/reflect/Method;

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Method;)V

    iput-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    .line 88
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->isStatic()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/javascript/FunctionObject;->isStatic:Z

    .line 90
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->getName()Ljava/lang/String;

    move-result-object v0

    .line 91
    .local v0, "methodName":Ljava/lang/String;
    iput-object p1, p0, Lorg/mozilla/javascript/FunctionObject;->functionName:Ljava/lang/String;

    .line 92
    iget-object v2, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    iget-object v2, v2, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    .line 93
    .local v2, "types":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v3, v2

    .line 94
    .local v3, "arity":I
    const/4 v4, 0x4

    const/4 v5, 0x0

    if-ne v3, v4, :cond_5

    aget-object v4, v2, v1

    invoke-virtual {v4}, Ljava/lang/Class;->isArray()Z

    move-result v4

    const/4 v6, 0x2

    if-nez v4, :cond_1

    aget-object v4, v2, v6

    invoke-virtual {v4}, Ljava/lang/Class;->isArray()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 96
    :cond_1
    aget-object v4, v2, v1

    invoke-virtual {v4}, Ljava/lang/Class;->isArray()Z

    move-result v4

    const/4 v7, 0x3

    if-eqz v4, :cond_3

    .line 97
    iget-boolean v4, p0, Lorg/mozilla/javascript/FunctionObject;->isStatic:Z

    if-eqz v4, :cond_2

    aget-object v4, v2, v5

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->ContextClass:Ljava/lang/Class;

    if-ne v4, v8, :cond_2

    aget-object v4, v2, v1

    .line 99
    invoke-virtual {v4}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v4

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    if-ne v4, v8, :cond_2

    aget-object v4, v2, v6

    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->FunctionClass:Ljava/lang/Class;

    if-ne v4, v6, :cond_2

    aget-object v4, v2, v7

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v4, v6, :cond_2

    .line 104
    const/4 v4, -0x2

    iput v4, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    goto :goto_2

    .line 102
    :cond_2
    const-string v1, "msg.varargs.ctor"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 106
    :cond_3
    iget-boolean v4, p0, Lorg/mozilla/javascript/FunctionObject;->isStatic:Z

    if-eqz v4, :cond_4

    aget-object v4, v2, v5

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->ContextClass:Ljava/lang/Class;

    if-ne v4, v8, :cond_4

    aget-object v4, v2, v1

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v4, v8, :cond_4

    aget-object v4, v2, v6

    .line 109
    invoke-virtual {v4}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v4

    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    if-ne v4, v6, :cond_4

    aget-object v4, v2, v7

    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->FunctionClass:Ljava/lang/Class;

    if-ne v4, v6, :cond_4

    .line 113
    const/4 v4, -0x1

    iput v4, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    goto :goto_2

    .line 111
    :cond_4
    const-string v1, "msg.varargs.fun"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 116
    :cond_5
    iput v3, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    .line 117
    if-lez v3, :cond_7

    .line 118
    new-array v4, v3, [B

    iput-object v4, p0, Lorg/mozilla/javascript/FunctionObject;->typeTags:[B

    .line 119
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-eq v4, v3, :cond_7

    .line 120
    aget-object v6, v2, v4

    invoke-static {v6}, Lorg/mozilla/javascript/FunctionObject;->getTypeTag(Ljava/lang/Class;)I

    move-result v6

    .line 121
    .local v6, "tag":I
    if-eqz v6, :cond_6

    .line 125
    iget-object v7, p0, Lorg/mozilla/javascript/FunctionObject;->typeTags:[B

    int-to-byte v8, v6

    aput-byte v8, v7, v4

    .line 119
    .end local v6    # "tag":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 122
    .restart local v6    # "tag":I
    :cond_6
    aget-object v1, v2, v4

    .line 123
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v1

    .line 122
    const-string v5, "msg.bad.parms"

    invoke-static {v5, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 130
    .end local v4    # "i":I
    .end local v6    # "tag":I
    :cond_7
    :goto_2
    iget-object v4, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v4}, Lorg/mozilla/javascript/MemberBox;->isMethod()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 131
    iget-object v4, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v4}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v4

    .line 132
    .local v4, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    .line 133
    .local v6, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_8

    .line 134
    iput-boolean v1, p0, Lorg/mozilla/javascript/FunctionObject;->hasVoidReturn:Z

    goto :goto_3

    .line 136
    :cond_8
    invoke-static {v6}, Lorg/mozilla/javascript/FunctionObject;->getTypeTag(Ljava/lang/Class;)I

    move-result v1

    iput v1, p0, Lorg/mozilla/javascript/FunctionObject;->returnTypeTag:I

    .line 138
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local v6    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_3
    goto :goto_4

    .line 139
    :cond_9
    iget-object v1, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v1}, Lorg/mozilla/javascript/MemberBox;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v1

    .line 140
    .local v1, "ctorType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v4, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    invoke-virtual {v4, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 145
    .end local v1    # "ctorType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_4
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v1

    invoke-static {p0, v1, p3, v5}, Lorg/mozilla/javascript/ScriptRuntime;->setFunctionProtoAndParent(Lorg/mozilla/javascript/BaseFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V

    .line 146
    return-void

    .line 141
    .restart local v1    # "ctorType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_a
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "msg.bad.ctor.return"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v4

    throw v4
.end method

.method public static convertArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Ljava/lang/Object;
    .param p3, "typeTag"    # I

    .line 167
    packed-switch p3, :pswitch_data_0

    .line 186
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 183
    :pswitch_0
    instance-of v0, p2, Lorg/mozilla/javascript/ConsString;

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 184
    :cond_0
    return-object p2

    .line 181
    :pswitch_1
    invoke-static {p0, p2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->toObjectOrNull(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 178
    :pswitch_2
    instance-of v0, p2, Ljava/lang/Double;

    if-eqz v0, :cond_1

    return-object p2

    .line 179
    :cond_1
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    .line 175
    :pswitch_3
    instance-of v0, p2, Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    return-object p2

    .line 176
    :cond_2
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    return-object v0

    .line 172
    :pswitch_4
    instance-of v0, p2, Ljava/lang/Integer;

    if-eqz v0, :cond_4

    return-object p2

    .line 173
    :cond_4
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 169
    :pswitch_5
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object p2

    .line 170
    :cond_5
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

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

.method public static convertArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 328
    .local p3, "desired":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p3}, Lorg/mozilla/javascript/FunctionObject;->getTypeTag(Ljava/lang/Class;)I

    move-result v0

    .line 329
    .local v0, "tag":I
    if-eqz v0, :cond_0

    .line 332
    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/javascript/FunctionObject;->convertArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 330
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.cant.convert"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1
.end method

.method static findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 6
    .param p0, "methods"    # [Ljava/lang/reflect/Method;
    .param p1, "name"    # Ljava/lang/String;

    .line 220
    const/4 v0, 0x0

    .line 221
    .local v0, "found":Ljava/lang/reflect/Method;
    const/4 v1, 0x0

    .local v1, "i":I
    array-length v2, p0

    .local v2, "N":I
    :goto_0
    if-eq v1, v2, :cond_2

    .line 222
    aget-object v3, p0, v1

    .line 223
    .local v3, "method":Ljava/lang/reflect/Method;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 224
    if-nez v0, :cond_0

    .line 228
    move-object v0, v3

    goto :goto_1

    .line 225
    :cond_0
    nop

    .line 226
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    filled-new-array {p1, v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 225
    const-string v5, "msg.no.overload"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v4

    throw v4

    .line 221
    .end local v3    # "method":Ljava/lang/reflect/Method;
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 231
    .end local v1    # "i":I
    .end local v2    # "N":I
    :cond_2
    return-object v0
.end method

.method static getMethodList(Ljava/lang/Class;)[Ljava/lang/reflect/Method;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)[",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 242
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    .line 246
    .local v0, "methods":[Ljava/lang/reflect/Method;
    :try_start_0
    sget-boolean v1, Lorg/mozilla/javascript/FunctionObject;->sawSecurityException:Z

    if-nez v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 250
    :cond_0
    goto :goto_0

    .line 247
    :catch_0
    move-exception v1

    .line 249
    .local v1, "e":Ljava/lang/SecurityException;
    const/4 v2, 0x1

    sput-boolean v2, Lorg/mozilla/javascript/FunctionObject;->sawSecurityException:Z

    .line 251
    .end local v1    # "e":Ljava/lang/SecurityException;
    :goto_0
    if-nez v0, :cond_1

    .line 252
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 254
    :cond_1
    const/4 v1, 0x0

    .line 255
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    array-length v3, v0

    if-ge v2, v3, :cond_4

    .line 256
    sget-boolean v3, Lorg/mozilla/javascript/FunctionObject;->sawSecurityException:Z

    if-eqz v3, :cond_2

    aget-object v3, v0, v2

    .line 257
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v3, p0, :cond_3

    goto :goto_2

    :cond_2
    aget-object v3, v0, v2

    .line 258
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v3

    if-nez v3, :cond_3

    .line 259
    :goto_2
    const/4 v3, 0x0

    aput-object v3, v0, v2

    goto :goto_3

    .line 261
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 255
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 264
    .end local v2    # "i":I
    :cond_4
    new-array v2, v1, [Ljava/lang/reflect/Method;

    .line 265
    .local v2, "result":[Ljava/lang/reflect/Method;
    const/4 v3, 0x0

    .line 266
    .local v3, "j":I
    array-length v4, v0

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v4, :cond_6

    aget-object v6, v0, v5

    .line 267
    .local v6, "method":Ljava/lang/reflect/Method;
    if-eqz v6, :cond_5

    add-int/lit8 v7, v3, 0x1

    .end local v3    # "j":I
    .local v7, "j":I
    aput-object v6, v2, v3

    move v3, v7

    .line 266
    .end local v6    # "method":Ljava/lang/reflect/Method;
    .end local v7    # "j":I
    .restart local v3    # "j":I
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 269
    :cond_6
    return-object v2
.end method

.method public static getTypeTag(Ljava/lang/Class;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    .line 153
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->StringClass:Ljava/lang/Class;

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 154
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->IntegerClass:Ljava/lang/Class;

    if-eq p0, v0, :cond_8

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_1

    goto :goto_2

    .line 155
    :cond_1
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->BooleanClass:Ljava/lang/Class;

    if-eq p0, v0, :cond_7

    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_2

    goto :goto_1

    .line 156
    :cond_2
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->DoubleClass:Ljava/lang/Class;

    if-eq p0, v0, :cond_6

    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_3

    goto :goto_0

    .line 157
    :cond_3
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x5

    return v0

    .line 158
    :cond_4
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    if-ne p0, v0, :cond_5

    const/4 v0, 0x6

    return v0

    .line 163
    :cond_5
    const/4 v0, 0x0

    return v0

    .line 156
    :cond_6
    :goto_0
    const/4 v0, 0x4

    return v0

    .line 155
    :cond_7
    :goto_1
    const/4 v0, 0x3

    return v0

    .line 154
    :cond_8
    :goto_2
    const/4 v0, 0x2

    return v0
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

    .line 476
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 477
    iget v0, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    if-lez v0, :cond_0

    .line 478
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    iget-object v0, v0, Lorg/mozilla/javascript/MemberBox;->argTypes:[Ljava/lang/Class;

    .line 479
    .local v0, "types":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    iget v1, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    new-array v1, v1, [B

    iput-object v1, p0, Lorg/mozilla/javascript/FunctionObject;->typeTags:[B

    .line 480
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    if-eq v1, v2, :cond_0

    .line 481
    iget-object v2, p0, Lorg/mozilla/javascript/FunctionObject;->typeTags:[B

    aget-object v3, v0, v1

    invoke-static {v3}, Lorg/mozilla/javascript/FunctionObject;->getTypeTag(Ljava/lang/Class;)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    .line 480
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 484
    .end local v0    # "types":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v1    # "i":I
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->isMethod()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 485
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v0

    .line 486
    .local v0, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v1

    .line 487
    .local v1, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_1

    .line 488
    const/4 v2, 0x1

    iput-boolean v2, p0, Lorg/mozilla/javascript/FunctionObject;->hasVoidReturn:Z

    goto :goto_1

    .line 490
    :cond_1
    invoke-static {v1}, Lorg/mozilla/javascript/FunctionObject;->getTypeTag(Ljava/lang/Class;)I

    move-result v2

    iput v2, p0, Lorg/mozilla/javascript/FunctionObject;->returnTypeTag:I

    .line 493
    .end local v0    # "method":Ljava/lang/reflect/Method;
    .end local v1    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public addAsConstructor(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V
    .locals 2
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "prototype"    # Lorg/mozilla/javascript/Scriptable;

    .line 286
    const/4 v0, 0x7

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/javascript/FunctionObject;->initAsConstructor(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;I)V

    .line 290
    invoke-interface {p2}, Lorg/mozilla/javascript/Scriptable;->getClassName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {p1, v0, p0, v1}, Lorg/mozilla/javascript/FunctionObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 291
    return-void
.end method

.method public addAsConstructor(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;I)V
    .locals 2
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "prototype"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "attributes"    # I

    .line 308
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/javascript/FunctionObject;->initAsConstructor(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;I)V

    .line 309
    invoke-interface {p2}, Lorg/mozilla/javascript/Scriptable;->getClassName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {p1, v0, p0, v1}, Lorg/mozilla/javascript/FunctionObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 310
    return-void
.end method

.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 346
    const/4 v0, 0x0

    .line 347
    .local v0, "checkMethodResult":Z
    array-length v1, p4

    .line 349
    .local v1, "argsLength":I
    iget v2, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    const/4 v3, 0x0

    if-gez v2, :cond_6

    .line 350
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 352
    aget-object v4, p4, v2

    instance-of v4, v4, Lorg/mozilla/javascript/ConsString;

    if-eqz v4, :cond_0

    .line 353
    aget-object v4, p4, v2

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, p4, v2

    .line 350
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 357
    .end local v2    # "i":I
    :cond_1
    iget v2, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    const/4 v4, -0x1

    if-ne v2, v4, :cond_2

    .line 358
    filled-new-array {p1, p3, p4, p0}, [Ljava/lang/Object;

    move-result-object v2

    .line 359
    .local v2, "invokeArgs":[Ljava/lang/Object;
    iget-object v4, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v4, v3, v2}, Lorg/mozilla/javascript/MemberBox;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 360
    .local v4, "result":Ljava/lang/Object;
    const/4 v0, 0x1

    .line 361
    .end local v2    # "invokeArgs":[Ljava/lang/Object;
    goto/16 :goto_9

    .line 362
    .end local v4    # "result":Ljava/lang/Object;
    :cond_2
    if-nez p3, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 363
    .local v2, "inNewExpr":Z
    :goto_1
    if-eqz v2, :cond_4

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_2

    :cond_4
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 364
    .local v4, "b":Ljava/lang/Boolean;
    :goto_2
    filled-new-array {p1, p4, p0, v4}, [Ljava/lang/Object;

    move-result-object v5

    .line 365
    .local v5, "invokeArgs":[Ljava/lang/Object;
    iget-object v6, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    .line 366
    invoke-virtual {v6}, Lorg/mozilla/javascript/MemberBox;->isCtor()Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object v6, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    .line 367
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/MemberBox;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    goto :goto_3

    :cond_5
    iget-object v6, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    .line 368
    invoke-virtual {v6, v3, v5}, Lorg/mozilla/javascript/MemberBox;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    :goto_3
    move-object v4, v6

    .line 369
    .end local v2    # "inNewExpr":Z
    .end local v5    # "invokeArgs":[Ljava/lang/Object;
    .local v4, "result":Ljava/lang/Object;
    goto/16 :goto_9

    .line 372
    .end local v4    # "result":Ljava/lang/Object;
    :cond_6
    iget-boolean v2, p0, Lorg/mozilla/javascript/FunctionObject;->isStatic:Z

    if-nez v2, :cond_b

    .line 373
    iget-object v2, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v2}, Lorg/mozilla/javascript/MemberBox;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v2

    .line 374
    .local v2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    instance-of v4, p3, Lorg/mozilla/javascript/Delegator;

    if-eqz v4, :cond_7

    .line 375
    move-object v4, p3

    check-cast v4, Lorg/mozilla/javascript/Delegator;

    invoke-virtual {v4}, Lorg/mozilla/javascript/Delegator;->getDelegee()Lorg/mozilla/javascript/Scriptable;

    move-result-object p3

    .line 377
    :cond_7
    invoke-virtual {v2, p3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 378
    const/4 v4, 0x0

    .line 379
    .local v4, "compatible":Z
    if-eq p3, p2, :cond_8

    instance-of v5, p3, Lorg/mozilla/javascript/commonjs/module/ModuleScope;

    if-eqz v5, :cond_9

    .line 380
    :cond_8
    invoke-virtual {p0}, Lorg/mozilla/javascript/FunctionObject;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 381
    .local v5, "parentScope":Lorg/mozilla/javascript/Scriptable;
    if-eq p2, v5, :cond_9

    .line 384
    invoke-virtual {v2, v5}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    .line 385
    if-eqz v4, :cond_9

    .line 386
    move-object p3, v5

    .line 390
    .end local v5    # "parentScope":Lorg/mozilla/javascript/Scriptable;
    :cond_9
    if-eqz v4, :cond_a

    goto :goto_4

    .line 392
    :cond_a
    iget-object v3, p0, Lorg/mozilla/javascript/FunctionObject;->functionName:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "msg.incompat.call"

    invoke-static {v5, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 398
    .end local v2    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "compatible":Z
    :cond_b
    :goto_4
    iget v2, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    if-ne v2, v1, :cond_f

    .line 401
    move-object v2, p4

    .line 402
    .local v2, "invokeArgs":[Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_5
    iget v5, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    if-eq v4, v5, :cond_e

    .line 403
    aget-object v5, p4, v4

    .line 404
    .local v5, "arg":Ljava/lang/Object;
    iget-object v6, p0, Lorg/mozilla/javascript/FunctionObject;->typeTags:[B

    aget-byte v6, v6, v4

    invoke-static {p1, p2, v5, v6}, Lorg/mozilla/javascript/FunctionObject;->convertArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v6

    .line 405
    .local v6, "converted":Ljava/lang/Object;
    if-eq v5, v6, :cond_d

    .line 406
    if-ne v2, p4, :cond_c

    .line 407
    invoke-virtual {p4}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v7

    move-object v2, v7

    check-cast v2, [Ljava/lang/Object;

    .line 409
    :cond_c
    aput-object v6, v2, v4

    .line 402
    .end local v5    # "arg":Ljava/lang/Object;
    .end local v6    # "converted":Ljava/lang/Object;
    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .end local v4    # "i":I
    :cond_e
    goto :goto_8

    .line 412
    .end local v2    # "invokeArgs":[Ljava/lang/Object;
    :cond_f
    iget v2, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    if-nez v2, :cond_10

    .line 413
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .restart local v2    # "invokeArgs":[Ljava/lang/Object;
    goto :goto_8

    .line 415
    .end local v2    # "invokeArgs":[Ljava/lang/Object;
    :cond_10
    iget v2, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    new-array v2, v2, [Ljava/lang/Object;

    .line 416
    .restart local v2    # "invokeArgs":[Ljava/lang/Object;
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_6
    iget v5, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    if-eq v4, v5, :cond_12

    .line 417
    if-ge v4, v1, :cond_11

    aget-object v5, p4, v4

    goto :goto_7

    :cond_11
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 418
    .restart local v5    # "arg":Ljava/lang/Object;
    :goto_7
    iget-object v6, p0, Lorg/mozilla/javascript/FunctionObject;->typeTags:[B

    aget-byte v6, v6, v4

    invoke-static {p1, p2, v5, v6}, Lorg/mozilla/javascript/FunctionObject;->convertArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v2, v4

    .line 416
    .end local v5    # "arg":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 422
    .end local v4    # "i":I
    :cond_12
    :goto_8
    iget-object v4, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v4}, Lorg/mozilla/javascript/MemberBox;->isMethod()Z

    move-result v4

    if-eqz v4, :cond_13

    .line 423
    iget-object v4, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v4, p3, v2}, Lorg/mozilla/javascript/MemberBox;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 424
    .local v4, "result":Ljava/lang/Object;
    const/4 v0, 0x1

    goto :goto_9

    .line 426
    .end local v4    # "result":Ljava/lang/Object;
    :cond_13
    iget-object v4, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/MemberBox;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 430
    .end local v2    # "invokeArgs":[Ljava/lang/Object;
    .restart local v4    # "result":Ljava/lang/Object;
    :goto_9
    if-eqz v0, :cond_15

    .line 431
    iget-boolean v2, p0, Lorg/mozilla/javascript/FunctionObject;->hasVoidReturn:Z

    if-eqz v2, :cond_14

    .line 432
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_a

    .line 433
    :cond_14
    iget v2, p0, Lorg/mozilla/javascript/FunctionObject;->returnTypeTag:I

    if-nez v2, :cond_15

    .line 434
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getWrapFactory()Lorg/mozilla/javascript/WrapFactory;

    move-result-object v2

    invoke-virtual {v2, p1, p2, v4, v3}, Lorg/mozilla/javascript/WrapFactory;->wrap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    .line 442
    :cond_15
    :goto_a
    return-object v4
.end method

.method public createObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 452
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->isCtor()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 457
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/Scriptable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 460
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 462
    invoke-virtual {p0}, Lorg/mozilla/javascript/FunctionObject;->getClassPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 463
    invoke-virtual {p0}, Lorg/mozilla/javascript/FunctionObject;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/Scriptable;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 464
    return-object v0

    .line 458
    .end local v0    # "result":Lorg/mozilla/javascript/Scriptable;
    :catch_0
    move-exception v0

    .line 459
    .local v0, "ex":Ljava/lang/Exception;
    invoke-static {v0}, Lorg/mozilla/javascript/Context;->throwAsScriptRuntimeEx(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 453
    .end local v0    # "ex":Ljava/lang/Exception;
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getArity()I
    .locals 1

    .line 196
    iget v0, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    :goto_0
    return v0
.end method

.method public getFunctionName()Ljava/lang/String;
    .locals 1

    .line 207
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->functionName:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->functionName:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getLength()I
    .locals 1

    .line 202
    invoke-virtual {p0}, Lorg/mozilla/javascript/FunctionObject;->getArity()I

    move-result v0

    return v0
.end method

.method public getMethodOrConstructor()Ljava/lang/reflect/Member;
    .locals 1

    .line 212
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->isMethod()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 213
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->method()Ljava/lang/reflect/Method;

    move-result-object v0

    return-object v0

    .line 215
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/FunctionObject;->member:Lorg/mozilla/javascript/MemberBox;

    invoke-virtual {v0}, Lorg/mozilla/javascript/MemberBox;->ctor()Ljava/lang/reflect/Constructor;

    move-result-object v0

    return-object v0
.end method

.method initAsConstructor(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;I)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "prototype"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "attributes"    # I

    .line 313
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->setFunctionProtoAndParent(Lorg/mozilla/javascript/BaseFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    .line 314
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/FunctionObject;->setImmunePrototypeProperty(Ljava/lang/Object;)V

    .line 316
    invoke-interface {p2, p0}, Lorg/mozilla/javascript/Scriptable;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 318
    const-string v0, "constructor"

    invoke-static {p2, v0, p0, p3}, Lorg/mozilla/javascript/FunctionObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 319
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/FunctionObject;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 320
    return-void
.end method

.method isVarArgsConstructor()Z
    .locals 2

    .line 472
    iget v0, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method isVarArgsMethod()Z
    .locals 2

    .line 468
    iget v0, p0, Lorg/mozilla/javascript/FunctionObject;->parmsLength:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
