.class public Lorg/mozilla/javascript/NativeJavaTopPackage;
.super Lorg/mozilla/javascript/NativeJavaPackage;
.source "NativeJavaTopPackage.java"

# interfaces
.implements Lorg/mozilla/javascript/Function;
.implements Lorg/mozilla/javascript/IdFunctionCall;


# static fields
.field private static final FTAG:Ljava/lang/Object;

.field private static final Id_getClass:I = 0x1

.field private static final commonPackages:[[Ljava/lang/String;

.field private static final serialVersionUID:J = -0x1433fecca5b554afL


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 25
    const/16 v0, 0x8

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "java"

    aput-object v4, v2, v3

    const-string v5, "lang"

    const/4 v6, 0x1

    aput-object v5, v2, v6

    const-string v5, "reflect"

    const/4 v7, 0x2

    aput-object v5, v2, v7

    aput-object v2, v0, v3

    new-array v2, v7, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v5, "io"

    aput-object v5, v2, v6

    aput-object v2, v0, v6

    new-array v2, v7, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v5, "math"

    aput-object v5, v2, v6

    aput-object v2, v0, v7

    new-array v2, v7, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v5, "net"

    aput-object v5, v2, v6

    aput-object v2, v0, v1

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v5, "util"

    aput-object v5, v2, v6

    const-string v5, "zip"

    aput-object v5, v2, v7

    const/4 v5, 0x4

    aput-object v2, v0, v5

    new-array v1, v1, [Ljava/lang/String;

    aput-object v4, v1, v3

    const-string v2, "text"

    aput-object v2, v1, v6

    const-string v2, "resources"

    aput-object v2, v1, v7

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-array v1, v7, [Ljava/lang/String;

    aput-object v4, v1, v3

    const-string v2, "applet"

    aput-object v2, v1, v6

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "javax"

    aput-object v2, v1, v3

    const-string v2, "swing"

    aput-object v2, v1, v6

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sput-object v0, Lorg/mozilla/javascript/NativeJavaTopPackage;->commonPackages:[[Ljava/lang/String;

    .line 139
    const-string v0, "JavaTopPackage"

    sput-object v0, Lorg/mozilla/javascript/NativeJavaTopPackage;->FTAG:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 2
    .param p1, "loader"    # Ljava/lang/ClassLoader;

    .line 37
    const/4 v0, 0x1

    const-string v1, ""

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/javascript/NativeJavaPackage;-><init>(ZLjava/lang/String;Ljava/lang/ClassLoader;)V

    .line 38
    return-void
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 67
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getApplicationClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 68
    .local v0, "loader":Ljava/lang/ClassLoader;
    new-instance v1, Lorg/mozilla/javascript/NativeJavaTopPackage;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/NativeJavaTopPackage;-><init>(Ljava/lang/ClassLoader;)V

    .line 69
    .local v1, "top":Lorg/mozilla/javascript/NativeJavaTopPackage;
    invoke-static {p1}, Lorg/mozilla/javascript/NativeJavaTopPackage;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/NativeJavaTopPackage;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 70
    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/NativeJavaTopPackage;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 72
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    sget-object v3, Lorg/mozilla/javascript/NativeJavaTopPackage;->commonPackages:[[Ljava/lang/String;

    array-length v3, v3

    if-eq v2, v3, :cond_1

    .line 73
    move-object v3, v1

    .line 74
    .local v3, "parent":Lorg/mozilla/javascript/NativeJavaPackage;
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_1
    sget-object v5, Lorg/mozilla/javascript/NativeJavaTopPackage;->commonPackages:[[Ljava/lang/String;

    aget-object v5, v5, v2

    array-length v5, v5

    if-eq v4, v5, :cond_0

    .line 75
    sget-object v5, Lorg/mozilla/javascript/NativeJavaTopPackage;->commonPackages:[[Ljava/lang/String;

    aget-object v5, v5, v2

    aget-object v5, v5, v4

    invoke-virtual {v3, v5, p1}, Lorg/mozilla/javascript/NativeJavaPackage;->forcePackage(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/NativeJavaPackage;

    move-result-object v3

    .line 74
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 72
    .end local v3    # "parent":Lorg/mozilla/javascript/NativeJavaPackage;
    .end local v4    # "j":I
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 80
    .end local v2    # "i":I
    :cond_1
    new-instance v9, Lorg/mozilla/javascript/IdFunctionObject;

    sget-object v4, Lorg/mozilla/javascript/NativeJavaTopPackage;->FTAG:Ljava/lang/Object;

    const-string v6, "getClass"

    const/4 v7, 0x1

    const/4 v5, 0x1

    move-object v2, v9

    move-object v3, v1

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lorg/mozilla/javascript/IdFunctionObject;-><init>(Lorg/mozilla/javascript/IdFunctionCall;Ljava/lang/Object;ILjava/lang/String;ILorg/mozilla/javascript/Scriptable;)V

    .line 86
    .local v2, "getClass":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {}, Lorg/mozilla/javascript/ScriptRuntime;->getTopPackageNames()[Ljava/lang/String;

    move-result-object v3

    .line 87
    .local v3, "topNames":[Ljava/lang/String;
    array-length v4, v3

    new-array v4, v4, [Lorg/mozilla/javascript/NativeJavaPackage;

    .line 88
    .local v4, "topPackages":[Lorg/mozilla/javascript/NativeJavaPackage;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    array-length v6, v3

    if-ge v5, v6, :cond_2

    .line 89
    aget-object v6, v3, v5

    invoke-virtual {v1, v6, v1}, Lorg/mozilla/javascript/NativeJavaTopPackage;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/NativeJavaPackage;

    aput-object v6, v4, v5

    .line 88
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 94
    .end local v5    # "i":I
    :cond_2
    move-object v5, p1

    check-cast v5, Lorg/mozilla/javascript/ScriptableObject;

    .line 96
    .local v5, "global":Lorg/mozilla/javascript/ScriptableObject;
    if-eqz p2, :cond_3

    .line 97
    invoke-virtual {v2}, Lorg/mozilla/javascript/IdFunctionObject;->sealObject()V

    .line 99
    :cond_3
    invoke-virtual {v2}, Lorg/mozilla/javascript/IdFunctionObject;->exportAsScopeProperty()V

    .line 100
    const-string v6, "Packages"

    const/4 v7, 0x2

    invoke-virtual {v5, v6, v1, v7}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 101
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_3
    array-length v8, v3

    if-ge v6, v8, :cond_4

    .line 102
    aget-object v8, v3, v6

    aget-object v9, v4, v6

    invoke-virtual {v5, v8, v9, v7}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 101
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 104
    .end local v6    # "i":I
    :cond_4
    return-void
.end method

.method private js_getClass(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 10
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 118
    array-length v0, p3

    const/4 v1, 0x0

    if-lez v0, :cond_2

    aget-object v0, p3, v1

    instance-of v0, v0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v0, :cond_2

    .line 119
    move-object v0, p0

    .line 120
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    aget-object v2, p3, v1

    check-cast v2, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v2}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 123
    .local v2, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 124
    .local v3, "name":Ljava/lang/String;
    const/4 v4, 0x0

    .line 126
    .local v4, "offset":I
    :goto_0
    const/16 v5, 0x2e

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 127
    .local v5, "index":I
    const/4 v6, -0x1

    if-ne v5, v6, :cond_0

    .line 128
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_0
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 129
    .local v7, "propName":Ljava/lang/String;
    :goto_1
    invoke-interface {v0, v7, v0}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v8

    .line 130
    .local v8, "prop":Ljava/lang/Object;
    instance-of v9, v8, Lorg/mozilla/javascript/Scriptable;

    if-eqz v9, :cond_2

    .line 131
    move-object v0, v8

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    .line 132
    if-ne v5, v6, :cond_1

    return-object v0

    .line 133
    :cond_1
    add-int/lit8 v4, v5, 0x1

    .line 134
    .end local v5    # "index":I
    .end local v7    # "propName":Ljava/lang/String;
    .end local v8    # "prop":Ljava/lang/Object;
    goto :goto_0

    .line 136
    .end local v0    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "offset":I
    :cond_2
    const-string v0, "msg.not.java.obj"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 42
    invoke-virtual {p0, p1, p2, p4}, Lorg/mozilla/javascript/NativeJavaTopPackage;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method public construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 47
    const/4 v0, 0x0

    .line 48
    .local v0, "loader":Ljava/lang/ClassLoader;
    array-length v1, p3

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 49
    aget-object v1, p3, v2

    .line 50
    .local v1, "arg":Ljava/lang/Object;
    instance-of v3, v1, Lorg/mozilla/javascript/Wrapper;

    if-eqz v3, :cond_0

    .line 51
    move-object v3, v1

    check-cast v3, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v3}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v1

    .line 53
    :cond_0
    instance-of v3, v1, Ljava/lang/ClassLoader;

    if-eqz v3, :cond_1

    .line 54
    move-object v0, v1

    check-cast v0, Ljava/lang/ClassLoader;

    .line 57
    .end local v1    # "arg":Ljava/lang/Object;
    :cond_1
    if-nez v0, :cond_2

    .line 58
    const-string v1, "msg.not.classloader"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    .line 59
    const/4 v1, 0x0

    return-object v1

    .line 61
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/NativeJavaPackage;

    const/4 v2, 0x1

    const-string v3, ""

    invoke-direct {v1, v2, v3, v0}, Lorg/mozilla/javascript/NativeJavaPackage;-><init>(ZLjava/lang/String;Ljava/lang/ClassLoader;)V

    .line 62
    .local v1, "pkg":Lorg/mozilla/javascript/NativeJavaPackage;
    invoke-static {v1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;)V

    .line 63
    return-object v1
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 109
    sget-object v0, Lorg/mozilla/javascript/NativeJavaTopPackage;->FTAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 111
    invoke-direct {p0, p2, p3, p5}, Lorg/mozilla/javascript/NativeJavaTopPackage;->js_getClass(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 114
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->unknown()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method
