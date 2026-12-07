.class public Lcom/mimax/ai/CapabilityActivity;
.super Landroid/app/Activity;
.source "CapabilityActivity.java"


# instance fields
.field private content:Landroid/widget/LinearLayout;

.field private rootStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private card(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .param p3, "fg"    # I
    .param p4, "muted"    # I

    .line 90
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    .local v0, "box":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 92
    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 93
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v1

    invoke-static {v1}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v1

    iget v1, v1, Lcom/mimax/ai/Theme;->surface:I

    const v2, 0x3d75c28f    # 0.06f

    const/4 v3, -0x1

    invoke-static {v1, v3, v2}, Lcom/mimax/ai/Theme;->mix(IIF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 94
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, p1, p4, v1}, Lcom/mimax/ai/CapabilityActivity;->text(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v1

    .line 95
    .local v1, "l":Landroid/widget/TextView;
    const/high16 v2, 0x41700000    # 15.0f

    invoke-direct {p0, p2, p3, v2}, Lcom/mimax/ai/CapabilityActivity;->text(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v2

    .line 96
    .local v2, "v":Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v3, v4

    .line 99
    .local v3, "p":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 100
    iget-object v4, p0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 17
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/CapabilityActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private text(Ljava/lang/String;IF)Landroid/widget/TextView;
    .locals 4
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "color"    # I
    .param p3, "size"    # F

    .line 81
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 82
    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 84
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 85
    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 86
    return-object v0
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-mimax-ai-CapabilityActivity(Ljava/lang/String;Landroid/widget/Button;)V
    .locals 3
    .param p1, "result"    # Ljava/lang/String;
    .param p2, "check"    # Landroid/widget/Button;

    .line 62
    iget-object v0, p0, Lcom/mimax/ai/CapabilityActivity;->rootStatus:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0646\u062a\u064a\u062c\u0629 \u0627\u0644\u0641\u062d\u0635: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 64
    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-CapabilityActivity(Landroid/widget/Button;)V
    .locals 2
    .param p1, "check"    # Landroid/widget/Button;

    .line 60
    invoke-static {}, Lcom/mimax/ai/DeviceCapabilities;->requestRootCheck()Ljava/lang/String;

    move-result-object v0

    .line 61
    .local v0, "result":Ljava/lang/String;
    new-instance v1, Lcom/mimax/ai/CapabilityActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0, p1}, Lcom/mimax/ai/CapabilityActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/CapabilityActivity;Ljava/lang/String;Landroid/widget/Button;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/CapabilityActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 65
    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-CapabilityActivity(Landroid/widget/Button;Landroid/view/View;)V
    .locals 2
    .param p1, "check"    # Landroid/widget/Button;
    .param p2, "v"    # Landroid/view/View;

    .line 57
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 58
    iget-object v0, p0, Lcom/mimax/ai/CapabilityActivity;->rootStatus:Landroid/widget/TextView;

    const-string v1, "\u062c\u0627\u0631\u064d \u0637\u0644\u0628 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0645\u062f\u064a\u0631 Root..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/CapabilityActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/CapabilityActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/CapabilityActivity;Landroid/widget/Button;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 65
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 66
    return-void
.end method

.method synthetic lambda$onCreate$3$com-mimax-ai-CapabilityActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 76
    invoke-virtual {p0}, Lcom/mimax/ai/CapabilityActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 16
    .param p1, "state"    # Landroid/os/Bundle;

    .line 20
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v1

    invoke-static {v1}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v1

    .line 22
    .local v1, "theme":Lcom/mimax/ai/Theme;
    iget-boolean v2, v1, Lcom/mimax/ai/Theme;->dark:Z

    .line 23
    .local v2, "dark":Z
    iget v3, v1, Lcom/mimax/ai/Theme;->base:I

    .line 24
    .local v3, "bg":I
    iget v4, v1, Lcom/mimax/ai/Theme;->tx:I

    .line 25
    .local v4, "fg":I
    iget v5, v1, Lcom/mimax/ai/Theme;->mut:I

    .line 26
    .local v5, "muted":I
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/CapabilityActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 27
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/CapabilityActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 29
    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 30
    .local v6, "scroll":Landroid/widget/ScrollView;
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    .line 31
    iget-object v7, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 32
    iget-object v7, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    const/16 v8, 0x10

    invoke-direct {v0, v8}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v9

    const/16 v10, 0xc

    invoke-direct {v0, v10}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v8

    const/16 v11, 0x14

    invoke-direct {v0, v11}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v11

    invoke-virtual {v7, v9, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 33
    iget-object v7, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 34
    iget-object v7, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 36
    const-string v7, "Device Capability Manager"

    const/high16 v8, 0x41a80000    # 21.0f

    invoke-direct {v0, v7, v4, v8}, Lcom/mimax/ai/CapabilityActivity;->text(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v7

    .line 37
    .local v7, "title":Landroid/widget/TextView;
    iget-object v8, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    iget-object v8, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    const-string v9, "\u064a\u0641\u062d\u0635 \u0642\u062f\u0631\u0627\u062a Android \u0627\u0644\u0641\u0639\u0644\u064a\u0629 \u0648\u064a\u0639\u0631\u0636 \u0627\u0644\u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0645\u062a\u0648\u0627\u0641\u0642\u0629 \u0645\u0639 \u0627\u0644\u062c\u0647\u0627\u0632."

    const/high16 v10, 0x41500000    # 13.0f

    invoke-direct {v0, v9, v5, v10}, Lcom/mimax/ai/CapabilityActivity;->text(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 40
    invoke-static {}, Lcom/mimax/ai/DeviceCapabilities;->detect()Lcom/mimax/ai/DeviceCapabilities;

    move-result-object v8

    .line 41
    .local v8, "c":Lcom/mimax/ai/DeviceCapabilities;
    iget-boolean v9, v8, Lcom/mimax/ai/DeviceCapabilities;->appIs64Bit:Z

    if-eqz v9, :cond_0

    const-string v9, "64-bit"

    goto :goto_0

    :cond_0
    const-string v9, "32-bit"

    :goto_0
    const-string v10, "\u0645\u0639\u0645\u0627\u0631\u064a\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-direct {v0, v10, v9, v4, v5}, Lcom/mimax/ai/CapabilityActivity;->card(Ljava/lang/String;Ljava/lang/String;II)V

    .line 42
    const-string v9, "\u0642\u062f\u0631\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    invoke-virtual {v8}, Lcom/mimax/ai/DeviceCapabilities;->architectureLabel()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v9, v10, v4, v5}, Lcom/mimax/ai/CapabilityActivity;->card(Ljava/lang/String;Ljava/lang/String;II)V

    .line 43
    const-string v9, "ABI \u0627\u0644\u0645\u062f\u0639\u0648\u0645\u0629"

    invoke-virtual {v8}, Lcom/mimax/ai/DeviceCapabilities;->abiList()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v9, v10, v4, v5}, Lcom/mimax/ai/CapabilityActivity;->card(Ljava/lang/String;Ljava/lang/String;II)V

    .line 44
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v8, Lcom/mimax/ai/DeviceCapabilities;->release:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " (API "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v8, Lcom/mimax/ai/DeviceCapabilities;->sdkInt:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ")"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "\u0625\u0635\u062f\u0627\u0631 Android"

    invoke-direct {v0, v10, v9, v4, v5}, Lcom/mimax/ai/CapabilityActivity;->card(Ljava/lang/String;Ljava/lang/String;II)V

    .line 45
    invoke-virtual {v8, v0}, Lcom/mimax/ai/DeviceCapabilities;->adbEnabled(Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v9, "\u0645\u0641\u0639\u0651\u0644 \u0641\u064a \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    goto :goto_1

    :cond_1
    const-string v9, "\u063a\u064a\u0631 \u0645\u0641\u0639\u0651\u0644 \u0623\u0648 \u063a\u064a\u0631 \u0642\u0627\u0628\u0644 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    :goto_1
    const-string v10, "ADB Debugging"

    invoke-direct {v0, v10, v9, v4, v5}, Lcom/mimax/ai/CapabilityActivity;->card(Ljava/lang/String;Ljava/lang/String;II)V

    .line 46
    invoke-virtual {v8}, Lcom/mimax/ai/DeviceCapabilities;->suBinaryPresent()Z

    move-result v9

    if-eqz v9, :cond_2

    const-string v9, "\u062a\u0645 \u0627\u0644\u0639\u062b\u0648\u0631 \u0639\u0644\u0649 \u0645\u0644\u0641 su \u2014 \u0644\u0627 \u064a\u0639\u0646\u064a \u0630\u0644\u0643 \u0623\u0646 Root \u0645\u0645\u0646\u0648\u062d"

    goto :goto_2

    :cond_2
    const-string v9, "\u0644\u0645 \u064a\u064f\u0639\u062b\u0631 \u0639\u0644\u0649 \u0645\u0644\u0641 su \u0641\u064a \u0627\u0644\u0645\u0633\u0627\u0631\u0627\u062a \u0627\u0644\u0634\u0627\u0626\u0639\u0629"

    :goto_2
    const-string v10, "\u0648\u062c\u0648\u062f \u0645\u0644\u0641 su"

    invoke-direct {v0, v10, v9, v4, v5}, Lcom/mimax/ai/CapabilityActivity;->card(Ljava/lang/String;Ljava/lang/String;II)V

    .line 48
    const-string v9, "\u062d\u0627\u0644\u0629 Root: \u0644\u0645 \u064a\u062a\u0645 \u0637\u0644\u0628 \u0641\u062d\u0635 \u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0629 \u0628\u0639\u062f."

    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {v0, v9, v5, v10}, Lcom/mimax/ai/CapabilityActivity;->text(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lcom/mimax/ai/CapabilityActivity;->rootStatus:Landroid/widget/TextView;

    .line 49
    iget-object v9, v0, Lcom/mimax/ai/CapabilityActivity;->rootStatus:Landroid/widget/TextView;

    const/16 v10, 0xe

    invoke-direct {v0, v10}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v11

    const/16 v12, 0x8

    invoke-direct {v0, v12}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v13

    const/4 v14, 0x0

    invoke-virtual {v9, v14, v11, v14, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 50
    iget-object v9, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/mimax/ai/CapabilityActivity;->rootStatus:Landroid/widget/TextView;

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 53
    .local v9, "check":Landroid/widget/Button;
    const-string v11, "\u0641\u062d\u0635 \u0635\u0644\u0627\u062d\u064a\u0629 Root \u0627\u0644\u0622\u0646"

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 54
    invoke-virtual {v9, v14}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 55
    iget-object v11, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x30

    invoke-direct {v0, v15}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v15

    const/4 v14, -0x1

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    new-instance v11, Lcom/mimax/ai/CapabilityActivity$$ExternalSyntheticLambda2;

    invoke-direct {v11, v0, v9}, Lcom/mimax/ai/CapabilityActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/CapabilityActivity;Landroid/widget/Button;)V

    invoke-virtual {v9, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    const-string v11, "\u0645\u0644\u0627\u062d\u0638\u0629: \u062e\u064a\u0627\u0631\u0627\u062a \u0627\u0644\u0645\u0637\u0648\u0631 \u0644\u0627 \u062a\u0645\u0646\u062d Root. \u064a\u0645\u0643\u0646 \u0625\u0638\u0647\u0627\u0631 \u0623\u0642\u0633\u0627\u0645 ADB \u064a\u062f\u0648\u064a\u0627\u064b\u060c \u0644\u0643\u0646 \u062a\u0646\u0641\u064a\u0630\u0647\u0627 \u064a\u062d\u062a\u0627\u062c \u062a\u0641\u0639\u064a\u0644 USB/Wireless Debugging \u0648\u0625\u062a\u0645\u0627\u0645 \u0627\u0642\u062a\u0631\u0627\u0646 Android \u0639\u0646\u062f \u0627\u0644\u0637\u0644\u0628."

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v11, v5, v13}, Lcom/mimax/ai/CapabilityActivity;->text(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v11

    .line 69
    .local v11, "note":Landroid/widget/TextView;
    invoke-direct {v0, v10}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v12}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v11, v13, v10, v13, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 70
    iget-object v10, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    new-instance v10, Landroid/widget/Button;

    invoke-direct {v10, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 73
    .local v10, "back":Landroid/widget/Button;
    const-string v12, "\u0627\u0644\u0639\u0648\u062f\u0629"

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 74
    const/4 v12, 0x0

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 75
    iget-object v12, v0, Lcom/mimax/ai/CapabilityActivity;->content:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x2e

    invoke-direct {v0, v15}, Lcom/mimax/ai/CapabilityActivity;->dp(I)I

    move-result v15

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v12, Lcom/mimax/ai/CapabilityActivity$$ExternalSyntheticLambda3;

    invoke-direct {v12, v0}, Lcom/mimax/ai/CapabilityActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/CapabilityActivity;)V

    invoke-virtual {v10, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    invoke-virtual {v0, v6}, Lcom/mimax/ai/CapabilityActivity;->setContentView(Landroid/view/View;)V

    .line 78
    return-void
.end method
