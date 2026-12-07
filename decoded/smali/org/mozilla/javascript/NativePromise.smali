.class public Lorg/mozilla/javascript/NativePromise;
.super Lorg/mozilla/javascript/ScriptableObject;
.source "NativePromise.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;,
        Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;,
        Lorg/mozilla/javascript/NativePromise$Capability;,
        Lorg/mozilla/javascript/NativePromise$Reaction;,
        Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;,
        Lorg/mozilla/javascript/NativePromise$ReactionType;,
        Lorg/mozilla/javascript/NativePromise$State;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private fulfillReactions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/javascript/NativePromise$Reaction;",
            ">;"
        }
    .end annotation
.end field

.field private handled:Z

.field private rejectReactions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/javascript/NativePromise$Reaction;",
            ">;"
        }
    .end annotation
.end field

.field private result:Ljava/lang/Object;

.field private state:Lorg/mozilla/javascript/NativePromise$State;


# direct methods
.method public static synthetic $r8$lambda$H8t5h3BRiGV2gwRJ2f6Cfgb0S2w(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise;->race(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JgtPAzJ4NZaoZHnB3TgNVKHrISg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativePromise;->constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OWtI6OLh-NWRLLcgqj7SKbQTBls(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise;->doCatch(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QN7d07iGSAcP_Fyy3gbXnUWebQo(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise;->all(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jaSX-ViSz7q95XuI-o--pJSlZz0(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise;->reject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lRi_Q-okSNxWksYS0xJ1Ey1RzJs(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise;->allSettled(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lbIbx6u8Us6KRU0aCmEeAAQO4VM(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise;->resolve(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    .line 10
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Lorg/mozilla/javascript/ScriptableObject;-><init>()V

    .line 23
    sget-object v0, Lorg/mozilla/javascript/NativePromise$State;->PENDING:Lorg/mozilla/javascript/NativePromise$State;

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise;->state:Lorg/mozilla/javascript/NativePromise$State;

    .line 24
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise;->result:Ljava/lang/Object;

    .line 25
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/NativePromise;->handled:Z

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise;->fulfillReactions:Ljava/util/ArrayList;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise;->rejectReactions:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/NativePromise;
    .param p1, "x1"    # Lorg/mozilla/javascript/Context;
    .param p2, "x2"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "x3"    # Ljava/lang/Object;

    .line 10
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise;->rejectPromise(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/NativePromise;
    .param p1, "x1"    # Lorg/mozilla/javascript/Context;
    .param p2, "x2"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "x3"    # Ljava/lang/Object;

    .line 10
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise;->fulfillPromise(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Callable;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/NativePromise;
    .param p1, "x1"    # Lorg/mozilla/javascript/Context;
    .param p2, "x2"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "x3"    # Ljava/lang/Object;
    .param p4, "x4"    # Lorg/mozilla/javascript/Callable;

    .line 10
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/NativePromise;->callThenable(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Callable;)V

    return-void
.end method

.method static synthetic access$300(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/Context;
    .param p1, "x1"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "x2"    # Lorg/mozilla/javascript/RhinoException;

    .line 10
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativePromise;->getErrorObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static all(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 192
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/NativePromise;->doAll(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static allSettled(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 198
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/NativePromise;->doAll(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private callThenable(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Callable;)V
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "resolution"    # Ljava/lang/Object;
    .param p4, "thenFunc"    # Lorg/mozilla/javascript/Callable;

    .line 462
    new-instance v0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;

    invoke-direct {v0, p2, p0}, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise;)V

    .line 463
    .local v0, "resolving":Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;
    instance-of v1, p3, Lorg/mozilla/javascript/Scriptable;

    if-eqz v1, :cond_0

    move-object v1, p3

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 468
    .local v1, "thisObj":Lorg/mozilla/javascript/Scriptable;
    :goto_0
    :try_start_0
    iget-object v2, v0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->resolve:Lorg/mozilla/javascript/LambdaFunction;

    iget-object v3, v0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->reject:Lorg/mozilla/javascript/LambdaFunction;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p4, p1, p2, v1, v2}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 475
    goto :goto_1

    .line 469
    :catch_0
    move-exception v2

    .line 470
    .local v2, "re":Lorg/mozilla/javascript/RhinoException;
    iget-object v3, v0, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->reject:Lorg/mozilla/javascript/LambdaFunction;

    sget-object v4, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 474
    invoke-static {p1, p2, v2}, Lorg/mozilla/javascript/NativePromise;->getErrorObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 470
    invoke-virtual {v3, p1, p2, v4, v5}, Lorg/mozilla/javascript/LambdaFunction;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    .end local v2    # "re":Lorg/mozilla/javascript/RhinoException;
    :goto_1
    return-void
.end method

.method private static constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 85
    array-length v0, p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    aget-object v0, p2, v2

    instance-of v0, v0, Lorg/mozilla/javascript/Callable;

    if-eqz v0, :cond_1

    .line 88
    aget-object v0, p2, v2

    check-cast v0, Lorg/mozilla/javascript/Callable;

    .line 89
    .local v0, "executor":Lorg/mozilla/javascript/Callable;
    new-instance v1, Lorg/mozilla/javascript/NativePromise;

    invoke-direct {v1}, Lorg/mozilla/javascript/NativePromise;-><init>()V

    .line 90
    .local v1, "promise":Lorg/mozilla/javascript/NativePromise;
    new-instance v2, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;

    invoke-direct {v2, p1, v1}, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise;)V

    .line 92
    .local v2, "resolving":Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;
    sget-object v3, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 93
    .local v3, "thisObj":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->isStrictMode()Z

    move-result v4

    if-nez v4, :cond_0

    .line 94
    iget-object v4, p0, Lorg/mozilla/javascript/Context;->topCallScope:Lorg/mozilla/javascript/Scriptable;

    .line 95
    .local v4, "tcs":Lorg/mozilla/javascript/Scriptable;
    if-eqz v4, :cond_0

    .line 96
    move-object v3, v4

    .line 101
    .end local v4    # "tcs":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    :try_start_0
    iget-object v4, v2, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->resolve:Lorg/mozilla/javascript/LambdaFunction;

    iget-object v5, v2, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->reject:Lorg/mozilla/javascript/LambdaFunction;

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, p0, p1, v3, v4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    goto :goto_0

    .line 102
    :catch_0
    move-exception v4

    .line 103
    .local v4, "re":Lorg/mozilla/javascript/RhinoException;
    iget-object v5, v2, Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;->reject:Lorg/mozilla/javascript/LambdaFunction;

    invoke-static {p0, p1, v4}, Lorg/mozilla/javascript/NativePromise;->getErrorObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, p0, p1, v3, v6}, Lorg/mozilla/javascript/LambdaFunction;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    .end local v4    # "re":Lorg/mozilla/javascript/RhinoException;
    :goto_0
    return-object v1

    .line 86
    .end local v0    # "executor":Lorg/mozilla/javascript/Callable;
    .end local v1    # "promise":Lorg/mozilla/javascript/NativePromise;
    .end local v2    # "resolving":Lorg/mozilla/javascript/NativePromise$ResolvingFunctions;
    .end local v3    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    const-string v0, "msg.function.expected"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static doAll(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "failFast"    # Z

    .line 154
    new-instance v0, Lorg/mozilla/javascript/NativePromise$Capability;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/NativePromise$Capability;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 155
    .local v0, "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    array-length v1, p3

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v1, p3, v1

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 159
    .local v1, "arg":Ljava/lang/Object;
    :goto_0
    :try_start_0
    invoke-static {v1, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->callIterator(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    .line 160
    .local v2, "maybeIterable":Ljava/lang/Object;
    new-instance v3, Lorg/mozilla/javascript/IteratorLikeIterable;

    invoke-direct {v3, p0, p1, v2}, Lorg/mozilla/javascript/IteratorLikeIterable;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v2, v3

    .line 168
    .local v2, "iterable":Lorg/mozilla/javascript/IteratorLikeIterable;
    nop

    .line 170
    invoke-virtual {v2}, Lorg/mozilla/javascript/IteratorLikeIterable;->iterator()Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    move-result-object v3

    .line 172
    .local v3, "iterator":Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    :try_start_1
    new-instance v4, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;

    invoke-direct {v4, v3, p2, v0, p4}, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;-><init>(Lorg/mozilla/javascript/IteratorLikeIterable$Itr;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise$Capability;Z)V
    :try_end_1
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_1 .. :try_end_1} :catch_0

    .line 174
    .local v4, "resolver":Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;
    :try_start_2
    invoke-virtual {v4, p0, p1}, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->resolve(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 176
    :try_start_3
    invoke-virtual {v3}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->isDone()Z

    move-result v6

    if-nez v6, :cond_1

    .line 177
    invoke-virtual {v2}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V

    .line 174
    :cond_1
    return-object v5

    .line 176
    :catchall_0
    move-exception v5

    invoke-virtual {v3}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->isDone()Z

    move-result v6

    if-nez v6, :cond_2

    .line 177
    invoke-virtual {v2}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V

    .line 179
    :cond_2
    nop

    .end local v0    # "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    .end local v1    # "arg":Ljava/lang/Object;
    .end local v2    # "iterable":Lorg/mozilla/javascript/IteratorLikeIterable;
    .end local v3    # "iterator":Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "args":[Ljava/lang/Object;
    .end local p4    # "failFast":Z
    throw v5
    :try_end_3
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_3 .. :try_end_3} :catch_0

    .line 180
    .end local v4    # "resolver":Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;
    .restart local v0    # "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    .restart local v1    # "arg":Ljava/lang/Object;
    .restart local v2    # "iterable":Lorg/mozilla/javascript/IteratorLikeIterable;
    .restart local v3    # "iterator":Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "args":[Ljava/lang/Object;
    .restart local p4    # "failFast":Z
    :catch_0
    move-exception v4

    .line 181
    .local v4, "re":Lorg/mozilla/javascript/RhinoException;
    iget-object v5, v0, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    sget-object v6, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 185
    invoke-static {p0, p1, v4}, Lorg/mozilla/javascript/NativePromise;->getErrorObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 181
    invoke-interface {v5, p0, p1, v6, v7}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    iget-object v5, v0, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v5

    .line 161
    .end local v2    # "iterable":Lorg/mozilla/javascript/IteratorLikeIterable;
    .end local v3    # "iterator":Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .end local v4    # "re":Lorg/mozilla/javascript/RhinoException;
    :catch_1
    move-exception v2

    .line 162
    .local v2, "re":Lorg/mozilla/javascript/RhinoException;
    iget-object v3, v0, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    sget-object v4, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 166
    invoke-static {p0, p1, v2}, Lorg/mozilla/javascript/NativePromise;->getErrorObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 162
    invoke-interface {v3, p0, p1, v4, v5}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    iget-object v3, v0, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v3
.end method

.method private static doCatch(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 324
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 325
    .local v0, "arg":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 327
    .local v1, "coercedThis":Lorg/mozilla/javascript/Scriptable;
    const-string v2, "then"

    invoke-static {v1, v2, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    .line 328
    .local v2, "thenFunc":Lorg/mozilla/javascript/Callable;
    nop

    .line 331
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v4

    .line 328
    invoke-interface {v2, p0, p1, v3, v4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3
.end method

.method private static doFinally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/LambdaConstructor;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "defaultConstructor"    # Lorg/mozilla/javascript/LambdaConstructor;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 342
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->isObject(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 345
    array-length v0, p4

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p4, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 346
    .local v0, "onFinally":Ljava/lang/Object;
    :goto_0
    move-object v1, v0

    .line 347
    .local v1, "thenFinally":Ljava/lang/Object;
    move-object v2, v0

    .line 348
    .local v2, "catchFinally":Ljava/lang/Object;
    nop

    .line 349
    invoke-static {p0, p2, p3}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->speciesConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Constructable;)Lorg/mozilla/javascript/Constructable;

    move-result-object v3

    .line 350
    .local v3, "constructor":Lorg/mozilla/javascript/Constructable;
    instance-of v4, v0, Lorg/mozilla/javascript/Callable;

    if-eqz v4, :cond_1

    .line 351
    move-object v4, v1

    check-cast v4, Lorg/mozilla/javascript/Callable;

    .line 352
    .local v4, "callableOnFinally":Lorg/mozilla/javascript/Callable;
    invoke-static {p1, v3, v4}, Lorg/mozilla/javascript/NativePromise;->makeThenFinally(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Callable;)Lorg/mozilla/javascript/Callable;

    move-result-object v1

    .line 353
    invoke-static {p1, v3, v4}, Lorg/mozilla/javascript/NativePromise;->makeCatchFinally(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Callable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    .line 355
    .end local v4    # "callableOnFinally":Lorg/mozilla/javascript/Callable;
    :cond_1
    const-string v4, "then"

    invoke-static {p2, v4, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v4

    .line 356
    .local v4, "thenFunc":Lorg/mozilla/javascript/Callable;
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 357
    .local v5, "to":Lorg/mozilla/javascript/Scriptable;
    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v4, p0, p1, v5, v6}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    return-object v6

    .line 343
    .end local v0    # "onFinally":Ljava/lang/Object;
    .end local v1    # "thenFinally":Ljava/lang/Object;
    .end local v2    # "catchFinally":Ljava/lang/Object;
    .end local v3    # "constructor":Lorg/mozilla/javascript/Constructable;
    .end local v4    # "thenFunc":Lorg/mozilla/javascript/Callable;
    .end local v5    # "to":Lorg/mozilla/javascript/Scriptable;
    :cond_2
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arg.not.object"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private fulfillPromise(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 425
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise;->state:Lorg/mozilla/javascript/NativePromise$State;

    sget-object v1, Lorg/mozilla/javascript/NativePromise$State;->PENDING:Lorg/mozilla/javascript/NativePromise$State;

    if-ne v0, v1, :cond_2

    .line 426
    iput-object p3, p0, Lorg/mozilla/javascript/NativePromise;->result:Ljava/lang/Object;

    .line 427
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise;->fulfillReactions:Ljava/util/ArrayList;

    .line 428
    .local v0, "reactions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/javascript/NativePromise$Reaction;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/NativePromise;->fulfillReactions:Ljava/util/ArrayList;

    .line 429
    iget-object v1, p0, Lorg/mozilla/javascript/NativePromise;->rejectReactions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 430
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/NativePromise;->rejectReactions:Ljava/util/ArrayList;

    .line 432
    :cond_0
    sget-object v1, Lorg/mozilla/javascript/NativePromise$State;->FULFILLED:Lorg/mozilla/javascript/NativePromise$State;

    iput-object v1, p0, Lorg/mozilla/javascript/NativePromise;->state:Lorg/mozilla/javascript/NativePromise$State;

    .line 433
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/NativePromise$Reaction;

    .line 434
    .local v2, "r":Lorg/mozilla/javascript/NativePromise$Reaction;
    new-instance v3, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda4;

    invoke-direct {v3, v2, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/javascript/NativePromise$Reaction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Context;->enqueueMicrotask(Ljava/lang/Runnable;)V

    .line 435
    .end local v2    # "r":Lorg/mozilla/javascript/NativePromise$Reaction;
    goto :goto_0

    .line 436
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 425
    .end local v0    # "reactions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/javascript/NativePromise$Reaction;>;"
    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private static getErrorObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "re"    # Lorg/mozilla/javascript/RhinoException;

    .line 479
    instance-of v0, p2, Lorg/mozilla/javascript/JavaScriptException;

    if-eqz v0, :cond_0

    .line 480
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/JavaScriptException;

    invoke-virtual {v0}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 483
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->Error:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 484
    .local v0, "constructor":Lorg/mozilla/javascript/TopLevel$NativeErrors;
    instance-of v1, p2, Lorg/mozilla/javascript/EcmaError;

    if-eqz v1, :cond_2

    .line 485
    move-object v1, p2

    check-cast v1, Lorg/mozilla/javascript/EcmaError;

    .line 486
    .local v1, "ee":Lorg/mozilla/javascript/EcmaError;
    invoke-virtual {v1}, Lorg/mozilla/javascript/EcmaError;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string v3, "SyntaxError"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x3

    goto :goto_1

    :sswitch_1
    const-string v3, "ReferenceError"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x2

    goto :goto_1

    :sswitch_2
    const-string v3, "RangeError"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :sswitch_3
    const-string v3, "URIError"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x5

    goto :goto_1

    :sswitch_4
    const-string v3, "JavaException"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x7

    goto :goto_1

    :sswitch_5
    const-string v3, "EvalError"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :sswitch_6
    const-string v3, "InternalError"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x6

    goto :goto_1

    :sswitch_7
    const-string v3, "TypeError"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x4

    goto :goto_1

    :goto_0
    const/4 v2, -0x1

    :goto_1
    packed-switch v2, :pswitch_data_0

    goto :goto_2

    .line 509
    :pswitch_0
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->JavaException:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 510
    goto :goto_2

    .line 506
    :pswitch_1
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->InternalError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 507
    goto :goto_2

    .line 503
    :pswitch_2
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->URIError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 504
    goto :goto_2

    .line 500
    :pswitch_3
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->TypeError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 501
    goto :goto_2

    .line 497
    :pswitch_4
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->SyntaxError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 498
    goto :goto_2

    .line 494
    :pswitch_5
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->ReferenceError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 495
    goto :goto_2

    .line 491
    :pswitch_6
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->RangeError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 492
    goto :goto_2

    .line 488
    :pswitch_7
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->EvalError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    .line 489
    nop

    .line 515
    .end local v1    # "ee":Lorg/mozilla/javascript/EcmaError;
    :cond_2
    :goto_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/RhinoException;->getMessage()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, p1, v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->newNativeError(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$NativeErrors;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6b081932 -> :sswitch_7
        -0x64ef06d5 -> :sswitch_6
        -0x6039ad54 -> :sswitch_5
        -0x22d043d3 -> :sswitch_4
        -0xfe977e4 -> :sswitch_3
        0x932c2eb -> :sswitch_2
        0x5198459d -> :sswitch_1
        0x605053c5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 31
    new-instance v6, Lorg/mozilla/javascript/LambdaConstructor;

    new-instance v5, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda10;

    invoke-direct {v5}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda10;-><init>()V

    const-string v2, "Promise"

    const/4 v3, 0x1

    const/4 v4, 0x2

    move-object v0, v6

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/LambdaConstructor;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;IILorg/mozilla/javascript/Constructable;)V

    move-object v7, v6

    .line 38
    .local v7, "constructor":Lorg/mozilla/javascript/LambdaConstructor;
    const/4 v0, 0x7

    invoke-virtual {v7, v0}, Lorg/mozilla/javascript/LambdaConstructor;->setPrototypePropertyAttributes(I)V

    .line 40
    new-instance v4, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda11;

    invoke-direct {v4}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda11;-><init>()V

    const/4 v5, 0x2

    const/4 v6, 0x3

    const-string v2, "resolve"

    move-object v0, v7

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 42
    new-instance v4, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda12;

    invoke-direct {v4}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda12;-><init>()V

    const-string v2, "reject"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 44
    new-instance v4, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda13;

    invoke-direct {v4}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda13;-><init>()V

    const-string v2, "all"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 46
    new-instance v4, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda14;

    invoke-direct {v4}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda14;-><init>()V

    const-string v2, "allSettled"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 48
    new-instance v4, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda15;

    invoke-direct {v4}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda15;-><init>()V

    const-string v2, "race"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 51
    invoke-static {p0, p1, v7}, Lorg/mozilla/javascript/ScriptRuntimeES6;->addSymbolSpecies(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdScriptableObject;)V

    .line 53
    new-instance v4, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda16;

    invoke-direct {v4, v7}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda16;-><init>(Lorg/mozilla/javascript/LambdaConstructor;)V

    const-string v2, "then"

    const/4 v3, 0x2

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 64
    new-instance v4, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda1;-><init>()V

    const-string v2, "catch"

    const/4 v3, 0x1

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 66
    new-instance v4, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda2;

    invoke-direct {v4, v7}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/javascript/LambdaConstructor;)V

    const-string v2, "finally"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 75
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->TO_STRING_TAG:Lorg/mozilla/javascript/SymbolKey;

    const/4 v1, 0x3

    const-string v2, "Promise"

    invoke-virtual {v7, v0, v2, v1}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V

    .line 78
    const/4 v0, 0x2

    invoke-static {p1, v2, v7, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 79
    if-eqz p2, :cond_0

    .line 80
    invoke-virtual {v7}, Lorg/mozilla/javascript/LambdaConstructor;->sealObject()V

    .line 82
    :cond_0
    return-void
.end method

.method static synthetic lambda$fulfillPromise$8(Lorg/mozilla/javascript/NativePromise$Reaction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 0
    .param p0, "r"    # Lorg/mozilla/javascript/NativePromise$Reaction;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 434
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise$Reaction;->invoke(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$init$0(Lorg/mozilla/javascript/LambdaConstructor;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "constructor"    # Lorg/mozilla/javascript/LambdaConstructor;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 58
    nop

    .line 59
    const-class v0, Lorg/mozilla/javascript/NativePromise;

    invoke-static {p3, v0}, Lorg/mozilla/javascript/LambdaConstructor;->convertThisObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/NativePromise;

    .line 60
    .local v0, "self":Lorg/mozilla/javascript/NativePromise;
    invoke-direct {v0, p1, p2, p0, p4}, Lorg/mozilla/javascript/NativePromise;->then(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/LambdaConstructor;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$1(Lorg/mozilla/javascript/LambdaConstructor;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "constructor"    # Lorg/mozilla/javascript/LambdaConstructor;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 71
    invoke-static {p1, p2, p3, p0, p4}, Lorg/mozilla/javascript/NativePromise;->doFinally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/LambdaConstructor;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$makeCatchFinally$7(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "onFinally"    # Lorg/mozilla/javascript/Callable;
    .param p2, "constructor"    # Ljava/lang/Object;
    .param p3, "cx"    # Lorg/mozilla/javascript/Context;
    .param p4, "ls"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p6, "args"    # [Ljava/lang/Object;

    .line 398
    array-length v0, p6

    const/4 v1, 0x0

    if-lez v0, :cond_0

    aget-object v0, p6, v1

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 399
    .local v0, "reason":Ljava/lang/Object;
    :goto_0
    new-instance v2, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v3, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Object;)V

    invoke-direct {v2, p0, v1, v3}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    move-object v1, v2

    .line 406
    .local v1, "reasonThrower":Lorg/mozilla/javascript/LambdaFunction;
    sget-object v2, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .line 407
    invoke-interface {p1, p3, p4, v2, v3}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 412
    .local v2, "result":Ljava/lang/Object;
    invoke-static {p3, p0, p2, v2}, Lorg/mozilla/javascript/NativePromise;->resolveInternal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 413
    .local v3, "promise":Ljava/lang/Object;
    nop

    .line 414
    const-string v4, "then"

    invoke-static {v3, v4, p3, p0}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v4

    .line 415
    .local v4, "thenFunc":Lorg/mozilla/javascript/Callable;
    nop

    .line 418
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v6

    .line 415
    invoke-interface {v4, p3, p0, v5, v6}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    return-object v5
.end method

.method static synthetic lambda$makeThenFinally$5(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "onFinally"    # Lorg/mozilla/javascript/Callable;
    .param p2, "constructor"    # Ljava/lang/Object;
    .param p3, "cx"    # Lorg/mozilla/javascript/Context;
    .param p4, "ls"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p6, "args"    # [Ljava/lang/Object;

    .line 367
    array-length v0, p6

    const/4 v1, 0x0

    if-lez v0, :cond_0

    aget-object v0, p6, v1

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 368
    .local v0, "value":Ljava/lang/Object;
    :goto_0
    new-instance v2, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v3, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Object;)V

    invoke-direct {v2, p0, v1, v3}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    move-object v1, v2

    .line 374
    .local v1, "valueThunk":Lorg/mozilla/javascript/LambdaFunction;
    sget-object v2, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .line 375
    invoke-interface {p1, p3, p4, v2, v3}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 380
    .local v2, "result":Ljava/lang/Object;
    invoke-static {p3, p0, p2, v2}, Lorg/mozilla/javascript/NativePromise;->resolveInternal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 381
    .local v3, "promise":Ljava/lang/Object;
    nop

    .line 382
    const-string v4, "then"

    invoke-static {v3, v4, p3, p0}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v4

    .line 383
    .local v4, "thenFunc":Lorg/mozilla/javascript/Callable;
    nop

    .line 386
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v6

    .line 383
    invoke-interface {v4, p3, p0, v5, v6}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    return-object v5
.end method

.method static synthetic lambda$null$4(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .param p0, "value"    # Ljava/lang/Object;
    .param p1, "vc"    # Lorg/mozilla/javascript/Context;
    .param p2, "vs"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "vt"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "va"    # [Ljava/lang/Object;

    .line 373
    return-object p0
.end method

.method static synthetic lambda$null$6(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "reason"    # Ljava/lang/Object;
    .param p1, "vc"    # Lorg/mozilla/javascript/Context;
    .param p2, "vs"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "vt"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "va"    # [Ljava/lang/Object;

    .line 404
    new-instance v0, Lorg/mozilla/javascript/JavaScriptException;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    throw v0
.end method

.method static synthetic lambda$rejectPromise$9(Lorg/mozilla/javascript/NativePromise$Reaction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 0
    .param p0, "r"    # Lorg/mozilla/javascript/NativePromise$Reaction;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "reason"    # Ljava/lang/Object;

    .line 451
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise$Reaction;->invoke(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    return-void
.end method

.method private static makeCatchFinally(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Callable;)Lorg/mozilla/javascript/Callable;
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "constructor"    # Ljava/lang/Object;
    .param p2, "onFinally"    # Lorg/mozilla/javascript/Callable;

    .line 394
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v1, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p2, p1}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2, v1}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    return-object v0
.end method

.method private static makeThenFinally(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Callable;)Lorg/mozilla/javascript/Callable;
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "constructor"    # Ljava/lang/Object;
    .param p2, "onFinally"    # Lorg/mozilla/javascript/Callable;

    .line 363
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v1, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, p1}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2, v1}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    return-object v0
.end method

.method private markHandled(Lorg/mozilla/javascript/Context;)V
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 316
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativePromise;->handled:Z

    if-nez v0, :cond_0

    .line 317
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getUnhandledPromiseTracker()Lorg/mozilla/javascript/UnhandledRejectionTracker;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/UnhandledRejectionTracker;->promiseHandled(Lorg/mozilla/javascript/NativePromise;)V

    .line 318
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/NativePromise;->handled:Z

    .line 320
    :cond_0
    return-void
.end method

.method private static performRace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IteratorLikeIterable$Itr;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise$Capability;)Ljava/lang/Object;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "iterator"    # Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "cap"    # Lorg/mozilla/javascript/NativePromise$Capability;

    .line 244
    const-string v0, "resolve"

    invoke-static {p3, v0, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v0

    .line 245
    .local v0, "resolve":Lorg/mozilla/javascript/Callable;
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 250
    .local v1, "localThis":Lorg/mozilla/javascript/Scriptable;
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 251
    .local v2, "nextVal":Ljava/lang/Object;
    const/4 v3, 0x0

    .line 253
    .local v3, "nextOk":Z
    const/4 v4, 0x1

    :try_start_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->hasNext()Z

    move-result v5

    .line 254
    .local v5, "hasNext":Z
    if-eqz v5, :cond_0

    .line 255
    invoke-virtual {p2}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->next()Ljava/lang/Object;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, v6

    .line 257
    :cond_0
    const/4 v3, 0x1

    .line 259
    if-nez v3, :cond_1

    .line 260
    invoke-virtual {p2, v4}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->setDone(Z)V

    .line 264
    :cond_1
    if-nez v5, :cond_2

    .line 265
    iget-object v4, p4, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v4

    .line 269
    :cond_2
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, p0, p1, v1, v4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 273
    .local v4, "nextPromise":Ljava/lang/Object;
    nop

    .line 274
    const-string v6, "then"

    invoke-static {v4, v6, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v6

    .line 275
    .local v6, "thenFunc":Lorg/mozilla/javascript/Callable;
    nop

    .line 278
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    iget-object v8, p4, Lorg/mozilla/javascript/NativePromise$Capability;->resolve:Lorg/mozilla/javascript/Callable;

    iget-object v9, p4, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    .line 275
    invoke-interface {v6, p0, p1, v7, v8}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    .end local v2    # "nextVal":Ljava/lang/Object;
    .end local v3    # "nextOk":Z
    .end local v4    # "nextPromise":Ljava/lang/Object;
    .end local v5    # "hasNext":Z
    .end local v6    # "thenFunc":Lorg/mozilla/javascript/Callable;
    goto :goto_0

    .line 259
    .restart local v2    # "nextVal":Ljava/lang/Object;
    .restart local v3    # "nextOk":Z
    :catchall_0
    move-exception v5

    if-nez v3, :cond_3

    .line 260
    invoke-virtual {p2, v4}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->setDone(Z)V

    .line 262
    :cond_3
    throw v5
.end method

.method private static race(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 203
    new-instance v0, Lorg/mozilla/javascript/NativePromise$Capability;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/NativePromise$Capability;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 204
    .local v0, "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    array-length v1, p3

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v1, p3, v1

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 208
    .local v1, "arg":Ljava/lang/Object;
    :goto_0
    :try_start_0
    invoke-static {v1, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->callIterator(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    .line 209
    .local v2, "maybeIterable":Ljava/lang/Object;
    new-instance v3, Lorg/mozilla/javascript/IteratorLikeIterable;

    invoke-direct {v3, p0, p1, v2}, Lorg/mozilla/javascript/IteratorLikeIterable;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v2, v3

    .line 217
    .local v2, "iterable":Lorg/mozilla/javascript/IteratorLikeIterable;
    nop

    .line 219
    invoke-virtual {v2}, Lorg/mozilla/javascript/IteratorLikeIterable;->iterator()Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    move-result-object v3

    .line 222
    .local v3, "iterator":Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    :try_start_1
    invoke-static {p0, p1, v3, p2, v0}, Lorg/mozilla/javascript/NativePromise;->performRace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IteratorLikeIterable$Itr;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise$Capability;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 224
    :try_start_2
    invoke-virtual {v3}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->isDone()Z

    move-result v5

    if-nez v5, :cond_1

    .line 225
    invoke-virtual {v2}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V

    .line 222
    :cond_1
    return-object v4

    .line 228
    :catch_0
    move-exception v4

    goto :goto_1

    .line 224
    :catchall_0
    move-exception v4

    invoke-virtual {v3}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->isDone()Z

    move-result v5

    if-nez v5, :cond_2

    .line 225
    invoke-virtual {v2}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V

    .line 227
    :cond_2
    nop

    .end local v0    # "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    .end local v1    # "arg":Ljava/lang/Object;
    .end local v2    # "iterable":Lorg/mozilla/javascript/IteratorLikeIterable;
    .end local v3    # "iterator":Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "args":[Ljava/lang/Object;
    throw v4
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_0

    .line 229
    .restart local v0    # "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    .restart local v1    # "arg":Ljava/lang/Object;
    .restart local v2    # "iterable":Lorg/mozilla/javascript/IteratorLikeIterable;
    .restart local v3    # "iterator":Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .local v4, "re":Lorg/mozilla/javascript/RhinoException;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "args":[Ljava/lang/Object;
    :goto_1
    iget-object v5, v0, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    sget-object v6, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 233
    invoke-static {p0, p1, v4}, Lorg/mozilla/javascript/NativePromise;->getErrorObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 229
    invoke-interface {v5, p0, p1, v6, v7}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    iget-object v5, v0, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v5

    .line 210
    .end local v2    # "iterable":Lorg/mozilla/javascript/IteratorLikeIterable;
    .end local v3    # "iterator":Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .end local v4    # "re":Lorg/mozilla/javascript/RhinoException;
    :catch_1
    move-exception v2

    .line 211
    .local v2, "re":Lorg/mozilla/javascript/RhinoException;
    iget-object v3, v0, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    sget-object v4, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 215
    invoke-static {p0, p1, v2}, Lorg/mozilla/javascript/NativePromise;->getErrorObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/RhinoException;)Ljava/lang/Object;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 211
    invoke-interface {v3, p0, p1, v4, v5}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    iget-object v3, v0, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v3
.end method

.method private static reject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 143
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->isObject(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 146
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 147
    .local v0, "arg":Ljava/lang/Object;
    :goto_0
    new-instance v1, Lorg/mozilla/javascript/NativePromise$Capability;

    invoke-direct {v1, p0, p1, p2}, Lorg/mozilla/javascript/NativePromise$Capability;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 148
    .local v1, "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    iget-object v2, v1, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    sget-object v3, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, p0, p1, v3, v4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    iget-object v2, v1, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v2

    .line 144
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v1    # "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    :cond_1
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arg.not.object"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private rejectPromise(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "reason"    # Ljava/lang/Object;

    .line 441
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise;->state:Lorg/mozilla/javascript/NativePromise$State;

    sget-object v1, Lorg/mozilla/javascript/NativePromise$State;->PENDING:Lorg/mozilla/javascript/NativePromise$State;

    if-ne v0, v1, :cond_3

    .line 442
    iput-object p3, p0, Lorg/mozilla/javascript/NativePromise;->result:Ljava/lang/Object;

    .line 443
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise;->rejectReactions:Ljava/util/ArrayList;

    .line 444
    .local v0, "reactions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/javascript/NativePromise$Reaction;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/NativePromise;->rejectReactions:Ljava/util/ArrayList;

    .line 445
    iget-object v1, p0, Lorg/mozilla/javascript/NativePromise;->fulfillReactions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 446
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/NativePromise;->fulfillReactions:Ljava/util/ArrayList;

    .line 448
    :cond_0
    sget-object v1, Lorg/mozilla/javascript/NativePromise$State;->REJECTED:Lorg/mozilla/javascript/NativePromise$State;

    iput-object v1, p0, Lorg/mozilla/javascript/NativePromise;->state:Lorg/mozilla/javascript/NativePromise$State;

    .line 449
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getUnhandledPromiseTracker()Lorg/mozilla/javascript/UnhandledRejectionTracker;

    move-result-object v1

    invoke-virtual {v1, p0}, Lorg/mozilla/javascript/UnhandledRejectionTracker;->promiseRejected(Lorg/mozilla/javascript/NativePromise;)V

    .line 450
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/NativePromise$Reaction;

    .line 451
    .local v2, "r":Lorg/mozilla/javascript/NativePromise$Reaction;
    new-instance v3, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2, p1, p2, p3}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/NativePromise$Reaction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Context;->enqueueMicrotask(Ljava/lang/Runnable;)V

    .line 452
    .end local v2    # "r":Lorg/mozilla/javascript/NativePromise$Reaction;
    goto :goto_0

    .line 453
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 454
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/NativePromise;->markHandled(Lorg/mozilla/javascript/Context;)V

    .line 456
    :cond_2
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 441
    .end local v0    # "reactions":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/javascript/NativePromise$Reaction;>;"
    :cond_3
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private static resolve(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 120
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->isObject(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 123
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 124
    .local v0, "arg":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/javascript/NativePromise;->resolveInternal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 121
    .end local v0    # "arg":Ljava/lang/Object;
    :cond_1
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arg.not.object"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static resolveInternal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "constructor"    # Ljava/lang/Object;
    .param p3, "arg"    # Ljava/lang/Object;

    .line 130
    instance-of v0, p3, Lorg/mozilla/javascript/NativePromise;

    if-eqz v0, :cond_0

    .line 131
    const-string v0, "constructor"

    invoke-static {p3, v0, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    .line 132
    .local v0, "argConstructor":Ljava/lang/Object;
    if-ne v0, p2, :cond_0

    .line 133
    return-object p3

    .line 136
    .end local v0    # "argConstructor":Ljava/lang/Object;
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/NativePromise$Capability;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/NativePromise$Capability;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 137
    .local v0, "cap":Lorg/mozilla/javascript/NativePromise$Capability;
    iget-object v1, v0, Lorg/mozilla/javascript/NativePromise$Capability;->resolve:Lorg/mozilla/javascript/Callable;

    sget-object v2, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, p0, p1, v2, v3}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    iget-object v1, v0, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v1
.end method

.method private then(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/LambdaConstructor;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "defaultConstructor"    # Lorg/mozilla/javascript/LambdaConstructor;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 286
    nop

    .line 287
    invoke-static {p1, p0, p3}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->speciesConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Constructable;)Lorg/mozilla/javascript/Constructable;

    move-result-object v0

    .line 288
    .local v0, "constructable":Lorg/mozilla/javascript/Constructable;
    new-instance v1, Lorg/mozilla/javascript/NativePromise$Capability;

    invoke-direct {v1, p1, p2, v0}, Lorg/mozilla/javascript/NativePromise$Capability;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 290
    .local v1, "capability":Lorg/mozilla/javascript/NativePromise$Capability;
    const/4 v2, 0x0

    .line 291
    .local v2, "onFulfilled":Lorg/mozilla/javascript/Callable;
    array-length v3, p4

    const/4 v4, 0x1

    if-lt v3, v4, :cond_0

    const/4 v3, 0x0

    aget-object v5, p4, v3

    instance-of v5, v5, Lorg/mozilla/javascript/Callable;

    if-eqz v5, :cond_0

    .line 292
    aget-object v3, p4, v3

    move-object v2, v3

    check-cast v2, Lorg/mozilla/javascript/Callable;

    .line 294
    :cond_0
    const/4 v3, 0x0

    .line 295
    .local v3, "onRejected":Lorg/mozilla/javascript/Callable;
    array-length v5, p4

    const/4 v6, 0x2

    if-lt v5, v6, :cond_1

    aget-object v5, p4, v4

    instance-of v5, v5, Lorg/mozilla/javascript/Callable;

    if-eqz v5, :cond_1

    .line 296
    aget-object v4, p4, v4

    move-object v3, v4

    check-cast v3, Lorg/mozilla/javascript/Callable;

    .line 299
    :cond_1
    new-instance v4, Lorg/mozilla/javascript/NativePromise$Reaction;

    sget-object v5, Lorg/mozilla/javascript/NativePromise$ReactionType;->FULFILL:Lorg/mozilla/javascript/NativePromise$ReactionType;

    invoke-direct {v4, v1, v5, v2}, Lorg/mozilla/javascript/NativePromise$Reaction;-><init>(Lorg/mozilla/javascript/NativePromise$Capability;Lorg/mozilla/javascript/NativePromise$ReactionType;Lorg/mozilla/javascript/Callable;)V

    .line 300
    .local v4, "fulfillReaction":Lorg/mozilla/javascript/NativePromise$Reaction;
    new-instance v5, Lorg/mozilla/javascript/NativePromise$Reaction;

    sget-object v6, Lorg/mozilla/javascript/NativePromise$ReactionType;->REJECT:Lorg/mozilla/javascript/NativePromise$ReactionType;

    invoke-direct {v5, v1, v6, v3}, Lorg/mozilla/javascript/NativePromise$Reaction;-><init>(Lorg/mozilla/javascript/NativePromise$Capability;Lorg/mozilla/javascript/NativePromise$ReactionType;Lorg/mozilla/javascript/Callable;)V

    .line 302
    .local v5, "rejectReaction":Lorg/mozilla/javascript/NativePromise$Reaction;
    iget-object v6, p0, Lorg/mozilla/javascript/NativePromise;->state:Lorg/mozilla/javascript/NativePromise$State;

    sget-object v7, Lorg/mozilla/javascript/NativePromise$State;->PENDING:Lorg/mozilla/javascript/NativePromise$State;

    if-ne v6, v7, :cond_2

    .line 303
    iget-object v6, p0, Lorg/mozilla/javascript/NativePromise;->fulfillReactions:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 304
    iget-object v6, p0, Lorg/mozilla/javascript/NativePromise;->rejectReactions:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 305
    :cond_2
    iget-object v6, p0, Lorg/mozilla/javascript/NativePromise;->state:Lorg/mozilla/javascript/NativePromise$State;

    sget-object v7, Lorg/mozilla/javascript/NativePromise$State;->FULFILLED:Lorg/mozilla/javascript/NativePromise$State;

    if-ne v6, v7, :cond_3

    .line 306
    new-instance v6, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0, v4, p1, p2}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/NativePromise$Reaction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    invoke-virtual {p1, v6}, Lorg/mozilla/javascript/Context;->enqueueMicrotask(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 308
    :cond_3
    iget-object v6, p0, Lorg/mozilla/javascript/NativePromise;->state:Lorg/mozilla/javascript/NativePromise$State;

    sget-object v7, Lorg/mozilla/javascript/NativePromise$State;->REJECTED:Lorg/mozilla/javascript/NativePromise$State;

    if-ne v6, v7, :cond_4

    .line 309
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/NativePromise;->markHandled(Lorg/mozilla/javascript/Context;)V

    .line 310
    new-instance v6, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda9;

    invoke-direct {v6, p0, v5, p1, p2}, Lorg/mozilla/javascript/NativePromise$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/javascript/NativePromise;Lorg/mozilla/javascript/NativePromise$Reaction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    invoke-virtual {p1, v6}, Lorg/mozilla/javascript/Context;->enqueueMicrotask(Ljava/lang/Runnable;)V

    .line 312
    :goto_0
    iget-object v6, v1, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v6

    .line 308
    :cond_4
    new-instance v6, Ljava/lang/AssertionError;

    invoke-direct {v6}, Ljava/lang/AssertionError;-><init>()V

    throw v6
.end method


# virtual methods
.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 111
    const-string v0, "Promise"

    return-object v0
.end method

.method getResult()Ljava/lang/Object;
    .locals 1

    .line 115
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise;->result:Ljava/lang/Object;

    return-object v0
.end method

.method synthetic lambda$then$2$org-mozilla-javascript-NativePromise(Lorg/mozilla/javascript/NativePromise$Reaction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V
    .locals 1
    .param p1, "fulfillReaction"    # Lorg/mozilla/javascript/NativePromise$Reaction;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 306
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise;->result:Ljava/lang/Object;

    invoke-virtual {p1, p2, p3, v0}, Lorg/mozilla/javascript/NativePromise$Reaction;->invoke(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    return-void
.end method

.method synthetic lambda$then$3$org-mozilla-javascript-NativePromise(Lorg/mozilla/javascript/NativePromise$Reaction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V
    .locals 1
    .param p1, "rejectReaction"    # Lorg/mozilla/javascript/NativePromise$Reaction;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 310
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise;->result:Ljava/lang/Object;

    invoke-virtual {p1, p2, p3, v0}, Lorg/mozilla/javascript/NativePromise$Reaction;->invoke(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    return-void
.end method
