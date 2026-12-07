.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$PJob;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Lp$Part;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;->f$1:Lcom/mimax/ai/engine/Lp$Part;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;->f$1:Lcom/mimax/ai/engine/Lp$Part;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda53;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2, p1}, Lcom/mimax/ai/ImgScreen;->lambda$partMenu$16$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;)V

    return-void
.end method
