.class public final synthetic Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BootScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Cpio$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BootScreen;Lcom/mimax/ai/engine/Cpio$Entry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda2;->f$0:Lcom/mimax/ai/BootScreen;

    iput-object p2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda2;->f$1:Lcom/mimax/ai/engine/Cpio$Entry;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda2;->f$0:Lcom/mimax/ai/BootScreen;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda2;->f$1:Lcom/mimax/ai/engine/Cpio$Entry;

    invoke-virtual {v0, v1, p1}, Lcom/mimax/ai/BootScreen;->lambda$renderRamdisk$11$com-mimax-ai-BootScreen(Lcom/mimax/ai/engine/Cpio$Entry;Landroid/view/View;)V

    return-void
.end method
