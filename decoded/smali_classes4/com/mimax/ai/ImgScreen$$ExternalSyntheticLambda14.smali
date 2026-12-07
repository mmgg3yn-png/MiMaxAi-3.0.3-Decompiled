.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/ImgScreen$SrcJob;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/engine/Lp$Part;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/mimax/ai/engine/Io$Progress;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;->f$0:Lcom/mimax/ai/engine/Lp$Part;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;->f$2:Lcom/mimax/ai/engine/Io$Progress;

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Vsrc;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;->f$0:Lcom/mimax/ai/engine/Lp$Part;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda14;->f$2:Lcom/mimax/ai/engine/Io$Progress;

    invoke-static {v0, v1, v2, p1}, Lcom/mimax/ai/ImgScreen;->lambda$partMenu$15(Lcom/mimax/ai/engine/Lp$Part;Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Vsrc;)V

    return-void
.end method
