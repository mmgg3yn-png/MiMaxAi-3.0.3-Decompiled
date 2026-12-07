.class public Lorg/mozilla/javascript/tools/shell/Timers;
.super Ljava/lang/Object;
.source "Timers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/tools/shell/Timers$Timeout;
    }
.end annotation


# instance fields
.field private lastId:I

.field private final timerQueue:Ljava/util/PriorityQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/PriorityQueue<",
            "Lorg/mozilla/javascript/tools/shell/Timers$Timeout;",
            ">;"
        }
    .end annotation
.end field

.field private final timers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/javascript/tools/shell/Timers$Timeout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/tools/shell/Timers;->lastId:I

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timers:Ljava/util/HashMap;

    .line 21
    new-instance v0, Ljava/util/PriorityQueue;

    invoke-direct {v0}, Ljava/util/PriorityQueue;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timerQueue:Ljava/util/PriorityQueue;

    return-void
.end method

.method private clearTimeout([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "args"    # [Ljava/lang/Object;

    .line 117
    array-length v0, p1

    if-eqz v0, :cond_1

    .line 120
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v0

    .line 121
    .local v0, "id":I
    iget-object v1, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timers:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;

    .line 122
    .local v1, "t":Lorg/mozilla/javascript/tools/shell/Timers$Timeout;
    if-eqz v1, :cond_0

    .line 123
    iget-object v2, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timerQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v2, v1}, Ljava/util/PriorityQueue;->remove(Ljava/lang/Object;)Z

    .line 125
    :cond_0
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v2

    .line 118
    .end local v0    # "id":I
    .end local v1    # "t":Lorg/mozilla/javascript/tools/shell/Timers$Timeout;
    :cond_1
    const-string v0, "Expected function parameter"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private executeNext(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timerQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;

    .line 76
    .local v0, "t":Lorg/mozilla/javascript/tools/shell/Timers$Timeout;
    if-nez v0, :cond_0

    .line 77
    const/4 v1, 0x0

    return v1

    .line 79
    :cond_0
    iget-wide v1, v0, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->expiration:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 80
    .local v1, "remaining":J
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_1

    .line 81
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 83
    :cond_1
    iget-object v3, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timerQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v3}, Ljava/util/PriorityQueue;->remove()Ljava/lang/Object;

    .line 84
    iget-object v3, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timers:Ljava/util/HashMap;

    iget v4, v0, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    new-instance v3, Lorg/mozilla/javascript/tools/shell/Timers$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, p1, p2}, Lorg/mozilla/javascript/tools/shell/Timers$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/tools/shell/Timers$Timeout;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Context;->enqueueMicrotask(Ljava/lang/Runnable;)V

    .line 86
    const/4 v3, 0x1

    return v3
.end method

.method static synthetic lambda$executeNext$2(Lorg/mozilla/javascript/tools/shell/Timers$Timeout;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V
    .locals 2
    .param p0, "t"    # Lorg/mozilla/javascript/tools/shell/Timers$Timeout;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 85
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->func:Lorg/mozilla/javascript/Function;

    iget-object v1, p0, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->funcArgs:[Ljava/lang/Object;

    invoke-interface {v0, p1, p2, p2, v1}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setTimeout([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p1, "args"    # [Ljava/lang/Object;

    .line 90
    array-length v0, p1

    if-eqz v0, :cond_3

    .line 93
    const/4 v0, 0x0

    aget-object v1, p1, v0

    instance-of v1, v1, Lorg/mozilla/javascript/Function;

    if-eqz v1, :cond_2

    .line 97
    iget v1, p0, Lorg/mozilla/javascript/tools/shell/Timers;->lastId:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/tools/shell/Timers;->lastId:I

    .line 98
    .local v1, "id":I
    new-instance v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;-><init>(Lorg/mozilla/javascript/tools/shell/Timers$1;)V

    .line 99
    .local v3, "t":Lorg/mozilla/javascript/tools/shell/Timers$Timeout;
    iput v1, v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->id:I

    .line 100
    aget-object v4, p1, v0

    check-cast v4, Lorg/mozilla/javascript/Function;

    iput-object v4, v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->func:Lorg/mozilla/javascript/Function;

    .line 101
    const/4 v4, 0x0

    .line 102
    .local v4, "delay":I
    array-length v5, p1

    if-le v5, v2, :cond_0

    .line 103
    aget-object v2, p1, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v4

    .line 105
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    int-to-long v7, v4

    add-long/2addr v5, v7

    iput-wide v5, v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->expiration:J

    .line 106
    array-length v2, p1

    const/4 v5, 0x2

    if-le v2, v5, :cond_1

    .line 107
    array-length v2, p1

    sub-int/2addr v2, v5

    new-array v2, v2, [Ljava/lang/Object;

    iput-object v2, v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->funcArgs:[Ljava/lang/Object;

    .line 108
    iget-object v2, v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->funcArgs:[Ljava/lang/Object;

    iget-object v6, v3, Lorg/mozilla/javascript/tools/shell/Timers$Timeout;->funcArgs:[Ljava/lang/Object;

    array-length v6, v6

    invoke-static {p1, v5, v2, v0, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 111
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timers:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Timers;->timerQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0, v3}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    .line 113
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 94
    .end local v1    # "id":I
    .end local v3    # "t":Lorg/mozilla/javascript/tools/shell/Timers$Timeout;
    .end local v4    # "delay":I
    :cond_2
    const-string v0, "Expected first argument to be a function"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 91
    :cond_3
    const-string v0, "Expected function parameter"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public install(Lorg/mozilla/javascript/Scriptable;)V
    .locals 6
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 29
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v1, Lorg/mozilla/javascript/tools/shell/Timers$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/mozilla/javascript/tools/shell/Timers$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/javascript/tools/shell/Timers;)V

    const-string v2, "setTimeout"

    const/4 v3, 0x1

    invoke-direct {v0, p1, v2, v3, v1}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 36
    .local v0, "setTimeout":Lorg/mozilla/javascript/LambdaFunction;
    const/4 v1, 0x2

    invoke-static {p1, v2, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 37
    new-instance v2, Lorg/mozilla/javascript/LambdaFunction;

    new-instance v4, Lorg/mozilla/javascript/tools/shell/Timers$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lorg/mozilla/javascript/tools/shell/Timers$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/javascript/tools/shell/Timers;)V

    const-string v5, "clearTimeout"

    invoke-direct {v2, p1, v5, v3, v4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 44
    .local v2, "clearTimeout":Lorg/mozilla/javascript/LambdaFunction;
    invoke-static {p1, v5, v2, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 46
    return-void
.end method

.method synthetic lambda$install$0$org-mozilla-javascript-tools-shell-Timers(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 35
    invoke-direct {p0, p4}, Lorg/mozilla/javascript/tools/shell/Timers;->setTimeout([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$install$1$org-mozilla-javascript-tools-shell-Timers(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 43
    invoke-direct {p0, p4}, Lorg/mozilla/javascript/tools/shell/Timers;->clearTimeout([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public runAllTimers(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 59
    nop

    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->processMicrotasks()V

    .line 60
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/tools/shell/Timers;->executeNext(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    .line 61
    .local v0, "executed":Z
    if-nez v0, :cond_0

    .line 62
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->processMicrotasks()V

    .line 63
    return-void
.end method
