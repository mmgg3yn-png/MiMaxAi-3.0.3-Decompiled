.class public final synthetic Lcom/mimax/ai/engine/Shell$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Process;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Shell$Out;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Process;Lcom/mimax/ai/engine/Shell$Out;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/engine/Shell$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Process;

    iput-object p2, p0, Lcom/mimax/ai/engine/Shell$$ExternalSyntheticLambda0;->f$1:Lcom/mimax/ai/engine/Shell$Out;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/engine/Shell$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Process;

    iget-object v1, p0, Lcom/mimax/ai/engine/Shell$$ExternalSyntheticLambda0;->f$1:Lcom/mimax/ai/engine/Shell$Out;

    invoke-static {v0, v1}, Lcom/mimax/ai/engine/Shell;->lambda$run$0(Ljava/lang/Process;Lcom/mimax/ai/engine/Shell$Out;)V

    return-void
.end method
