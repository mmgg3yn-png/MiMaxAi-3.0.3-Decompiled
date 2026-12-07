.class public final synthetic Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/AgentActivity;

.field public final synthetic f$1:Lorg/json/JSONArray;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/AgentActivity;Lorg/json/JSONArray;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;->f$0:Lcom/mimax/ai/AgentActivity;

    iput-object p2, p0, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;->f$1:Lorg/json/JSONArray;

    iput-object p3, p0, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;->f$0:Lcom/mimax/ai/AgentActivity;

    iget-object v1, p0, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;->f$1:Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/mimax/ai/AgentActivity$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/AgentActivity;->lambda$runAgent$13$com-mimax-ai-AgentActivity(Lorg/json/JSONArray;Ljava/lang/String;)V

    return-void
.end method
