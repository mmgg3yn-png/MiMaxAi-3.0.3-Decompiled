.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Ljava/util/Map;

.field public final synthetic f$4:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$3:Ljava/util/Map;

    iput-object p5, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$4:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$3:Ljava/util/Map;

    iget-object v4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda49;->f$4:Ljava/util/Map;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mimax/ai/ImgScreen;->lambda$renderExt$35$com-mimax-ai-ImgScreen(Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    return-void
.end method
