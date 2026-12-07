.class Lcom/mimax/ai/MediaUi;
.super Ljava/lang/Object;
.source "MediaUi.java"


# instance fields
.field final a:Lcom/mimax/ai/MainActivity;

.field bar:Landroid/widget/LinearLayout;

.field mp:Landroid/media/MediaPlayer;

.field name:Landroid/widget/TextView;

.field play:Landroid/widget/Button;

.field seek:Landroid/widget/SeekBar;

.field final tick:Ljava/lang/Runnable;

.field tracking:Z


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;)V
    .locals 1
    .param p1, "a"    # Lcom/mimax/ai/MainActivity;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Lcom/mimax/ai/MediaUi$1;

    invoke-direct {v0, p0}, Lcom/mimax/ai/MediaUi$1;-><init>(Lcom/mimax/ai/MediaUi;)V

    iput-object v0, p0, Lcom/mimax/ai/MediaUi;->tick:Ljava/lang/Runnable;

    .line 36
    iput-object p1, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    return-void
.end method

.method static isAudio(Ljava/lang/String;)Z
    .locals 2
    .param p0, "n"    # Ljava/lang/String;

    .line 38
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".*\\.(mp3|m4a|aac|wav|ogg|oga|opus|flac|amr|mid|midi|wma)$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static isVideo(Ljava/lang/String;)Z
    .locals 2
    .param p0, "n"    # Ljava/lang/String;

    .line 39
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".*\\.(mp4|mkv|3gp|webm|avi|mov|m4v|ts|flv)$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$playVideo$5(Landroid/widget/VideoView;Landroid/media/MediaPlayer;)V
    .locals 0
    .param p0, "vv"    # Landroid/widget/VideoView;
    .param p1, "m"    # Landroid/media/MediaPlayer;

    .line 125
    invoke-virtual {p0}, Landroid/widget/VideoView;->start()V

    return-void
.end method

.method static synthetic lambda$playVideo$7(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0
    .param p0, "d"    # Landroid/app/Dialog;
    .param p1, "v"    # Landroid/view/View;

    .line 130
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$playVideo$8(Landroid/widget/VideoView;Landroid/content/DialogInterface;)V
    .locals 0
    .param p0, "vv"    # Landroid/widget/VideoView;
    .param p1, "x"    # Landroid/content/DialogInterface;

    .line 136
    invoke-virtual {p0}, Landroid/widget/VideoView;->stopPlayback()V

    return-void
.end method


# virtual methods
.method bar()Landroid/view/View;
    .locals 9

    .line 42
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    .line 43
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 44
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const/4 v4, 0x6

    invoke-virtual {v3, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    iget-object v5, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v5, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    iget-object v6, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v6, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 45
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v4, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->LN:I

    const/16 v5, 0x16

    invoke-virtual {v1, v3, v5, v4}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 46
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    new-instance v1, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/MediaUi;)V

    const-string v3, "\u25b6"

    invoke-virtual {v0, v3, v1}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/MediaUi;->play:Landroid/widget/Button;

    .line 47
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->play:Landroid/widget/Button;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    iget-object v6, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const/16 v7, 0x28

    invoke-virtual {v6, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 48
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 49
    .local v0, "mid":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 50
    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget-object v4, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v6, 0x41500000    # 13.0f

    const-string v8, ""

    invoke-virtual {v3, v8, v4, v6}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/mimax/ai/MediaUi;->name:Landroid/widget/TextView;

    .line 51
    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->name:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 52
    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->name:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 53
    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->name:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 54
    new-instance v1, Landroid/widget/SeekBar;

    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v1, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    .line 55
    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 56
    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 57
    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    new-instance v3, Lcom/mimax/ai/MediaUi$2;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MediaUi$2;-><init>(Lcom/mimax/ai/MediaUi;)V

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 62
    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v1, v4, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 64
    .local v1, "mp0":Landroid/widget/LinearLayout$LayoutParams;
    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    iget-object v6, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v6, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v1, v3, v4, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 65
    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    new-instance v6, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/MediaUi;)V

    const-string v8, "\u2715"

    invoke-virtual {v4, v8, v6}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v8, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    iget-object v8, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v8, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v6, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 68
    iget-object v2, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    return-object v2
.end method

.method synthetic lambda$bar$0$com-mimax-ai-MediaUi(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 46
    invoke-virtual {p0}, Lcom/mimax/ai/MediaUi;->toggle()V

    return-void
.end method

.method synthetic lambda$bar$1$com-mimax-ai-MediaUi(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 66
    invoke-virtual {p0}, Lcom/mimax/ai/MediaUi;->stopAudio()V

    return-void
.end method

.method synthetic lambda$playAudio$2$com-mimax-ai-MediaUi(Landroid/media/MediaPlayer;)V
    .locals 2
    .param p1, "m"    # Landroid/media/MediaPlayer;

    .line 77
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 78
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 79
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->play:Landroid/widget/Button;

    const-string v1, "\u23f8"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 81
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 82
    return-void
.end method

.method synthetic lambda$playAudio$3$com-mimax-ai-MediaUi(Landroid/media/MediaPlayer;)V
    .locals 2
    .param p1, "m"    # Landroid/media/MediaPlayer;

    .line 83
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->play:Landroid/widget/Button;

    const-string v1, "\u25b6"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method synthetic lambda$playAudio$4$com-mimax-ai-MediaUi(Landroid/media/MediaPlayer;II)Z
    .locals 2
    .param p1, "m"    # Landroid/media/MediaPlayer;
    .param p2, "w"    # I
    .param p3, "x"    # I

    .line 84
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0639\u0630\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0645\u0644\u0641 (\u0635\u064a\u063a\u0629 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629\u061f)"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mimax/ai/MediaUi;->stopAudio()V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$playVideo$6$com-mimax-ai-MediaUi(Landroid/app/Dialog;Landroid/media/MediaPlayer;II)Z
    .locals 2
    .param p1, "d"    # Landroid/app/Dialog;
    .param p2, "m"    # Landroid/media/MediaPlayer;
    .param p3, "w"    # I
    .param p4, "x"    # I

    .line 126
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const-string v1, "\u062a\u0639\u0630\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0641\u064a\u062f\u064a\u0648 (\u0635\u064a\u063a\u0629 \u0623\u0648 \u062a\u0631\u0645\u064a\u0632 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645)"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x1

    return v0
.end method

.method playAudio(Ljava/io/File;)V
    .locals 3
    .param p1, "f"    # Ljava/io/File;

    .line 72
    invoke-virtual {p0}, Lcom/mimax/ai/MediaUi;->stopAudio()V

    .line 74
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    .line 75
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 76
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/MediaUi;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 83
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/MediaUi;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 84
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/MediaUi;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 85
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->name:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->seek:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 87
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->play:Landroid/widget/Button;

    const-string v2, "\u25b6"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 88
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    goto :goto_0

    .line 90
    :catch_0
    move-exception v0

    .line 91
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const-string v2, "\u062a\u0639\u0630\u0631 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0645\u0644\u0641"

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 92
    invoke-virtual {p0}, Lcom/mimax/ai/MediaUi;->stopAudio()V

    .line 94
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method playVideo(Ljava/io/File;)V
    .locals 10
    .param p1, "f"    # Ljava/io/File;

    .line 116
    invoke-virtual {p0}, Lcom/mimax/ai/MediaUi;->stopAudio()V

    .line 117
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 118
    .local v0, "d":Landroid/app/Dialog;
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 119
    .local v1, "root":Landroid/widget/FrameLayout;
    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 120
    new-instance v2, Landroid/widget/VideoView;

    iget-object v3, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    .line 121
    .local v2, "vv":Landroid/widget/VideoView;
    new-instance v3, Landroid/widget/MediaController;

    iget-object v4, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    .line 122
    .local v3, "mc":Landroid/widget/MediaController;
    invoke-virtual {v3, v2}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    .line 123
    invoke-virtual {v2, v3}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    .line 124
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V

    .line 125
    new-instance v4, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda5;

    invoke-direct {v4, v2}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda5;-><init>(Landroid/widget/VideoView;)V

    invoke-virtual {v2, v4}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 126
    new-instance v4, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0, v0}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/MediaUi;Landroid/app/Dialog;)V

    invoke-virtual {v2, v4}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 127
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 128
    .local v4, "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v5, 0x11

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 129
    invoke-virtual {v1, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    iget-object v5, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    new-instance v6, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda7;

    invoke-direct {v6, v0}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda7;-><init>(Landroid/app/Dialog;)V

    const-string v7, "\u2715"

    invoke-virtual {v5, v7, v6}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    .line 131
    .local v5, "close":Landroid/widget/Button;
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v7, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const/16 v8, 0x30

    invoke-virtual {v7, v8}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    iget-object v8, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const/16 v9, 0x2c

    invoke-virtual {v8, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 132
    .local v6, "cp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v7, 0x33

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 133
    iget-object v7, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    iget-object v8, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    const/16 v9, 0x1c

    invoke-virtual {v8, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v8, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 134
    invoke-virtual {v1, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 136
    new-instance v7, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda8;

    invoke-direct {v7, v2}, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda8;-><init>(Landroid/widget/VideoView;)V

    invoke-virtual {v0, v7}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 137
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 138
    return-void
.end method

.method release()V
    .locals 0

    .line 113
    invoke-virtual {p0}, Lcom/mimax/ai/MediaUi;->stopAudio()V

    return-void
.end method

.method stopAudio()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->a:Lcom/mimax/ai/MainActivity;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimax/ai/MediaUi;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 105
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 106
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 107
    :goto_0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->bar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 111
    :cond_1
    return-void
.end method

.method toggle()V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 99
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->play:Landroid/widget/Button;

    const-string v1, "\u25b6"

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    iget-object v0, p0, Lcom/mimax/ai/MediaUi;->play:Landroid/widget/Button;

    const-string v1, "\u23f8"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 100
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 101
    return-void
.end method
