.class public final synthetic Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/javascript/ContextAction;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;->f$0:Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run(Lorg/mozilla/javascript/Context;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;->f$0:Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/mimax/ai/ExtensionScriptRuntime;->lambda$execute$0(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
