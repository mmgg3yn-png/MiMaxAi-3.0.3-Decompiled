.class public final synthetic Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ExtensionScreenActivity;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ExtensionScreenActivity;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda1;->f$0:Lcom/mimax/ai/ExtensionScreenActivity;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda1;->f$0:Lcom/mimax/ai/ExtensionScreenActivity;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionScreenActivity$$ExternalSyntheticLambda1;->f$1:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, p1}, Lcom/mimax/ai/ExtensionScreenActivity;->lambda$addComponent$1$com-mimax-ai-ExtensionScreenActivity(Lorg/json/JSONObject;Landroid/view/View;)V

    return-void
.end method
