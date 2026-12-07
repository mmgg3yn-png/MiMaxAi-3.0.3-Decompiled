.class Lorg/mozilla/javascript/tools/shell/Main$IProxy;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Lorg/mozilla/javascript/ContextAction;
.implements Lorg/mozilla/javascript/tools/shell/QuitAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/tools/shell/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IProxy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/javascript/ContextAction<",
        "Ljava/lang/Object;",
        ">;",
        "Lorg/mozilla/javascript/tools/shell/QuitAction;"
    }
.end annotation


# static fields
.field private static final EVAL_INLINE_SCRIPT:I = 0x2

.field private static final PROCESS_FILES:I = 0x1

.field private static final SYSTEM_EXIT:I = 0x3


# instance fields
.field args:[Ljava/lang/String;

.field scriptText:Ljava/lang/String;

.field private final timers:Lorg/mozilla/javascript/tools/shell/Timers;

.field private type:I


# direct methods
.method constructor <init>(I)V
    .locals 1
    .param p1, "type"    # I

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Lorg/mozilla/javascript/tools/shell/Timers;

    invoke-direct {v0}, Lorg/mozilla/javascript/tools/shell/Timers;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->timers:Lorg/mozilla/javascript/tools/shell/Timers;

    .line 87
    iput p1, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->type:I

    .line 88
    return-void
.end method


# virtual methods
.method public quit(Lorg/mozilla/javascript/Context;I)V
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "exitCode"    # I

    .line 118
    iget v0, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 119
    invoke-static {p2}, Ljava/lang/System;->exit(I)V

    .line 120
    return-void

    .line 122
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public run(Lorg/mozilla/javascript/Context;)Ljava/lang/Object;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 92
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Context;->setTrackUnhandledPromiseRejections(Z)V

    .line 93
    iget-object v1, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->timers:Lorg/mozilla/javascript/tools/shell/Timers;

    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/tools/shell/Timers;->install(Lorg/mozilla/javascript/Scriptable;)V

    .line 94
    sget-boolean v1, Lorg/mozilla/javascript/tools/shell/Main;->useRequire:Z

    if-eqz v1, :cond_0

    .line 95
    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    sget-object v2, Lorg/mozilla/javascript/tools/shell/Main;->modulePath:Ljava/util/List;

    sget-boolean v3, Lorg/mozilla/javascript/tools/shell/Main;->sandboxed:Z

    invoke-virtual {v1, p1, v2, v3}, Lorg/mozilla/javascript/tools/shell/Global;->installRequire(Lorg/mozilla/javascript/Context;Ljava/util/List;Z)Lorg/mozilla/javascript/commonjs/module/Require;

    move-result-object v1

    sput-object v1, Lorg/mozilla/javascript/tools/shell/Main;->require:Lorg/mozilla/javascript/commonjs/module/Require;

    .line 97
    :cond_0
    iget v1, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->type:I

    if-ne v1, v0, :cond_1

    .line 98
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->args:[Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/mozilla/javascript/tools/shell/Main;->processFiles(Lorg/mozilla/javascript/Context;[Ljava/lang/String;)V

    .line 99
    invoke-static {p1}, Lorg/mozilla/javascript/tools/shell/Main;->access$000(Lorg/mozilla/javascript/Context;)V

    goto :goto_0

    .line 100
    :cond_1
    iget v0, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 101
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->scriptText:Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/mozilla/javascript/tools/shell/Main;->evalInlineScript(Lorg/mozilla/javascript/Context;Ljava/lang/String;)V

    .line 106
    :goto_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/tools/shell/Main$IProxy;->timers:Lorg/mozilla/javascript/tools/shell/Timers;

    sget-object v1, Lorg/mozilla/javascript/tools/shell/Main;->global:Lorg/mozilla/javascript/tools/shell/Global;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/tools/shell/Timers;->runAllTimers(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V
    :try_end_0
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 110
    :catch_0
    move-exception v0

    goto :goto_2

    .line 107
    :catch_1
    move-exception v0

    .line 108
    .local v0, "e":Lorg/mozilla/javascript/JavaScriptException;
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/mozilla/javascript/tools/ToolErrorReporter;->reportException(Lorg/mozilla/javascript/ErrorReporter;Lorg/mozilla/javascript/RhinoException;)V

    .line 109
    const/4 v1, 0x3

    sput v1, Lorg/mozilla/javascript/tools/shell/Main;->exitCode:I

    .line 112
    .end local v0    # "e":Lorg/mozilla/javascript/JavaScriptException;
    :goto_1
    nop

    .line 113
    :goto_2
    const/4 v0, 0x0

    return-object v0

    .line 103
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method
