.class public final synthetic Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ExtensionActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ExtensionActivity;Ljava/io/File;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;->f$0:Lcom/mimax/ai/ExtensionActivity;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;->f$0:Lcom/mimax/ai/ExtensionActivity;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda19;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/ExtensionActivity;->lambda$createUiWithAi$13$com-mimax-ai-ExtensionActivity(Ljava/io/File;Lorg/json/JSONObject;)V

    return-void
.end method
