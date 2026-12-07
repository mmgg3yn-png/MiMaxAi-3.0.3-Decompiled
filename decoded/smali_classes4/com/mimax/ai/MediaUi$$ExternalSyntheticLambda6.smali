.class public final synthetic Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MediaUi;

.field public final synthetic f$1:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MediaUi;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda6;->f$0:Lcom/mimax/ai/MediaUi;

    iput-object p2, p0, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda6;->f$1:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda6;->f$0:Lcom/mimax/ai/MediaUi;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda6;->f$1:Landroid/app/Dialog;

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/mimax/ai/MediaUi;->lambda$playVideo$6$com-mimax-ai-MediaUi(Landroid/app/Dialog;Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
