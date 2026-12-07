.class public Lcom/mimax/ai/LanguagePackActivity;
.super Landroid/app/Activity;
.source "LanguagePackActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private choose(Ljava/lang/String;)V
    .locals 2
    .param p1, "language"    # Ljava/lang/String;

    .line 41
    const-string v0, "app_language"

    invoke-static {v0, p1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-static {}, Lcom/mimax/ai/L10n;->clearCache()V

    .line 43
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 44
    .local v0, "i":Landroid/content/Intent;
    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 45
    invoke-virtual {p0, v0}, Lcom/mimax/ai/LanguagePackActivity;->startActivity(Landroid/content/Intent;)V

    .line 46
    invoke-virtual {p0}, Lcom/mimax/ai/LanguagePackActivity;->finish()V

    .line 47
    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 12
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/LanguagePackActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-mimax-ai-LanguagePackActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 29
    const-string v0, "ar"

    invoke-direct {p0, v0}, Lcom/mimax/ai/LanguagePackActivity;->choose(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-LanguagePackActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 31
    const-string v0, "en"

    invoke-direct {p0, v0}, Lcom/mimax/ai/LanguagePackActivity;->choose(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-LanguagePackActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 33
    invoke-virtual {p0}, Lcom/mimax/ai/LanguagePackActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "state"    # Landroid/os/Bundle;

    .line 14
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 15
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    .line 16
    .local v0, "theme":Lcom/mimax/ai/Theme;
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 17
    .local v1, "page":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 18
    const/16 v2, 0x12

    invoke-direct {p0, v2}, Lcom/mimax/ai/LanguagePackActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/mimax/ai/LanguagePackActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mimax/ai/LanguagePackActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/mimax/ai/LanguagePackActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 19
    iget v2, v0, Lcom/mimax/ai/Theme;->base:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 20
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 21
    .local v2, "title":Landroid/widget/TextView;
    const-string v3, "\u0644\u063a\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 / App language"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    iget v3, v0, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 23
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 24
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 25
    .local v3, "info":Landroid/widget/TextView;
    const-string v4, "\u0627\u062e\u062a\u0631 \u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0623\u0648 English. \u064a\u062a\u0637\u0644\u0628 \u0647\u0630\u0627 \u0627\u0644\u062e\u064a\u0627\u0631 \u062a\u062b\u0628\u064a\u062a \u0625\u0636\u0627\u0641\u0629 \u062d\u0632\u0645\u0629 \u0627\u0644\u0644\u063a\u0627\u062a."

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    iget v4, v0, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/mimax/ai/LanguagePackActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/mimax/ai/LanguagePackActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v4, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 27
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 28
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v4, "ar":Landroid/widget/Button;
    const-string v5, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 29
    new-instance v5, Lcom/mimax/ai/LanguagePackActivity$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lcom/mimax/ai/LanguagePackActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/LanguagePackActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 30
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v5, "en":Landroid/widget/Button;
    const-string v7, "English"

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 31
    new-instance v7, Lcom/mimax/ai/LanguagePackActivity$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0}, Lcom/mimax/ai/LanguagePackActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/LanguagePackActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v7, "back":Landroid/widget/Button;
    const-string v8, "\u0631\u062c\u0648\u0639 / Back"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 33
    new-instance v8, Lcom/mimax/ai/LanguagePackActivity$$ExternalSyntheticLambda2;

    invoke-direct {v8, p0}, Lcom/mimax/ai/LanguagePackActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/LanguagePackActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 34
    invoke-static {p0}, Lcom/mimax/ai/L10n;->packInstalled(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 35
    invoke-virtual {v4, v6}, Landroid/widget/Button;->setEnabled(Z)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setEnabled(Z)V

    .line 36
    const-string v6, "\u062d\u0632\u0645\u0629 \u0627\u0644\u0644\u063a\u0627\u062a \u063a\u064a\u0631 \u0645\u062b\u0628\u062a\u0629. \u062b\u0628\u0651\u062a language_ar_en.mt1 \u0623\u0648\u0644\u0627\u064b."

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    :cond_0
    invoke-virtual {p0, v1}, Lcom/mimax/ai/LanguagePackActivity;->setContentView(Landroid/view/View;)V

    .line 39
    return-void
.end method
