.class public final synthetic Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MediaUi;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MediaUi;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/MediaUi;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda4;->f$0:Lcom/mimax/ai/MediaUi;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimax/ai/MediaUi;->lambda$playAudio$4$com-mimax-ai-MediaUi(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
