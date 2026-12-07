.class Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;
.super Ljava/lang/Object;
.source "NativePromise.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/NativePromise;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PromiseAllResolver"
.end annotation


# static fields
.field private static final MAX_PROMISES:I = 0x200000


# instance fields
.field capability:Lorg/mozilla/javascript/NativePromise$Capability;

.field failFast:Z

.field iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

.field remainingElements:I

.field thisObj:Lorg/mozilla/javascript/Scriptable;

.field final values:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/IteratorLikeIterable$Itr;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativePromise$Capability;Z)V
    .locals 1
    .param p1, "iter"    # Lorg/mozilla/javascript/IteratorLikeIterable$Itr;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "cap"    # Lorg/mozilla/javascript/NativePromise$Capability;
    .param p4, "failFast"    # Z

    .line 704
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 692
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->values:Ljava/util/ArrayList;

    .line 693
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->remainingElements:I

    .line 705
    iput-object p1, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    .line 706
    iput-object p2, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->thisObj:Lorg/mozilla/javascript/Scriptable;

    .line 707
    iput-object p3, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->capability:Lorg/mozilla/javascript/NativePromise$Capability;

    .line 708
    iput-boolean p4, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->failFast:Z

    .line 709
    return-void
.end method


# virtual methods
.method finalResolution(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 808
    iget-object v0, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->values:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 809
    .local v0, "newArray":Lorg/mozilla/javascript/Scriptable;
    iget-object v1, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->capability:Lorg/mozilla/javascript/NativePromise$Capability;

    iget-object v1, v1, Lorg/mozilla/javascript/NativePromise$Capability;->resolve:Lorg/mozilla/javascript/Callable;

    sget-object v2, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, p1, p2, v2, v3}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 811
    return-void
.end method

.method synthetic lambda$resolve$0$org-mozilla-javascript-NativePromise$PromiseAllResolver(Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "eltResolver"    # Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 762
    array-length v0, p5

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p5, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 763
    .local v0, "value":Ljava/lang/Object;
    :goto_0
    iget-boolean v1, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->failFast:Z

    if-nez v1, :cond_1

    .line 764
    invoke-virtual {p2, p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 765
    .local v1, "elementResult":Lorg/mozilla/javascript/Scriptable;
    const-string v2, "status"

    const-string v3, "fulfilled"

    invoke-interface {v1, v2, v1, v3}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 766
    const-string v2, "value"

    invoke-interface {v1, v2, v1, v0}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 767
    move-object v0, v1

    .line 769
    .end local v1    # "elementResult":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    invoke-virtual {p1, p2, p3, v0, p0}, Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;->resolve(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method synthetic lambda$resolve$1$org-mozilla-javascript-NativePromise$PromiseAllResolver(Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "eltResolver"    # Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 782
    invoke-virtual {p2, p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 783
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    const-string v1, "status"

    const-string v2, " rejected"

    invoke-interface {v0, v1, v0, v2}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 784
    array-length v1, p5

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v1, p5, v1

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    :goto_0
    const-string v2, "reason"

    invoke-interface {v0, v2, v0, v1}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 788
    invoke-virtual {p1, p2, p3, v0, p0}, Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;->resolve(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method resolve(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 13
    .param p1, "topCx"    # Lorg/mozilla/javascript/Context;
    .param p2, "topScope"    # Lorg/mozilla/javascript/Scriptable;

    .line 712
    const/4 v0, 0x0

    .line 715
    .local v0, "index":I
    iget-object v1, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->thisObj:Lorg/mozilla/javascript/Scriptable;

    .line 716
    const-string v2, "resolve"

    invoke-static {v1, v2, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v1

    .line 717
    .local v1, "resolve":Lorg/mozilla/javascript/Callable;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 721
    .local v2, "storedThis":Lorg/mozilla/javascript/Scriptable;
    :goto_0
    const/high16 v3, 0x200000

    if-eq v0, v3, :cond_6

    .line 725
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 726
    .local v3, "nextVal":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 728
    .local v4, "nextOk":Z
    const/4 v5, 0x1

    :try_start_0
    iget-object v6, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    invoke-virtual {v6}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->hasNext()Z

    move-result v6

    .line 729
    .local v6, "hasNext":Z
    if-eqz v6, :cond_0

    .line 730
    iget-object v7, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    invoke-virtual {v7}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->next()Ljava/lang/Object;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v7

    .line 732
    :cond_0
    const/4 v4, 0x1

    .line 734
    if-nez v4, :cond_1

    .line 735
    iget-object v7, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    invoke-virtual {v7, v5}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->setDone(Z)V

    .line 739
    :cond_1
    if-nez v6, :cond_3

    .line 740
    iget v7, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->remainingElements:I

    sub-int/2addr v7, v5

    iput v7, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->remainingElements:I

    if-nez v7, :cond_2

    .line 741
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->finalResolution(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    .line 743
    :cond_2
    iget-object v5, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->capability:Lorg/mozilla/javascript/NativePromise$Capability;

    iget-object v5, v5, Lorg/mozilla/javascript/NativePromise$Capability;->promise:Ljava/lang/Object;

    return-object v5

    .line 746
    :cond_3
    iget-object v7, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->values:Ljava/util/ArrayList;

    sget-object v8, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 749
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v7

    .line 750
    invoke-interface {v1, p1, p2, v2, v7}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 753
    .local v7, "nextPromise":Ljava/lang/Object;
    new-instance v8, Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;

    invoke-direct {v8, v0}, Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;-><init>(I)V

    .line 754
    .local v8, "eltResolver":Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;
    new-instance v9, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v10, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver$$ExternalSyntheticLambda0;

    invoke-direct {v10, p0, v8}, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;)V

    invoke-direct {v9, p2, v5, v10}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    .line 772
    .local v9, "resolveFunc":Lorg/mozilla/javascript/LambdaFunction;
    iget-object v10, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->capability:Lorg/mozilla/javascript/NativePromise$Capability;

    iget-object v10, v10, Lorg/mozilla/javascript/NativePromise$Capability;->reject:Lorg/mozilla/javascript/Callable;

    .line 773
    .local v10, "rejectFunc":Lorg/mozilla/javascript/Callable;
    iget-boolean v11, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->failFast:Z

    if-nez v11, :cond_4

    .line 774
    new-instance v11, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v12, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver$$ExternalSyntheticLambda1;

    invoke-direct {v12, p0, v8}, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;)V

    invoke-direct {v11, p2, v5, v12}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Callable;)V

    .line 790
    .local v11, "resolveSettledRejection":Lorg/mozilla/javascript/LambdaFunction;
    const/4 v12, 0x3

    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/LambdaFunction;->setStandardPropertyAttributes(I)V

    .line 791
    move-object v10, v11

    .line 793
    .end local v11    # "resolveSettledRejection":Lorg/mozilla/javascript/LambdaFunction;
    :cond_4
    iget v11, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->remainingElements:I

    add-int/2addr v11, v5

    iput v11, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->remainingElements:I

    .line 796
    nop

    .line 797
    const-string v5, "then"

    invoke-static {v7, v5, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v5

    .line 798
    .local v5, "thenFunc":Lorg/mozilla/javascript/Callable;
    nop

    .line 801
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v12

    .line 798
    invoke-interface {v5, p1, p2, v11, v12}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 803
    nop

    .end local v3    # "nextVal":Ljava/lang/Object;
    .end local v4    # "nextOk":Z
    .end local v5    # "thenFunc":Lorg/mozilla/javascript/Callable;
    .end local v6    # "hasNext":Z
    .end local v7    # "nextPromise":Ljava/lang/Object;
    .end local v8    # "eltResolver":Lorg/mozilla/javascript/NativePromise$PromiseElementResolver;
    .end local v9    # "resolveFunc":Lorg/mozilla/javascript/LambdaFunction;
    .end local v10    # "rejectFunc":Lorg/mozilla/javascript/Callable;
    add-int/lit8 v0, v0, 0x1

    .line 804
    goto/16 :goto_0

    .line 734
    .restart local v3    # "nextVal":Ljava/lang/Object;
    .restart local v4    # "nextOk":Z
    :catchall_0
    move-exception v6

    if-nez v4, :cond_5

    .line 735
    iget-object v7, p0, Lorg/mozilla/javascript/NativePromise$PromiseAllResolver;->iterator:Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    invoke-virtual {v7, v5}, Lorg/mozilla/javascript/IteratorLikeIterable$Itr;->setDone(Z)V

    .line 737
    :cond_5
    throw v6

    .line 722
    .end local v3    # "nextVal":Ljava/lang/Object;
    .end local v4    # "nextOk":Z
    :cond_6
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "msg.promise.all.toobig"

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3
.end method
