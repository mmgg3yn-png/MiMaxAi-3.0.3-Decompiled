.class public Lorg/mozilla/javascript/tools/debugger/Dim;
.super Ljava/lang/Object;
.source "Dim.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;,
        Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;,
        Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;,
        Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;,
        Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;
    }
.end annotation


# static fields
.field public static final BREAK:I = 0x4

.field public static final EXIT:I = 0x5

.field public static final GO:I = 0x3

.field private static final IPROXY_COMPILE_SCRIPT:I = 0x2

.field private static final IPROXY_DEBUG:I = 0x0

.field private static final IPROXY_EVAL_SCRIPT:I = 0x3

.field private static final IPROXY_LISTEN:I = 0x1

.field private static final IPROXY_OBJECT_IDS:I = 0x7

.field private static final IPROXY_OBJECT_PROPERTY:I = 0x6

.field private static final IPROXY_OBJECT_TO_STRING:I = 0x5

.field private static final IPROXY_STRING_IS_COMPILABLE:I = 0x4

.field public static final STEP_INTO:I = 0x1

.field public static final STEP_OUT:I = 0x2

.field public static final STEP_OVER:I


# instance fields
.field private breakFlag:Z

.field private breakOnEnter:Z

.field private breakOnExceptions:Z

.field private breakOnReturn:Z

.field private callback:Lorg/mozilla/javascript/tools/debugger/GuiCallback;

.field private contextFactory:Lorg/mozilla/javascript/ContextFactory;

.field private evalFrame:Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

.field private evalRequest:Ljava/lang/String;

.field private evalResult:Ljava/lang/String;

.field private eventThreadMonitor:Ljava/lang/Object;

.field private frameIndex:I

.field private final functionNames:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;",
            ">;"
        }
    .end annotation
.end field

.field private final functionToSource:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/mozilla/javascript/debug/DebuggableScript;",
            "Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;",
            ">;"
        }
    .end annotation
.end field

.field private insideInterruptLoop:Z

.field private volatile interruptedContextData:Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

.field private listener:Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

.field private monitor:Ljava/lang/Object;

.field private volatile returnValue:I

.field private scopeProvider:Lorg/mozilla/javascript/tools/debugger/ScopeProvider;

.field private sourceProvider:Lorg/mozilla/javascript/tools/debugger/SourceProvider;

.field private final urlToSourceInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->frameIndex:I

    .line 81
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    .line 84
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->eventThreadMonitor:Ljava/lang/Object;

    .line 87
    iput v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I

    .line 111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 112
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->urlToSourceInfo:Ljava/util/Map;

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 116
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionNames:Ljava/util/Map;

    .line 119
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 120
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionToSource:Ljava/util/Map;

    .line 119
    return-void
.end method

.method static synthetic access$1800(Lorg/mozilla/javascript/tools/debugger/Dim;)Lorg/mozilla/javascript/tools/debugger/ScopeProvider;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;

    .line 36
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->scopeProvider:Lorg/mozilla/javascript/tools/debugger/ScopeProvider;

    return-object v0
.end method

.method static synthetic access$1900(Lorg/mozilla/javascript/tools/debugger/Dim;Lorg/mozilla/javascript/Context;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;
    .param p1, "x1"    # Lorg/mozilla/javascript/Context;
    .param p2, "x2"    # Ljava/lang/Object;
    .param p3, "x3"    # Ljava/lang/Object;

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/tools/debugger/Dim;->getObjectPropertyImpl(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2000(Lorg/mozilla/javascript/tools/debugger/Dim;Lorg/mozilla/javascript/Context;Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;
    .param p1, "x1"    # Lorg/mozilla/javascript/Context;
    .param p2, "x2"    # Ljava/lang/Object;

    .line 36
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/tools/debugger/Dim;->getObjectIdsImpl(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2100(Lorg/mozilla/javascript/tools/debugger/Dim;)Lorg/mozilla/javascript/ContextFactory;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;

    .line 36
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->contextFactory:Lorg/mozilla/javascript/ContextFactory;

    return-object v0
.end method

.method static synthetic access$2200(Lorg/mozilla/javascript/tools/debugger/Dim;Lorg/mozilla/javascript/debug/DebuggableScript;)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;
    .param p1, "x1"    # Lorg/mozilla/javascript/debug/DebuggableScript;

    .line 36
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->getFunctionSource(Lorg/mozilla/javascript/debug/DebuggableScript;)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2400(Lorg/mozilla/javascript/tools/debugger/Dim;Lorg/mozilla/javascript/debug/DebuggableScript;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;
    .param p1, "x1"    # Lorg/mozilla/javascript/debug/DebuggableScript;
    .param p2, "x2"    # Ljava/lang/String;

    .line 36
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/tools/debugger/Dim;->registerTopScript(Lorg/mozilla/javascript/debug/DebuggableScript;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2700(Lorg/mozilla/javascript/tools/debugger/Dim;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;

    .line 36
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakOnEnter:Z

    return v0
.end method

.method static synthetic access$2800(Lorg/mozilla/javascript/tools/debugger/Dim;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Lorg/mozilla/javascript/Context;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;
    .param p1, "x1"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .param p2, "x2"    # Lorg/mozilla/javascript/Context;

    .line 36
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/tools/debugger/Dim;->handleBreakpointHit(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Lorg/mozilla/javascript/Context;)V

    return-void
.end method

.method static synthetic access$2900(Lorg/mozilla/javascript/tools/debugger/Dim;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;

    .line 36
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakFlag:Z

    return v0
.end method

.method static synthetic access$3000(Lorg/mozilla/javascript/tools/debugger/Dim;Lorg/mozilla/javascript/Context;Ljava/lang/Throwable;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;
    .param p1, "x1"    # Lorg/mozilla/javascript/Context;
    .param p2, "x2"    # Ljava/lang/Throwable;
    .param p3, "x3"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/tools/debugger/Dim;->handleExceptionThrown(Lorg/mozilla/javascript/Context;Ljava/lang/Throwable;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;)V

    return-void
.end method

.method static synthetic access$3100(Lorg/mozilla/javascript/tools/debugger/Dim;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/tools/debugger/Dim;

    .line 36
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakOnReturn:Z

    return v0
.end method

.method private static collectFunctions_r(Lorg/mozilla/javascript/debug/DebuggableScript;Lorg/mozilla/javascript/ObjArray;)V
    .locals 2
    .param p0, "function"    # Lorg/mozilla/javascript/debug/DebuggableScript;
    .param p1, "array"    # Lorg/mozilla/javascript/ObjArray;

    .line 399
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 400
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {p0}, Lorg/mozilla/javascript/debug/DebuggableScript;->getFunctionCount()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 401
    invoke-interface {p0, v0}, Lorg/mozilla/javascript/debug/DebuggableScript;->getFunction(I)Lorg/mozilla/javascript/debug/DebuggableScript;

    move-result-object v1

    invoke-static {v1, p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->collectFunctions_r(Lorg/mozilla/javascript/debug/DebuggableScript;Lorg/mozilla/javascript/ObjArray;)V

    .line 400
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 403
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private static do_eval(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "frame"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .param p2, "expr"    # Ljava/lang/String;

    .line 736
    const-string v0, ""

    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getDebugger()Lorg/mozilla/javascript/debug/Debugger;

    move-result-object v1

    .line 737
    .local v1, "saved_debugger":Lorg/mozilla/javascript/debug/Debugger;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getDebuggerContextData()Ljava/lang/Object;

    move-result-object v2

    .line 738
    .local v2, "saved_data":Ljava/lang/Object;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getOptimizationLevel()I

    move-result v3

    .line 740
    .local v3, "saved_level":I
    const/4 v4, 0x0

    invoke-virtual {p0, v4, v4}, Lorg/mozilla/javascript/Context;->setDebugger(Lorg/mozilla/javascript/debug/Debugger;Ljava/lang/Object;)V

    .line 741
    const/4 v5, -0x1

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Context;->setOptimizationLevel(I)V

    .line 742
    const/4 v5, 0x0

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Context;->setGeneratingDebug(Z)V

    .line 744
    const/4 v6, 0x1

    :try_start_0
    invoke-virtual {p0, p2, v0, v5, v4}, Lorg/mozilla/javascript/Context;->compileString(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Script;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/Callable;

    .line 745
    .local v4, "script":Lorg/mozilla/javascript/Callable;
    invoke-static {p1}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->access$1600(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    invoke-static {p1}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->access$1700(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v4, p0, v5, v7, v8}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 746
    .local v5, "result":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v7, :cond_0

    .line 747
    nop

    .local v0, "resultString":Ljava/lang/String;
    goto :goto_0

    .line 749
    .end local v0    # "resultString":Ljava/lang/String;
    :cond_0
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .restart local v0    # "resultString":Ljava/lang/String;
    goto :goto_0

    .line 754
    .end local v0    # "resultString":Ljava/lang/String;
    .end local v4    # "script":Lorg/mozilla/javascript/Callable;
    .end local v5    # "result":Ljava/lang/Object;
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 751
    :catch_0
    move-exception v0

    .line 752
    .local v0, "exc":Ljava/lang/Exception;
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v4

    .line 754
    .local v0, "resultString":Ljava/lang/String;
    :goto_0
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Context;->setGeneratingDebug(Z)V

    .line 755
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Context;->setOptimizationLevel(I)V

    .line 756
    invoke-virtual {p0, v1, v2}, Lorg/mozilla/javascript/Context;->setDebugger(Lorg/mozilla/javascript/debug/Debugger;Ljava/lang/Object;)V

    .line 757
    nop

    .line 758
    if-nez v0, :cond_1

    .line 759
    const-string v0, "null"

    .line 761
    :cond_1
    return-object v0

    .line 754
    .end local v0    # "resultString":Ljava/lang/String;
    :goto_1
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Context;->setGeneratingDebug(Z)V

    .line 755
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Context;->setOptimizationLevel(I)V

    .line 756
    invoke-virtual {p0, v1, v2}, Lorg/mozilla/javascript/Context;->setDebugger(Lorg/mozilla/javascript/debug/Debugger;Ljava/lang/Object;)V

    .line 757
    throw v0
.end method

.method private functionSource(Lorg/mozilla/javascript/debug/DebuggableScript;)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    .locals 1
    .param p1, "fnOrScript"    # Lorg/mozilla/javascript/debug/DebuggableScript;

    .line 314
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionToSource:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;

    return-object v0
.end method

.method private static getAllFunctions(Lorg/mozilla/javascript/debug/DebuggableScript;)[Lorg/mozilla/javascript/debug/DebuggableScript;
    .locals 2
    .param p0, "function"    # Lorg/mozilla/javascript/debug/DebuggableScript;

    .line 390
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    .line 391
    .local v0, "functions":Lorg/mozilla/javascript/ObjArray;
    invoke-static {p0, v0}, Lorg/mozilla/javascript/tools/debugger/Dim;->collectFunctions_r(Lorg/mozilla/javascript/debug/DebuggableScript;Lorg/mozilla/javascript/ObjArray;)V

    .line 392
    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v1

    new-array v1, v1, [Lorg/mozilla/javascript/debug/DebuggableScript;

    .line 393
    .local v1, "result":[Lorg/mozilla/javascript/debug/DebuggableScript;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ObjArray;->toArray([Ljava/lang/Object;)V

    .line 394
    return-object v1
.end method

.method private getFunctionSource(Lorg/mozilla/javascript/debug/DebuggableScript;)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    .locals 6
    .param p1, "fnOrScript"    # Lorg/mozilla/javascript/debug/DebuggableScript;

    .line 189
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->functionSource(Lorg/mozilla/javascript/debug/DebuggableScript;)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;

    move-result-object v0

    .line 190
    .local v0, "fsource":Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    if-nez v0, :cond_1

    .line 191
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->getNormalizedUrl(Lorg/mozilla/javascript/debug/DebuggableScript;)Ljava/lang/String;

    move-result-object v1

    .line 192
    .local v1, "url":Ljava/lang/String;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/tools/debugger/Dim;->sourceInfo(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    move-result-object v2

    .line 193
    .local v2, "si":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    if-nez v2, :cond_1

    .line 194
    invoke-interface {p1}, Lorg/mozilla/javascript/debug/DebuggableScript;->isGeneratedScript()Z

    move-result v3

    if-nez v3, :cond_1

    .line 196
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/tools/debugger/Dim;->loadSource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 197
    .local v3, "source":Ljava/lang/String;
    if-eqz v3, :cond_1

    .line 198
    move-object v4, p1

    .line 200
    .local v4, "top":Lorg/mozilla/javascript/debug/DebuggableScript;
    :goto_0
    invoke-interface {v4}, Lorg/mozilla/javascript/debug/DebuggableScript;->getParent()Lorg/mozilla/javascript/debug/DebuggableScript;

    move-result-object v5

    .line 201
    .local v5, "parent":Lorg/mozilla/javascript/debug/DebuggableScript;
    if-nez v5, :cond_0

    .line 202
    nop

    .line 206
    .end local v5    # "parent":Lorg/mozilla/javascript/debug/DebuggableScript;
    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/tools/debugger/Dim;->registerTopScript(Lorg/mozilla/javascript/debug/DebuggableScript;Ljava/lang/String;)V

    .line 207
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->functionSource(Lorg/mozilla/javascript/debug/DebuggableScript;)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;

    move-result-object v0

    goto :goto_1

    .line 204
    .restart local v5    # "parent":Lorg/mozilla/javascript/debug/DebuggableScript;
    :cond_0
    move-object v4, v5

    .line 205
    .end local v5    # "parent":Lorg/mozilla/javascript/debug/DebuggableScript;
    goto :goto_0

    .line 212
    .end local v1    # "url":Ljava/lang/String;
    .end local v2    # "si":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    .end local v3    # "source":Ljava/lang/String;
    .end local v4    # "top":Lorg/mozilla/javascript/debug/DebuggableScript;
    :cond_1
    :goto_1
    return-object v0
.end method

.method private getNormalizedUrl(Lorg/mozilla/javascript/debug/DebuggableScript;)Ljava/lang/String;
    .locals 11
    .param p1, "fnOrScript"    # Lorg/mozilla/javascript/debug/DebuggableScript;

    .line 336
    invoke-interface {p1}, Lorg/mozilla/javascript/debug/DebuggableScript;->getSourceName()Ljava/lang/String;

    move-result-object v0

    .line 337
    .local v0, "url":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 338
    const-string v0, "<stdin>"

    goto :goto_4

    .line 344
    :cond_0
    const/16 v1, 0x23

    .line 345
    .local v1, "evalSeparator":C
    const/4 v2, 0x0

    .line 346
    .local v2, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    .line 347
    .local v3, "urlLength":I
    const/4 v4, 0x0

    .line 349
    .local v4, "cursor":I
    :goto_0
    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 350
    .local v5, "searchStart":I
    if-gez v5, :cond_1

    .line 351
    goto :goto_3

    .line 353
    :cond_1
    const/4 v6, 0x0

    .line 354
    .local v6, "replace":Ljava/lang/String;
    add-int/lit8 v7, v5, 0x1

    .line 355
    .local v7, "i":I
    :goto_1
    if-eq v7, v3, :cond_3

    .line 356
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 357
    .local v8, "c":I
    const/16 v9, 0x30

    if-gt v9, v8, :cond_3

    const/16 v9, 0x39

    if-le v8, v9, :cond_2

    .line 358
    goto :goto_2

    .line 360
    :cond_2
    nop

    .end local v8    # "c":I
    add-int/lit8 v7, v7, 0x1

    .line 361
    goto :goto_1

    .line 362
    :cond_3
    :goto_2
    add-int/lit8 v8, v5, 0x1

    const/4 v9, 0x0

    if-eq v7, v8, :cond_4

    .line 364
    const-string v8, "(eval)"

    const/4 v10, 0x6

    invoke-virtual {v8, v9, v0, v7, v10}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 365
    add-int/lit8 v4, v7, 0x6

    .line 366
    const-string v6, "(eval)"

    .line 369
    :cond_4
    if-nez v6, :cond_7

    .line 370
    nop

    .line 378
    .end local v5    # "searchStart":I
    .end local v6    # "replace":Ljava/lang/String;
    .end local v7    # "i":I
    :goto_3
    if-eqz v2, :cond_6

    .line 379
    if-eq v4, v3, :cond_5

    .line 380
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 385
    .end local v1    # "evalSeparator":C
    .end local v2    # "sb":Ljava/lang/StringBuilder;
    .end local v3    # "urlLength":I
    .end local v4    # "cursor":I
    :cond_6
    :goto_4
    return-object v0

    .line 372
    .restart local v1    # "evalSeparator":C
    .restart local v2    # "sb":Ljava/lang/StringBuilder;
    .restart local v3    # "urlLength":I
    .restart local v4    # "cursor":I
    .restart local v5    # "searchStart":I
    .restart local v6    # "replace":Ljava/lang/String;
    .restart local v7    # "i":I
    :cond_7
    if-nez v2, :cond_8

    .line 373
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object v2, v8

    .line 374
    invoke-virtual {v0, v9, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    :cond_8
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    .end local v5    # "searchStart":I
    .end local v6    # "replace":Ljava/lang/String;
    .end local v7    # "i":I
    goto :goto_0
.end method

.method private getObjectIdsImpl(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "object"    # Ljava/lang/Object;

    .line 564
    instance-of v0, p2, Lorg/mozilla/javascript/Scriptable;

    if-eqz v0, :cond_6

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne p2, v0, :cond_0

    goto :goto_1

    .line 569
    :cond_0
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    .line 570
    .local v0, "scriptable":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/debug/DebuggableObject;

    if-eqz v1, :cond_1

    .line 571
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/debug/DebuggableObject;

    invoke-interface {v1}, Lorg/mozilla/javascript/debug/DebuggableObject;->getAllIds()[Ljava/lang/Object;

    move-result-object v1

    .local v1, "ids":[Ljava/lang/Object;
    goto :goto_0

    .line 573
    .end local v1    # "ids":[Ljava/lang/Object;
    :cond_1
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v1

    .line 576
    .restart local v1    # "ids":[Ljava/lang/Object;
    :goto_0
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 577
    .local v2, "proto":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 578
    .local v3, "parent":Lorg/mozilla/javascript/Scriptable;
    const/4 v4, 0x0

    .line 579
    .local v4, "extra":I
    if-eqz v2, :cond_2

    .line 580
    add-int/lit8 v4, v4, 0x1

    .line 582
    :cond_2
    if-eqz v3, :cond_3

    .line 583
    add-int/lit8 v4, v4, 0x1

    .line 585
    :cond_3
    if-eqz v4, :cond_5

    .line 586
    array-length v5, v1

    add-int/2addr v5, v4

    new-array v5, v5, [Ljava/lang/Object;

    .line 587
    .local v5, "tmp":[Ljava/lang/Object;
    const/4 v6, 0x0

    array-length v7, v1

    invoke-static {v1, v6, v5, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 588
    move-object v1, v5

    .line 589
    const/4 v4, 0x0

    .line 590
    if-eqz v2, :cond_4

    .line 591
    add-int/lit8 v6, v4, 0x1

    .end local v4    # "extra":I
    .local v6, "extra":I
    const-string v7, "__proto__"

    aput-object v7, v1, v4

    move v4, v6

    .line 593
    .end local v6    # "extra":I
    .restart local v4    # "extra":I
    :cond_4
    if-eqz v3, :cond_5

    .line 594
    add-int/lit8 v6, v4, 0x1

    .end local v4    # "extra":I
    .restart local v6    # "extra":I
    const-string v7, "__parent__"

    aput-object v7, v1, v4

    move v4, v6

    .line 598
    .end local v5    # "tmp":[Ljava/lang/Object;
    .end local v6    # "extra":I
    .restart local v4    # "extra":I
    :cond_5
    return-object v1

    .line 565
    .end local v0    # "scriptable":Lorg/mozilla/javascript/Scriptable;
    .end local v1    # "ids":[Ljava/lang/Object;
    .end local v2    # "proto":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "parent":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "extra":I
    :cond_6
    :goto_1
    sget-object v0, Lorg/mozilla/javascript/Context;->emptyArgs:[Ljava/lang/Object;

    return-object v0
.end method

.method private getObjectPropertyImpl(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "object"    # Ljava/lang/Object;
    .param p3, "id"    # Ljava/lang/Object;

    .line 536
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    .line 538
    .local v0, "scriptable":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, p3, Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 539
    move-object v1, p3

    check-cast v1, Ljava/lang/String;

    .line 540
    .local v1, "name":Ljava/lang/String;
    const-string v2, "this"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 541
    move-object v2, v0

    .local v2, "result":Ljava/lang/Object;
    goto :goto_0

    .line 542
    .end local v2    # "result":Ljava/lang/Object;
    :cond_0
    const-string v2, "__proto__"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 543
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .restart local v2    # "result":Ljava/lang/Object;
    goto :goto_0

    .line 544
    .end local v2    # "result":Ljava/lang/Object;
    :cond_1
    const-string v2, "__parent__"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 545
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .restart local v2    # "result":Ljava/lang/Object;
    goto :goto_0

    .line 547
    .end local v2    # "result":Ljava/lang/Object;
    :cond_2
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 548
    .restart local v2    # "result":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-ne v2, v3, :cond_3

    .line 549
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 552
    .end local v1    # "name":Ljava/lang/String;
    :cond_3
    :goto_0
    goto :goto_1

    .line 553
    .end local v2    # "result":Ljava/lang/Object;
    :cond_4
    move-object v1, p3

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 554
    .local v1, "index":I
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v2

    .line 555
    .restart local v2    # "result":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-ne v2, v3, :cond_5

    .line 556
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 559
    .end local v1    # "index":I
    :cond_5
    :goto_1
    return-object v2
.end method

.method private handleBreakpointHit(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Lorg/mozilla/javascript/Context;)V
    .locals 1
    .param p1, "frame"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;

    .line 414
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakFlag:Z

    .line 415
    const/4 v0, 0x0

    invoke-direct {p0, p2, p1, v0}, Lorg/mozilla/javascript/tools/debugger/Dim;->interrupted(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/Throwable;)V

    .line 416
    return-void
.end method

.method private handleExceptionThrown(Lorg/mozilla/javascript/Context;Ljava/lang/Throwable;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;)V
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "ex"    # Ljava/lang/Throwable;
    .param p3, "frame"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    .line 420
    iget-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakOnExceptions:Z

    if-eqz v0, :cond_0

    .line 421
    invoke-virtual {p3}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->contextData()Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    move-result-object v0

    .line 422
    .local v0, "cd":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$300(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;)Ljava/lang/Throwable;

    move-result-object v1

    if-eq v1, p2, :cond_0

    .line 423
    invoke-direct {p0, p1, p3, p2}, Lorg/mozilla/javascript/tools/debugger/Dim;->interrupted(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/Throwable;)V

    .line 424
    invoke-static {v0, p2}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$302(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 427
    .end local v0    # "cd":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    :cond_0
    return-void
.end method

.method private interrupted(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/Throwable;)V
    .locals 16
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "frame"    # Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .param p3, "scriptException"    # Ljava/lang/Throwable;

    .line 603
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;->contextData()Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    move-result-object v3

    .line 604
    .local v3, "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->callback:Lorg/mozilla/javascript/tools/debugger/GuiCallback;

    invoke-interface {v0}, Lorg/mozilla/javascript/tools/debugger/GuiCallback;->isGuiEventThread()Z

    move-result v4

    .line 605
    .local v4, "eventThreadFlag":Z
    invoke-static {v3, v4}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$402(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;Z)Z

    .line 607
    const/4 v5, 0x0

    .line 610
    .local v5, "recursiveEventThreadCall":Z
    iget-object v6, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->eventThreadMonitor:Ljava/lang/Object;

    monitor-enter v6

    .line 611
    if-eqz v4, :cond_0

    .line 612
    :try_start_0
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->interruptedContextData:Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    if-eqz v0, :cond_1

    .line 613
    const/4 v5, 0x1

    .line 614
    monitor-exit v6

    move v7, v5

    goto :goto_1

    .line 617
    :cond_0
    :goto_0
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->interruptedContextData:Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    if-eqz v0, :cond_1

    .line 619
    :try_start_1
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->eventThreadMonitor:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    .line 622
    goto :goto_0

    .line 620
    :catch_0
    move-exception v0

    .line 621
    .local v0, "exc":Ljava/lang/InterruptedException;
    :try_start_2
    monitor-exit v6

    return-void

    .line 625
    .end local v0    # "exc":Ljava/lang/InterruptedException;
    :cond_1
    iput-object v3, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->interruptedContextData:Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    .line 626
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    move v7, v5

    .line 628
    .end local v5    # "recursiveEventThreadCall":Z
    .local v7, "recursiveEventThreadCall":Z
    :goto_1
    if-eqz v7, :cond_2

    .line 643
    return-void

    .line 646
    :cond_2
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->interruptedContextData:Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    if-nez v0, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 650
    :cond_3
    const/4 v5, 0x0

    :try_start_3
    invoke-virtual {v3}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->frameCount()I

    move-result v0

    move v6, v0

    .line 651
    .local v6, "frameCount":I
    add-int/lit8 v0, v6, -0x1

    iput v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->frameIndex:I

    .line 653
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    .line 655
    .local v8, "threadTitle":Ljava/lang/String;
    if-nez p3, :cond_4

    .line 656
    const/4 v0, 0x0

    move-object v9, v0

    .local v0, "alertMessage":Ljava/lang/String;
    goto :goto_2

    .line 658
    .end local v0    # "alertMessage":Ljava/lang/String;
    :cond_4
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 661
    .local v9, "alertMessage":Ljava/lang/String;
    :goto_2
    const/4 v10, -0x1

    .line 662
    .local v10, "returnValue":I
    const/4 v11, -0x1

    const/4 v12, 0x1

    if-nez v4, :cond_8

    .line 663
    iget-object v13, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    monitor-enter v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    .line 664
    :try_start_4
    iget-boolean v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->insideInterruptLoop:Z

    if-eqz v0, :cond_5

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 665
    :cond_5
    iput-boolean v12, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->insideInterruptLoop:Z

    .line 666
    iput-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalRequest:Ljava/lang/String;

    .line 667
    iput v11, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I

    .line 668
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->callback:Lorg/mozilla/javascript/tools/debugger/GuiCallback;

    invoke-interface {v0, v2, v8, v9}, Lorg/mozilla/javascript/tools/debugger/GuiCallback;->enterInterrupt(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 672
    :goto_3
    const/4 v14, 0x0

    :try_start_5
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 676
    nop

    .line 677
    :try_start_6
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalRequest:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 678
    iput-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalResult:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 680
    :try_start_7
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalFrame:Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    iget-object v15, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalRequest:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move-object/from16 v12, p1

    :try_start_8
    invoke-static {v12, v0, v15}, Lorg/mozilla/javascript/tools/debugger/Dim;->do_eval(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalResult:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 682
    :try_start_9
    iput-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalRequest:Ljava/lang/String;

    .line 683
    iput-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalFrame:Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    .line 684
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 685
    nop

    .line 686
    const/4 v12, 0x1

    goto :goto_3

    .line 682
    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object/from16 v12, p1

    :goto_4
    iput-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalRequest:Ljava/lang/String;

    .line 683
    iput-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->evalFrame:Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    .line 684
    iget-object v11, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    invoke-virtual {v11}, Ljava/lang/Object;->notify()V

    .line 685
    nop

    .end local v3    # "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    .end local v4    # "eventThreadFlag":Z
    .end local v6    # "frameCount":I
    .end local v7    # "recursiveEventThreadCall":Z
    .end local v8    # "threadTitle":Ljava/lang/String;
    .end local v9    # "alertMessage":Ljava/lang/String;
    .end local v10    # "returnValue":I
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .end local p3    # "scriptException":Ljava/lang/Throwable;
    throw v0

    .line 688
    .restart local v3    # "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    .restart local v4    # "eventThreadFlag":Z
    .restart local v6    # "frameCount":I
    .restart local v7    # "recursiveEventThreadCall":Z
    .restart local v8    # "threadTitle":Ljava/lang/String;
    .restart local v9    # "alertMessage":Ljava/lang/String;
    .restart local v10    # "returnValue":I
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .restart local p3    # "scriptException":Ljava/lang/Throwable;
    :cond_6
    move-object/from16 v12, p1

    iget v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I

    if-eq v0, v11, :cond_7

    .line 689
    iget v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I

    .line 690
    .end local v10    # "returnValue":I
    .local v0, "returnValue":I
    move v10, v0

    goto :goto_5

    .line 688
    .end local v0    # "returnValue":I
    .restart local v10    # "returnValue":I
    :cond_7
    const/4 v12, 0x1

    goto :goto_3

    .line 694
    :catchall_2
    move-exception v0

    move-object/from16 v12, p1

    goto :goto_6

    .line 673
    :catch_1
    move-exception v0

    move-object/from16 v12, p1

    .line 674
    .local v0, "exc":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Thread;->interrupt()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 675
    nop

    .line 694
    .end local v0    # "exc":Ljava/lang/InterruptedException;
    :goto_5
    :try_start_a
    iput-boolean v14, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->insideInterruptLoop:Z

    .line 695
    nop

    .line 696
    monitor-exit v13

    goto :goto_a

    .line 694
    :catchall_3
    move-exception v0

    :goto_6
    iput-boolean v14, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->insideInterruptLoop:Z

    .line 695
    nop

    .end local v3    # "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    .end local v4    # "eventThreadFlag":Z
    .end local v6    # "frameCount":I
    .end local v7    # "recursiveEventThreadCall":Z
    .end local v8    # "threadTitle":Ljava/lang/String;
    .end local v9    # "alertMessage":Ljava/lang/String;
    .end local v10    # "returnValue":I
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .end local p3    # "scriptException":Ljava/lang/Throwable;
    throw v0

    .line 696
    .restart local v3    # "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    .restart local v4    # "eventThreadFlag":Z
    .restart local v6    # "frameCount":I
    .restart local v7    # "recursiveEventThreadCall":Z
    .restart local v8    # "threadTitle":Ljava/lang/String;
    .restart local v9    # "alertMessage":Ljava/lang/String;
    .restart local v10    # "returnValue":I
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .restart local p3    # "scriptException":Ljava/lang/Throwable;
    :catchall_4
    move-exception v0

    move-object/from16 v12, p1

    :goto_7
    monitor-exit v13
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .end local v3    # "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    .end local v4    # "eventThreadFlag":Z
    .end local v7    # "recursiveEventThreadCall":Z
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .end local p3    # "scriptException":Ljava/lang/Throwable;
    :try_start_b
    throw v0

    .restart local v3    # "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    .restart local v4    # "eventThreadFlag":Z
    .restart local v7    # "recursiveEventThreadCall":Z
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    .restart local p3    # "scriptException":Ljava/lang/Throwable;
    :catchall_5
    move-exception v0

    goto :goto_7

    .line 698
    :cond_8
    move-object/from16 v12, p1

    iput v11, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I

    .line 699
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->callback:Lorg/mozilla/javascript/tools/debugger/GuiCallback;

    invoke-interface {v0, v2, v8, v9}, Lorg/mozilla/javascript/tools/debugger/GuiCallback;->enterInterrupt(Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/String;Ljava/lang/String;)V

    .line 700
    :goto_8
    iget v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    if-ne v0, v11, :cond_9

    .line 702
    :try_start_c
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->callback:Lorg/mozilla/javascript/tools/debugger/GuiCallback;

    invoke-interface {v0}, Lorg/mozilla/javascript/tools/debugger/GuiCallback;->dispatchNextGuiEvent()V
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    goto :goto_9

    .line 703
    :catch_2
    move-exception v0

    .line 704
    :goto_9
    goto :goto_8

    .line 706
    :cond_9
    :try_start_d
    iget v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I

    move v10, v0

    .line 708
    :goto_a
    packed-switch v10, :pswitch_data_0

    goto :goto_b

    .line 718
    :pswitch_0
    invoke-virtual {v3}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->frameCount()I

    move-result v0

    const/4 v11, 0x1

    if-le v0, v11, :cond_a

    .line 719
    invoke-static {v3, v11}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$1402(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;Z)Z

    .line 720
    invoke-virtual {v3}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->frameCount()I

    move-result v0

    sub-int/2addr v0, v11

    invoke-static {v3, v0}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$1502(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;I)I

    goto :goto_b

    .line 714
    :pswitch_1
    const/4 v13, 0x1

    invoke-static {v3, v13}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$1402(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;Z)Z

    .line 715
    invoke-static {v3, v11}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$1502(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;I)I

    .line 716
    goto :goto_b

    .line 710
    :pswitch_2
    const/4 v11, 0x1

    invoke-static {v3, v11}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$1402(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;Z)Z

    .line 711
    invoke-virtual {v3}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->frameCount()I

    move-result v0

    invoke-static {v3, v0}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$1502(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;I)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 712
    nop

    .line 726
    .end local v6    # "frameCount":I
    .end local v8    # "threadTitle":Ljava/lang/String;
    .end local v9    # "alertMessage":Ljava/lang/String;
    .end local v10    # "returnValue":I
    :cond_a
    :goto_b
    iget-object v6, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->eventThreadMonitor:Ljava/lang/Object;

    monitor-enter v6

    .line 727
    :try_start_e
    iput-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->interruptedContextData:Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    .line 728
    iget-object v0, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->eventThreadMonitor:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 729
    monitor-exit v6

    .line 730
    nop

    .line 731
    return-void

    .line 729
    :catchall_6
    move-exception v0

    monitor-exit v6
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    throw v0

    .line 726
    :catchall_7
    move-exception v0

    goto :goto_c

    :catchall_8
    move-exception v0

    move-object/from16 v12, p1

    :goto_c
    iget-object v8, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->eventThreadMonitor:Ljava/lang/Object;

    monitor-enter v8

    .line 727
    :try_start_f
    iput-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->interruptedContextData:Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    .line 728
    iget-object v5, v1, Lorg/mozilla/javascript/tools/debugger/Dim;->eventThreadMonitor:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/lang/Object;->notifyAll()V

    .line 729
    monitor-exit v8
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    .line 730
    throw v0

    .line 729
    :catchall_9
    move-exception v0

    :try_start_10
    monitor-exit v8
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    throw v0

    .line 626
    .end local v7    # "recursiveEventThreadCall":Z
    .restart local v5    # "recursiveEventThreadCall":Z
    :catchall_a
    move-exception v0

    move-object/from16 v12, p1

    :goto_d
    :try_start_11
    monitor-exit v6
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    throw v0

    :catchall_b
    move-exception v0

    goto :goto_d

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private loadSource(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "sourceUrl"    # Ljava/lang/String;

    .line 217
    const/4 v0, 0x0

    .line 218
    .local v0, "source":Ljava/lang/String;
    const/16 v1, 0x23

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 219
    .local v1, "hash":I
    if-ltz v1, :cond_0

    .line 220
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 226
    :cond_0
    const/16 v2, 0x3a

    :try_start_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    if-gez v2, :cond_5

    .line 229
    :try_start_1
    const-string v2, "~/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 230
    const-string v2, "user.home"

    invoke-static {v2}, Lorg/mozilla/javascript/SecurityUtilities;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 231
    .local v2, "home":Ljava/lang/String;
    if-eqz v2, :cond_1

    .line 232
    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 233
    .local v3, "pathFromHome":Ljava/lang/String;
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 234
    .local v4, "f":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 235
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 236
    .local v5, "is":Ljava/io/InputStream;
    goto/16 :goto_2

    .line 240
    .end local v2    # "home":Ljava/lang/String;
    .end local v3    # "pathFromHome":Ljava/lang/String;
    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "is":Ljava/io/InputStream;
    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 241
    .local v2, "f":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 242
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v5, v3

    .line 243
    .restart local v5    # "is":Ljava/io/InputStream;
    goto :goto_2

    .line 246
    .end local v2    # "f":Ljava/io/File;
    .end local v5    # "is":Ljava/io/InputStream;
    :cond_2
    goto :goto_0

    .line 245
    :catch_0
    move-exception v2

    .line 248
    :goto_0
    :try_start_2
    const-string v2, "//"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 249
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object p1, v2

    goto :goto_1

    .line 250
    :cond_3
    const-string v2, "/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 251
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http://127.0.0.1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object p1, v2

    goto :goto_1

    .line 253
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http://"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object p1, v2

    .line 257
    :cond_5
    :goto_1
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    move-object v5, v2

    .line 261
    .restart local v5    # "is":Ljava/io/InputStream;
    :goto_2
    :try_start_3
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {v2}, Lorg/mozilla/javascript/Kit;->readReader(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v0, v2

    .line 263
    :try_start_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 264
    nop

    .line 267
    .end local v5    # "is":Ljava/io/InputStream;
    goto :goto_3

    .line 263
    .restart local v5    # "is":Ljava/io/InputStream;
    :catchall_0
    move-exception v2

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 264
    nop

    .end local v0    # "source":Ljava/lang/String;
    .end local v1    # "hash":I
    .end local p1    # "sourceUrl":Ljava/lang/String;
    throw v2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 265
    .end local v5    # "is":Ljava/io/InputStream;
    .restart local v0    # "source":Ljava/lang/String;
    .restart local v1    # "hash":I
    .restart local p1    # "sourceUrl":Ljava/lang/String;
    :catch_1
    move-exception v2

    .line 266
    .local v2, "ex":Ljava/io/IOException;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to load source from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 268
    .end local v2    # "ex":Ljava/io/IOException;
    :goto_3
    return-object v0
.end method

.method private registerTopScript(Lorg/mozilla/javascript/debug/DebuggableScript;Ljava/lang/String;)V
    .locals 9
    .param p1, "topScript"    # Lorg/mozilla/javascript/debug/DebuggableScript;
    .param p2, "source"    # Ljava/lang/String;

    .line 273
    invoke-interface {p1}, Lorg/mozilla/javascript/debug/DebuggableScript;->isTopLevel()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 276
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->getNormalizedUrl(Lorg/mozilla/javascript/debug/DebuggableScript;)Ljava/lang/String;

    move-result-object v0

    .line 277
    .local v0, "url":Ljava/lang/String;
    invoke-static {p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->getAllFunctions(Lorg/mozilla/javascript/debug/DebuggableScript;)[Lorg/mozilla/javascript/debug/DebuggableScript;

    move-result-object v1

    .line 278
    .local v1, "functions":[Lorg/mozilla/javascript/debug/DebuggableScript;
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->sourceProvider:Lorg/mozilla/javascript/tools/debugger/SourceProvider;

    if-eqz v2, :cond_0

    .line 279
    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->sourceProvider:Lorg/mozilla/javascript/tools/debugger/SourceProvider;

    invoke-interface {v2, p1}, Lorg/mozilla/javascript/tools/debugger/SourceProvider;->getSource(Lorg/mozilla/javascript/debug/DebuggableScript;)Ljava/lang/String;

    move-result-object v2

    .line 280
    .local v2, "providedSource":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 281
    move-object p2, v2

    goto :goto_0

    .line 285
    .end local v2    # "providedSource":Ljava/lang/String;
    :cond_0
    move-object v2, p2

    .end local p2    # "source":Ljava/lang/String;
    .local v2, "source":Ljava/lang/String;
    :goto_0
    new-instance p2, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    const/4 v3, 0x0

    invoke-direct {p2, v2, v1, v0, v3}, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;-><init>(Ljava/lang/String;[Lorg/mozilla/javascript/debug/DebuggableScript;Ljava/lang/String;Lorg/mozilla/javascript/tools/debugger/Dim$1;)V

    move-object v3, p2

    .line 287
    .local v3, "sourceInfo":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->urlToSourceInfo:Ljava/util/Map;

    monitor-enter v4

    .line 288
    :try_start_0
    iget-object p2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->urlToSourceInfo:Ljava/util/Map;

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    .line 289
    .local p2, "old":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    if-eqz p2, :cond_1

    .line 290
    invoke-static {v3, p2}, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;->access$200(Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;)V

    .line 292
    :cond_1
    iget-object v5, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->urlToSourceInfo:Ljava/util/Map;

    invoke-interface {v5, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    invoke-virtual {v3}, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;->functionSourcesTop()I

    move-result v6

    if-eq v5, v6, :cond_3

    .line 294
    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;->functionSource(I)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;

    move-result-object v6

    .line 295
    .local v6, "fsource":Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    invoke-virtual {v6}, Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;->name()Ljava/lang/String;

    move-result-object v7

    .line 296
    .local v7, "name":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_2

    .line 297
    iget-object v8, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionNames:Ljava/util/Map;

    invoke-interface {v8, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    .end local v6    # "fsource":Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    .end local v7    # "name":Ljava/lang/String;
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 300
    .end local v5    # "i":I
    .end local p2    # "old":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    :cond_3
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 302
    iget-object p2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionToSource:Ljava/util/Map;

    monitor-enter p2

    .line 303
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    :try_start_1
    array-length v5, v1

    if-eq v4, v5, :cond_4

    .line 304
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;->functionSource(I)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;

    move-result-object v5

    .line 305
    .local v5, "fsource":Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    iget-object v6, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionToSource:Ljava/util/Map;

    aget-object v7, v1, v4

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    nop

    .end local v5    # "fsource":Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 307
    .end local v4    # "i":I
    :cond_4
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 309
    iget-object p2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->callback:Lorg/mozilla/javascript/tools/debugger/GuiCallback;

    invoke-interface {p2, v3}, Lorg/mozilla/javascript/tools/debugger/GuiCallback;->updateSourceText(Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;)V

    .line 310
    return-void

    .line 307
    :catchall_0
    move-exception v4

    :try_start_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v4

    .line 300
    :catchall_1
    move-exception p2

    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p2

    .line 274
    .end local v0    # "url":Ljava/lang/String;
    .end local v1    # "functions":[Lorg/mozilla/javascript/debug/DebuggableScript;
    .end local v2    # "source":Ljava/lang/String;
    .end local v3    # "sourceInfo":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    .local p2, "source":Ljava/lang/String;
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method


# virtual methods
.method public attachTo(Lorg/mozilla/javascript/ContextFactory;)V
    .locals 3
    .param p1, "factory"    # Lorg/mozilla/javascript/ContextFactory;

    .line 167
    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/Dim;->detach()V

    .line 168
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->contextFactory:Lorg/mozilla/javascript/ContextFactory;

    .line 169
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;ILorg/mozilla/javascript/tools/debugger/Dim$1;)V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->listener:Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    .line 170
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->listener:Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ContextFactory;->addListener(Lorg/mozilla/javascript/ContextFactory$Listener;)V

    .line 171
    return-void
.end method

.method public clearAllBreakpoints()V
    .locals 2

    .line 407
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->urlToSourceInfo:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    .line 408
    .local v1, "si":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;->removeAllBreakpoints()V

    .line 409
    .end local v1    # "si":Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    goto :goto_0

    .line 410
    :cond_0
    return-void
.end method

.method public compileScript(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;

    .line 487
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;ILorg/mozilla/javascript/tools/debugger/Dim$1;)V

    .line 488
    .local v0, "action":Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;
    invoke-static {v0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$502(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/String;)Ljava/lang/String;

    .line 489
    invoke-static {v0, p2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$602(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/String;)Ljava/lang/String;

    .line 490
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$700(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)V

    .line 491
    return-void
.end method

.method public contextSwitch(I)V
    .locals 0
    .param p1, "frameIndex"    # I

    .line 147
    iput p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->frameIndex:I

    .line 148
    return-void
.end method

.method public currentContextData()Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    .locals 1

    .line 431
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->interruptedContextData:Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    return-object v0
.end method

.method public detach()V
    .locals 2

    .line 175
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->listener:Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->contextFactory:Lorg/mozilla/javascript/ContextFactory;

    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->listener:Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ContextFactory;->removeListener(Lorg/mozilla/javascript/ContextFactory$Listener;)V

    .line 177
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->contextFactory:Lorg/mozilla/javascript/ContextFactory;

    .line 178
    iput-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->listener:Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    .line 180
    :cond_0
    return-void
.end method

.method public dispose()V
    .locals 0

    .line 184
    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/Dim;->detach()V

    .line 185
    return-void
.end method

.method public eval(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "expr"    # Ljava/lang/String;

    .line 452
    const-string v0, "undefined"

    .line 453
    .local v0, "result":Ljava/lang/String;
    if-nez p1, :cond_0

    .line 454
    return-object v0

    .line 456
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/tools/debugger/Dim;->currentContextData()Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;

    move-result-object v1

    .line 457
    .local v1, "contextData":Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;
    if-eqz v1, :cond_5

    iget v2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->frameIndex:I

    invoke-virtual {v1}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->frameCount()I

    move-result v3

    if-lt v2, v3, :cond_1

    goto :goto_2

    .line 460
    :cond_1
    iget v2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->frameIndex:I

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->getFrame(I)Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    move-result-object v2

    .line 461
    .local v2, "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    invoke-static {v1}, Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;->access$400(Lorg/mozilla/javascript/tools/debugger/Dim$ContextData;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 462
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v3

    .line 463
    .local v3, "cx":Lorg/mozilla/javascript/Context;
    invoke-static {v3, v2, p1}, Lorg/mozilla/javascript/tools/debugger/Dim;->do_eval(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 464
    .end local v3    # "cx":Lorg/mozilla/javascript/Context;
    goto :goto_1

    .line 465
    :cond_2
    iget-object v3, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    monitor-enter v3

    .line 466
    :try_start_0
    iget-boolean v4, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->insideInterruptLoop:Z

    if-eqz v4, :cond_4

    .line 467
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->evalRequest:Ljava/lang/String;

    .line 468
    iput-object v2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->evalFrame:Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;

    .line 469
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 472
    :cond_3
    :try_start_1
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 476
    nop

    .line 477
    :try_start_2
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->evalRequest:Ljava/lang/String;

    if-nez v4, :cond_3

    goto :goto_0

    .line 473
    :catch_0
    move-exception v4

    .line 474
    .local v4, "exc":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->interrupt()V

    .line 475
    nop

    .line 478
    .end local v4    # "exc":Ljava/lang/InterruptedException;
    :goto_0
    iget-object v4, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->evalResult:Ljava/lang/String;

    move-object v0, v4

    .line 480
    :cond_4
    monitor-exit v3

    .line 482
    :goto_1
    return-object v0

    .line 480
    :catchall_0
    move-exception v4

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v4

    .line 458
    .end local v2    # "frame":Lorg/mozilla/javascript/tools/debugger/Dim$StackFrame;
    :cond_5
    :goto_2
    return-object v0
.end method

.method public evalScript(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;

    .line 495
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;ILorg/mozilla/javascript/tools/debugger/Dim$1;)V

    .line 496
    .local v0, "action":Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;
    invoke-static {v0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$502(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/String;)Ljava/lang/String;

    .line 497
    invoke-static {v0, p2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$602(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/String;)Ljava/lang/String;

    .line 498
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$700(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)V

    .line 499
    return-void
.end method

.method public functionNames()[Ljava/lang/String;
    .locals 3

    .line 319
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->urlToSourceInfo:Ljava/util/Map;

    monitor-enter v0

    .line 320
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionNames:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionNames:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    monitor-exit v0

    return-object v1

    .line 321
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public functionSourceByName(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;
    .locals 1
    .param p1, "functionName"    # Ljava/lang/String;

    .line 326
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->functionNames:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/Dim$FunctionSource;

    return-object v0
.end method

.method public getObjectIds(Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 3
    .param p1, "object"    # Ljava/lang/Object;

    .line 528
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;ILorg/mozilla/javascript/tools/debugger/Dim$1;)V

    .line 529
    .local v0, "action":Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;
    invoke-static {v0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$802(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/Object;)Ljava/lang/Object;

    .line 530
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$700(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)V

    .line 531
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$1300(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)[Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public getObjectProperty(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "object"    # Ljava/lang/Object;
    .param p2, "id"    # Ljava/lang/Object;

    .line 519
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;ILorg/mozilla/javascript/tools/debugger/Dim$1;)V

    .line 520
    .local v0, "action":Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;
    invoke-static {v0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$802(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/Object;)Ljava/lang/Object;

    .line 521
    invoke-static {v0, p2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$1102(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$700(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)V

    .line 523
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$1200(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public go()V
    .locals 2

    .line 444
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    monitor-enter v0

    .line 445
    const/4 v1, 0x3

    :try_start_0
    iput v1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I

    .line 446
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 447
    monitor-exit v0

    .line 448
    return-void

    .line 447
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public objectToString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3
    .param p1, "object"    # Ljava/lang/Object;

    .line 503
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;ILorg/mozilla/javascript/tools/debugger/Dim$1;)V

    .line 504
    .local v0, "action":Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;
    invoke-static {v0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$802(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/Object;)Ljava/lang/Object;

    .line 505
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$700(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)V

    .line 506
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$900(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public setBreak()V
    .locals 1

    .line 132
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakFlag:Z

    .line 133
    return-void
.end method

.method public setBreakOnEnter(Z)V
    .locals 0
    .param p1, "breakOnEnter"    # Z

    .line 157
    iput-boolean p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakOnEnter:Z

    .line 158
    return-void
.end method

.method public setBreakOnExceptions(Z)V
    .locals 0
    .param p1, "breakOnExceptions"    # Z

    .line 152
    iput-boolean p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakOnExceptions:Z

    .line 153
    return-void
.end method

.method public setBreakOnReturn(Z)V
    .locals 0
    .param p1, "breakOnReturn"    # Z

    .line 162
    iput-boolean p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->breakOnReturn:Z

    .line 163
    return-void
.end method

.method public setGuiCallback(Lorg/mozilla/javascript/tools/debugger/GuiCallback;)V
    .locals 0
    .param p1, "callback"    # Lorg/mozilla/javascript/tools/debugger/GuiCallback;

    .line 127
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->callback:Lorg/mozilla/javascript/tools/debugger/GuiCallback;

    .line 128
    return-void
.end method

.method public setReturnValue(I)V
    .locals 2
    .param p1, "returnValue"    # I

    .line 436
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    monitor-enter v0

    .line 437
    :try_start_0
    iput p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->returnValue:I

    .line 438
    iget-object v1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->monitor:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 439
    monitor-exit v0

    .line 440
    return-void

    .line 439
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setScopeProvider(Lorg/mozilla/javascript/tools/debugger/ScopeProvider;)V
    .locals 0
    .param p1, "scopeProvider"    # Lorg/mozilla/javascript/tools/debugger/ScopeProvider;

    .line 137
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->scopeProvider:Lorg/mozilla/javascript/tools/debugger/ScopeProvider;

    .line 138
    return-void
.end method

.method public setSourceProvider(Lorg/mozilla/javascript/tools/debugger/SourceProvider;)V
    .locals 0
    .param p1, "sourceProvider"    # Lorg/mozilla/javascript/tools/debugger/SourceProvider;

    .line 142
    iput-object p1, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->sourceProvider:Lorg/mozilla/javascript/tools/debugger/SourceProvider;

    .line 143
    return-void
.end method

.method public sourceInfo(Ljava/lang/String;)Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 331
    iget-object v0, p0, Lorg/mozilla/javascript/tools/debugger/Dim;->urlToSourceInfo:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/tools/debugger/Dim$SourceInfo;

    return-object v0
.end method

.method public stringIsCompilableUnit(Ljava/lang/String;)Z
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .line 511
    new-instance v0, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;-><init>(Lorg/mozilla/javascript/tools/debugger/Dim;ILorg/mozilla/javascript/tools/debugger/Dim$1;)V

    .line 512
    .local v0, "action":Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;
    invoke-static {v0, p1}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$602(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;Ljava/lang/String;)Ljava/lang/String;

    .line 513
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$700(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)V

    .line 514
    invoke-static {v0}, Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;->access$1000(Lorg/mozilla/javascript/tools/debugger/Dim$DimIProxy;)Z

    move-result v1

    return v1
.end method
