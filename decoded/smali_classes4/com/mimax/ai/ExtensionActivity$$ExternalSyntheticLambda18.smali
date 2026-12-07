.class public final synthetic Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ExtensionActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ExtensionActivity;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda18;->f$0:Lcom/mimax/ai/ExtensionActivity;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda18;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda18;->f$0:Lcom/mimax/ai/ExtensionActivity;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda18;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimax/ai/ExtensionActivity;->lambda$createUiWithAi$15$com-mimax-ai-ExtensionActivity(Ljava/lang/String;)V

    return-void
.end method
