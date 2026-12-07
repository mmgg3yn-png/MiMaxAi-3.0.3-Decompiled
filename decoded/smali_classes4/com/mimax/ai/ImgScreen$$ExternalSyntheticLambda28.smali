.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$PJob;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lcom/mimax/ai/engine/Io$Cancel;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Ljava/util/Map;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$3:Lcom/mimax/ai/engine/Io$Cancel;

    iput-boolean p5, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$1:Ljava/util/Map;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$3:Lcom/mimax/ai/engine/Io$Cancel;

    iget-boolean v4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda28;->f$4:Z

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/mimax/ai/ImgScreen;->lambda$repack$25$com-mimax-ai-ImgScreen(Ljava/util/Map;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;ZLcom/mimax/ai/engine/Io$Progress;)V

    return-void
.end method
