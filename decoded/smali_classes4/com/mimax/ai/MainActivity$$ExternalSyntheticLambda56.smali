.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Lcom/mimax/ai/Store$Msg;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Msg;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;->f$1:Lcom/mimax/ai/Store$Msg;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;->f$1:Lcom/mimax/ai/Store$Msg;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->lambda$send$29$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Msg;Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method
