.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/ImgScreen$SrcJob;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/util/Map;

.field public final synthetic f$3:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;->f$2:Ljava/util/Map;

    iput-object p4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;->f$3:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run(Lcom/mimax/ai/engine/Vsrc;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;->f$2:Ljava/util/Map;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda22;->f$3:Ljava/util/Map;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimax/ai/ImgScreen;->lambda$renderExt$34(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Lcom/mimax/ai/engine/Vsrc;)V

    return-void
.end method
