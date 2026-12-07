.class Lorg/mozilla/javascript/NativePromise$Capability;
.super Ljava/lang/Object;
.source "NativePromise.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/NativePromise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Capability"
.end annotation


# instance fields
.field promise:Ljava/lang/Object;

.field private rawReject:Ljava/lang/Object;

.field private rawResolve:Ljava/lang/Object;

.field reject:Lorg/mozilla/javascript/Callable;

.field resolve:Lorg/mozilla/javascript/Callable;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 5
    .param p1, "topCx"    # Lorg/mozilla/javascript/Context;
    .param p2, "topScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "pc"    # Ljava/lang/Object;

    .line 648
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 640
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawResolve:Ljava/lang/Object;

    .line 642
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawReject:Ljava/lang/Object;

    .line 649
    instance-of v0, p3, Lorg/mozilla/javascript/Constructable;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 652
    move-object v0, p3

    check-cast v0, Lorg/mozilla/javascript/Constructable;

    .line 653
    .local v0, "promiseConstructor":Lorg/mozilla/javascript/Constructable;
    new-instance v2, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v3, Lorg/mozilla/javascript/NativePromise$Capability$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lorg/mozilla/javascript/NativePromise$Capability$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/NativePromise$Capability;)V

    const/4 v4, 0x2

    invoke-direct {v2, p2, v4, v3}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    .line 660
    .local v2, "executorFunc":Lorg/mozilla/javascript/LambdaFunction;
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, p1, p2, v3}, Lorg/mozilla/javascript/Constructable;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    .line 662
    iget-object v3, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawResolve:Ljava/lang/Object;

    instance-of v3, v3, Lorg/mozilla/javascript/Callable;

    const-string v4, "msg.function.expected"

    if-eqz v3, :cond_1

    .line 665
    iget-object v3, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawResolve:Ljava/lang/Object;

    check-cast v3, Lorg/mozilla/javascript/Callable;

    iput-object v3, p0, Lorg/mozilla/javascript/NativePromise$Capability;->resolve:Lorg/mozilla/javascript/Callable;

    .line 667
    iget-object v3, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawReject:Ljava/lang/Object;

    instance-of v3, v3, Lorg/mozilla/javascript/Callable;

    if-eqz v3, :cond_0

    .line 670
    iget-object v1, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawReject:Ljava/lang/Object;

    check-cast v1, Lorg/mozilla/javascript/Callable;

    iput-object v1, p0, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    .line 671
    return-void

    .line 668
    :cond_0
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v4, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 663
    :cond_1
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v4, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 650
    .end local v0    # "promiseConstructor":Lorg/mozilla/javascript/Constructable;
    .end local v2    # "executorFunc":Lorg/mozilla/javascript/LambdaFunction;
    :cond_2
    const-string v0, "msg.constructor.expected"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private executor([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "args"    # [Ljava/lang/Object;

    .line 674
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawResolve:Ljava/lang/Object;

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawReject:Ljava/lang/Object;

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 677
    array-length v0, p1

    if-lez v0, :cond_0

    .line 678
    aget-object v0, p1, v1

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawResolve:Ljava/lang/Object;

    .line 680
    :cond_0
    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 681
    aget-object v0, p1, v1

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise$Capability;->rawReject:Ljava/lang/Object;

    .line 683
    :cond_1
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 675
    :cond_2
    const-string v0, "msg.promise.capability.state"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method synthetic lambda$new$0$org-mozilla-javascript-NativePromise$Capability(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 658
    invoke-direct {p0, p4}, Lorg/mozilla/javascript/NativePromise$Capability;->executor([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
