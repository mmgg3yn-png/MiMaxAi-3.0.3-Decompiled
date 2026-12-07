.class public final synthetic Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ZipScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Archives$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/ZipScreen;

    iput-object p2, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda4;->f$1:Lcom/mimax/ai/engine/Archives$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/ZipScreen;

    iget-object v1, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda4;->f$1:Lcom/mimax/ai/engine/Archives$Item;

    invoke-virtual {v0, v1, p1}, Lcom/mimax/ai/ZipScreen;->lambda$render$6$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;Landroid/view/View;)V

    return-void
.end method
