.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/view/View;

.field public final synthetic f$5:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$3:I

    iput-object p5, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$4:Landroid/view/View;

    iput-object p6, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$5:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$3:I

    iget-object v4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$4:Landroid/view/View;

    iget-object v5, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;->f$5:Landroid/widget/TextView;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lcom/mimax/ai/MainActivity;->lambda$colorRow$95$com-mimax-ai-MainActivity(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
