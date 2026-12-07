.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Ljava/util/Map;Ljava/io/File;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;->f$2:Ljava/io/File;

    iput-boolean p4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;->f$1:Ljava/util/Map;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;->f$2:Ljava/io/File;

    iget-boolean v3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda42;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/ImgScreen;->lambda$repack$27$com-mimax-ai-ImgScreen(Ljava/util/Map;Ljava/io/File;Z)V

    return-void
.end method
