.class public final synthetic Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/DeveloperStudioActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/io/File;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;->f$0:Lcom/mimax/ai/DeveloperStudioActivity;

    iput-object p2, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;->f$1:Ljava/io/File;

    iput-boolean p3, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;->f$0:Lcom/mimax/ai/DeveloperStudioActivity;

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;->f$1:Ljava/io/File;

    iget-boolean v2, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->lambda$showHome$3$com-mimax-ai-DeveloperStudioActivity(Ljava/io/File;Z)V

    return-void
.end method
