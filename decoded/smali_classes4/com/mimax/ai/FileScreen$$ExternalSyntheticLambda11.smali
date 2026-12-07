.class public final synthetic Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/FileScreen;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/io/File;

.field public final synthetic f$5:Lcom/mimax/ai/engine/Io$Cancel;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/FileScreen;Ljava/io/File;Ljava/io/File;ZLjava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$0:Lcom/mimax/ai/FileScreen;

    iput-object p2, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$2:Ljava/io/File;

    iput-boolean p4, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$3:Z

    iput-object p5, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$4:Ljava/io/File;

    iput-object p6, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$5:Lcom/mimax/ai/engine/Io$Cancel;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$0:Lcom/mimax/ai/FileScreen;

    iget-object v1, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$2:Ljava/io/File;

    iget-boolean v3, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$3:Z

    iget-object v4, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$4:Ljava/io/File;

    iget-object v5, p0, Lcom/mimax/ai/FileScreen$$ExternalSyntheticLambda11;->f$5:Lcom/mimax/ai/engine/Io$Cancel;

    invoke-virtual/range {v0 .. v5}, Lcom/mimax/ai/FileScreen;->lambda$paste$35$com-mimax-ai-FileScreen(Ljava/io/File;Ljava/io/File;ZLjava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    return-void
.end method
