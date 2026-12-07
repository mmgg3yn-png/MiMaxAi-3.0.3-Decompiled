.class public final synthetic Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ZipScreen;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/mimax/ai/engine/Archives$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ZipScreen;Ljava/io/File;Lcom/mimax/ai/engine/Archives$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;->f$0:Lcom/mimax/ai/ZipScreen;

    iput-object p2, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;->f$2:Lcom/mimax/ai/engine/Archives$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;->f$0:Lcom/mimax/ai/ZipScreen;

    iget-object v1, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/ZipScreen$$ExternalSyntheticLambda12;->f$2:Lcom/mimax/ai/engine/Archives$Item;

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/ZipScreen;->lambda$extractOne$25$com-mimax-ai-ZipScreen(Ljava/io/File;Lcom/mimax/ai/engine/Archives$Item;)V

    return-void
.end method
