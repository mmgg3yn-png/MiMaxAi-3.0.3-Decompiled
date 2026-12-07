.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/ImgScreen$SrcJob;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda11;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Vsrc;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda11;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1}, Lcom/mimax/ai/ImgScreen;->lambda$extractFile$52(Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Vsrc;)V

    return-void
.end method
