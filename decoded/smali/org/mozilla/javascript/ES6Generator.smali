.class public final Lorg/mozilla/javascript/ES6Generator;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "ES6Generator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/ES6Generator$YieldStarResult;,
        Lorg/mozilla/javascript/ES6Generator$State;
    }
.end annotation


# static fields
.field private static final GENERATOR_TAG:Ljava/lang/Object;

.field private static final Id_next:I = 0x1

.field private static final Id_return:I = 0x2

.field private static final Id_throw:I = 0x3

.field private static final MAX_PROTOTYPE_ID:I = 0x4

.field private static final SymbolId_iterator:I = 0x4

.field private static final serialVersionUID:J = 0x16d762746ec522c9L


# instance fields
.field private delegee:Ljava/lang/Object;

.field private function:Lorg/mozilla/javascript/NativeFunction;

.field private lineNumber:I

.field private lineSource:Ljava/lang/String;

.field private savedState:Ljava/lang/Object;

.field private state:Lorg/mozilla/javascript/ES6Generator$State;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-string v0, "Generator"

    sput-object v0, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 439
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 38
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeFunction;Ljava/lang/Object;)V
    .locals 2
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "function"    # Lorg/mozilla/javascript/NativeFunction;
    .param p3, "savedState"    # Ljava/lang/Object;

    .line 40
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 439
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 41
    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->function:Lorg/mozilla/javascript/NativeFunction;

    .line 42
    iput-object p3, p0, Lorg/mozilla/javascript/ES6Generator;->savedState:Ljava/lang/Object;

    .line 46
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 47
    .local v0, "top":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ES6Generator;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 48
    sget-object v1, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    .line 49
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getTopScopeValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ES6Generator;

    .line 50
    .local v1, "prototype":Lorg/mozilla/javascript/ES6Generator;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/ES6Generator;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 51
    return-void
.end method

.method private callReturnOptionally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 380
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 381
    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    .line 383
    .local v0, "retArgs":[Ljava/lang/Object;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 384
    const-string v2, "return"

    invoke-static {v1, v2, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectPropNoWarn(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 385
    .local v1, "retFnObj":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 386
    instance-of v3, v1, Lorg/mozilla/javascript/Callable;

    if-eqz v3, :cond_1

    .line 392
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Callable;

    iget-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    invoke-static {v3}, Lorg/mozilla/javascript/ES6Generator;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    invoke-interface {v2, p1, p2, v3, v0}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 387
    :cond_1
    nop

    .line 390
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 387
    const-string v3, "msg.isnt.function"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 394
    :cond_2
    const/4 v2, 0x0

    return-object v2
.end method

.method static init(Lorg/mozilla/javascript/ScriptableObject;Z)Lorg/mozilla/javascript/ES6Generator;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p1, "sealed"    # Z

    .line 16
    new-instance v0, Lorg/mozilla/javascript/ES6Generator;

    invoke-direct {v0}, Lorg/mozilla/javascript/ES6Generator;-><init>()V

    .line 17
    .local v0, "prototype":Lorg/mozilla/javascript/ES6Generator;
    if-eqz p0, :cond_0

    .line 18
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/ES6Generator;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 19
    invoke-static {p0}, Lorg/mozilla/javascript/ES6Generator;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ES6Generator;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 21
    :cond_0
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ES6Generator;->activatePrototypeMap(I)V

    .line 22
    if-eqz p1, :cond_1

    .line 23
    invoke-virtual {v0}, Lorg/mozilla/javascript/ES6Generator;->sealObject()V

    .line 30
    :cond_1
    if-eqz p0, :cond_2

    .line 31
    sget-object v1, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/javascript/ScriptableObject;->associateValue(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    :cond_2
    return-object v0
.end method

.method private resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 11
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "op"    # I
    .param p4, "value"    # Ljava/lang/Object;

    .line 308
    const-string v0, "value"

    iget-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v2, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    if-eq v1, v2, :cond_a

    .line 311
    iget-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v2, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v1, v2, :cond_0

    .line 313
    sget-object v1, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 316
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, p2, v1}, Lorg/mozilla/javascript/ES6Iterator;->makeIteratorResult(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Boolean;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 317
    .local v1, "result":Lorg/mozilla/javascript/Scriptable;
    iget-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    const-string v4, "done"

    if-ne v2, v3, :cond_2

    .line 318
    const/4 v0, 0x1

    if-eq p3, v0, :cond_1

    .line 321
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 322
    return-object v1

    .line 319
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    iget v3, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    invoke-direct {v0, p4, v2, v3}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    throw v0

    .line 325
    :cond_2
    sget-object v2, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 327
    move-object v2, p4

    .line 328
    .local v2, "throwValue":Ljava/lang/Object;
    const/4 v3, 0x2

    if-ne p3, v3, :cond_3

    .line 329
    instance-of v3, p4, Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;

    if-nez v3, :cond_5

    .line 330
    new-instance v3, Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;

    invoke-direct {v3}, Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;-><init>()V

    move-object v2, v3

    goto :goto_0

    .line 333
    :cond_3
    instance-of v3, p4, Lorg/mozilla/javascript/JavaScriptException;

    if-eqz v3, :cond_4

    .line 334
    move-object v3, p4

    check-cast v3, Lorg/mozilla/javascript/JavaScriptException;

    invoke-virtual {v3}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    .line 335
    :cond_4
    instance-of v3, p4, Lorg/mozilla/javascript/RhinoException;

    if-eqz v3, :cond_5

    .line 336
    move-object v3, p4

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v3, p2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapException(Ljava/lang/Throwable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 341
    :cond_5
    :goto_0
    const/4 v3, 0x0

    :try_start_0
    iget-object v5, p0, Lorg/mozilla/javascript/ES6Generator;->function:Lorg/mozilla/javascript/NativeFunction;

    iget-object v9, p0, Lorg/mozilla/javascript/ES6Generator;->savedState:Ljava/lang/Object;

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-object v10, v2

    invoke-virtual/range {v5 .. v10}, Lorg/mozilla/javascript/NativeFunction;->resumeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 342
    .local v5, "r":Ljava/lang/Object;
    invoke-static {v1, v0, v5}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 344
    sget-object v6, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v6, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;
    :try_end_0
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 371
    .end local v5    # "r":Ljava/lang/Object;
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v5, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v5, :cond_8

    .line 372
    goto :goto_1

    .line 371
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 363
    :catch_0
    move-exception v0

    .line 364
    .local v0, "re":Lorg/mozilla/javascript/RhinoException;
    :try_start_1
    sget-object v5, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v5, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 365
    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result v5

    iput v5, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    .line 366
    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->lineSource()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    .line 367
    nop

    .end local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "throwValue":Ljava/lang/Object;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "op":I
    .end local p4    # "value":Ljava/lang/Object;
    throw v0

    .line 348
    .end local v0    # "re":Lorg/mozilla/javascript/RhinoException;
    .restart local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v2    # "throwValue":Ljava/lang/Object;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "op":I
    .restart local p4    # "value":Ljava/lang/Object;
    :catch_1
    move-exception v5

    .line 349
    .local v5, "jse":Lorg/mozilla/javascript/JavaScriptException;
    sget-object v6, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v6, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 350
    invoke-virtual {v5}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    if-eqz v6, :cond_6

    .line 351
    nop

    .line 354
    invoke-virtual {v5}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    invoke-virtual {v6}, Lorg/mozilla/javascript/NativeIterator$StopIteration;->getValue()Ljava/lang/Object;

    move-result-object v6

    .line 351
    invoke-static {v1, v0, v6}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 371
    .end local v5    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v5, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v5, :cond_8

    .line 372
    goto :goto_1

    .line 356
    .restart local v5    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    :cond_6
    :try_start_2
    invoke-virtual {v5}, Lorg/mozilla/javascript/JavaScriptException;->lineNumber()I

    move-result v0

    iput v0, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    .line 357
    invoke-virtual {v5}, Lorg/mozilla/javascript/JavaScriptException;->lineSource()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    .line 358
    invoke-virtual {v5}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lorg/mozilla/javascript/RhinoException;

    if-eqz v0, :cond_7

    .line 359
    invoke-virtual {v5}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/RhinoException;

    .end local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "throwValue":Ljava/lang/Object;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "op":I
    .end local p4    # "value":Ljava/lang/Object;
    throw v0

    .line 361
    .restart local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v2    # "throwValue":Ljava/lang/Object;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "op":I
    .restart local p4    # "value":Ljava/lang/Object;
    :cond_7
    nop

    .end local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "throwValue":Ljava/lang/Object;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "op":I
    .end local p4    # "value":Ljava/lang/Object;
    throw v5

    .line 346
    .end local v5    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    .restart local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v2    # "throwValue":Ljava/lang/Object;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "op":I
    .restart local p4    # "value":Ljava/lang/Object;
    :catch_2
    move-exception v0

    .line 347
    .local v0, "gce":Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;
    sget-object v5, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v5, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 371
    .end local v0    # "gce":Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v5, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v5, :cond_8

    .line 372
    :goto_1
    iput-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 373
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 376
    :cond_8
    return-object v1

    .line 371
    :goto_2
    iget-object v5, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v6, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v5, v6, :cond_9

    .line 372
    iput-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 373
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 375
    :cond_9
    throw v0

    .line 309
    .end local v1    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "throwValue":Ljava/lang/Object;
    :cond_a
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "msg.generator.executing"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private resumeDelegee(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 7
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 125
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 126
    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_0

    :cond_0
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object v1

    .line 130
    .local v1, "nextArgs":[Ljava/lang/Object;
    :goto_0
    iget-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    const-string v3, "next"

    .line 131
    invoke-static {v2, v3, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    .line 133
    .local v2, "nextFn":Lorg/mozilla/javascript/Callable;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 134
    .local v3, "nextThis":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v2, p1, p2, v3, v1}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 136
    .local v4, "nr":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 137
    .local v5, "nextResult":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p1, v5}, Lorg/mozilla/javascript/ScriptRuntime;->isIteratorDone(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 139
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 141
    const-string v6, "value"

    .line 144
    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 141
    invoke-direct {p0, p1, p2, v6}, Lorg/mozilla/javascript/ES6Generator;->resumeLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 147
    :cond_1
    return-object v5

    .line 149
    .end local v1    # "nextArgs":[Ljava/lang/Object;
    .end local v2    # "nextFn":Lorg/mozilla/javascript/Callable;
    .end local v3    # "nextThis":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "nr":Ljava/lang/Object;
    .end local v5    # "nextResult":Lorg/mozilla/javascript/Scriptable;
    :catch_0
    move-exception v1

    .line 152
    .local v1, "re":Lorg/mozilla/javascript/RhinoException;
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 153
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method private resumeDelegeeReturn(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 203
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/ES6Generator;->callReturnOptionally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 204
    .local v1, "retResult":Ljava/lang/Object;
    const/4 v2, 0x2

    if-eqz v1, :cond_1

    .line 205
    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptRuntime;->isIteratorDone(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 207
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 209
    const-string v3, "value"

    .line 213
    invoke-static {v1, v3, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectPropNoWarn(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v3

    .line 209
    invoke-direct {p0, p1, p2, v2, v3}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 217
    :cond_0
    invoke-static {v1}, Lorg/mozilla/javascript/ES6Generator;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 222
    :cond_1
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 223
    invoke-direct {p0, p1, p2, v2, p3}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 225
    .end local v1    # "retResult":Ljava/lang/Object;
    :catch_0
    move-exception v1

    .line 228
    .local v1, "re":Lorg/mozilla/javascript/RhinoException;
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 229
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method private resumeDelegeeThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 158
    const/4 v0, 0x0

    .line 161
    .local v0, "returnCalled":Z
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    const-string v3, "throw"

    invoke-static {v2, v3, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    .line 162
    .local v2, "throwFn":Lorg/mozilla/javascript/Callable;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 163
    .local v3, "nextThis":Lorg/mozilla/javascript/Scriptable;
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, p1, p2, v3, v4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 165
    .local v4, "throwResult":Ljava/lang/Object;
    invoke-static {p1, v4}, Lorg/mozilla/javascript/ScriptRuntime;->isIteratorDone(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v5, :cond_0

    .line 169
    const/4 v0, 0x1

    .line 170
    :try_start_1
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-direct {p0, p1, p2, v5}, Lorg/mozilla/javascript/ES6Generator;->callReturnOptionally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 172
    :try_start_2
    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 173
    nop

    .line 174
    const-string v5, "value"

    .line 177
    invoke-static {v4, v5, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    .line 174
    invoke-direct {p0, p1, p2, v5}, Lorg/mozilla/javascript/ES6Generator;->resumeLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    .line 172
    :catchall_0
    move-exception v5

    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 173
    nop

    .end local v0    # "returnCalled":Z
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    throw v5

    .line 181
    .restart local v0    # "returnCalled":Z
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_0
    invoke-static {v4}, Lorg/mozilla/javascript/ES6Generator;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v1

    .line 183
    .end local v2    # "throwFn":Lorg/mozilla/javascript/Callable;
    .end local v3    # "nextThis":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "throwResult":Ljava/lang/Object;
    :catch_0
    move-exception v2

    .line 186
    .local v2, "re":Lorg/mozilla/javascript/RhinoException;
    const/4 v3, 0x1

    if-nez v0, :cond_1

    .line 188
    :try_start_3
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-direct {p0, p1, p2, v4}, Lorg/mozilla/javascript/ES6Generator;->callReturnOptionally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 191
    goto :goto_1

    .line 194
    :catchall_1
    move-exception v3

    goto :goto_0

    .line 189
    :catch_1
    move-exception v4

    .line 190
    .local v4, "re2":Lorg/mozilla/javascript/RhinoException;
    :try_start_4
    invoke-direct {p0, p1, p2, v3, v4}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 194
    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 190
    return-object v3

    .line 194
    .end local v4    # "re2":Lorg/mozilla/javascript/RhinoException;
    :goto_0
    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 195
    throw v3

    .line 194
    :cond_1
    :goto_1
    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 195
    nop

    .line 196
    invoke-direct {p0, p1, p2, v3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1
.end method

.method private resumeLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 10
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 234
    const-string v0, "value"

    const-string v1, "done"

    iget-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v2, v3, :cond_0

    .line 235
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, p2, v0}, Lorg/mozilla/javascript/ES6Iterator;->makeIteratorResult(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Boolean;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 237
    :cond_0
    iget-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    if-eq v2, v3, :cond_9

    .line 241
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, p2, v2}, Lorg/mozilla/javascript/ES6Iterator;->makeIteratorResult(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Boolean;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 242
    .local v2, "result":Lorg/mozilla/javascript/Scriptable;
    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 245
    :try_start_0
    iget-object v4, p0, Lorg/mozilla/javascript/ES6Generator;->function:Lorg/mozilla/javascript/NativeFunction;

    iget-object v8, p0, Lorg/mozilla/javascript/ES6Generator;->savedState:Ljava/lang/Object;

    .line 246
    const/4 v7, 0x0

    move-object v5, p1

    move-object v6, p2

    move-object v9, p3

    invoke-virtual/range {v4 .. v9}, Lorg/mozilla/javascript/NativeFunction;->resumeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 249
    .local v3, "r":Ljava/lang/Object;
    instance-of v4, v3, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;

    if-eqz v4, :cond_4

    .line 251
    sget-object v4, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v4, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 252
    move-object v4, v3

    check-cast v4, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;
    :try_end_0
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 254
    .local v4, "ysResult":Lorg/mozilla/javascript/ES6Generator$YieldStarResult;
    :try_start_1
    invoke-virtual {v4}, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;->getResult()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->callIterator(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;
    :try_end_1
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 258
    nop

    .line 264
    :try_start_2
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-direct {p0, p1, p2, v5}, Lorg/mozilla/javascript/ES6Generator;->resumeDelegee(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 266
    .local v5, "delResult":Lorg/mozilla/javascript/Scriptable;
    :try_start_3
    sget-object v6, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v6, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 267
    nop

    .line 268
    invoke-static {p1, v5}, Lorg/mozilla/javascript/ScriptRuntime;->isIteratorDone(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 269
    sget-object v6, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v6, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;
    :try_end_3
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 271
    :cond_1
    nop

    .line 298
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v6, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v6, :cond_2

    .line 299
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v1, v0}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 301
    :cond_2
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 271
    :goto_0
    return-object v5

    .line 266
    .end local v5    # "delResult":Lorg/mozilla/javascript/Scriptable;
    :catchall_0
    move-exception v5

    :try_start_4
    sget-object v6, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v6, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 267
    nop

    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    throw v5

    .line 255
    .restart local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :catch_0
    move-exception v5

    .line 257
    .local v5, "re":Lorg/mozilla/javascript/RhinoException;
    const/4 v6, 0x1

    invoke-direct {p0, p1, p2, v6, v5}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0
    :try_end_4
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 298
    iget-object v6, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v7, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v6, v7, :cond_3

    .line 299
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v1, v6}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 301
    :cond_3
    sget-object v1, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 257
    :goto_1
    return-object v0

    .line 274
    .end local v4    # "ysResult":Lorg/mozilla/javascript/ES6Generator$YieldStarResult;
    .end local v5    # "re":Lorg/mozilla/javascript/RhinoException;
    :cond_4
    :try_start_5
    invoke-static {v2, v0, v3}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_5
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 298
    .end local v3    # "r":Ljava/lang/Object;
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v3, :cond_7

    .line 299
    goto :goto_2

    .line 298
    :catchall_1
    move-exception v0

    goto :goto_4

    .line 293
    :catch_1
    move-exception v0

    .line 294
    .local v0, "re":Lorg/mozilla/javascript/RhinoException;
    :try_start_6
    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result v3

    iput v3, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    .line 295
    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->lineSource()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    .line 296
    nop

    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    throw v0

    .line 278
    .end local v0    # "re":Lorg/mozilla/javascript/RhinoException;
    .restart local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :catch_2
    move-exception v3

    .line 279
    .local v3, "jse":Lorg/mozilla/javascript/JavaScriptException;
    sget-object v4, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v4, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 280
    invoke-virtual {v3}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    if-eqz v4, :cond_5

    .line 281
    nop

    .line 284
    invoke-virtual {v3}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    invoke-virtual {v4}, Lorg/mozilla/javascript/NativeIterator$StopIteration;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 281
    invoke-static {v2, v0, v4}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 298
    .end local v3    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v3, :cond_7

    .line 299
    goto :goto_2

    .line 286
    .restart local v3    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    :cond_5
    :try_start_7
    invoke-virtual {v3}, Lorg/mozilla/javascript/JavaScriptException;->lineNumber()I

    move-result v0

    iput v0, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    .line 287
    invoke-virtual {v3}, Lorg/mozilla/javascript/JavaScriptException;->lineSource()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    .line 288
    invoke-virtual {v3}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lorg/mozilla/javascript/RhinoException;

    if-eqz v0, :cond_6

    .line 289
    invoke-virtual {v3}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/RhinoException;

    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    throw v0

    .line 291
    .restart local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_6
    nop

    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    throw v3

    .line 276
    .end local v3    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    .restart local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :catch_3
    move-exception v0

    .line 277
    .local v0, "gce":Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;
    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 298
    .end local v0    # "gce":Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v3, :cond_7

    .line 299
    :goto_2
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v1, v0}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_3

    .line 301
    :cond_7
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 303
    nop

    .line 304
    :goto_3
    return-object v2

    .line 298
    :goto_4
    iget-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v4, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v3, v4, :cond_8

    .line 299
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v1, v3}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5

    .line 301
    :cond_8
    sget-object v1, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 303
    :goto_5
    throw v0

    .line 238
    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    :cond_9
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "msg.generator.executing"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 89
    sget-object v0, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 90
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 92
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 94
    .local v0, "id":I
    const-class v1, Lorg/mozilla/javascript/ES6Generator;

    invoke-static {p4, v1, p1}, Lorg/mozilla/javascript/ES6Generator;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ES6Generator;

    .line 95
    .local v1, "generator":Lorg/mozilla/javascript/ES6Generator;
    array-length v2, p5

    const/4 v3, 0x1

    if-lt v2, v3, :cond_1

    const/4 v2, 0x0

    aget-object v2, p5, v2

    goto :goto_0

    :cond_1
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 97
    .local v2, "value":Ljava/lang/Object;
    :goto_0
    packed-switch v0, :pswitch_data_0

    .line 118
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 116
    :pswitch_0
    return-object p4

    .line 110
    :pswitch_1
    iget-object v4, v1, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    if-nez v4, :cond_2

    .line 111
    invoke-direct {v1, p2, p3, v3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 114
    :cond_2
    invoke-direct {v1, p2, p3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeDelegeeThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 99
    :pswitch_2
    iget-object v3, v1, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    if-nez v3, :cond_3

    .line 100
    const/4 v3, 0x2

    invoke-direct {v1, p2, p3, v3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 103
    :cond_3
    invoke-direct {v1, p2, p3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeDelegeeReturn(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 105
    :pswitch_3
    iget-object v3, v1, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    if-nez v3, :cond_4

    .line 106
    invoke-direct {v1, p2, p3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 108
    :cond_4
    invoke-direct {v1, p2, p3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeDelegee(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    .line 410
    const/4 v0, 0x0

    .line 411
    .local v0, "id":I
    const/4 v1, 0x0

    .line 412
    .local v1, "X":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 413
    .local v2, "s_length":I
    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    .line 414
    const-string v1, "next"

    .line 415
    const/4 v0, 0x1

    goto :goto_0

    .line 416
    :cond_0
    const/4 v3, 0x5

    if-ne v2, v3, :cond_1

    .line 417
    const-string v1, "throw"

    .line 418
    const/4 v0, 0x3

    goto :goto_0

    .line 419
    :cond_1
    const/4 v3, 0x6

    if-ne v2, v3, :cond_2

    .line 420
    const-string v1, "return"

    .line 421
    const/4 v0, 0x2

    .line 423
    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    if-eq v1, p1, :cond_3

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const/4 v0, 0x0

    .line 426
    .end local v1    # "X":Ljava/lang/String;
    .end local v2    # "s_length":I
    :cond_3
    return v0
.end method

.method protected findPrototypeId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "k"    # Lorg/mozilla/javascript/Symbol;

    .line 399
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 400
    const/4 v0, 0x4

    return v0

    .line 402
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 55
    const-string v0, "Generator"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 7
    .param p1, "id"    # I

    .line 60
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 61
    sget-object v2, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    const-string v5, "[Symbol.iterator]"

    const/4 v6, 0x0

    move-object v1, p0

    move v3, p1

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/ES6Generator;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 62
    return-void

    .line 67
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 81
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :pswitch_0
    const/4 v0, 0x1

    .line 78
    .local v0, "arity":I
    const-string v1, "throw"

    .line 79
    .local v1, "s":Ljava/lang/String;
    goto :goto_0

    .line 73
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x1

    .line 74
    .restart local v0    # "arity":I
    const-string v1, "return"

    .line 75
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 69
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x1

    .line 70
    .restart local v0    # "arity":I
    const-string v1, "next"

    .line 71
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 83
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/ES6Generator;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 84
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
