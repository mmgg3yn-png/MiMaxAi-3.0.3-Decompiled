.class public Lcom/mimax/ai/Glass;
.super Landroid/graphics/drawable/Drawable;
.source "Glass.java"


# instance fields
.field private final accent:Z

.field private final boost:F

.field private final borderP:Landroid/graphics/Paint;

.field private final dark:Z

.field private final edgeP:Landroid/graphics/Paint;

.field private final fillP:Landroid/graphics/Paint;

.field private final glossP:Landroid/graphics/Paint;

.field private final radius:F

.field private final rect:Landroid/graphics/RectF;

.field private final stroke:F


# direct methods
.method public constructor <init>(FIZZF)V
    .locals 7
    .param p1, "radiusPx"    # F
    .param p2, "fill"    # I
    .param p3, "accent"    # Z
    .param p4, "dark"    # Z
    .param p5, "density"    # F

    .line 25
    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/mimax/ai/Glass;-><init>(FIZZFF)V

    .line 26
    return-void
.end method

.method public constructor <init>(FIZZFF)V
    .locals 3
    .param p1, "radiusPx"    # F
    .param p2, "fill"    # I
    .param p3, "accent"    # Z
    .param p4, "dark"    # Z
    .param p5, "density"    # F
    .param p6, "boost"    # F

    .line 28
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimax/ai/Glass;->fillP:Landroid/graphics/Paint;

    .line 16
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimax/ai/Glass;->glossP:Landroid/graphics/Paint;

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimax/ai/Glass;->borderP:Landroid/graphics/Paint;

    .line 18
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimax/ai/Glass;->edgeP:Landroid/graphics/Paint;

    .line 19
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/Glass;->rect:Landroid/graphics/RectF;

    .line 29
    iput p6, p0, Lcom/mimax/ai/Glass;->boost:F

    .line 30
    iput p1, p0, Lcom/mimax/ai/Glass;->radius:F

    .line 31
    iput-boolean p3, p0, Lcom/mimax/ai/Glass;->accent:Z

    .line 32
    iput-boolean p4, p0, Lcom/mimax/ai/Glass;->dark:Z

    .line 33
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/mimax/ai/Glass;->stroke:F

    .line 34
    iget-object v0, p0, Lcom/mimax/ai/Glass;->fillP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 35
    iget-object v0, p0, Lcom/mimax/ai/Glass;->fillP:Landroid/graphics/Paint;

    if-eqz p3, :cond_0

    const v1, 0xffffff

    and-int/2addr v1, p2

    const/high16 v2, -0x23000000

    or-int/2addr v1, v2

    goto :goto_0

    :cond_0
    move v1, p2

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    iget-object v0, p0, Lcom/mimax/ai/Glass;->glossP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 37
    iget-object v0, p0, Lcom/mimax/ai/Glass;->borderP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 38
    iget-object v0, p0, Lcom/mimax/ai/Glass;->borderP:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimax/ai/Glass;->stroke:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 39
    iget-object v0, p0, Lcom/mimax/ai/Glass;->edgeP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    iget-object v0, p0, Lcom/mimax/ai/Glass;->edgeP:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimax/ai/Glass;->stroke:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 41
    iget-object v0, p0, Lcom/mimax/ai/Glass;->edgeP:Landroid/graphics/Paint;

    if-eqz p4, :cond_1

    const/high16 v1, 0x22000000

    goto :goto_1

    :cond_1
    const v1, 0x1f1b2a55

    :goto_1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 42
    return-void
.end method

.method private a(I)I
    .locals 2
    .param p1, "alpha"    # I

    .line 53
    int-to-float v0, p1

    iget v1, p0, Lcom/mimax/ai/Glass;->boost:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/16 v1, 0xff

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    const v1, 0xffffff

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 3
    .param p1, "c"    # Landroid/graphics/Canvas;

    .line 56
    iget v0, p0, Lcom/mimax/ai/Glass;->radius:F

    iget-object v1, p0, Lcom/mimax/ai/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lcom/mimax/ai/Glass;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 57
    .local v0, "r":F
    iget-object v1, p0, Lcom/mimax/ai/Glass;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/mimax/ai/Glass;->fillP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 58
    iget-object v1, p0, Lcom/mimax/ai/Glass;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/mimax/ai/Glass;->glossP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 59
    iget-object v1, p0, Lcom/mimax/ai/Glass;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/mimax/ai/Glass;->edgeP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 60
    iget-object v1, p0, Lcom/mimax/ai/Glass;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/mimax/ai/Glass;->borderP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 61
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 65
    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 12
    .param p1, "b"    # Landroid/graphics/Rect;

    .line 45
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    .line 46
    .local v0, "h":F
    iget-object v1, p0, Lcom/mimax/ai/Glass;->rect:Landroid/graphics/RectF;

    iget v2, p1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mimax/ai/Glass;->stroke:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget v3, p1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v5, p0, Lcom/mimax/ai/Glass;->stroke:F

    div-float/2addr v5, v4

    add-float/2addr v3, v5

    iget v5, p1, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    iget v6, p0, Lcom/mimax/ai/Glass;->stroke:F

    div-float/2addr v6, v4

    sub-float/2addr v5, v6

    iget v6, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    iget v7, p0, Lcom/mimax/ai/Glass;->stroke:F

    div-float/2addr v7, v4

    sub-float/2addr v6, v7

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 47
    iget-boolean v1, p0, Lcom/mimax/ai/Glass;->accent:Z

    if-eqz v1, :cond_0

    const/16 v1, 0x55

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, Lcom/mimax/ai/Glass;->dark:Z

    if-eqz v1, :cond_1

    const/16 v1, 0x26

    goto :goto_0

    :cond_1
    const/16 v1, 0x88

    :goto_0
    invoke-direct {p0, v1}, Lcom/mimax/ai/Glass;->a(I)I

    move-result v1

    .line 48
    .local v1, "g0":I
    iget-object v10, p0, Lcom/mimax/ai/Glass;->glossP:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget v2, p1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v2

    iget v2, p1, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v3, v0

    add-float v6, v2, v3

    const v8, 0xffffff

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v2, v11

    move v7, v1

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 49
    iget-object v2, p0, Lcom/mimax/ai/Glass;->borderP:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget v3, p1, Landroid/graphics/Rect;->left:I

    int-to-float v4, v3

    iget v3, p1, Landroid/graphics/Rect;->top:I

    int-to-float v5, v3

    iget v3, p1, Landroid/graphics/Rect;->right:I

    int-to-float v6, v3

    iget v3, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v3

    .line 50
    const/16 v3, 0xa0

    invoke-direct {p0, v3}, Lcom/mimax/ai/Glass;->a(I)I

    move-result v3

    const/16 v8, 0x1a

    invoke-direct {p0, v8}, Lcom/mimax/ai/Glass;->a(I)I

    move-result v8

    const/16 v9, 0xc

    invoke-direct {p0, v9}, Lcom/mimax/ai/Glass;->a(I)I

    move-result v9

    const/16 v10, 0x50

    invoke-direct {p0, v10}, Lcom/mimax/ai/Glass;->a(I)I

    move-result v10

    filled-new-array {v3, v8, v9, v10}, [I

    move-result-object v8

    const/4 v3, 0x4

    new-array v9, v3, [F

    fill-array-data v9, :array_0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v11

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 49
    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 51
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ed70a3d    # 0.42f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setAlpha(I)V
    .locals 0
    .param p1, "alpha"    # I

    .line 63
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0
    .param p1, "cf"    # Landroid/graphics/ColorFilter;

    .line 64
    return-void
.end method
