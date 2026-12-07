.class public Lcom/mimax/ai/Backdrop;
.super Landroid/view/View;
.source "Backdrop.java"


# static fields
.field private static final B:[[F

.field private static final SPEED:[I


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final motion:Z

.field private final p:Landroid/graphics/Paint;

.field private phase:F

.field private radius:F

.field private final sh:[Landroid/graphics/RadialGradient;

.field private final t:Lcom/mimax/ai/Theme;

.field private tick:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 22
    const/4 v0, 0x4

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    new-array v0, v0, [F

    fill-array-data v0, :array_3

    filled-new-array {v1, v2, v3, v0}, [[F

    move-result-object v0

    sput-object v0, Lcom/mimax/ai/Backdrop;->B:[[F

    .line 25
    const/4 v0, 0x2

    const/4 v1, 0x3

    const/4 v2, 0x1

    filled-new-array {v2, v0, v1, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/mimax/ai/Backdrop;->SPEED:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x3e19999a    # 0.15f
        0x3e3851ec    # 0.18f
        0x3e6147ae    # 0.22f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f59999a    # 0.85f
        0x3e99999a    # 0.3f
        0x3e4ccccd    # 0.2f
        0x3fd9999a    # 1.7f
    .end array-data

    :array_2
    .array-data 4
        0x3e800000    # 0.25f
        0x3f4ccccd    # 0.8f
        0x3e75c28f    # 0.24f
        0x40466666    # 3.1f
    .end array-data

    :array_3
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x3f6147ae    # 0.88f
        0x3e3851ec    # 0.18f
        0x40933333    # 4.6f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mimax/ai/Theme;Z)V
    .locals 2
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "t"    # Lcom/mimax/ai/Theme;
    .param p3, "motion"    # Z

    .line 28
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimax/ai/Backdrop;->p:Landroid/graphics/Paint;

    .line 17
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/graphics/RadialGradient;

    iput-object v0, p0, Lcom/mimax/ai/Backdrop;->sh:[Landroid/graphics/RadialGradient;

    .line 29
    iput-object p2, p0, Lcom/mimax/ai/Backdrop;->t:Lcom/mimax/ai/Theme;

    .line 30
    iput-boolean p3, p0, Lcom/mimax/ai/Backdrop;->motion:Z

    .line 31
    return-void
.end method


# virtual methods
.method synthetic lambda$onAttachedToWindow$0$com-mimax-ai-Backdrop(Landroid/animation/ValueAnimator;)V
    .locals 1
    .param p1, "a"    # Landroid/animation/ValueAnimator;

    .line 69
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/mimax/ai/Backdrop;->phase:F

    .line 70
    iget v0, p0, Lcom/mimax/ai/Backdrop;->tick:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mimax/ai/Backdrop;->tick:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mimax/ai/Backdrop;->postInvalidateOnAnimation()V

    .line 71
    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 62
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 63
    iget-boolean v0, p0, Lcom/mimax/ai/Backdrop;->motion:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/Backdrop;->anim:Landroid/animation/ValueAnimator;

    .line 65
    iget-object v0, p0, Lcom/mimax/ai/Backdrop;->anim:Landroid/animation/ValueAnimator;

    const-wide/32 v1, 0x15f90

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 66
    iget-object v0, p0, Lcom/mimax/ai/Backdrop;->anim:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 67
    iget-object v0, p0, Lcom/mimax/ai/Backdrop;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 68
    iget-object v0, p0, Lcom/mimax/ai/Backdrop;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/mimax/ai/Backdrop$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mimax/ai/Backdrop$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/Backdrop;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 72
    iget-object v0, p0, Lcom/mimax/ai/Backdrop;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 74
    :cond_0
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x40c90fdb
    .end array-data
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/mimax/ai/Backdrop;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/Backdrop;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 78
    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 79
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10
    .param p1, "c"    # Landroid/graphics/Canvas;

    .line 47
    iget-object v0, p0, Lcom/mimax/ai/Backdrop;->t:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->base:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 48
    invoke-virtual {p0}, Lcom/mimax/ai/Backdrop;->getWidth()I

    move-result v0

    .local v0, "w":I
    invoke-virtual {p0}, Lcom/mimax/ai/Backdrop;->getHeight()I

    move-result v1

    .line 49
    .local v1, "h":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    .line 50
    iget-object v3, p0, Lcom/mimax/ai/Backdrop;->sh:[Landroid/graphics/RadialGradient;

    aget-object v3, v3, v2

    if-nez v3, :cond_0

    return-void

    .line 51
    :cond_0
    int-to-float v3, v0

    sget-object v4, Lcom/mimax/ai/Backdrop;->B:[[F

    aget-object v4, v4, v2

    const/4 v5, 0x0

    aget v4, v4, v5

    sget-object v5, Lcom/mimax/ai/Backdrop;->B:[[F

    aget-object v5, v5, v2

    const/4 v6, 0x2

    aget v5, v5, v6

    iget v7, p0, Lcom/mimax/ai/Backdrop;->phase:F

    sget-object v8, Lcom/mimax/ai/Backdrop;->SPEED:[I

    aget v8, v8, v2

    int-to-float v8, v8

    mul-float/2addr v7, v8

    sget-object v8, Lcom/mimax/ai/Backdrop;->B:[[F

    aget-object v8, v8, v2

    const/4 v9, 0x3

    aget v8, v8, v9

    add-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v5, v7

    add-float/2addr v4, v5

    mul-float/2addr v3, v4

    .line 52
    .local v3, "x":F
    int-to-float v4, v1

    sget-object v5, Lcom/mimax/ai/Backdrop;->B:[[F

    aget-object v5, v5, v2

    const/4 v7, 0x1

    aget v5, v5, v7

    sget-object v7, Lcom/mimax/ai/Backdrop;->B:[[F

    aget-object v7, v7, v2

    aget v6, v7, v6

    iget v7, p0, Lcom/mimax/ai/Backdrop;->phase:F

    sget-object v8, Lcom/mimax/ai/Backdrop;->SPEED:[I

    aget v8, v8, v2

    int-to-float v8, v8

    mul-float/2addr v7, v8

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v8

    sget-object v8, Lcom/mimax/ai/Backdrop;->B:[[F

    aget-object v8, v8, v2

    aget v8, v8, v9

    add-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    .line 53
    .local v4, "y":F
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 54
    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 55
    iget-object v5, p0, Lcom/mimax/ai/Backdrop;->p:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/mimax/ai/Backdrop;->sh:[Landroid/graphics/RadialGradient;

    aget-object v6, v6, v2

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 56
    iget v5, p0, Lcom/mimax/ai/Backdrop;->radius:F

    iget-object v6, p0, Lcom/mimax/ai/Backdrop;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {p1, v7, v7, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 57
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 49
    .end local v3    # "x":F
    .end local v4    # "y":F
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 59
    .end local v2    # "i":I
    :cond_1
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 15
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "ow"    # I
    .param p4, "oh"    # I

    .line 34
    move-object v0, p0

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v2

    .line 35
    .local v1, "r":F
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_2

    .line 36
    iget-object v3, v0, Lcom/mimax/ai/Backdrop;->t:Lcom/mimax/ai/Theme;

    iget-object v3, v3, Lcom/mimax/ai/Theme;->blobs:[I

    aget v3, v3, v2

    const v4, 0xffffff

    and-int v10, v3, v4

    .line 37
    .local v10, "col":I
    iget-object v3, v0, Lcom/mimax/ai/Backdrop;->t:Lcom/mimax/ai/Theme;

    iget-boolean v3, v3, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v3, :cond_0

    const/16 v3, 0xa0

    goto :goto_1

    :cond_0
    const/16 v3, 0x90

    :goto_1
    int-to-float v3, v3

    iget-object v4, v0, Lcom/mimax/ai/Backdrop;->t:Lcom/mimax/ai/Theme;

    iget v4, v4, Lcom/mimax/ai/Theme;->glow:F

    mul-float/2addr v3, v4

    float-to-int v11, v3

    .local v11, "a0":I
    iget-object v3, v0, Lcom/mimax/ai/Backdrop;->t:Lcom/mimax/ai/Theme;

    iget-boolean v3, v3, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v3, :cond_1

    const/16 v3, 0x4a

    goto :goto_2

    :cond_1
    const/16 v3, 0x48

    :goto_2
    int-to-float v3, v3

    iget-object v4, v0, Lcom/mimax/ai/Backdrop;->t:Lcom/mimax/ai/Theme;

    iget v4, v4, Lcom/mimax/ai/Theme;->glow:F

    mul-float/2addr v3, v4

    float-to-int v12, v3

    .line 38
    .local v12, "a1":I
    iget-object v13, v0, Lcom/mimax/ai/Backdrop;->sh:[Landroid/graphics/RadialGradient;

    new-instance v14, Landroid/graphics/RadialGradient;

    shl-int/lit8 v3, v11, 0x18

    or-int/2addr v3, v10

    shl-int/lit8 v4, v12, 0x18

    or-int/2addr v4, v10

    filled-new-array {v3, v4, v10}, [I

    move-result-object v7

    const/4 v3, 0x3

    new-array v8, v3, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v14

    move v6, v1

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    aput-object v14, v13, v2

    .line 35
    .end local v10    # "col":I
    .end local v11    # "a0":I
    .end local v12    # "a1":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 41
    .end local v2    # "i":I
    :cond_2
    iput v1, v0, Lcom/mimax/ai/Backdrop;->radius:F

    .line 42
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method
