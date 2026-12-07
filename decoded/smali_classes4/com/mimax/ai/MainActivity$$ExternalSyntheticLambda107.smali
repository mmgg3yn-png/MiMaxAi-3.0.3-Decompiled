.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/mimax/ai/MainActivity;->lambda$colorRow$96$com-mimax-ai-MainActivity(Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
