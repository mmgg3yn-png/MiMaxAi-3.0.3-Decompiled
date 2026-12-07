.class Lcom/mimax/ai/MainActivity$2;
.super Landroid/widget/FrameLayout;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/MainActivity;->buildRoot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downX:F

.field dragging:Z

.field final synthetic this$0:Lcom/mimax/ai/MainActivity;


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;Landroid/content/Context;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/MainActivity;
    .param p2, "arg0"    # Landroid/content/Context;

    .line 770
    iput-object p1, p0, Lcom/mimax/ai/MainActivity$2;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "e"    # Landroid/view/MotionEvent;

    .line 775
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 778
    :pswitch_1
    iget-boolean v0, p0, Lcom/mimax/ai/MainActivity$2;->dragging:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/mimax/ai/MainActivity$2;->downX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$2;->this$0:Lcom/mimax/ai/MainActivity;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 779
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity$2;->dragging:Z

    .line 780
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity$2;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 781
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$2;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity;->lensGrab()V

    .line 783
    :cond_0
    iget-boolean v0, p0, Lcom/mimax/ai/MainActivity$2;->dragging:Z

    return v0

    .line 776
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/mimax/ai/MainActivity$2;->downX:F

    iput-boolean v1, p0, Lcom/mimax/ai/MainActivity$2;->dragging:Z

    .line 786
    :goto_0
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "e"    # Landroid/view/MotionEvent;

    .line 790
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 794
    iget-boolean v0, p0, Lcom/mimax/ai/MainActivity$2;->dragging:Z

    return v0

    .line 793
    :pswitch_0
    iput-boolean v1, p0, Lcom/mimax/ai/MainActivity$2;->dragging:Z

    iget-object v0, p0, Lcom/mimax/ai/MainActivity$2;->this$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$2;->this$0:Lcom/mimax/ai/MainActivity;

    iget v1, v1, Lcom/mimax/ai/MainActivity;->curNav:I

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->lensTo(IZ)V

    return v2

    .line 791
    :pswitch_1
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$2;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->lensDrag(F)V

    return v2

    .line 792
    :pswitch_2
    iput-boolean v1, p0, Lcom/mimax/ai/MainActivity$2;->dragging:Z

    iget-object v0, p0, Lcom/mimax/ai/MainActivity$2;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->lensRelease(F)V

    return v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
