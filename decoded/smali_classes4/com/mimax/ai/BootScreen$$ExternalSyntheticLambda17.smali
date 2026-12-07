.class public final synthetic Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BootScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Cpio$Entry;

.field public final synthetic f$2:[[B


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BootScreen;Lcom/mimax/ai/engine/Cpio$Entry;[[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;->f$0:Lcom/mimax/ai/BootScreen;

    iput-object p2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;->f$1:Lcom/mimax/ai/engine/Cpio$Entry;

    iput-object p3, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;->f$2:[[B

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;->f$0:Lcom/mimax/ai/BootScreen;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;->f$1:Lcom/mimax/ai/engine/Cpio$Entry;

    iget-object v2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda17;->f$2:[[B

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/BootScreen;->lambda$openEntry$12$com-mimax-ai-BootScreen(Lcom/mimax/ai/engine/Cpio$Entry;[[B)V

    return-void
.end method
