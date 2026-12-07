.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda60;->f$0:Lcom/mimax/ai/MainActivity;

    iput p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda60;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda60;->f$0:Lcom/mimax/ai/MainActivity;

    iget v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda60;->f$1:I

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->lambda$selNav$12$com-mimax-ai-MainActivity(I)V

    return-void
.end method
