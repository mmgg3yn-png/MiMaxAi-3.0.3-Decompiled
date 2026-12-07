.class Lcom/mimax/ai/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/MainActivity;->pickColor(Ljava/lang/String;ILcom/mimax/ai/MainActivity$IntCb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/MainActivity;

.field final synthetic val$al:[I

.field final synthetic val$hsv:[F

.field final synthetic val$k:I

.field final synthetic val$upd:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;I[F[ILjava/lang/Runnable;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/MainActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1931
    iput-object p1, p0, Lcom/mimax/ai/MainActivity$6;->this$0:Lcom/mimax/ai/MainActivity;

    iput p2, p0, Lcom/mimax/ai/MainActivity$6;->val$k:I

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$6;->val$hsv:[F

    iput-object p4, p0, Lcom/mimax/ai/MainActivity$6;->val$al:[I

    iput-object p5, p0, Lcom/mimax/ai/MainActivity$6;->val$upd:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    .param p1, "s"    # Landroid/widget/SeekBar;
    .param p2, "v"    # I
    .param p3, "u"    # Z

    .line 1933
    if-nez p3, :cond_0

    return-void

    .line 1934
    :cond_0
    iget v0, p0, Lcom/mimax/ai/MainActivity$6;->val$k:I

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/MainActivity$6;->val$hsv:[F

    int-to-float v2, p2

    aput v2, v0, v1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/mimax/ai/MainActivity$6;->val$k:I

    const/high16 v2, 0x42c80000    # 100.0f

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    iget-object v0, p0, Lcom/mimax/ai/MainActivity$6;->val$hsv:[F

    int-to-float v1, p2

    div-float/2addr v1, v2

    aput v1, v0, v3

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/mimax/ai/MainActivity$6;->val$k:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    iget-object v0, p0, Lcom/mimax/ai/MainActivity$6;->val$hsv:[F

    int-to-float v1, p2

    div-float/2addr v1, v2

    aput v1, v0, v3

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$6;->val$al:[I

    aput p2, v0, v1

    .line 1935
    :goto_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$6;->val$upd:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1936
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "s"    # Landroid/widget/SeekBar;

    .line 1937
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "s"    # Landroid/widget/SeekBar;

    .line 1938
    return-void
.end method
