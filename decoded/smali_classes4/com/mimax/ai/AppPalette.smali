.class public final Lcom/mimax/ai/AppPalette;
.super Ljava/lang/Object;
.source "AppPalette.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;Landroid/view/View;)V
    .locals 16
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "root"    # Landroid/view/View;

    .line 22
    move-object/from16 v8, p1

    if-eqz p0, :cond_2

    if-nez v8, :cond_0

    goto :goto_1

    .line 23
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/AppPalette;->theme(Landroid/app/Activity;)Lcom/mimax/ai/Theme;

    move-result-object v9

    .line 24
    .local v9, "t":Lcom/mimax/ai/Theme;
    iget v10, v9, Lcom/mimax/ai/Theme;->base:I

    .local v10, "base":I
    iget v11, v9, Lcom/mimax/ai/Theme;->surface:I

    .local v11, "surface":I
    iget v12, v9, Lcom/mimax/ai/Theme;->surface2:I

    .local v12, "surface2":I
    iget v13, v9, Lcom/mimax/ai/Theme;->tx:I

    .local v13, "text":I
    iget v14, v9, Lcom/mimax/ai/Theme;->mut:I

    .local v14, "muted":I
    iget v15, v9, Lcom/mimax/ai/Theme;->ac:I

    .line 25
    .local v15, "accent":I
    invoke-virtual {v8, v10}, Landroid/view/View;->setBackgroundColor(I)V

    .line 26
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 27
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 28
    invoke-static {v15}, Lcom/mimax/ai/Theme;->lum(I)F

    move-result v0

    const v1, 0x3f147ae1    # 0.58f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    const v0, -0xefece6

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_0
    move v7, v0

    move-object/from16 v0, p1

    move v1, v10

    move v2, v11

    move v3, v12

    move v4, v13

    move v5, v14

    move v6, v15

    invoke-static/range {v0 .. v7}, Lcom/mimax/ai/AppPalette;->style(Landroid/view/View;IIIIIII)V

    .line 29
    return-void

    .line 22
    .end local v9    # "t":Lcom/mimax/ai/Theme;
    .end local v10    # "base":I
    .end local v11    # "surface":I
    .end local v12    # "surface2":I
    .end local v13    # "text":I
    .end local v14    # "muted":I
    .end local v15    # "accent":I
    :cond_2
    :goto_1
    return-void
.end method

.method private static style(Landroid/view/View;IIIIIII)V
    .locals 17
    .param p0, "v"    # Landroid/view/View;
    .param p1, "base"    # I
    .param p2, "surface"    # I
    .param p3, "surface2"    # I
    .param p4, "text"    # I
    .param p5, "muted"    # I
    .param p6, "accent"    # I
    .param p7, "onAccent"    # I

    .line 31
    move-object/from16 v0, p0

    move/from16 v9, p4

    move/from16 v10, p5

    instance-of v1, v0, Landroid/widget/Button;

    if-eqz v1, :cond_0

    .line 32
    move-object v1, v0

    check-cast v1, Landroid/widget/Button;

    move/from16 v11, p7

    .local v1, "b":Landroid/widget/Button;
    invoke-virtual {v1, v11}, Landroid/widget/Button;->setTextColor(I)V

    .line 33
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move/from16 v12, p6

    .local v2, "bg":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 34
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 35
    .end local v1    # "b":Landroid/widget/Button;
    .end local v2    # "bg":Landroid/graphics/drawable/GradientDrawable;
    move/from16 v14, p2

    move/from16 v13, p3

    goto/16 :goto_1

    :cond_0
    move/from16 v12, p6

    move/from16 v11, p7

    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_1

    .line 36
    move-object v1, v0

    check-cast v1, Landroid/widget/EditText;

    .local v1, "e":Landroid/widget/EditText;
    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 37
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move/from16 v13, p3

    .restart local v2    # "bg":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v2, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, 0x55ffffff    # 3.518437E13f

    and-int/2addr v3, v10

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 38
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 39
    .end local v1    # "e":Landroid/widget/EditText;
    .end local v2    # "bg":Landroid/graphics/drawable/GradientDrawable;
    move/from16 v14, p2

    goto :goto_1

    :cond_1
    move/from16 v13, p3

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_2

    .line 40
    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    move/from16 v14, p2

    goto :goto_1

    .line 41
    :cond_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v1, v1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_5

    .line 42
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v1

    .line 43
    .local v1, "c":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_4

    const v2, -0xd0b09

    if-eq v1, v2, :cond_4

    const v2, -0xe0b08

    if-eq v1, v2, :cond_4

    const v2, -0xb0908

    if-eq v1, v2, :cond_4

    const v2, -0xe8ded3

    if-ne v1, v2, :cond_3

    goto :goto_0

    :cond_3
    move/from16 v14, p2

    goto :goto_1

    .line 44
    :cond_4
    :goto_0
    move/from16 v14, p2

    invoke-virtual {v0, v14}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    .line 41
    .end local v1    # "c":I
    :cond_5
    move/from16 v14, p2

    .line 46
    :goto_1
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_7

    .line 47
    move-object v15, v0

    check-cast v15, Landroid/view/ViewGroup;

    .line 48
    .local v15, "g":Landroid/view/ViewGroup;
    const/4 v1, 0x0

    move v8, v1

    .local v8, "i":I
    :goto_2
    invoke-virtual {v15}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v8, v1, :cond_6

    invoke-virtual {v15, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v16, v8

    .end local v8    # "i":I
    .local v16, "i":I
    move/from16 v8, p7

    invoke-static/range {v1 .. v8}, Lcom/mimax/ai/AppPalette;->style(Landroid/view/View;IIIIIII)V

    add-int/lit8 v8, v16, 0x1

    .end local v16    # "i":I
    .restart local v8    # "i":I
    goto :goto_2

    :cond_6
    move/from16 v16, v8

    .line 50
    .end local v8    # "i":I
    .end local v15    # "g":Landroid/view/ViewGroup;
    :cond_7
    return-void
.end method

.method private static theme(Landroid/app/Activity;)Lcom/mimax/ai/Theme;
    .locals 3
    .param p0, "a"    # Landroid/app/Activity;

    .line 17
    invoke-static {p0}, Lcom/mimax/ai/Store;->init(Landroid/content/Context;)V

    .line 18
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    .line 19
    .local v0, "t":Lcom/mimax/ai/Theme;
    const-string v1, "ccOn"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->custom(Lcom/mimax/ai/Theme;)Lcom/mimax/ai/Theme;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    return-object v1
.end method
