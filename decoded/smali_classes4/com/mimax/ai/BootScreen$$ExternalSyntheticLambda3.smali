.class public final synthetic Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BootScreen;

.field public final synthetic f$1:[[Ljava/lang/Object;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lcom/mimax/ai/engine/Io$Cancel;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BootScreen;[[Ljava/lang/Object;Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;->f$0:Lcom/mimax/ai/BootScreen;

    iput-object p2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;->f$1:[[Ljava/lang/Object;

    iput-object p3, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;->f$3:Lcom/mimax/ai/engine/Io$Cancel;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;->f$0:Lcom/mimax/ai/BootScreen;

    iget-object v1, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;->f$1:[[Ljava/lang/Object;

    iget-object v2, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/mimax/ai/BootScreen$$ExternalSyntheticLambda3;->f$3:Lcom/mimax/ai/engine/Io$Cancel;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/BootScreen;->lambda$openRamdisk$8$com-mimax-ai-BootScreen([[Ljava/lang/Object;Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;)V

    return-void
.end method
