.class public final synthetic Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BootScreen;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BootScreen;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;->f$0:Lcom/mimax/ai/BootScreen;

    iput-object p2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;->f$0:Lcom/mimax/ai/BootScreen;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/BootScreen;->lambda$editCmdline$3$com-mimax-ai-BootScreen(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
