.class public final synthetic Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/ZipScreen$Act;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ZipScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Archives$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ZipScreen;Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda23;->f$0:Lcom/mimax/ai/ZipScreen;

    iput-object p2, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda23;->f$1:Lcom/mimax/ai/engine/Archives$Item;

    return-void
.end method


# virtual methods
.method public final go()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda23;->f$0:Lcom/mimax/ai/ZipScreen;

    iget-object v1, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda23;->f$1:Lcom/mimax/ai/engine/Archives$Item;

    invoke-virtual {v0, v1}, Lcom/mimax/ai/ZipScreen;->lambda$entryMenu$11$com-mimax-ai-ZipScreen(Lcom/mimax/ai/engine/Archives$Item;)V

    return-void
.end method
