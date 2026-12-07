.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$PJob;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:J

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Lcom/mimax/ai/engine/Io$Cancel;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Ljava/io/File;JLjava/util/List;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$1:Ljava/io/File;

    iput-wide p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$2:J

    iput-object p5, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$3:Ljava/util/List;

    iput-object p6, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$4:Lcom/mimax/ai/engine/Io$Cancel;

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$1:Ljava/io/File;

    iget-wide v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$2:J

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$3:Ljava/util/List;

    iget-object v5, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda47;->f$4:Lcom/mimax/ai/engine/Io$Cancel;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lcom/mimax/ai/ImgScreen;->lambda$extractSelected$21$com-mimax-ai-ImgScreen(Ljava/io/File;JLjava/util/List;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V

    return-void
.end method
