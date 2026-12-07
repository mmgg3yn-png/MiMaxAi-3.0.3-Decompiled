.class final Lorg/mozilla/javascript/NativeConsole$1;
.super Ljava/lang/Object;
.source "NativeConsole.java"

# interfaces
.implements Lorg/mozilla/javascript/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/javascript/NativeConsole;->formatObj(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$arg:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 342
    iput-object p1, p0, Lorg/mozilla/javascript/NativeConsole$1;->val$arg:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "callCx"    # Lorg/mozilla/javascript/Context;
    .param p2, "callScope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "callThisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "callArgs"    # [Ljava/lang/Object;

    .line 349
    const/4 v0, 0x1

    aget-object v0, p4, v0

    .line 350
    .local v0, "value":Ljava/lang/Object;
    :goto_0
    instance-of v1, v0, Lorg/mozilla/javascript/Delegator;

    if-eqz v1, :cond_0

    .line 351
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Delegator;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Delegator;->getDelegee()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    goto :goto_0

    .line 353
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/BaseFunction;

    if-eqz v1, :cond_1

    .line 354
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 355
    .local v1, "sb":Ljava/lang/StringBuilder;
    const-string v2, "function "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Lorg/mozilla/javascript/BaseFunction;

    .line 356
    invoke-virtual {v3}, Lorg/mozilla/javascript/BaseFunction;->getFunctionName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 357
    const-string v3, "() {...}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 360
    .end local v1    # "sb":Ljava/lang/StringBuilder;
    :cond_1
    instance-of v1, v0, Lorg/mozilla/javascript/Callable;

    if-eqz v1, :cond_2

    .line 361
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 363
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/NativeConsole$1;->val$arg:Ljava/lang/Object;

    instance-of v1, v1, Lorg/mozilla/javascript/NativeError;

    if-eqz v1, :cond_3

    .line 364
    iget-object v1, p0, Lorg/mozilla/javascript/NativeConsole$1;->val$arg:Ljava/lang/Object;

    check-cast v1, Lorg/mozilla/javascript/NativeError;

    invoke-virtual {v1}, Lorg/mozilla/javascript/NativeError;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 366
    :cond_3
    return-object v0
.end method
