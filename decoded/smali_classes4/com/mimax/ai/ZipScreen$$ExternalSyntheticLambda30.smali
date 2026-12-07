.class public final synthetic Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ZipScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Archives$Item;

.field public final synthetic f$2:[[B


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;[[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;->f$0:Lcom/mimax/ai/ZipScreen;

    iput-object p2, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;->f$1:Lcom/mimax/ai/engine/Archives$Item;

    iput-object p3, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;->f$2:[[B

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;->f$0:Lcom/mimax/ai/ZipScreen;

    iget-object v1, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;->f$1:Lcom/mimax/ai/engine/Archives$Item;

    iget-object v2, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda30;->f$2:[[B

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/ZipScreen;->lambda$preview$19$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;[[B)V

    return-void
.end method
