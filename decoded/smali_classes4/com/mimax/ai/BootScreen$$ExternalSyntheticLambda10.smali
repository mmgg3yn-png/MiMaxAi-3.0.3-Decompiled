.class public final synthetic Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BootScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/BootImg$Comp;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BootScreen;Lcom/mimax/ai/engine/BootImg$Comp;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda10;->f$0:Lcom/mimax/ai/BootScreen;

    iput-object p2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda10;->f$1:Lcom/mimax/ai/engine/BootImg$Comp;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda10;->f$0:Lcom/mimax/ai/BootScreen;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda10;->f$1:Lcom/mimax/ai/engine/BootImg$Comp;

    invoke-virtual {v0, v1, p1}, Lcom/mimax/ai/BootScreen;->lambda$render$1$com-mimax-ai-BootScreen(Lcom/mimax/ai/engine/BootImg$Comp;Landroid/view/View;)V

    return-void
.end method
