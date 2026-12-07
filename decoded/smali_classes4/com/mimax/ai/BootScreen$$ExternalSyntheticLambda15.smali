.class public final synthetic Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BootScreen;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BootScreen;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda15;->f$0:Lcom/mimax/ai/BootScreen;

    iput-object p2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda15;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda15;->f$0:Lcom/mimax/ai/BootScreen;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda15;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/mimax/ai/BootScreen;->lambda$applyPending$15$com-mimax-ai-BootScreen(Ljava/io/File;)V

    return-void
.end method
