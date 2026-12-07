.class public final synthetic Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/DeveloperStudioActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$0:Lcom/mimax/ai/DeveloperStudioActivity;

    iput-object p2, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$1:Ljava/io/File;

    iput-boolean p3, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$2:Z

    iput-object p4, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$5:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$0:Lcom/mimax/ai/DeveloperStudioActivity;

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$1:Ljava/io/File;

    iget-boolean v2, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$2:Z

    iget-object v3, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;->f$5:Ljava/io/File;

    invoke-virtual/range {v0 .. v5}, Lcom/mimax/ai/DeveloperStudioActivity;->lambda$buildLocalApk$10$com-mimax-ai-DeveloperStudioActivity(Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method
