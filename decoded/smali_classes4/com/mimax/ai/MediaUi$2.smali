.class Lcom/mimax/ai/MediaUi$2;
.super Ljava/lang/Object;
.source "MediaUi.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/MediaUi;->bar()Landroid/view/View;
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

    .line 57
    iput-object p1, p0, Lcom/mimax/ai/MediaUi$2;->this$0:Lcom/mimax/ai/MediaUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1
    .param p1, "s"    # Landroid/widget/SeekBar;
    .param p2, "v"    # I
    .param p3, "fromUser"    # Z

    .line 58
    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/MediaUi$2;->this$0:Lcom/mimax/ai/MediaUi;

    iget-object v0, v0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$2;->this$0:Lcom/mimax/ai/MediaUi;

    iget-object v0, v0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p2}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2
    .param p1, "s"    # Landroid/widget/SeekBar;

    .line 59
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$2;->this$0:Lcom/mimax/ai/MediaUi;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/mimax/ai/MediaUi;->tracking:Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2
    .param p1, "s"    # Landroid/widget/SeekBar;

    .line 60
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$2;->this$0:Lcom/mimax/ai/MediaUi;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mimax/ai/MediaUi;->tracking:Z

    return-void
.end method
