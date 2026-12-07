.class public Lcom/mimax/ai/ExtensionRecoveryActivity;
.super Landroid/app/Activity;
.source "ExtensionRecoveryActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private deleteTree(Ljava/io/File;)Z
    .locals 6
    .param p1, "file"    # Ljava/io/File;

    .line 101
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 102
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 103
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 104
    .local v0, "children":[Ljava/io/File;
    if-eqz v0, :cond_2

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .local v4, "child":Ljava/io/File;
    invoke-direct {p0, v4}, Lcom/mimax/ai/ExtensionRecoveryActivity;->deleteTree(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_1

    return v2

    .end local v4    # "child":Ljava/io/File;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 106
    .end local v0    # "children":[Ljava/io/File;
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    return v0
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 12
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionRecoveryActivity;->getResources()Landroid/content/res/Resources;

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
.method synthetic lambda$onCreate$0$com-mimax-ai-ExtensionRecoveryActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 7
    .param p1, "detail"    # Landroid/widget/TextView;
    .param p2, "v"    # Landroid/view/View;

    .line 34
    invoke-static {p0}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 35
    .local v0, "root":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 36
    .local v1, "dirs":[Ljava/io/File;
    if-eqz v1, :cond_1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .local v5, "d":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6, v3}, Lcom/mimax/ai/ExtensionState;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .end local v5    # "d":Ljava/io/File;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 37
    :cond_1
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearRecovery(Landroid/content/Context;)V

    .line 38
    const-string v2, "\u062a\u0645 \u062a\u0639\u0637\u064a\u0644 \u062c\u0645\u064a\u0639 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a. \u064a\u0645\u0643\u0646\u0643 \u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0627\u0644\u062a\u0637\u0628\u064a\u0642."

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-ExtensionRecoveryActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 7
    .param p1, "detail"    # Landroid/widget/TextView;
    .param p2, "v"    # Landroid/view/View;

    .line 44
    invoke-static {p0}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 45
    .local v0, "root":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 46
    .local v1, "dirs":[Ljava/io/File;
    if-eqz v1, :cond_1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .local v4, "d":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {p0, v5, v6}, Lcom/mimax/ai/ExtensionState;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .end local v4    # "d":Ljava/io/File;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 47
    :cond_1
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearRecovery(Landroid/content/Context;)V

    .line 48
    const-string v2, "\u062a\u0645\u062a \u0625\u0639\u0627\u062f\u0629 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a."

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-ExtensionRecoveryActivity(Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 10
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "detail"    # Landroid/widget/TextView;
    .param p3, "v"    # Landroid/view/View;

    .line 54
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0625\u0636\u0627\u0641\u0629 \u0645\u062d\u062f\u062f\u0629 \u0644\u0627\u0633\u062a\u0639\u0627\u062f\u062a\u0647\u0627."

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 55
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionRecoveryActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "extension_backups/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    .local v0, "backups":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 57
    .local v1, "versions":[Ljava/io/File;
    const/4 v2, 0x0

    .line 58
    .local v2, "latest":Ljava/io/File;
    if-eqz v1, :cond_3

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v1, v4

    .line 59
    .local v5, "candidate":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz v2, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-lez v6, :cond_2

    :cond_1
    move-object v2, v5

    .line 58
    .end local v5    # "candidate":Ljava/io/File;
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 60
    :cond_3
    if-nez v2, :cond_4

    const-string v3, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0646\u0633\u062e\u0629 \u0627\u062d\u062a\u064a\u0627\u0637\u064a\u0629 \u0644\u0647\u0630\u0647 \u0627\u0644\u0625\u0636\u0627\u0641\u0629."

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 61
    :cond_4
    new-instance v3, Ljava/io/File;

    invoke-static {p0}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 62
    .local v3, "target":Ljava/io/File;
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionRecoveryActivity;->getCacheDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "failed-extension-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    .local v4, "failed":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v3, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "\u062a\u0639\u0630\u0631 \u0646\u0642\u0644 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629."

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 64
    :cond_5
    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v4, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_6
    const-string v5, "\u0641\u0634\u0644\u062a \u0627\u0644\u0627\u0633\u062a\u0639\u0627\u062f\u0629\u061b \u0644\u0645 \u0646\u062d\u0630\u0641 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u062d\u0627\u0644\u064a\u0629."

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 65
    :cond_7
    const/4 v5, 0x1

    invoke-static {p0, p1, v5}, Lcom/mimax/ai/ExtensionState;->setEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 66
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearRecovery(Landroid/content/Context;)V

    .line 67
    const-string v5, "\u062a\u0645\u062a \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u0633\u0627\u0628\u0642\u0629. \u0623\u0639\u062f \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0639\u0646\u062f \u0627\u0644\u062d\u0627\u062c\u0629."

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    return-void
.end method

.method synthetic lambda$onCreate$3$com-mimax-ai-ExtensionRecoveryActivity(Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "detail"    # Landroid/widget/TextView;
    .param p3, "v"    # Landroid/view/View;

    .line 73
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0625\u0636\u0627\u0641\u0629 \u0645\u062d\u062f\u062f\u0629 \u0644\u0644\u062d\u0630\u0641."

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 74
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/mimax/ai/ExtensionRuntime;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 75
    .local v0, "target":Ljava/io/File;
    invoke-direct {p0, v0}, Lcom/mimax/ai/ExtensionRecoveryActivity;->deleteTree(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 76
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearRecovery(Landroid/content/Context;)V

    .line 77
    const-string v1, "\u062a\u0645 \u062d\u0630\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0627\u0644\u0645\u062a\u0633\u0628\u0628\u0629. \u064a\u0645\u0643\u0646\u0643 \u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0627\u0644\u062a\u0637\u0628\u064a\u0642."

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 78
    :cond_1
    const-string v1, "\u062a\u0639\u0630\u0631 \u062d\u0630\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0628\u0627\u0644\u0643\u0627\u0645\u0644."

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$4$com-mimax-ai-ExtensionRecoveryActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 4
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 84
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0625\u0636\u0627\u0641\u0629 \u0645\u062d\u062f\u062f\u0629."

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/mimax/ai/ExtensionState;->readLog(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 85
    .local v0, "log":Ljava/lang/String;
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0633\u062c\u0644 \u0627\u0644\u0623\u0639\u0637\u0627\u0644"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0625\u063a\u0644\u0627\u0642"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 86
    return-void
.end method

.method synthetic lambda$onCreate$5$com-mimax-ai-ExtensionRecoveryActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 91
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->clearRecovery(Landroid/content/Context;)V

    .line 92
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 93
    .local v0, "home":Landroid/content/Intent;
    const/high16 v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 94
    invoke-virtual {p0, v0}, Lcom/mimax/ai/ExtensionRecoveryActivity;->startActivity(Landroid/content/Intent;)V

    .line 95
    invoke-virtual {p0}, Lcom/mimax/ai/ExtensionRecoveryActivity;->finish()V

    .line 96
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 12
    .param p1, "state"    # Landroid/os/Bundle;

    .line 14
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 15
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    .line 16
    .local v0, "t":Lcom/mimax/ai/Theme;
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 17
    .local v1, "page":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 18
    const/16 v2, 0x12

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionRecoveryActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionRecoveryActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionRecoveryActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mimax/ai/ExtensionRecoveryActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 19
    iget v2, v0, Lcom/mimax/ai/Theme;->base:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 20
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 21
    .local v2, "title":Landroid/widget/TextView;
    const-string v3, "Mi_Max Extension Recovery"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget v3, v0, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 23
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 24
    invoke-static {p0}, Lcom/mimax/ai/ExtensionState;->recoveryId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 25
    .local v3, "id":Ljava/lang/String;
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 26
    .local v4, "detail":Landroid/widget/TextView;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "\u0648\u0636\u0639 \u0627\u0644\u0635\u064a\u0627\u0646\u0629: \u064a\u0645\u0643\u0646\u0643 \u062a\u0639\u0637\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a \u0623\u0648 \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0646\u0633\u062e\u0629 \u0633\u0627\u0628\u0642\u0629."

    goto :goto_0

    .line 27
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u062a\u0645 \u062a\u0639\u0637\u064a\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u062a\u0644\u0642\u0627\u0626\u064a\u0627\u064b \u0628\u0639\u062f \u062a\u0639\u0637\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642:\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n\u064a\u0645\u0643\u0646\u0643 \u0645\u0631\u0627\u062c\u0639\u0629 \u0633\u062c\u0644\u0647\u0627 \u0623\u0648 \u062d\u0630\u0641\u0647\u0627."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 26
    :goto_0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 28
    iget v5, v0, Lcom/mimax/ai/Theme;->mut:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionRecoveryActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/mimax/ai/ExtensionRecoveryActivity;->dp(I)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v6, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 29
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 30
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 31
    .local v5, "disableAll":Landroid/widget/Button;
    const-string v6, "\u062a\u0639\u0637\u064a\u0644 \u062c\u0645\u064a\u0639 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a"

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 32
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 33
    new-instance v6, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v4}, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/ExtensionRecoveryActivity;Landroid/widget/TextView;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 40
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 41
    .local v6, "enableAll":Landroid/widget/Button;
    const-string v7, "\u0625\u0639\u0627\u062f\u0629 \u062a\u0641\u0639\u064a\u0644 \u062c\u0645\u064a\u0639 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 42
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 43
    new-instance v7, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0, v4}, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/ExtensionRecoveryActivity;Landroid/widget/TextView;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 51
    .local v7, "restore":Landroid/widget/Button;
    const-string v8, "\u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0622\u062e\u0631 \u0646\u0633\u062e\u0629 \u0633\u0627\u0628\u0642\u0629 \u0644\u0644\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 52
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 53
    new-instance v8, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda2;

    invoke-direct {v8, p0, v3, v4}, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/ExtensionRecoveryActivity;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 70
    .local v8, "delete":Landroid/widget/Button;
    const-string v9, "\u062d\u0630\u0641 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0627\u0644\u0645\u062a\u0633\u0628\u0628\u0629"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 71
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    new-instance v9, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda3;

    invoke-direct {v9, p0, v3, v4}, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/ExtensionRecoveryActivity;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 81
    .local v9, "logs":Landroid/widget/Button;
    const-string v10, "\u0639\u0631\u0636 \u0633\u062c\u0644 \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u0627\u0644\u0645\u062a\u0633\u0628\u0628\u0629"

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 82
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    new-instance v10, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda4;

    invoke-direct {v10, p0, v3}, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/ExtensionRecoveryActivity;Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    new-instance v10, Landroid/widget/Button;

    invoke-direct {v10, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 88
    .local v10, "back":Landroid/widget/Button;
    const-string v11, "\u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 89
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    new-instance v11, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda5;

    invoke-direct {v11, p0}, Lcom/mimax/ai/ExtensionRecoveryActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/ExtensionRecoveryActivity;)V

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    invoke-virtual {p0, v1}, Lcom/mimax/ai/ExtensionRecoveryActivity;->setContentView(Landroid/view/View;)V

    .line 98
    return-void
.end method
