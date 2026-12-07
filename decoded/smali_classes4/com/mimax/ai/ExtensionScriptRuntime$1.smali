.class Lcom/mimax/ai/ExtensionScriptRuntime$1;
.super Lorg/mozilla/javascript/ContextFactory;
.source "ExtensionScriptRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/ExtensionScriptRuntime;->execute(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private observedInstructions:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Lorg/mozilla/javascript/ContextFactory;-><init>()V

    return-void
.end method


# virtual methods
.method protected makeContext()Lorg/mozilla/javascript/Context;
    .locals 2

    .line 42
    invoke-super {p0}, Lorg/mozilla/javascript/ContextFactory;->makeContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 43
    .local v0, "context":Lorg/mozilla/javascript/Context;
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Context;->setOptimizationLevel(I)V

    .line 44
    const/16 v1, 0xc8

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Context;->setLanguageVersion(I)V

    .line 45
    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Context;->setInstructionObserverThreshold(I)V

    .line 46
    new-instance v1, Lcom/mimax/ai/ExtensionScriptRuntime$1$1;

    invoke-direct {v1, p0}, Lcom/mimax/ai/ExtensionScriptRuntime$1$1;-><init>(Lcom/mimax/ai/ExtensionScriptRuntime$1;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Context;->setClassShutter(Lorg/mozilla/javascript/ClassShutter;)V

    .line 52
    return-object v0
.end method

.method protected observeInstructionCount(Lorg/mozilla/javascript/Context;I)V
    .locals 2
    .param p1, "context"    # Lorg/mozilla/javascript/Context;
    .param p2, "instructionCount"    # I

    .line 56
    iget v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$1;->observedInstructions:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$1;->observedInstructions:I

    .line 57
    iget v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$1;->observedInstructions:I

    const v1, 0xf4240

    if-gt v0, v1, :cond_0

    .line 60
    return-void

    .line 58
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/EvaluatorException;

    const-string v1, "Extension instruction limit exceeded"

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/EvaluatorException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
