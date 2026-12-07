.class public final synthetic Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;

.field public final synthetic f$1:Lorg/json/JSONArray;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;Lorg/json/JSONArray;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;->f$0:Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;->f$1:Lorg/json/JSONArray;

    iput-object p3, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;->f$0:Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;->f$1:Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/ExtensionScriptRuntime$PluginApi;->lambda$showUi$3$com-mimax-ai-ExtensionScriptRuntime$PluginApi(Lorg/json/JSONArray;Lorg/json/JSONObject;)V

    return-void
.end method
