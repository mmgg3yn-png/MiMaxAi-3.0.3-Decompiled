.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Lcom/mimax/ai/Api$Video;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;Lcom/mimax/ai/Api$Video;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;->f$2:Lcom/mimax/ai/Api$Video;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;->f$2:Lcom/mimax/ai/Api$Video;

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->lambda$showDl$41$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;Lcom/mimax/ai/Api$Video;)V

    return-void
.end method
