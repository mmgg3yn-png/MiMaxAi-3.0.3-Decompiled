.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$PJob;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Io$Cancel;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda9;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda9;->f$1:Lcom/mimax/ai/engine/Io$Cancel;

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda9;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda9;->f$1:Lcom/mimax/ai/engine/Io$Cancel;

    invoke-virtual {v0, v1, p1}, Lcom/mimax/ai/ImgScreen;->lambda$ensureEdited$59$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V

    return-void
.end method
