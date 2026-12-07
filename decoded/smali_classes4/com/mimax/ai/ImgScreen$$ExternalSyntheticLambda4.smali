.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/ImgScreen$SrcJob;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/mimax/ai/engine/Io$Progress;

.field public final synthetic f$3:J

.field public final synthetic f$4:Lcom/mimax/ai/engine/Io$Cancel;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;JLcom/mimax/ai/engine/Io$Cancel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$2:Lcom/mimax/ai/engine/Io$Progress;

    iput-wide p4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$3:J

    iput-object p6, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$4:Lcom/mimax/ai/engine/Io$Cancel;

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Vsrc;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$0:Ljava/util/List;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$2:Lcom/mimax/ai/engine/Io$Progress;

    iget-wide v3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$3:J

    iget-object v5, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda4;->f$4:Lcom/mimax/ai/engine/Io$Cancel;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lcom/mimax/ai/ImgScreen;->lambda$extractSelected$20(Ljava/util/List;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;JLcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Vsrc;)V

    return-void
.end method
