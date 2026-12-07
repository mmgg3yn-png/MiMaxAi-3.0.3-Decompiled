.class public final synthetic Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BootScreen;

.field public final synthetic f$1:[Lcom/mimax/ai/engine/BootImg$Result;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lcom/mimax/ai/engine/Io$Cancel;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BootScreen;[Lcom/mimax/ai/engine/BootImg$Result;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;->f$0:Lcom/mimax/ai/BootScreen;

    iput-object p2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;->f$1:[Lcom/mimax/ai/engine/BootImg$Result;

    iput-object p3, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;->f$3:Lcom/mimax/ai/engine/Io$Cancel;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;->f$0:Lcom/mimax/ai/BootScreen;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;->f$1:[Lcom/mimax/ai/engine/BootImg$Result;

    iget-object v2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda7;->f$3:Lcom/mimax/ai/engine/Io$Cancel;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/BootScreen;->lambda$extractAll$6$com-mimax-ai-BootScreen([Lcom/mimax/ai/engine/BootImg$Result;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)V

    return-void
.end method
