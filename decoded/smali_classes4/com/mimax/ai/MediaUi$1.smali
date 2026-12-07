.class Lcom/mimax/ai/MediaUi$1;
.super Ljava/lang/Object;
.source "MediaUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/MediaUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/MediaUi;


# direct methods
.method constructor <init>(Lcom/mimax/ai/MediaUi;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/MediaUi;

    .line 28
    iput-object p1, p0, Lcom/mimax/ai/MediaUi$1;->this$0:Lcom/mimax/ai/MediaUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 30
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$1;->this$0:Lcom/mimax/ai/MediaUi;

    iget-object v0, v0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 31
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$1;->this$0:Lcom/mimax/ai/MediaUi;

    iget-object v0, v0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/MediaUi$1;->this$0:Lcom/mimax/ai/MediaUi;

    iget-boolean v0, v0, Lcom/mimax/ai/MediaUi;->tracking:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/MediaUi$1;->this$0:Lcom/mimax/ai/MediaUi;

    iget-object v0, v0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi$1;->this$0:Lcom/mimax/ai/MediaUi;

    iget-object v1, v1, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 32
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$1;->this$0:Lcom/mimax/ai/MediaUi;

    iget-object v0, v0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 33
    return-void
.end method
