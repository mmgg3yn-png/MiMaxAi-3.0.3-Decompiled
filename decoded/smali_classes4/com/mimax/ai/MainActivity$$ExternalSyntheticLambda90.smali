.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda90;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/Api$Delta;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Lcom/mimax/ai/Store$Msg;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Msg;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda90;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda90;->f$1:Lcom/mimax/ai/Store$Msg;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda90;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final on(Ljava/lang/String;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda90;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda90;->f$1:Lcom/mimax/ai/Store$Msg;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda90;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, p1}, Lcom/mimax/ai/MainActivity;->lambda$send$30$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Msg;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
