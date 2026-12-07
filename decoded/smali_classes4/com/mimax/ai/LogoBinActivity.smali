.class public final Lcom/mimax/ai/LogoBinActivity;
.super Landroid/app/Activity;
.source "LogoBinActivity.java"


# static fields
.field private static final PICK_REPLACEMENT:I = 0x24b9

.field private static final PICK_SOURCE:I = 0x24b8


# instance fields
.field private volatile busy:Z

.field private pendingName:Ljava/lang/String;

.field private project:Ljava/io/File;

.field private rows:Landroid/widget/LinearLayout;

.field private source:Ljava/io/File;

.field private status:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$B2FD4i-8oCgFFlVS0BWakoaA6zY(Lcom/mimax/ai/LogoBinActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->extract()V

    return-void
.end method

.method public static synthetic $r8$lambda$LPj0Ng_k-kxDn_SIJOkxCPnEokE(Lcom/mimax/ai/LogoBinActivity;)V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public static synthetic $r8$lambda$OA1lKlnpHGCy68ydBjM-YT3qdKg(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rCrvqYtQVArENrmpieGmBoRry8k(Lcom/mimax/ai/LogoBinActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->repack()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private base(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 66
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 67
    .local v0, "i":I
    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    return-object v1
.end method

.method private buildUi()V
    .locals 9

    .line 83
    const v0, -0xd0b09

    .local v0, "bg":I
    const v1, -0xe8ded3

    .line 84
    .local v1, "fg":I
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const v3, -0xe8ded3

    invoke-virtual {v2, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 85
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 86
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    .local v2, "root":Landroid/widget/LinearLayout;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 88
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 89
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 90
    const-string v5, "\u0645\u062d\u0631\u0631 \u0635\u0648\u0631 MediaTek logo.bin"

    const/16 v6, 0x14

    invoke-direct {p0, v5, v6, v1}, Lcom/mimax/ai/LogoBinActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    const-string v5, "\u0641\u0643 \u062d\u0642\u064a\u0642\u064a \u0625\u0644\u0649 \u0645\u062c\u0644\u062f\u060c \u0645\u0639\u0627\u064a\u0646\u0629 PNG\u060c \u0627\u0633\u062a\u0628\u062f\u0627\u0644 \u0627\u0644\u0635\u0648\u0631\u060c \u062b\u0645 \u0625\u0639\u0627\u062f\u0629 \u062a\u062c\u0645\u064a\u0639 \u0645\u0644\u0641 \u062c\u062f\u064a\u062f \u062f\u0648\u0646 \u0644\u0645\u0633 \u0627\u0644\u0623\u0635\u0644."

    invoke-direct {p0, v5, v4, v1}, Lcom/mimax/ai/LogoBinActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    const-string v5, "\u062c\u0627\u0631\u064d \u0641\u062d\u0635 \u0627\u0644\u0645\u0644\u0641\u2026"

    invoke-direct {p0, v5, v4, v1}, Lcom/mimax/ai/LogoBinActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/mimax/ai/LogoBinActivity;->status:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/mimax/ai/LogoBinActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    new-instance v4, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/LogoBinActivity;)V

    const-string v5, "\u0641\u0643 \u0627\u0644\u0635\u0648\u0631 \u0625\u0644\u0649 \u0645\u062c\u0644\u062f \u0627\u0644\u0645\u0634\u0631\u0648\u0639"

    invoke-direct {p0, v5, v4}, Lcom/mimax/ai/LogoBinActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    new-instance v4, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/LogoBinActivity;)V

    const-string v5, "\u0625\u0639\u0627\u062f\u0629 \u062a\u062c\u0645\u064a\u0639 logo.bin \u0645\u0646 \u0627\u0644\u062a\u0639\u062f\u064a\u0644\u0627\u062a"

    invoke-direct {p0, v5, v4}, Lcom/mimax/ai/LogoBinActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 96
    .local v4, "scroll":Landroid/widget/ScrollView;
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/mimax/ai/LogoBinActivity;->rows:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/mimax/ai/LogoBinActivity;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    iget-object v3, p0, Lcom/mimax/ai/LogoBinActivity;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v3, v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v3, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/LogoBinActivity;)V

    const-string v5, "\u0625\u063a\u0644\u0627\u0642"

    invoke-direct {p0, v5, v3}, Lcom/mimax/ai/LogoBinActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    invoke-virtual {p0, v2}, Lcom/mimax/ai/LogoBinActivity;->setContentView(Landroid/view/View;)V

    .line 100
    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .locals 2
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "action"    # Ljava/lang/Runnable;

    .line 78
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 79
    new-instance v1, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p2}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda10;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 38
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private extract()V
    .locals 3

    .line 116
    iget-boolean v0, p0, Lcom/mimax/ai/LogoBinActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 117
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/LogoBinActivity;->busy:Z

    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u062c\u0627\u0631\u064d \u0641\u0643 \u0635\u0648\u0631 logo.bin\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/LogoBinActivity;)V

    const-string v2, "LogoBinExtract"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 126
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 127
    return-void
.end method

.method private inspectAndRender()V
    .locals 3

    .line 103
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/LogoBinActivity;)V

    const-string v2, "LogoBinInspect"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 113
    return-void
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0
    .param p0, "action"    # Ljava/lang/Runnable;
    .param p1, "v"    # Landroid/view/View;

    .line 79
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$renderProject$5(Ljava/io/File;Ljava/lang/String;)Z
    .locals 2
    .param p0, "dir"    # Ljava/io/File;
    .param p1, "name"    # Ljava/lang/String;

    .line 135
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$renderProject$7(Ljava/io/File;Ljava/lang/String;)Z
    .locals 2
    .param p0, "dir"    # Ljava/io/File;
    .param p1, "name"    # Ljava/lang/String;

    .line 156
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".raw.z"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private pickReplacement()V
    .locals 2

    .line 172
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 173
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 174
    const/16 v1, 0x24b9

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/LogoBinActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 175
    return-void
.end method

.method private pickSource()V
    .locals 2

    .line 60
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 61
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 62
    const/16 v1, 0x24b8

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/LogoBinActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 63
    return-void
.end method

.method private renderProject()V
    .locals 15

    .line 130
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 131
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    invoke-static {v0}, Lcom/mimax/ai/engine/LogoBin;->isProject(Ljava/io/File;)Z

    move-result v0

    const v1, -0xac9d8d

    if-nez v0, :cond_0

    .line 132
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->rows:Landroid/widget/LinearLayout;

    const-string v2, "\u0644\u0645 \u064a\u062a\u0645 \u0641\u0643 \u0627\u0644\u0645\u0644\u0641 \u0628\u0639\u062f. \u0627\u0636\u063a\u0637 \u0632\u0631 \u0641\u0643 \u0627\u0644\u0635\u0648\u0631 \u0644\u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f \u0642\u0627\u0628\u0644 \u0644\u0644\u062a\u0639\u062f\u064a\u0644."

    const/16 v3, 0xd

    invoke-direct {p0, v2, v3, v1}, Lcom/mimax/ai/LogoBinActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    return-void

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    new-instance v2, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    .line 136
    .local v0, "files":[Ljava/io/File;
    const/4 v2, 0x0

    if-nez v0, :cond_1

    new-array v0, v2, [Ljava/io/File;

    .line 137
    :cond_1
    new-instance v3, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda6;

    invoke-direct {v3}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v3}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 138
    array-length v3, v0

    const/16 v4, 0xc

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/mimax/ai/LogoBinActivity;->rows:Landroid/widget/LinearLayout;

    const-string v5, "\u0644\u0645 \u062a\u064f\u0643\u062a\u0634\u0641 \u0623\u0628\u0639\u0627\u062f \u0645\u0639\u0631\u0648\u0641\u0629 \u0644\u0625\u0637\u0627\u0631\u0627\u062a PNG. \u0645\u0644\u0641\u0627\u062a raw.z \u0627\u0644\u0623\u0635\u0644\u064a\u0629 \u0645\u062d\u0641\u0648\u0638\u0629 \u0648\u064a\u0645\u0643\u0646 \u0625\u0639\u0627\u062f\u0629 \u062a\u062c\u0645\u064a\u0639\u0647\u0627 \u062f\u0648\u0646 \u0641\u0642\u062f."

    const v6, -0x75b500

    invoke-direct {p0, v5, v4, v6}, Lcom/mimax/ai/LogoBinActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    :cond_2
    array-length v3, v0

    move v5, v2

    :goto_0
    if-ge v5, v3, :cond_4

    aget-object v6, v0, v5

    .line 140
    .local v6, "f":Ljava/io/File;
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 141
    .local v7, "card":Landroid/widget/LinearLayout;
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 142
    const/16 v9, 0x8

    invoke-direct {p0, v9}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x6

    invoke-direct {p0, v11}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v12

    invoke-direct {p0, v9}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v13

    invoke-direct {p0, v11}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v11

    invoke-virtual {v7, v10, v12, v13, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 143
    const/4 v10, -0x1

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 144
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    const v12, -0xe8ded3

    invoke-direct {p0, v11, v4, v12}, Lcom/mimax/ai/LogoBinActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v11

    .local v11, "name":Landroid/widget/TextView;
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 146
    .local v12, "preview":Landroid/widget/ImageView;
    invoke-virtual {v12, v8}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 147
    const/16 v8, 0xbe

    invoke-direct {p0, v8}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 148
    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 149
    invoke-direct {p0, v6}, Lcom/mimax/ai/LogoBinActivity;->thumbnail(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v13

    .line 150
    .local v13, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v13, :cond_3

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 151
    :cond_3
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v8

    invoke-direct {v14, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v8, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda7;

    invoke-direct {v8, p0, v6}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/LogoBinActivity;Ljava/io/File;)V

    const-string v14, "\u0627\u0633\u062a\u0628\u062f\u0627\u0644 \u0647\u0630\u0647 \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-direct {p0, v14, v8}, Lcom/mimax/ai/LogoBinActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v8, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 154
    .local v8, "lp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct {p0, v9}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v9, p0, Lcom/mimax/ai/LogoBinActivity;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    .end local v6    # "f":Ljava/io/File;
    .end local v7    # "card":Landroid/widget/LinearLayout;
    .end local v8    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v11    # "name":Landroid/widget/TextView;
    .end local v12    # "preview":Landroid/widget/ImageView;
    .end local v13    # "bitmap":Landroid/graphics/Bitmap;
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 156
    :cond_4
    iget-object v3, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    new-instance v4, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda8;

    invoke-direct {v4}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {v3, v4}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v3

    .line 157
    .local v3, "raw":[Ljava/io/File;
    iget-object v4, p0, Lcom/mimax/ai/LogoBinActivity;->rows:Landroid/widget/LinearLayout;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0625\u0637\u0627\u0631\u0627\u062a \u0645\u062d\u0641\u0648\u0638\u0629 \u062e\u0627\u0645\u0627\u064b: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v3, :cond_5

    goto :goto_1

    :cond_5
    array-length v2, v3

    :goto_1
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " \u2014 \u062a\u064f\u0633\u062a\u062e\u062f\u0645 \u062a\u0644\u0642\u0627\u0626\u064a\u0627\u064b \u0639\u0646\u062f \u0639\u062f\u0645 \u0648\u062c\u0648\u062f PNG \u0628\u062f\u064a\u0644 \u0644\u0644\u0625\u0637\u0627\u0631."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    invoke-direct {p0, v2, v5, v1}, Lcom/mimax/ai/LogoBinActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    return-void
.end method

.method private repack()V
    .locals 6

    .line 227
    iget-boolean v0, p0, Lcom/mimax/ai/LogoBinActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    invoke-static {v0}, Lcom/mimax/ai/engine/LogoBin;->isProject(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u0641\u0643 \u0627\u0644\u0645\u0644\u0641 \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v0}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 229
    :cond_1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_edited.bin"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 230
    .local v0, "output":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    .line 231
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mimax/ai/LogoBinActivity;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_edited_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".bin"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v1

    .line 232
    :cond_2
    move-object v1, v0

    .line 233
    .local v1, "target":Ljava/io/File;
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u0625\u0639\u0627\u062f\u0629 \u062a\u062c\u0645\u064a\u0639 logo.bin"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0633\u064a\u064f\u0646\u0634\u0623 \u0645\u0644\u0641 \u062c\u062f\u064a\u062f \u0645\u0646 \u0627\u0644\u0635\u0648\u0631 \u0627\u0644\u0645\u0639\u062f\u0651\u0644\u0629 \u0648\u0627\u0644\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062e\u0627\u0645 \u0627\u0644\u0645\u062d\u0641\u0648\u0638\u0629.\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 234
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n\u062a\u0623\u0643\u062f \u0645\u0646 \u0623\u0646 \u0623\u0628\u0639\u0627\u062f \u0627\u0644\u0635\u0648\u0631 \u0648\u062a\u0646\u0633\u064a\u0642 \u0627\u0644\u0623\u0644\u0648\u0627\u0646 \u0645\u062a\u0648\u0627\u0641\u0642\u0627\u0646 \u0645\u0639 \u062c\u0647\u0627\u0632\u0643."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 236
    const-string v3, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, v1}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/LogoBinActivity;Ljava/io/File;)V

    const-string v4, "\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0645\u064a\u0639"

    invoke-virtual {v2, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 248
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 249
    return-void
.end method

.method private setSource(Ljava/io/File;)V
    .locals 4
    .param p1, "file"    # Ljava/io/File;

    .line 50
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/mimax/ai/engine/LogoBin;->looksLike(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    iput-object p1, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    .line 55
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->base(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_logo_project"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    .line 56
    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->inspectAndRender()V

    .line 57
    return-void

    .line 51
    :cond_1
    :goto_0
    const-string v0, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0645\u062d\u062f\u062f \u0644\u064a\u0633 \u0645\u0644\u0641 MediaTek logo.bin \u0635\u0627\u0644\u062d\u0627\u064b"

    invoke-direct {p0, v0}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 5
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "size"    # I
    .param p3, "color"    # I

    .line 71
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 72
    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 73
    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mimax/ai/LogoBinActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 74
    return-object v0
.end method

.method private thumbnail(Ljava/io/File;)Landroid/graphics/Bitmap;
    .locals 4
    .param p1, "f"    # Ljava/io/File;

    .line 162
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .local v0, "o":Landroid/graphics/BitmapFactory$Options;
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 163
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 164
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v1, :cond_3

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v1, :cond_0

    goto :goto_2

    .line 165
    :cond_0
    const/4 v1, 0x1

    .line 166
    .local v1, "sample":I
    :goto_0
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v2, v1

    const/16 v3, 0x384

    if-gt v2, v3, :cond_2

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v2, v1

    if-le v2, v3, :cond_1

    goto :goto_1

    .line 167
    :cond_1
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .local v2, "d":Landroid/graphics/BitmapFactory$Options;
    iput v1, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 168
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    return-object v3

    .line 166
    .end local v2    # "d":Landroid/graphics/BitmapFactory$Options;
    :cond_2
    :goto_1
    mul-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 164
    .end local v1    # "sample":I
    :cond_3
    :goto_2
    const/4 v1, 0x0

    return-object v1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 39
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$extract$3$com-mimax-ai-LogoBinActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "msg"    # Ljava/lang/String;

    .line 125
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/LogoBinActivity;->busy:Z

    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->renderProject()V

    return-void
.end method

.method synthetic lambda$extract$4$com-mimax-ai-LogoBinActivity()V
    .locals 5

    .line 121
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    const-string v2, "bgrale"

    new-instance v3, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v3}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/mimax/ai/engine/LogoBin;->extract(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)Ljava/io/File;

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0627\u0643\u062a\u0645\u0644 \u0627\u0644\u0641\u0643 \u0625\u0644\u0649: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    .local v0, "result":Ljava/lang/String;
    goto :goto_0

    .end local v0    # "result":Ljava/lang/String;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u0641\u0643: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 124
    .local v0, "result":Ljava/lang/String;
    :goto_0
    move-object v1, v0

    .line 125
    .local v1, "msg":Ljava/lang/String;
    new-instance v2, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v1}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/LogoBinActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/LogoBinActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 126
    return-void
.end method

.method synthetic lambda$inspectAndRender$1$com-mimax-ai-LogoBinActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "msg"    # Ljava/lang/String;

    .line 111
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->renderProject()V

    return-void
.end method

.method synthetic lambda$inspectAndRender$2$com-mimax-ai-LogoBinActivity()V
    .locals 4

    .line 106
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    invoke-static {v0}, Lcom/mimax/ai/engine/LogoBin;->inspect(Ljava/io/File;)Lcom/mimax/ai/engine/LogoBin$Info;

    move-result-object v0

    .line 107
    .local v0, "i":Lcom/mimax/ai/engine/LogoBin$Info;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0639\u062f\u062f \u0627\u0644\u0635\u0648\u0631: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v0, Lcom/mimax/ai/engine/LogoBin$Info;->count:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2022 \u062d\u062c\u0645 \u062c\u062f\u0648\u0644 \u0627\u0644\u0635\u0648\u0631: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/mimax/ai/engine/LogoBin$Info;->blockSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0628\u0627\u064a\u062a \u2022 \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/LogoBinActivity;->source:Ljava/io/File;

    .line 108
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0628\u0627\u064a\u062a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 109
    .local v0, "info":Ljava/lang/String;
    goto :goto_0

    .end local v0    # "info":Ljava/lang/String;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 110
    .local v0, "info":Ljava/lang/String;
    :goto_0
    move-object v1, v0

    .line 111
    .local v1, "msg":Ljava/lang/String;
    new-instance v2, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v1}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/LogoBinActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/LogoBinActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 112
    return-void
.end method

.method synthetic lambda$renderProject$6$com-mimax-ai-LogoBinActivity(Ljava/io/File;)V
    .locals 1
    .param p1, "f"    # Ljava/io/File;

    .line 152
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->pendingName:Ljava/lang/String;

    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->pickReplacement()V

    return-void
.end method

.method synthetic lambda$repack$10$com-mimax-ai-LogoBinActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "target"    # Ljava/io/File;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 237
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/LogoBinActivity;->busy:Z

    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u062c\u0627\u0631\u064d \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0645\u064a\u0639 \u0648\u0627\u0644\u062a\u062d\u0642\u0642\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/LogoBinActivity;Ljava/io/File;)V

    const-string v2, "LogoBinRepack"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 247
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 248
    return-void
.end method

.method synthetic lambda$repack$8$com-mimax-ai-LogoBinActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "result"    # Ljava/lang/String;

    .line 246
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/LogoBinActivity;->busy:Z

    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0, p1}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$repack$9$com-mimax-ai-LogoBinActivity(Ljava/io/File;)V
    .locals 3
    .param p1, "target"    # Ljava/io/File;

    .line 241
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    invoke-static {v0, p1}, Lcom/mimax/ai/engine/LogoBin;->repack(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    .line 242
    invoke-static {p1}, Lcom/mimax/ai/engine/LogoBin;->inspect(Ljava/io/File;)Lcom/mimax/ai/engine/LogoBin$Info;

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0646\u062c\u062d\u062a \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0645\u064a\u0639 \u0648\u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u062a\u0631\u0648\u064a\u0633\u0629. \u0627\u0644\u0646\u0627\u062a\u062c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 244
    .local v0, "msg":Ljava/lang/String;
    goto :goto_0

    .end local v0    # "msg":Ljava/lang/String;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644\u062a \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0645\u064a\u0639: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 245
    .local v0, "msg":Ljava/lang/String;
    :goto_0
    move-object v1, v0

    .line 246
    .local v1, "result":Ljava/lang/String;
    new-instance v2, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v1}, Lcom/mimax/ai/LogoBinActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/LogoBinActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/LogoBinActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 247
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 11
    .param p1, "request"    # I
    .param p2, "result"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 178
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 179
    const/4 v0, -0x1

    if-ne p2, v0, :cond_15

    if-eqz p3, :cond_15

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_b

    .line 180
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 181
    .local v1, "uri":Landroid/net/Uri;
    const/16 v2, 0x24b8

    const/4 v3, 0x0

    if-ne p1, v2, :cond_6

    .line 182
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "selected-logo-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".bin"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 183
    .local v2, "imported":Ljava/io/File;
    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    .local v4, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 185
    .local v5, "out":Ljava/io/FileOutputStream;
    if-eqz v4, :cond_3

    .line 186
    const/high16 v6, 0x10000

    :try_start_2
    new-array v6, v6, [B

    .line 187
    .local v6, "b":[B
    :goto_0
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    move v8, v7

    .local v8, "n":I
    if-eq v7, v0, :cond_1

    invoke-virtual {v5, v6, v3, v8}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 188
    :cond_1
    invoke-static {v2}, Lcom/mimax/ai/engine/LogoBin;->looksLike(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 189
    invoke-direct {p0, v2}, Lcom/mimax/ai/LogoBinActivity;->setSource(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 190
    .end local v6    # "b":[B
    .end local v8    # "n":I
    :try_start_3
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v5    # "out":Ljava/io/FileOutputStream;
    if-eqz v4, :cond_5

    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_4

    .line 188
    .restart local v5    # "out":Ljava/io/FileOutputStream;
    .restart local v6    # "b":[B
    .restart local v8    # "n":I
    :cond_2
    :try_start_5
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u062a\u0648\u0642\u064a\u0639 MediaTek LOGO \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "imported":Ljava/io/File;
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v5    # "out":Ljava/io/FileOutputStream;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    throw v0

    .line 183
    .end local v6    # "b":[B
    .end local v8    # "n":I
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "imported":Ljava/io/File;
    .restart local v4    # "in":Ljava/io/InputStream;
    .restart local v5    # "out":Ljava/io/FileOutputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 185
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0645\u062d\u062f\u062f"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "imported":Ljava/io/File;
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v5    # "out":Ljava/io/FileOutputStream;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 183
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "imported":Ljava/io/File;
    .restart local v4    # "in":Ljava/io/InputStream;
    .restart local v5    # "out":Ljava/io/FileOutputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :goto_1
    :try_start_6
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    :try_start_7
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "imported":Ljava/io/File;
    .end local v4    # "in":Ljava/io/InputStream;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :goto_2
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v5    # "out":Ljava/io/FileOutputStream;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "imported":Ljava/io/File;
    .restart local v4    # "in":Ljava/io/InputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catchall_2
    move-exception v0

    if-eqz v4, :cond_4

    :try_start_8
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v3

    :try_start_9
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "imported":Ljava/io/File;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :cond_4
    :goto_3
    throw v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 190
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "imported":Ljava/io/File;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d logo.bin: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    .line 191
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_5
    :goto_4
    return-void

    .line 193
    .end local v2    # "imported":Ljava/io/File;
    :cond_6
    const/16 v2, 0x24b9

    if-ne p1, v2, :cond_14

    iget-object v2, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcom/mimax/ai/LogoBinActivity;->pendingName:Ljava/lang/String;

    if-nez v2, :cond_7

    goto/16 :goto_a

    .line 194
    :cond_7
    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    iget-object v5, p0, Lcom/mimax/ai/LogoBinActivity;->pendingName:Ljava/lang/String;

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 195
    .local v2, "target":Ljava/io/File;
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/mimax/ai/LogoBinActivity;->pendingName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".pending"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 196
    .local v4, "temp":Ljava/io/File;
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/mimax/ai/LogoBinActivity;->project:Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/mimax/ai/LogoBinActivity;->pendingName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".previous"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 197
    .local v5, "backup":Ljava/io/File;
    :try_start_a
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v6
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    .line 198
    .local v6, "in":Ljava/io/InputStream;
    :try_start_b
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 199
    .local v7, "out":Ljava/io/FileOutputStream;
    if-eqz v6, :cond_12

    .line 200
    const v8, 0x8000

    :try_start_c
    new-array v8, v8, [B

    .line 201
    .local v8, "b":[B
    :goto_5
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    move v10, v9

    .local v10, "n":I
    if-eq v9, v0, :cond_8

    invoke-virtual {v7, v8, v3, v10}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    goto :goto_5

    .line 202
    .end local v8    # "b":[B
    .end local v10    # "n":I
    :cond_8
    :try_start_d
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .end local v7    # "out":Ljava/io/FileOutputStream;
    if-eqz v6, :cond_9

    :try_start_e
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1

    .line 203
    .end local v6    # "in":Ljava/io/InputStream;
    :cond_9
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .local v0, "original":Landroid/graphics/BitmapFactory$Options;
    const/4 v3, 0x1

    iput-boolean v3, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 204
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 205
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .local v6, "replacement":Landroid/graphics/BitmapFactory$Options;
    iput-boolean v3, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 206
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 207
    iget v3, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v3, :cond_11

    iget v3, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v3, :cond_a

    goto/16 :goto_6

    .line 210
    :cond_a
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v3, :cond_c

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-ne v3, v7, :cond_b

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-eq v3, v7, :cond_c

    .line 211
    :cond_b
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 212
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0623\u0628\u0639\u0627\u062f \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u062c\u062f\u064a\u062f\u0629 \u0645\u062e\u062a\u0644\u0641\u0629. \u064a\u062c\u0628 \u0623\u0646 \u062a\u0643\u0648\u0646 "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v7, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "\u00d7"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v7, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " \u0628\u0643\u0633\u0644 \u0644\u0644\u062d\u0641\u0627\u0638 \u0639\u0644\u0649 \u062a\u0648\u0627\u0641\u0642 \u0625\u0637\u0627\u0631 \u0627\u0644\u0625\u0642\u0644\u0627\u0639."

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    .line 213
    return-void

    .line 215
    :cond_c
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 216
    :cond_d
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v2, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_e

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    const-string v3, "\u062a\u0639\u0630\u0631 \u062d\u0641\u0638 \u0646\u0633\u062e\u0629 \u0645\u0646 \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u0623\u0635\u0644\u064a\u0629"

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 217
    :cond_e
    invoke-virtual {v4, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_10

    .line 218
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-virtual {v5, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 219
    :cond_f
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    const-string v3, "\u062a\u0639\u0630\u0631 \u0627\u0639\u062a\u0645\u0627\u062f \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u062c\u062f\u064a\u062f\u0629\u061b \u062a\u0645\u062a \u0645\u062d\u0627\u0648\u0644\u0629 \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0623\u0635\u0644"

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 221
    :cond_10
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062a\u0645 \u0627\u0633\u062a\u0628\u062f\u0627\u0644 "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v7, p0, Lcom/mimax/ai/LogoBinActivity;->pendingName:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " \u062f\u0627\u062e\u0644 \u0645\u062c\u0644\u062f \u0627\u0644\u0645\u0634\u0631\u0648\u0639"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    .line 223
    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->renderProject()V

    .line 224
    return-void

    .line 208
    :cond_11
    :goto_6
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    const-string v3, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0645\u062e\u062a\u0627\u0631 \u0644\u064a\u0633 \u0635\u0648\u0631\u0629 \u0642\u0627\u0628\u0644\u0629 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 197
    .end local v0    # "original":Landroid/graphics/BitmapFactory$Options;
    .local v6, "in":Ljava/io/InputStream;
    .restart local v7    # "out":Ljava/io/FileOutputStream;
    :catchall_4
    move-exception v0

    goto :goto_7

    .line 199
    :cond_12
    :try_start_f
    new-instance v0, Ljava/lang/Exception;

    const-string v3, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0635\u0648\u0631\u0629 \u0627\u0644\u0645\u062e\u062a\u0627\u0631\u0629"

    invoke-direct {v0, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "target":Ljava/io/File;
    .end local v4    # "temp":Ljava/io/File;
    .end local v5    # "backup":Ljava/io/File;
    .end local v6    # "in":Ljava/io/InputStream;
    .end local v7    # "out":Ljava/io/FileOutputStream;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 197
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "target":Ljava/io/File;
    .restart local v4    # "temp":Ljava/io/File;
    .restart local v5    # "backup":Ljava/io/File;
    .restart local v6    # "in":Ljava/io/InputStream;
    .restart local v7    # "out":Ljava/io/FileOutputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :goto_7
    :try_start_10
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception v3

    :try_start_11
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "target":Ljava/io/File;
    .end local v4    # "temp":Ljava/io/File;
    .end local v5    # "backup":Ljava/io/File;
    .end local v6    # "in":Ljava/io/InputStream;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :goto_8
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .end local v7    # "out":Ljava/io/FileOutputStream;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "target":Ljava/io/File;
    .restart local v4    # "temp":Ljava/io/File;
    .restart local v5    # "backup":Ljava/io/File;
    .restart local v6    # "in":Ljava/io/InputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catchall_6
    move-exception v0

    if-eqz v6, :cond_13

    :try_start_12
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    goto :goto_9

    :catchall_7
    move-exception v3

    :try_start_13
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "target":Ljava/io/File;
    .end local v4    # "temp":Ljava/io/File;
    .end local v5    # "backup":Ljava/io/File;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :cond_13
    :goto_9
    throw v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_1

    .line 202
    .end local v6    # "in":Ljava/io/InputStream;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "target":Ljava/io/File;
    .restart local v4    # "temp":Ljava/io/File;
    .restart local v5    # "backup":Ljava/io/File;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catch_1
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0641\u0634\u0644 \u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0627\u0644\u0635\u0648\u0631\u0629: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mimax/ai/LogoBinActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 193
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "target":Ljava/io/File;
    .end local v4    # "temp":Ljava/io/File;
    .end local v5    # "backup":Ljava/io/File;
    :cond_14
    :goto_a
    return-void

    .line 179
    .end local v1    # "uri":Landroid/net/Uri;
    :cond_15
    :goto_b
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "state"    # Landroid/os/Bundle;

    .line 42
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 43
    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->buildUi()V

    .line 44
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/mimax/ai/LogoBinActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "file_path"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 45
    .local v0, "path":Ljava/lang/String;
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 46
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/mimax/ai/LogoBinActivity;->setSource(Ljava/io/File;)V

    goto :goto_2

    .line 45
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/mimax/ai/LogoBinActivity;->pickSource()V

    .line 47
    :goto_2
    return-void
.end method
