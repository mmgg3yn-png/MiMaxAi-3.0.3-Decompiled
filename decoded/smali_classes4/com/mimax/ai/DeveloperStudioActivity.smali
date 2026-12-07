.class public Lcom/mimax/ai/DeveloperStudioActivity;
.super Landroid/app/Activity;
.source "DeveloperStudioActivity.java"


# static fields
.field private static final IMPORT_PROJECT_FILE:I = 0x3a3

.field private static final PICK_APP_ICON:I = 0x3a4

.field private static final SAVE_APK:I = 0x3a2


# instance fields
.field private currentEditingFile:Ljava/io/File;

.field private currentHtml:Z

.field private currentProject:Ljava/io/File;

.field private editor:Landroid/widget/EditText;

.field private hostField:Landroid/widget/EditText;

.field private pendingApk:Ljava/io/File;

.field private selectedProjectIcon:Ljava/io/File;

.field private status:Landroid/widget/TextView;

.field private tokenField:Landroid/widget/EditText;

.field private workspace:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$BqKJC_o8TsSFAPXl1lhkUfvKSNQ(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public static synthetic $r8$lambda$Rrf2htOaOEKowbe3A0iWmUy4w8g(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->buildLocalApk()V

    return-void
.end method

.method public static synthetic $r8$lambda$feoFR23bbJXuTUyxlkL0bbhjgcI(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->showProjectFiles()V

    return-void
.end method

.method public static synthetic $r8$lambda$gmvVQIp5l8uZSDLHBMiavP25Fj0(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->showOfflineBuildStatus()V

    return-void
.end method

.method public static synthetic $r8$lambda$hxuxj2ui1YlAYVuDoBUDubR7I5E(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->previewHtml()V

    return-void
.end method

.method public static synthetic $r8$lambda$lvjINhs8DpYeuapQhRY1ca_1wEQ(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->saveSource()V

    return-void
.end method

.method public static synthetic $r8$lambda$pGir6Xgz3q_OZIM05X8ydAVvjJM(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->editRequirements()V

    return-void
.end method

.method public static synthetic $r8$lambda$v8tNa51PcmeW3VgZVROCoo_zX5c(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->showHome()V

    return-void
.end method

.method public static synthetic $r8$lambda$zp8KJt8yl6nyShZf32Z6NFyYSFg(Lcom/mimax/ai/DeveloperStudioActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->showPythonRuntimeInfo()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addCompactRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/Runnable;)V
    .locals 9
    .param p1, "parent"    # Landroid/widget/LinearLayout;
    .param p2, "labels"    # [Ljava/lang/String;
    .param p3, "actions"    # [Ljava/lang/Runnable;

    .line 205
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 206
    .local v0, "row":Landroid/widget/LinearLayout;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 207
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, p2

    if-ge v2, v3, :cond_0

    .line 208
    aget-object v3, p2, v2

    aget-object v4, p3, v2

    invoke-direct {p0, v3, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    .line 209
    .local v3, "b":Landroid/widget/Button;
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x24

    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 210
    .local v4, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x2

    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v4, v6, v7, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 211
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    .end local v3    # "b":Landroid/widget/Button;
    .end local v4    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 213
    .end local v2    # "i":I
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x28

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    return-void
.end method

.method private buildCurrentApk()V
    .locals 0

    .line 448
    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->showOfflineBuildStatus()V

    return-void
.end method

.method private buildLocalApk()V
    .locals 8

    .line 240
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    if-nez v0, :cond_0

    const-string v0, "\u0627\u0641\u062a\u062d \u0645\u0634\u0631\u0648\u0639\u0627\u064b \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 241
    :cond_0
    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->saveSource()V

    .line 242
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 243
    .local v0, "form":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 244
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 245
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 246
    .local v2, "appTitle":Landroid/widget/EditText;
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 247
    const-string v3, "\u0627\u0633\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 248
    iget-object v3, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 249
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 250
    .local v3, "packageName":Landroid/widget/EditText;
    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 251
    const-string v1, "com.example.myapp"

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 252
    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "[^a-z0-9_]"

    const-string v5, "_"

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 253
    .local v1, "segment":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLetter(C)Z

    move-result v4

    if-nez v4, :cond_2

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "project_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 254
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "com.mimax.generated."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 255
    const-string v4, "\u0627\u0633\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0638\u0627\u0647\u0631"

    const/16 v5, 0xd

    const v6, -0xac9d8d

    invoke-direct {p0, v4, v5, v6}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 256
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    const-string v4, "\u0627\u0633\u0645 \u0627\u0644\u062d\u0632\u0645\u0629 (Package ID)"

    invoke-direct {p0, v4, v5, v6}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 258
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 259
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->selectedProjectIcon:Ljava/io/File;

    if-nez v4, :cond_3

    const-string v4, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0623\u064a\u0642\u0648\u0646\u0629 \u0645\u0646 \u0627\u0644\u0647\u0627\u062a\u0641"

    goto :goto_0

    :cond_3
    const-string v4, "\u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0629 \u0627\u0644\u0645\u062d\u062f\u062f\u0629"

    :goto_0
    new-instance v5, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda13;

    invoke-direct {v5, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    invoke-direct {p0, v4, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v4

    .line 265
    .local v4, "iconButton":Landroid/widget/Button;
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 266
    const/16 v5, 0xb

    const v6, -0x9b8b75

    const-string v7, "\u0633\u064a\u062a\u0645 \u062a\u0636\u0645\u064a\u0646 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0629 \u0643\u0627\u062e\u062a\u0635\u0627\u0631 \u0642\u0627\u0628\u0644 \u0644\u0644\u0625\u0636\u0627\u0641\u0629 \u0625\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629 \u0639\u0646\u062f \u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0646\u0627\u062a\u062c."

    invoke-direct {p0, v7, v5, v6}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v6, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a APK"

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 268
    invoke-virtual {v5, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    const-string v6, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v6, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda14;

    invoke-direct {v6, p0, v2, v3}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 269
    const-string v7, "\u0625\u0646\u0634\u0627\u0621 APK"

    invoke-virtual {v5, v7, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 298
    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 299
    return-void
.end method

.method private button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .locals 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "action"    # Ljava/lang/Runnable;

    .line 61
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 62
    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v2, 0x22

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 63
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v1, v2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 64
    new-instance v1, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p2}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private collect(Ljava/io/File;Ljava/util/ArrayList;)V
    .locals 5
    .param p1, "dir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 544
    .local p2, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .local v0, "children":[Ljava/io/File;
    if-nez v0, :cond_0

    return-void

    .line 545
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .local v3, "f":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-direct {p0, v3, p2}, Lcom/mimax/ai/DeveloperStudioActivity;->collect(Ljava/io/File;Ljava/util/ArrayList;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .end local v3    # "f":Ljava/io/File;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 546
    :cond_2
    return-void
.end method

.method private copyAssetTree(Ljava/lang/String;Ljava/io/File;)V
    .locals 8
    .param p1, "assetPath"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 157
    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 158
    .local v0, "children":[Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    array-length v2, v0

    if-lez v2, :cond_3

    .line 159
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 160
    :cond_1
    :goto_0
    array-length v2, v0

    :goto_1
    if-ge v1, v2, :cond_2

    aget-object v3, v0, v1

    .local v3, "child":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v4, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->copyAssetTree(Ljava/lang/String;Ljava/io/File;)V

    .end local v3    # "child":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 161
    :cond_2
    return-void

    .line 163
    :cond_3
    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .local v2, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 164
    .local v3, "out":Ljava/io/FileOutputStream;
    const/16 v4, 0x2000

    :try_start_1
    new-array v4, v4, [B

    .local v4, "buffer":[B
    :goto_2
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    move v6, v5

    .local v6, "n":I
    const/4 v7, -0x1

    if-eq v5, v7, :cond_4

    invoke-virtual {v3, v4, v1, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 165
    .end local v4    # "buffer":[B
    .end local v6    # "n":I
    :cond_4
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v3    # "out":Ljava/io/FileOutputStream;
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 166
    .end local v2    # "in":Ljava/io/InputStream;
    :cond_5
    return-void

    .line 163
    .restart local v2    # "in":Ljava/io/InputStream;
    .restart local v3    # "out":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "children":[Ljava/lang/String;
    .end local v2    # "in":Ljava/io/InputStream;
    .end local p1    # "assetPath":Ljava/lang/String;
    .end local p2    # "destination":Ljava/io/File;
    :goto_3
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v3    # "out":Ljava/io/FileOutputStream;
    .restart local v0    # "children":[Ljava/lang/String;
    .restart local v2    # "in":Ljava/io/InputStream;
    .restart local p1    # "assetPath":Ljava/lang/String;
    .restart local p2    # "destination":Ljava/io/File;
    :catchall_2
    move-exception v1

    if-eqz v2, :cond_6

    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v3

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw v1
.end method

.method private createProject(Z)V
    .locals 6
    .param p1, "html"    # Z

    .line 132
    const/4 v0, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz p1, :cond_0

    new-array v4, v0, [Ljava/lang/String;

    const-string v5, "html/basic"

    aput-object v5, v4, v2

    const-string v5, "html/offline"

    aput-object v5, v4, v1

    const-string v5, "html/multipage"

    aput-object v5, v4, v3

    goto :goto_0

    :cond_0
    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "python/kivy"

    aput-object v5, v4, v2

    const-string v5, "python/canvas"

    aput-object v5, v4, v1

    .line 133
    .local v4, "ids":[Ljava/lang/String;
    :goto_0
    if-eqz p1, :cond_1

    new-array v0, v0, [Ljava/lang/String;

    const-string v5, "HTML \u0623\u0633\u0627\u0633\u064a"

    aput-object v5, v0, v2

    const-string v2, "HTML \u064a\u0639\u0645\u0644 \u062f\u0648\u0646 \u0625\u0646\u062a\u0631\u0646\u062a"

    aput-object v2, v0, v1

    const-string v1, "\u0645\u0648\u0642\u0639 \u0645\u062a\u0639\u062f\u062f \u0627\u0644\u0635\u0641\u062d\u0627\u062a"

    aput-object v1, v0, v3

    goto :goto_1

    :cond_1
    new-array v0, v3, [Ljava/lang/String;

    const-string v3, "Python \u0645\u062d\u0644\u064a (Pyodide)"

    aput-object v3, v0, v2

    const-string v2, "Python + Canvas"

    aput-object v2, v0, v1

    .line 134
    .local v0, "labels":[Ljava/lang/String;
    :goto_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_2

    const-string v2, "\u0627\u062e\u062a\u0631 \u0642\u0627\u0644\u0628 HTML"

    goto :goto_2

    :cond_2
    const-string v2, "\u0627\u062e\u062a\u0631 \u0642\u0627\u0644\u0628 Python"

    :goto_2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v4}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Z[Ljava/lang/String;)V

    .line 135
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 136
    return-void
.end method

.method private deleteTree(Ljava/io/File;)V
    .locals 4
    .param p1, "f"    # Ljava/io/File;

    .line 557
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 558
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .local v0, "children":[Ljava/io/File;
    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .local v3, "c":Ljava/io/File;
    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->deleteTree(Ljava/io/File;)V

    .end local v3    # "c":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 559
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 560
    return-void

    .line 557
    .end local v0    # "children":[Ljava/io/File;
    :cond_2
    :goto_1
    return-void
.end method

.method private downloadApk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 9
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "token"    # Ljava/lang/String;
    .param p3, "endpoint"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 520
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/mimax/ai/DeveloperStudioActivity;->trimHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/download/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 521
    .local v0, "c":Ljava/net/HttpURLConnection;
    const-string v1, "GET"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v1, 0x1d4c0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 522
    const-string v1, "X-MiMax-Token"

    invoke-virtual {v0, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 524
    .local v1, "code":I
    const/16 v2, 0xc8

    if-ne v1, v2, :cond_4

    .line 525
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mimax-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 526
    .local v2, "out":Ljava/io/File;
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .local v3, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 527
    .local v4, "fos":Ljava/io/FileOutputStream;
    const/16 v5, 0x2000

    :try_start_1
    new-array v5, v5, [B

    .local v5, "buffer":[B
    :goto_0
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    const/4 v8, -0x1

    if-eq v6, v8, :cond_0

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v7}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 528
    .end local v5    # "buffer":[B
    .end local v7    # "n":I
    :cond_0
    :try_start_2
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v4    # "fos":Ljava/io/FileOutputStream;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 529
    .end local v3    # "in":Ljava/io/InputStream;
    :cond_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 530
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x400

    cmp-long v3, v3, v5

    if-ltz v3, :cond_2

    .line 531
    return-object v2

    .line 530
    :cond_2
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0645\u0644\u0641 APK \u0627\u0644\u0646\u0627\u062a\u062c \u0623\u0635\u063a\u0631 \u0645\u0646 \u0627\u0644\u0645\u062a\u0648\u0642\u0639"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 526
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local v4    # "fos":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v5

    :try_start_3
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v6

    :try_start_4
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local v1    # "code":I
    .end local v2    # "out":Ljava/io/File;
    .end local v3    # "in":Ljava/io/InputStream;
    .end local p1    # "host":Ljava/lang/String;
    .end local p2    # "token":Ljava/lang/String;
    .end local p3    # "endpoint":Ljava/lang/String;
    :goto_1
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v4    # "fos":Ljava/io/FileOutputStream;
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local v1    # "code":I
    .restart local v2    # "out":Ljava/io/File;
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local p1    # "host":Ljava/lang/String;
    .restart local p2    # "token":Ljava/lang/String;
    .restart local p3    # "endpoint":Ljava/lang/String;
    :catchall_2
    move-exception v4

    if-eqz v3, :cond_3

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v5

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v4

    .line 524
    .end local v2    # "out":Ljava/io/File;
    .end local v3    # "in":Ljava/io/InputStream;
    :cond_4
    new-instance v2, Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 54
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private editRequirements()V
    .locals 3

    .line 341
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    const-string v2, "requirements.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 343
    .local v0, "req":Ljava/io/File;
    :try_start_0
    iput-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentEditingFile:Ljava/io/File;

    .line 344
    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "# \u0645\u0643\u062a\u0628\u0629 \u0641\u064a \u0643\u0644 \u0633\u0637\u0631\\n"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 345
    const-string v1, "\u0639\u062f\u0651\u0644 \u0627\u0644\u0645\u062a\u0637\u0644\u0628\u0627\u062a \u062b\u0645 \u0627\u0636\u063a\u0637 \u062d\u0641\u0638 \u0627\u0644\u0645\u0644\u0641"

    invoke-direct {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 346
    goto :goto_1

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d requirements.txt"

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 347
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private label(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "size"    # I
    .param p3, "color"    # I

    .line 57
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 58
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0
    .param p0, "action"    # Ljava/lang/Runnable;
    .param p1, "v"    # Landroid/view/View;

    .line 64
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private makeHtmlAndroidProject()Ljava/io/File;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 455
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->workspace:Ljava/io/File;

    const-string v2, "HTML_APK_BUILD"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 456
    .local v0, "dir":Ljava/io/File;
    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->deleteTree(Ljava/io/File;)V

    new-instance v1, Ljava/io/File;

    const-string v2, "app/src/main/assets"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 457
    new-instance v1, Ljava/io/File;

    const-string v2, "app/src/main/java/com/mimax/generated"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 458
    new-instance v1, Ljava/io/File;

    const-string v2, "settings.gradle"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }\ndependencyResolutionManagement { repositories { google(); mavenCentral() } }\nrootProject.name=\'MiMaxHtmlApp\'\ninclude \':app\'\n"

    invoke-direct {p0, v1, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 459
    new-instance v1, Ljava/io/File;

    const-string v2, "build.gradle"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "plugins { id \'com.android.application\' version \'8.5.2\' apply false }\n"

    invoke-direct {p0, v1, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 460
    new-instance v1, Ljava/io/File;

    const-string v2, "app/build.gradle"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "plugins { id \'com.android.application\' }\nandroid { namespace \'com.mimax.generated\'; compileSdk 34; defaultConfig { applicationId \'com.mimax.generated\'; minSdk 26; targetSdk 34; versionCode 1; versionName \'1.0\' } }\n"

    invoke-direct {p0, v1, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 461
    new-instance v1, Ljava/io/File;

    const-string v2, "app/src/main/AndroidManifest.xml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "<?xml version=\"1.0\" encoding=\"utf-8\"?><manifest xmlns:android=\"http://schemas.android.com/apk/res/android\"><uses-permission android:name=\"android.permission.INTERNET\"/><application android:label=\"MiMax HTML App\" android:usesCleartextTraffic=\"true\" android:theme=\"@android:style/Theme.Material.Light.NoActionBar\"><activity android:name=\".MainActivity\" android:exported=\"true\"><intent-filter><action android:name=\"android.intent.action.MAIN\"/><category android:name=\"android.intent.category.LAUNCHER\"/></intent-filter></activity></application></manifest>"

    invoke-direct {p0, v1, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 462
    const-string v1, "package com.mimax.generated;\nimport android.app.Activity;import android.os.Bundle;import android.webkit.WebView;import android.webkit.WebSettings;import android.webkit.WebViewClient;import android.webkit.WebChromeClient;\npublic class MainActivity extends Activity { public void onCreate(Bundle b){super.onCreate(b); WebView w=new WebView(this); WebSettings s=w.getSettings(); s.setJavaScriptEnabled(true); s.setDomStorageEnabled(true); w.setWebViewClient(new WebViewClient()); w.setWebChromeClient(new WebChromeClient()); setContentView(w); w.loadUrl(\"file:///android_asset/index.html\"); } }"

    .line 463
    .local v1, "java":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    const-string v3, "app/src/main/java/com/mimax/generated/MainActivity.java"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 464
    new-instance v2, Ljava/io/File;

    const-string v3, "app/src/main/assets/index.html"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    const-string v5, "main.html"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 465
    return-object v0
.end method

.method private makePythonAndroidProject()Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 469
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->workspace:Ljava/io/File;

    const-string v2, "PYTHON_APK_BUILD"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 470
    .local v0, "dir":Ljava/io/File;
    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->deleteTree(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 471
    new-instance v1, Ljava/io/File;

    const-string v2, "main.py"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 472
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[app]\ntitle = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\npackage.name = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[^A-Za-z0-9]"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\npackage.domain = org.mimax.generated\nsource.dir = .\nsource.include_exts = py,kv,png,jpg,jpeg,json,txt\nversion = 1.0\nrequirements = python3,kivy\norientation = portrait\nfullscreen = 0\nandroid.permissions = INTERNET\nandroid.api = 34\nandroid.minapi = 26\nandroid.archs = armeabi-v7a, arm64-v8a\n\n[buildozer]\nlog_level = 2\nwarn_on_root = 1\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 473
    .local v1, "spec":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    const-string v3, "buildozer.spec"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 474
    new-instance v2, Ljava/io/File;

    const-string v3, "README.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "Mi_Max Ai Python APK project. Requires Linux, Buildozer, Android SDK and NDK on the connected PC. Kivy runtime is used.\n"

    invoke-direct {p0, v2, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 475
    return-object v0
.end method

.method private openProject(Ljava/io/File;Z)V
    .locals 13
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "html"    # Z

    .line 169
    iput-object p1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    iput-boolean p2, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentHtml:Z

    .line 170
    new-instance v0, Ljava/io/File;

    if-eqz p2, :cond_0

    const-string v1, "main.html"

    goto :goto_0

    :cond_0
    const-string v1, "main.py"

    :goto_0
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 171
    .local v0, "source":Ljava/io/File;
    iput-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentEditingFile:Ljava/io/File;

    .line 173
    :try_start_0
    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 174
    .local v1, "text":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_1

    const-string v3, "HTML Studio"

    goto :goto_1

    :cond_1
    const-string v3, "Python Studio"

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->root(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 175
    .local v2, "root":Landroid/widget/LinearLayout;
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xb

    const v5, -0x9b8b75

    invoke-direct {p0, v3, v4, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 176
    .local v3, "path":Landroid/widget/TextView;
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    .line 178
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    const v6, 0x800033

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setGravity(I)V

    .line 179
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    const/4 v6, 0x3

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 180
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 181
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 182
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 183
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    const/16 v6, 0xc

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setMinLines(I)V

    .line 184
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setHorizontallyScrolling(Z)V

    .line 185
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    const v7, -0xe8ded3

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 186
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 187
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 188
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    const/16 v7, 0xa

    invoke-direct {p0, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, v8, v9, v10, v7}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 189
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .local v4, "scroll":Landroid/widget/ScrollView;
    iget-object v7, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    invoke-virtual {v4, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 190
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct {v7, v5, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v5, "actions":Landroid/widget/LinearLayout;
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 192
    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/String;

    const-string v10, "\u062d\u0641\u0638"

    aput-object v10, v8, v9

    const-string v10, "\u0645\u0644\u0641\u0627\u062a + \u0625\u0636\u0627\u0641\u0629"

    aput-object v10, v8, v6

    new-array v10, v7, [Ljava/lang/Runnable;

    new-instance v11, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda20;

    invoke-direct {v11, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda20;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v11, v10, v9

    new-instance v11, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda22;

    invoke-direct {v11, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda22;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v11, v10, v6

    invoke-direct {p0, v5, v8, v10}, Lcom/mimax/ai/DeveloperStudioActivity;->addCompactRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/Runnable;)V

    .line 193
    if-nez p2, :cond_2

    new-array v8, v7, [Ljava/lang/String;

    const-string v10, "requirements.txt"

    aput-object v10, v8, v9

    const-string v10, "Python \u0648\u0627\u0644\u0645\u0643\u062a\u0628\u0627\u062a"

    aput-object v10, v8, v6

    new-array v10, v7, [Ljava/lang/Runnable;

    new-instance v11, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda23;

    invoke-direct {v11, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda23;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v11, v10, v9

    new-instance v11, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda24;

    invoke-direct {v11, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda24;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v11, v10, v6

    invoke-direct {p0, v5, v8, v10}, Lcom/mimax/ai/DeveloperStudioActivity;->addCompactRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 194
    :cond_2
    const-string v8, "\u0625\u0646\u0634\u0627\u0621 APK"

    const-string v10, "\u062d\u0627\u0644\u0629 \u0645\u062d\u0631\u0643\u0627\u062a \u0627\u0644\u0628\u0646\u0627\u0621"

    if-eqz p2, :cond_3

    :try_start_1
    new-array v11, v7, [Ljava/lang/String;

    const-string v12, "\u0645\u0639\u0627\u064a\u0646\u0629 HTML \u062f\u0648\u0646 \u0625\u0646\u062a\u0631\u0646\u062a"

    aput-object v12, v11, v9

    aput-object v10, v11, v6

    new-array v10, v7, [Ljava/lang/Runnable;

    new-instance v12, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda25;

    invoke-direct {v12, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda25;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v12, v10, v9

    new-instance v12, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda26;

    invoke-direct {v12, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda26;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v12, v10, v6

    invoke-direct {p0, v5, v11, v10}, Lcom/mimax/ai/DeveloperStudioActivity;->addCompactRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/Runnable;)V

    goto :goto_2

    .line 195
    :cond_3
    new-array v11, v7, [Ljava/lang/String;

    aput-object v10, v11, v9

    aput-object v8, v11, v6

    new-array v10, v7, [Ljava/lang/Runnable;

    new-instance v12, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda26;

    invoke-direct {v12, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda26;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v12, v10, v9

    new-instance v12, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda27;

    invoke-direct {v12, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda27;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v12, v10, v6

    invoke-direct {p0, v5, v11, v10}, Lcom/mimax/ai/DeveloperStudioActivity;->addCompactRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 196
    :goto_2
    const-string v10, "\u0627\u0644\u0639\u0648\u062f\u0629 \u0644\u0644\u0645\u0634\u0627\u0631\u064a\u0639"

    if-eqz p2, :cond_4

    :try_start_2
    new-array v11, v7, [Ljava/lang/String;

    aput-object v8, v11, v9

    aput-object v10, v11, v6

    new-array v7, v7, [Ljava/lang/Runnable;

    new-instance v8, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda27;

    invoke-direct {v8, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda27;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v8, v7, v9

    new-instance v8, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda21;

    invoke-direct {v8, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda21;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v8, v7, v6

    invoke-direct {p0, v5, v11, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->addCompactRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/Runnable;)V

    goto :goto_3

    .line 197
    :cond_4
    new-array v7, v6, [Ljava/lang/String;

    aput-object v10, v7, v9

    new-array v6, v6, [Ljava/lang/Runnable;

    new-instance v8, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda21;

    invoke-direct {v8, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda21;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    aput-object v8, v6, v9

    invoke-direct {p0, v5, v7, v6}, Lcom/mimax/ai/DeveloperStudioActivity;->addCompactRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/Runnable;)V

    .line 198
    :goto_3
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 199
    invoke-virtual {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->setContentView(Landroid/view/View;)V

    .line 200
    invoke-static {p0, v2}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 201
    .end local v1    # "text":Ljava/lang/String;
    .end local v2    # "root":Landroid/widget/LinearLayout;
    .end local v3    # "path":Landroid/widget/TextView;
    .end local v4    # "scroll":Landroid/widget/ScrollView;
    .end local v5    # "actions":Landroid/widget/LinearLayout;
    goto :goto_4

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0645\u0634\u0631\u0648\u0639: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 202
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_4
    return-void
.end method

.method private openProjectFile(Ljava/io/File;)V
    .locals 3
    .param p1, "file"    # Ljava/io/File;

    .line 334
    :try_start_0
    iput-object p1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentEditingFile:Ljava/io/File;

    .line 335
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    invoke-direct {p0, p1}, Lcom/mimax/ai/DeveloperStudioActivity;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062a\u0645 \u0641\u062a\u062d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 337
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 338
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private postJson(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "token"    # Ljava/lang/String;
    .param p3, "body"    # Lorg/json/JSONObject;
    .param p4, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 507
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 508
    .local v0, "c":Ljava/net/HttpURLConnection;
    const-string v1, "POST"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, p4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 509
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v1, "X-MiMax-Token"

    invoke-virtual {v0, v1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 510
    const-string v1, "Content-Type"

    const-string v2, "application/json; charset=utf-8"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 511
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .local v1, "out":Ljava/io/OutputStream;
    :try_start_0
    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 512
    .end local v1    # "out":Ljava/io/OutputStream;
    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 513
    .local v1, "code":I
    new-instance v2, Lorg/json/JSONObject;

    const/16 v3, 0x190

    if-ge v1, v3, :cond_1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    :goto_0
    invoke-direct {p0, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 514
    .local v2, "response":Lorg/json/JSONObject;
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 515
    if-lt v1, v3, :cond_3

    const-string v3, "exit_code"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    new-instance v3, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HTTP "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "error"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v3

    .line 516
    :cond_3
    :goto_1
    return-object v2

    .line 511
    .end local v2    # "response":Lorg/json/JSONObject;
    .local v1, "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_4

    :try_start_1
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v2
.end method

.method private previewHtml()V
    .locals 7

    .line 222
    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->saveSource()V

    .line 223
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 224
    .local v0, "web":Landroid/webkit/WebView;
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 225
    .local v1, "settings":Landroid/webkit/WebSettings;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 226
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 227
    new-instance v3, Landroid/webkit/WebViewClient;

    invoke-direct {v3}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 228
    new-instance v3, Landroid/webkit/WebChromeClient;

    invoke-direct {v3}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 229
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 230
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 231
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    const-string v4, "main.html"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 232
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0645\u0639\u0627\u064a\u0646\u0629 HTML \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->root(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 233
    .local v2, "root":Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    new-instance v3, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    const-string v4, "\u0627\u0644\u0639\u0648\u062f\u0629 \u0644\u0644\u0645\u062d\u0631\u0631"

    invoke-direct {p0, v4, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 235
    invoke-virtual {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->setContentView(Landroid/view/View;)V

    .line 236
    invoke-static {p0, v2}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    .line 237
    return-void
.end method

.method private promptProjectName(ZLjava/lang/String;)V
    .locals 4
    .param p1, "html"    # Z
    .param p2, "templateId"    # Ljava/lang/String;

    .line 139
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .local v0, "name":Landroid/widget/EditText;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v1, "\u0627\u0633\u0645 \u0627\u0644\u0645\u0634\u0631\u0648\u0639"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 140
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p2, p1}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Landroid/widget/EditText;Ljava/lang/String;Z)V

    .line 141
    const-string v3, "\u0625\u0646\u0634\u0627\u0621 \u0645\u0646 \u0627\u0644\u0642\u0627\u0644\u0628"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 153
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 154
    return-void
.end method

.method private putGithubFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "content"    # Ljava/lang/String;
    .param p3, "token"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 426
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/DeveloperStudioActivity;->putGithubFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 427
    return-void
.end method

.method private putGithubFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 9
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "content"    # Ljava/lang/String;
    .param p3, "token"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;
    .param p5, "alreadyBase64"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 430
    const-string v0, "UTF-8"

    if-eqz p5, :cond_0

    move-object v1, p2

    goto :goto_0

    :cond_0
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 431
    .local v1, "encoded":Ljava/lang/String;
    :goto_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 432
    .local v2, "body":Lorg/json/JSONObject;
    const-string v3, "message"

    invoke-virtual {v2, v3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "content"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "branch"

    const-string v4, "main"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 433
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://api.github.com/repos/mmgg3yn-png/MiMaxAi-Android-3.0/contents/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 434
    .local v3, "url":Ljava/net/URL;
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 435
    .local v4, "conn":Ljava/net/HttpURLConnection;
    const-string v5, "PUT"

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v5, 0x4e20

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v5, 0xea60

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 436
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 437
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bearer "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Authorization"

    invoke-virtual {v4, v6, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    const-string v5, "Accept"

    const-string v6, "application/vnd.github+json"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    const-string v5, "X-GitHub-Api-Version"

    const-string v6, "2022-11-28"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    const-string v5, "Content-Type"

    const-string v6, "application/json; charset=utf-8"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    .local v5, "out":Ljava/io/OutputStream;
    :try_start_0
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 442
    .end local v5    # "out":Ljava/io/OutputStream;
    :cond_1
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 443
    .local v0, "code":I
    const/16 v5, 0x190

    if-ge v0, v5, :cond_2

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    goto :goto_1

    :cond_2
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    :goto_1
    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v5

    .line 444
    .local v5, "response":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 445
    const/16 v6, 0xc8

    if-lt v0, v6, :cond_3

    const/16 v6, 0x12c

    if-ge v0, v6, :cond_3

    .line 446
    return-void

    .line 445
    :cond_3
    new-instance v6, Ljava/lang/Exception;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "GitHub API HTTP "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ": "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v6

    .line 441
    .end local v0    # "code":I
    .local v5, "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    if-eqz v5, :cond_4

    :try_start_1
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v6

    invoke-virtual {v0, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v0
.end method

.method private read(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .param p1, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 552
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v0, v0, [B

    .line 553
    .local v0, "b":[B
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .local v1, "in":Ljava/io/FileInputStream;
    const/4 v2, 0x0

    .local v2, "p":I
    :goto_0
    :try_start_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    array-length v3, v0

    sub-int/2addr v3, v2

    invoke-virtual {v1, v0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    add-int/2addr v2, v4

    goto :goto_0

    .end local v2    # "p":I
    .end local v4    # "n":I
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 554
    .end local v1    # "in":Ljava/io/FileInputStream;
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v1

    .line 553
    .restart local v1    # "in":Ljava/io/FileInputStream;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
.end method

.method private readStream(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 5
    .param p1, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 536
    if-nez p1, :cond_0

    const-string v0, ""

    return-object v0

    .line 537
    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 538
    .local v0, "r":Ljava/io/BufferedReader;
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 539
    .local v1, "b":Ljava/lang/StringBuilder;
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "line":Ljava/lang/String;
    if-eqz v2, :cond_1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 540
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 541
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 540
    return-object v2

    .line 537
    .end local v1    # "b":Ljava/lang/StringBuilder;
    .end local v3    # "line":Ljava/lang/String;
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
.end method

.method private root(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 6
    .param p1, "titleText"    # Ljava/lang/String;

    .line 78
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 79
    .local v0, "root":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 80
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v2

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    const v2, -0xe0b08

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 82
    const/16 v2, 0x15

    const v3, -0xe8ded3

    invoke-direct {p0, p1, v2, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 83
    .local v2, "title":Landroid/widget/TextView;
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 84
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    return-object v0
.end method

.method private saveConnection()V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->hostField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "dev_pc_host"

    invoke-static {v1, v0}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->tokenField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "dev_pc_token"

    invoke-static {v1, v0}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    const-string v0, "\u062a\u0645 \u062d\u0641\u0638 \u0625\u0639\u062f\u0627\u062f\u0627\u062a PC Bridge"

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 129
    return-void
.end method

.method private saveSource()V
    .locals 3

    .line 217
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentEditingFile:Ljava/io/File;

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    iget-boolean v2, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentHtml:Z

    if-eqz v2, :cond_0

    const-string v2, "main.html"

    goto :goto_0

    :cond_0
    const-string v2, "main.py"

    :goto_0
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentEditingFile:Ljava/io/File;

    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentEditingFile:Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->editor:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->write(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062a\u0645 \u062d\u0641\u0638: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentEditingFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 218
    goto :goto_1

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u062d\u0641\u0638: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 219
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private showCloudBuildDialog()V
    .locals 10

    .line 351
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    if-nez v0, :cond_0

    const-string v0, "\u0627\u0641\u062a\u062d \u0645\u0634\u0631\u0648\u0639\u0627\u064b \u0623\u0648\u0644\u0627\u064b"

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 352
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 353
    .local v0, "form":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 354
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 355
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 356
    .local v3, "appTitle":Landroid/widget/EditText;
    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 357
    const-string v4, "\u0627\u0633\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 358
    iget-object v5, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 359
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 360
    .local v5, "packageName":Landroid/widget/EditText;
    invoke-virtual {v5, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 361
    const-string v6, "\u0627\u0633\u0645 \u0627\u0644\u062d\u0632\u0645\u0629 \u0645\u062b\u0644 com.example.myapp"

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 362
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "com.mimax.generated."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "[^A-Za-z0-9]"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 363
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 364
    .local v6, "token":Landroid/widget/EditText;
    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 365
    const-string v1, "GitHub Personal Access Token (\u0644\u0627 \u064a\u064f\u062d\u0641\u0638)"

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 366
    const/16 v1, 0x81

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 367
    const/16 v1, 0xd

    const v7, -0xac9d8d

    invoke-direct {p0, v4, v1, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 368
    const-string v4, "\u0627\u0633\u0645 \u0627\u0644\u062d\u0632\u0645\u0629"

    invoke-direct {p0, v4, v1, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 369
    const-string v4, "\u0631\u0645\u0632 GitHub \u0628\u0635\u0644\u0627\u062d\u064a\u0629 Contents: Read and write"

    invoke-direct {p0, v4, v1, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 370
    const-string v1, "\u0633\u064a\u064f\u0631\u0641\u0639 \u0645\u0635\u062f\u0631 \u0647\u0630\u0627 \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u0641\u0642\u0637 \u0625\u0644\u0649 \u0645\u062c\u0644\u062f \u062e\u0627\u0635 \u0641\u064a \u0627\u0644\u0645\u0633\u062a\u0648\u062f\u0639\u060c \u062b\u0645 \u064a\u0628\u062f\u0623 GitHub Actions \u0627\u0644\u0628\u0646\u0627\u0621. \u0644\u0627 \u062a\u0636\u0639 \u0643\u0644\u0645\u0629 \u0645\u0631\u0648\u0631 \u0623\u0648 \u0645\u0641\u062a\u0627\u062d\u0627\u064b \u0633\u0631\u064a\u0627\u064b \u062f\u0627\u062e\u0644 \u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0645\u0634\u0631\u0648\u0639."

    const v4, -0x9b8b75

    invoke-direct {p0, v1, v2, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 371
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0625\u0646\u0634\u0627\u0621 APK \u0645\u0646 \u0627\u0644\u0645\u0634\u0631\u0648\u0639"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 372
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v3, v5, v6}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 373
    const-string v4, "\u0631\u0641\u0639 \u0648\u0628\u062f\u0621 \u0627\u0644\u0628\u0646\u0627\u0621"

    invoke-virtual {v1, v4, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 391
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 392
    return-void
.end method

.method private showHome()V
    .locals 19

    .line 89
    move-object/from16 v0, p0

    const-string v1, "Mi_Max Ai \u2022 Developer Studio"

    invoke-direct {v0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->root(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 90
    .local v1, "root":Landroid/widget/LinearLayout;
    const-string v2, "\u0623\u0646\u0634\u0626 \u0645\u0634\u0627\u0631\u064a\u0639 HTML \u0648Python \u0648\u062d\u0631\u0651\u0631\u0647\u0627 \u0648\u0639\u0627\u064a\u0646\u0647\u0627 \u0645\u062d\u0644\u064a\u0627\u064b. \u062a\u062d\u0648\u064a\u0644 \u0627\u0644\u0645\u0634\u0627\u0631\u064a\u0639 \u0625\u0644\u0649 APK \u064a\u062a\u0645 \u0639\u0644\u0649 \u0627\u0644\u0647\u0627\u062a\u0641\u061b Python \u064a\u0633\u062a\u062e\u062f\u0645 Pyodide \u0648\u064a\u062d\u062a\u0627\u062c \u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a \u0644\u062a\u062d\u0645\u064a\u0644 \u0628\u064a\u0626\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644 \u0648\u0627\u0644\u0645\u0643\u062a\u0628\u0627\u062a \u0623\u0648\u0644 \u0645\u0631\u0629."

    const/16 v3, 0xd

    const v4, -0xac9d8d

    invoke-direct {v0, v2, v3, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 92
    .local v2, "actions":Landroid/widget/LinearLayout;
    new-instance v5, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda16;

    invoke-direct {v5, v0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda16;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    const-string v6, "\u0645\u0634\u0631\u0648\u0639 HTML \u062c\u062f\u064a\u062f"

    invoke-direct {v0, v6, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v5, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda17;

    invoke-direct {v5, v0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda17;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    const-string v6, "\u0645\u0634\u0631\u0648\u0639 Python \u062c\u062f\u064a\u062f"

    invoke-direct {v0, v6, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    const-string v5, "\u0645\u0634\u0627\u0631\u064a\u0639\u0643"

    const/16 v6, 0x11

    const v8, -0xe8ded3

    invoke-direct {v0, v5, v6, v8}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 97
    .local v5, "scroll":Landroid/widget/ScrollView;
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v6, "list":Landroid/widget/LinearLayout;
    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    iget-object v11, v0, Lcom/mimax/ai/DeveloperStudioActivity;->workspace:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v11

    .line 99
    .local v11, "dirs":[Ljava/io/File;
    const/4 v12, 0x0

    .line 100
    .local v12, "found":I
    if-eqz v11, :cond_5

    .line 101
    array-length v14, v11

    move v15, v7

    :goto_0
    if-ge v15, v14, :cond_4

    aget-object v4, v11, v15

    .line 102
    .local v4, "dir":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v16

    if-eqz v16, :cond_3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v9, "HTML_APK_BUILD"

    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v9, "PYTHON_APK_BUILD"

    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object/from16 v17, v2

    move v13, v10

    goto/16 :goto_2

    .line 103
    :cond_0
    new-instance v7, Ljava/io/File;

    const-string v9, "main.html"

    invoke-direct {v7, v4, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 104
    .local v7, "html":Ljava/io/File;
    new-instance v9, Ljava/io/File;

    const-string v3, "main.py"

    invoke-direct {v9, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v9

    .line 105
    .local v3, "python":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_1

    move-object/from16 v17, v2

    move v13, v10

    goto :goto_2

    .line 106
    :cond_1
    add-int/lit8 v12, v12, 0x1

    .line 107
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v9

    .line 108
    .local v9, "isHtml":Z
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v8, "card":Landroid/widget/LinearLayout;
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    const/16 v10, 0xa

    invoke-direct {v0, v10}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v13

    move-object/from16 v17, v2

    .end local v2    # "actions":Landroid/widget/LinearLayout;
    .local v17, "actions":Landroid/widget/LinearLayout;
    const/4 v2, 0x6

    move-object/from16 v18, v3

    .end local v3    # "python":Ljava/io/File;
    .local v18, "python":Ljava/io/File;
    invoke-direct {v0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v2

    invoke-virtual {v8, v13, v3, v10, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, -0x1

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 110
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v9, :cond_2

    const-string v3, "  \u2022  HTML"

    goto :goto_1

    :cond_2
    const-string v3, "  \u2022  Python"

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xf

    const v10, -0xe8ded3

    invoke-direct {v0, v2, v3, v10}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 111
    .local v2, "name":Landroid/widget/TextView;
    const/4 v3, 0x0

    const/4 v13, 0x1

    invoke-virtual {v2, v3, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 112
    new-instance v3, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;

    invoke-direct {v3, v0, v4, v9}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda18;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/io/File;Z)V

    const-string v10, "\u0641\u062a\u062d \u0627\u0644\u0645\u062d\u0631\u0631"

    invoke-direct {v0, v10, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 102
    .end local v7    # "html":Ljava/io/File;
    .end local v8    # "card":Landroid/widget/LinearLayout;
    .end local v9    # "isHtml":Z
    .end local v17    # "actions":Landroid/widget/LinearLayout;
    .end local v18    # "python":Ljava/io/File;
    .local v2, "actions":Landroid/widget/LinearLayout;
    :cond_3
    move-object/from16 v17, v2

    move v13, v10

    .line 101
    .end local v2    # "actions":Landroid/widget/LinearLayout;
    .end local v4    # "dir":Ljava/io/File;
    .restart local v17    # "actions":Landroid/widget/LinearLayout;
    :goto_2
    add-int/lit8 v15, v15, 0x1

    move v10, v13

    move-object/from16 v2, v17

    const/16 v3, 0xd

    const v4, -0xac9d8d

    const/4 v7, 0x0

    const v8, -0xe8ded3

    const/high16 v9, 0x3f800000    # 1.0f

    goto/16 :goto_0

    .end local v17    # "actions":Landroid/widget/LinearLayout;
    .restart local v2    # "actions":Landroid/widget/LinearLayout;
    :cond_4
    move-object/from16 v17, v2

    .end local v2    # "actions":Landroid/widget/LinearLayout;
    .restart local v17    # "actions":Landroid/widget/LinearLayout;
    goto :goto_3

    .line 100
    .end local v17    # "actions":Landroid/widget/LinearLayout;
    .restart local v2    # "actions":Landroid/widget/LinearLayout;
    :cond_5
    move-object/from16 v17, v2

    .line 116
    .end local v2    # "actions":Landroid/widget/LinearLayout;
    .restart local v17    # "actions":Landroid/widget/LinearLayout;
    :goto_3
    if-nez v12, :cond_6

    const-string v2, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0634\u0627\u0631\u064a\u0639 \u0628\u0639\u062f. \u0623\u0646\u0634\u0626 \u0645\u0634\u0631\u0648\u0639 HTML \u0623\u0648 Python."

    const v3, -0x9b8b75

    const/16 v4, 0xd

    invoke-direct {v0, v2, v4, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    :cond_6
    invoke-virtual {v5, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    const-string v2, "HTML: \u0628\u0646\u0627\u0621 APK \u0645\u062d\u0644\u064a. Python: \u062a\u0634\u063a\u064a\u0644 \u0639\u0628\u0631 Pyodide \u0648\u0628\u0646\u0627\u0621 APK \u0645\u062d\u0644\u064a. Kotlin/Java: GitHub Actions."

    const/16 v3, 0xc

    const v4, -0xac9d8d

    invoke-direct {v0, v2, v3, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->label(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mimax/ai/DeveloperStudioActivity;->status:Landroid/widget/TextView;

    .line 119
    iget-object v2, v0, Lcom/mimax/ai/DeveloperStudioActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    new-instance v2, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda19;

    invoke-direct {v2, v0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda19;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    const-string v3, "\u0627\u0644\u0639\u0648\u062f\u0629"

    invoke-direct {v0, v3, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    invoke-virtual {v0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->setContentView(Landroid/view/View;)V

    .line 122
    invoke-static {v0, v1}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    .line 123
    return-void
.end method

.method private showOfflineBuildStatus()V
    .locals 3

    .line 308
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u062d\u0627\u0644\u0629 \u0645\u062d\u0631\u0643\u0627\u062a \u0627\u0644\u0628\u0646\u0627\u0621"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 309
    const-string v1, "HTML: \u062a\u064f\u0646\u0633\u062e \u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u062f\u0627\u062e\u0644 \u0642\u0627\u0644\u0628 WebView \u0648\u064a\u064f\u0648\u0642\u0651\u0639 APK \u0639\u0644\u0649 \u0627\u0644\u0647\u0627\u062a\u0641. Python: \u064a\u064f\u0636\u0645\u0651\u0646 main.py \u0648\u064a\u0639\u0645\u0644 \u0639\u0628\u0631 Pyodide\u061b \u062a\u0646\u0632\u064a\u0644 \u0628\u064a\u0626\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644 \u0648\u0627\u0644\u0645\u0643\u062a\u0628\u0627\u062a \u064a\u062d\u062a\u0627\u062c \u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a. \u0645\u0644\u0641\u0627\u062a Kotlin \u0648Java \u0627\u0644\u0623\u0635\u0644\u064a\u0629 \u062a\u0628\u0642\u0649 \u0644\u0644\u0628\u0646\u0627\u0621 \u0639\u0628\u0631 GitHub Actions. \u0642\u0648\u0627\u0644\u0628 APK \u0627\u0644\u0639\u0627\u0645\u0629 \u062a\u0633\u062a\u062e\u062f\u0645 \u0645\u0639\u0631\u0641 \u062d\u0632\u0645\u0629 \u062b\u0627\u0628\u062a \u0644\u0643\u0644 \u0646\u0648\u0639\u060c \u0644\u0630\u0644\u0643 \u0644\u0627 \u064a\u0645\u0643\u0646 \u062a\u062b\u0628\u064a\u062a \u0623\u0643\u062b\u0631 \u0645\u0646 \u0645\u0634\u0631\u0648\u0639 \u0645\u0648\u0644\u0651\u062f \u0645\u0646 \u0627\u0644\u0646\u0648\u0639 \u0646\u0641\u0633\u0647 \u0628\u062c\u0627\u0646\u0628 \u0627\u0644\u0622\u062e\u0631 \u062d\u0627\u0644\u064a\u0627\u064b."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 310
    const-string v1, "\u062d\u0633\u0646\u0627\u064b"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 311
    return-void
.end method

.method private showProjectFiles()V
    .locals 8

    .line 314
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 315
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v0, "box":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 316
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 317
    .local v2, "sc":Landroid/widget/ScrollView;
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v3, "list":Landroid/widget/LinearLayout;
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 318
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .local v1, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    iget-object v4, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-direct {p0, v4, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->collect(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 319
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .line 320
    .local v5, "f":Ljava/io/File;
    iget-object v6, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v6

    .line 321
    .local v6, "rel":Ljava/lang/String;
    new-instance v7, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/io/File;)V

    invoke-direct {p0, v6, v7}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "rel":Ljava/lang/String;
    goto :goto_0

    .line 323
    :cond_1
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x118

    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    new-instance v4, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    const-string v5, "\u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0645\u0644\u0641 \u0645\u0646 \u0627\u0644\u0647\u0627\u062a\u0641"

    invoke-direct {p0, v5, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "\u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0645\u0634\u0631\u0648\u0639"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const-string v5, "\u0625\u063a\u0644\u0627\u0642"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 330
    return-void
.end method

.method private showPythonRuntimeInfo()V
    .locals 3

    .line 302
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Python \u0627\u0644\u0645\u062d\u0644\u064a \u062f\u0627\u062e\u0644 APK"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 303
    const-string v1, "\u064a\u064f\u0636\u0645\u0651\u0646 \u0645\u0644\u0641 main.py \u062f\u0627\u062e\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0646\u0627\u062a\u062c \u0648\u064a\u064f\u0634\u063a\u0651\u0644 \u0628\u0627\u0633\u062a\u062e\u062f\u0627\u0645 Pyodide 0.27.7 \u062f\u0627\u062e\u0644 WebView. \u0623\u0648\u0644 \u062a\u0634\u063a\u064a\u0644 \u064a\u062d\u062a\u0627\u062c \u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a \u0644\u062a\u0646\u0632\u064a\u0644 \u0628\u064a\u0626\u0629 Python\u060c \u0648\u062a\u064f\u0646\u0632\u0651\u0644 \u0627\u0644\u0645\u0643\u062a\u0628\u0627\u062a \u0645\u0646 PyPI \u0639\u0628\u0631 micropip. \u0644\u064a\u0633\u062a \u0643\u0644 \u0645\u0643\u062a\u0628\u0627\u062a pip \u0645\u062a\u0648\u0627\u0641\u0642\u0629: \u0627\u0644\u0645\u0643\u062a\u0628\u0627\u062a \u0627\u0644\u062a\u064a \u062a\u062d\u062a\u0627\u062c \u0627\u0645\u062a\u062f\u0627\u062f\u0627\u062a C/Native \u0623\u0648 \u0648\u0627\u062c\u0647\u0629 Kivy/SDL \u0644\u0627 \u062a\u0639\u0645\u0644 \u0628\u0647\u0630\u0627 \u0627\u0644\u0645\u062d\u0631\u0643. \u0647\u0630\u0627 \u0645\u0633\u0627\u0631 Python \u0645\u062d\u0644\u064a \u0645\u0633\u062a\u0642\u0644 \u0639\u0646 GitHub Actions."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 304
    const-string v1, "\u062d\u0633\u0646\u0627\u064b"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 305
    return-void
.end method

.method private statusUpdate(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 451
    new-instance v0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, p1}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 452
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 55
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private trimHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "host"    # Ljava/lang/String;

    .line 534
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    return-object v0
.end method

.method private uploadForCloudBuild(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 20
    .param p1, "project"    # Ljava/io/File;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "packageName"    # Ljava/lang/String;
    .param p5, "token"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 395
    move-object/from16 v7, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "job-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 396
    .local v8, "id":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "builder-input/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 397
    .local v9, "base":Ljava/lang/String;
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v10, v0

    .line 398
    .local v10, "meta":Lorg/json/JSONObject;
    const-string v0, "type"

    move-object/from16 v11, p2

    invoke-virtual {v10, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "title"

    move-object/from16 v12, p3

    invoke-virtual {v10, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "package"

    move-object/from16 v13, p4

    invoke-virtual {v10, v0, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 399
    const-string v0, "project"

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "project.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Add Mi_Max Ai builder job metadata"

    move-object/from16 v14, p5

    invoke-direct {v7, v0, v1, v14, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->putGithubFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v15, v0

    .line 402
    .local v15, "archive":Ljava/io/File;
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v15}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v1, v0

    .line 403
    .local v1, "zip":Ljava/util/zip/ZipOutputStream;
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v0

    move-object/from16 v6, p1

    .local v2, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    invoke-direct {v7, v6, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->collect(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 404
    const/16 v0, 0x2000

    new-array v0, v0, [B

    move-object v3, v0

    .line 405
    .local v3, "buffer":[B
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 406
    .local v4, "file":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v5

    move-object/from16 v16, v0

    invoke-virtual {v4}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 407
    .local v5, "rel":Ljava/lang/String;
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, v5}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 408
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    move-object/from16 v17, v0

    .line 409
    .local v17, "in":Ljava/io/FileInputStream;
    :goto_1
    move-object/from16 v18, v2

    move-object/from16 v2, v17

    .end local v17    # "in":Ljava/io/FileInputStream;
    .local v2, "in":Ljava/io/FileInputStream;
    .local v18, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    :try_start_1
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move/from16 v17, v0

    move-object/from16 v19, v4

    .end local v4    # "file":Ljava/io/File;
    .local v17, "n":I
    .local v19, "file":Ljava/io/File;
    const/4 v4, -0x1

    if-eq v0, v4, :cond_0

    const/4 v0, 0x0

    move/from16 v4, v17

    .end local v17    # "n":I
    .local v4, "n":I
    :try_start_2
    invoke-virtual {v1, v3, v0, v4}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v17, v2

    move-object/from16 v2, v18

    move-object/from16 v4, v19

    goto :goto_1

    .line 408
    .end local v4    # "n":I
    :catchall_0
    move-exception v0

    move-object v4, v0

    goto :goto_2

    .line 409
    .restart local v17    # "n":I
    :cond_0
    move/from16 v4, v17

    .line 410
    .end local v17    # "n":I
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 411
    .end local v2    # "in":Ljava/io/FileInputStream;
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    .line 412
    .end local v5    # "rel":Ljava/lang/String;
    .end local v19    # "file":Ljava/io/File;
    move-object/from16 v0, v16

    move-object/from16 v2, v18

    goto :goto_0

    .line 408
    .restart local v2    # "in":Ljava/io/FileInputStream;
    .local v4, "file":Ljava/io/File;
    .restart local v5    # "rel":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v19, v4

    move-object v4, v0

    .end local v4    # "file":Ljava/io/File;
    .restart local v19    # "file":Ljava/io/File;
    :goto_2
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object/from16 v16, v2

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object/from16 v16, v2

    move-object v2, v0

    .end local v2    # "in":Ljava/io/FileInputStream;
    .local v16, "in":Ljava/io/FileInputStream;
    :try_start_5
    invoke-virtual {v4, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "zip":Ljava/util/zip/ZipOutputStream;
    .end local v8    # "id":Ljava/lang/String;
    .end local v9    # "base":Ljava/lang/String;
    .end local v10    # "meta":Lorg/json/JSONObject;
    .end local v15    # "archive":Ljava/io/File;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "type":Ljava/lang/String;
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "token":Ljava/lang/String;
    :goto_3
    throw v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    .line 405
    .end local v5    # "rel":Ljava/lang/String;
    .end local v16    # "in":Ljava/io/FileInputStream;
    .end local v18    # "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    .end local v19    # "file":Ljava/io/File;
    .restart local v1    # "zip":Ljava/util/zip/ZipOutputStream;
    .local v2, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    .restart local v8    # "id":Ljava/lang/String;
    .restart local v9    # "base":Ljava/lang/String;
    .restart local v10    # "meta":Lorg/json/JSONObject;
    .restart local v15    # "archive":Ljava/io/File;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "type":Ljava/lang/String;
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "token":Ljava/lang/String;
    :cond_1
    move-object/from16 v18, v2

    .line 413
    .end local v2    # "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    .end local v3    # "buffer":[B
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 415
    .end local v1    # "zip":Ljava/util/zip/ZipOutputStream;
    :try_start_6
    invoke-virtual {v15}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v0, v0, [B

    move-object v5, v0

    .line 416
    .local v5, "bytes":[B
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v15}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    move-object v1, v0

    .line 417
    .local v1, "in":Ljava/io/FileInputStream;
    const/4 v0, 0x0

    .local v0, "p":I
    :goto_4
    :try_start_7
    array-length v2, v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    if-ge v0, v2, :cond_2

    :try_start_8
    array-length v2, v5

    sub-int/2addr v2, v0

    invoke-virtual {v1, v5, v0, v2}, Ljava/io/FileInputStream;->read([BII)I

    move-result v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move v3, v2

    .local v3, "n":I
    if-lez v2, :cond_2

    add-int/2addr v0, v3

    goto :goto_4

    .line 416
    .end local v0    # "p":I
    .end local v3    # "n":I
    :catchall_3
    move-exception v0

    move-object v2, v0

    move-object/from16 v17, v5

    goto :goto_5

    .line 418
    .restart local v0    # "p":I
    :cond_2
    :try_start_9
    array-length v2, v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    if-ne v0, v2, :cond_3

    .line 419
    .end local v0    # "p":I
    :try_start_a
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 420
    .end local v1    # "in":Ljava/io/FileInputStream;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "project.zip"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v0, 0x2

    invoke-static {v5, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    const-string v0, "Upload Mi_Max Ai project for APK build"

    const/16 v16, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, p5

    move-object/from16 v17, v5

    .end local v5    # "bytes":[B
    .local v17, "bytes":[B
    move-object v5, v0

    move/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Lcom/mimax/ai/DeveloperStudioActivity;->putGithubFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 422
    .end local v17    # "bytes":[B
    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    .line 423
    return-void

    .line 418
    .restart local v0    # "p":I
    .restart local v1    # "in":Ljava/io/FileInputStream;
    .restart local v5    # "bytes":[B
    :cond_3
    move-object/from16 v17, v5

    .end local v5    # "bytes":[B
    .restart local v17    # "bytes":[B
    :try_start_b
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u062a\u0639\u0630\u0631\u062a \u0642\u0631\u0627\u0621\u0629 \u0623\u0631\u0634\u064a\u0641 \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u0643\u0627\u0645\u0644\u0627\u064b"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v1    # "in":Ljava/io/FileInputStream;
    .end local v8    # "id":Ljava/lang/String;
    .end local v9    # "base":Ljava/lang/String;
    .end local v10    # "meta":Lorg/json/JSONObject;
    .end local v15    # "archive":Ljava/io/File;
    .end local v17    # "bytes":[B
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "type":Ljava/lang/String;
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "token":Ljava/lang/String;
    throw v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 416
    .end local v0    # "p":I
    .restart local v1    # "in":Ljava/io/FileInputStream;
    .restart local v8    # "id":Ljava/lang/String;
    .restart local v9    # "base":Ljava/lang/String;
    .restart local v10    # "meta":Lorg/json/JSONObject;
    .restart local v15    # "archive":Ljava/io/File;
    .restart local v17    # "bytes":[B
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "type":Ljava/lang/String;
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "token":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object v2, v0

    goto :goto_5

    .end local v17    # "bytes":[B
    .restart local v5    # "bytes":[B
    :catchall_5
    move-exception v0

    move-object/from16 v17, v5

    move-object v2, v0

    .end local v5    # "bytes":[B
    .restart local v17    # "bytes":[B
    :goto_5
    :try_start_c
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_6

    :catchall_6
    move-exception v0

    move-object v3, v0

    :try_start_d
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v8    # "id":Ljava/lang/String;
    .end local v9    # "base":Ljava/lang/String;
    .end local v10    # "meta":Lorg/json/JSONObject;
    .end local v15    # "archive":Ljava/io/File;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "type":Ljava/lang/String;
    .end local p3    # "title":Ljava/lang/String;
    .end local p4    # "packageName":Ljava/lang/String;
    .end local p5    # "token":Ljava/lang/String;
    :goto_6
    throw v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 422
    .end local v1    # "in":Ljava/io/FileInputStream;
    .end local v17    # "bytes":[B
    .restart local v8    # "id":Ljava/lang/String;
    .restart local v9    # "base":Ljava/lang/String;
    .restart local v10    # "meta":Lorg/json/JSONObject;
    .restart local v15    # "archive":Ljava/io/File;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "type":Ljava/lang/String;
    .restart local p3    # "title":Ljava/lang/String;
    .restart local p4    # "packageName":Ljava/lang/String;
    .restart local p5    # "token":Ljava/lang/String;
    :catchall_7
    move-exception v0

    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    throw v0

    .line 402
    .local v1, "zip":Ljava/util/zip/ZipOutputStream;
    :catchall_8
    move-exception v0

    move-object v2, v0

    :try_start_e
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    goto :goto_7

    :catchall_9
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v2
.end method

.method private uploadProject(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 15
    .param p1, "project"    # Ljava/io/File;
    .param p2, "host"    # Ljava/lang/String;
    .param p3, "token"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 479
    move-object v1, p0

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "mimax-code-project.zip"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v0

    .line 480
    .local v2, "archive":Ljava/io/File;
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v3}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v3, v0

    .line 481
    .local v3, "zip":Ljava/util/zip/ZipOutputStream;
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    move-object v4, v0

    move-object/from16 v5, p1

    .local v4, "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    :try_start_1
    invoke-direct {p0, v5, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->collect(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 482
    const/16 v0, 0x2000

    new-array v6, v0, [B

    .line 483
    .local v6, "buffer":[B
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, -0x1

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/io/File;

    .line 484
    .local v8, "file":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v11

    invoke-virtual {v8}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v11

    invoke-virtual {v11}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v11

    .line 485
    .local v11, "rel":Ljava/lang/String;
    new-instance v12, Ljava/util/zip/ZipEntry;

    invoke-direct {v12, v11}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 486
    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v8}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 487
    .local v12, "in":Ljava/io/FileInputStream;
    :goto_1
    :try_start_2
    invoke-virtual {v12, v6}, Ljava/io/FileInputStream;->read([B)I

    move-result v13

    move v14, v13

    .local v14, "n":I
    if-eq v13, v10, :cond_0

    invoke-virtual {v3, v6, v9, v14}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 488
    .end local v14    # "n":I
    :cond_0
    :try_start_3
    invoke-virtual {v12}, Ljava/io/FileInputStream;->close()V

    .line 489
    .end local v12    # "in":Ljava/io/FileInputStream;
    invoke-virtual {v3}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 490
    .end local v8    # "file":Ljava/io/File;
    .end local v11    # "rel":Ljava/lang/String;
    goto :goto_0

    .line 486
    .restart local v8    # "file":Ljava/io/File;
    .restart local v11    # "rel":Ljava/lang/String;
    .restart local v12    # "in":Ljava/io/FileInputStream;
    :catchall_0
    move-exception v0

    move-object v7, v0

    :try_start_4
    invoke-virtual {v12}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v9, v0

    :try_start_5
    invoke-virtual {v7, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "archive":Ljava/io/File;
    .end local v3    # "zip":Ljava/util/zip/ZipOutputStream;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "host":Ljava/lang/String;
    .end local p3    # "token":Ljava/lang/String;
    :goto_2
    throw v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 491
    .end local v4    # "files":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    .end local v6    # "buffer":[B
    .end local v8    # "file":Ljava/io/File;
    .end local v11    # "rel":Ljava/lang/String;
    .end local v12    # "in":Ljava/io/FileInputStream;
    .restart local v2    # "archive":Ljava/io/File;
    .restart local v3    # "zip":Ljava/util/zip/ZipOutputStream;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "host":Ljava/lang/String;
    .restart local p3    # "token":Ljava/lang/String;
    :cond_1
    invoke-virtual {v3}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 492
    .end local v3    # "zip":Ljava/util/zip/ZipOutputStream;
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, p2

    invoke-direct {p0, v6}, Lcom/mimax/ai/DeveloperStudioActivity;->trimHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "/upload"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 493
    .local v3, "c":Ljava/net/HttpURLConnection;
    const-string v4, "POST"

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v4, 0x3a98

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v4, 0x2bf20

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 494
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(J)V

    .line 495
    const-string v4, "X-MiMax-Token"

    move-object/from16 v7, p3

    invoke-virtual {v3, v4, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Content-Type"

    const-string v8, "application/zip"

    invoke-virtual {v3, v4, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    .local v4, "out":Ljava/io/OutputStream;
    :try_start_6
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 497
    .local v8, "in":Ljava/io/FileInputStream;
    :try_start_7
    new-array v0, v0, [B

    .local v0, "buffer":[B
    :goto_3
    invoke-virtual {v8, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v11

    move v12, v11

    .local v12, "n":I
    if-eq v11, v10, :cond_2

    invoke-virtual {v4, v0, v9, v12}, Ljava/io/OutputStream;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_3

    .line 498
    .end local v0    # "buffer":[B
    .end local v12    # "n":I
    :cond_2
    :try_start_8
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .end local v8    # "in":Ljava/io/FileInputStream;
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 499
    .end local v4    # "out":Ljava/io/OutputStream;
    :cond_3
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 500
    .local v0, "code":I
    const/16 v4, 0x190

    if-ge v0, v4, :cond_4

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    goto :goto_4

    :cond_4
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v8

    :goto_4
    invoke-direct {p0, v8}, Lcom/mimax/ai/DeveloperStudioActivity;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v8

    .line 501
    .local v8, "body":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 502
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 503
    .local v9, "response":Lorg/json/JSONObject;
    if-ge v0, v4, :cond_5

    const-string v4, "ok"

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 504
    return-void

    .line 503
    :cond_5
    new-instance v4, Ljava/lang/Exception;

    const-string v10, "error"

    const-string v11, "\u0641\u0634\u0644 \u0631\u0641\u0639 \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u0625\u0644\u0649 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631"

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v4, v10}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 496
    .end local v0    # "code":I
    .end local v9    # "response":Lorg/json/JSONObject;
    .restart local v4    # "out":Ljava/io/OutputStream;
    .local v8, "in":Ljava/io/FileInputStream;
    :catchall_2
    move-exception v0

    move-object v9, v0

    :try_start_9
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object v10, v0

    :try_start_a
    invoke-virtual {v9, v10}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "archive":Ljava/io/File;
    .end local v3    # "c":Ljava/net/HttpURLConnection;
    .end local v4    # "out":Ljava/io/OutputStream;
    .end local p1    # "project":Ljava/io/File;
    .end local p2    # "host":Ljava/lang/String;
    .end local p3    # "token":Ljava/lang/String;
    :goto_5
    throw v9
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .end local v8    # "in":Ljava/io/FileInputStream;
    .restart local v2    # "archive":Ljava/io/File;
    .restart local v3    # "c":Ljava/net/HttpURLConnection;
    .restart local v4    # "out":Ljava/io/OutputStream;
    .restart local p1    # "project":Ljava/io/File;
    .restart local p2    # "host":Ljava/lang/String;
    .restart local p3    # "token":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object v8, v0

    if-eqz v4, :cond_6

    :try_start_b
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    move-object v9, v0

    invoke-virtual {v8, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_6
    throw v8

    .line 480
    .end local v4    # "out":Ljava/io/OutputStream;
    .local v3, "zip":Ljava/util/zip/ZipOutputStream;
    :catchall_6
    move-exception v0

    goto :goto_7

    :catchall_7
    move-exception v0

    move-object/from16 v5, p1

    :goto_7
    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object v4, v0

    :try_start_c
    invoke-virtual {v3}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v0

    move-object v8, v0

    invoke-virtual {v4, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v4
.end method

.method private write(Ljava/io/File;Ljava/lang/String;)V
    .locals 4
    .param p1, "f"    # Ljava/io/File;
    .param p2, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 548
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .local v0, "parent":Ljava/io/File;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 549
    :cond_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .local v1, "out":Ljava/io/FileOutputStream;
    :try_start_0
    const-string v2, "UTF-8"

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 550
    .end local v1    # "out":Ljava/io/FileOutputStream;
    return-void

    .line 549
    .restart local v1    # "out":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
.end method


# virtual methods
.method synthetic lambda$buildLocalApk$10$com-mimax-ai-DeveloperStudioActivity(Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .locals 2
    .param p1, "project"    # Ljava/io/File;
    .param p2, "html"    # Z
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "pkg"    # Ljava/lang/String;
    .param p5, "icon"    # Ljava/io/File;

    .line 281
    :try_start_0
    invoke-static/range {p0 .. p5}, Lcom/mimax/ai/LocalApkBuilder;->build(Landroid/content/Context;Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 282
    .local v0, "apk":Ljava/io/File;
    new-instance v1, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/io/File;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 296
    .end local v0    # "apk":Ljava/io/File;
    goto :goto_0

    .line 291
    :catch_0
    move-exception v0

    .line 292
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 297
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$buildLocalApk$11$com-mimax-ai-DeveloperStudioActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 15
    .param p1, "appTitle"    # Landroid/widget/EditText;
    .param p2, "packageName"    # Landroid/widget/EditText;
    .param p3, "dialog"    # Landroid/content/DialogInterface;
    .param p4, "which"    # I

    .line 270
    move-object v7, p0

    invoke-virtual/range {p1 .. p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 271
    .local v8, "title":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 272
    .local v9, "pkg":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*){1,7}"

    invoke-virtual {v9, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 275
    :cond_0
    iget-object v10, v7, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    .line 276
    .local v10, "project":Ljava/io/File;
    iget-boolean v11, v7, Lcom/mimax/ai/DeveloperStudioActivity;->currentHtml:Z

    .line 277
    .local v11, "html":Z
    iget-object v12, v7, Lcom/mimax/ai/DeveloperStudioActivity;->selectedProjectIcon:Ljava/io/File;

    .line 278
    .local v12, "icon":Ljava/io/File;
    const-string v0, "\u062c\u0627\u0631\u064a \u062a\u062c\u0647\u064a\u0632 APK \u0648\u0645\u062d\u0627\u0630\u0627\u062a\u0647 \u0648\u062a\u0648\u0642\u064a\u0639\u0647 \u0639\u0644\u0649 \u0627\u0644\u0647\u0627\u062a\u0641..."

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->statusUpdate(Ljava/lang/String;)V

    .line 279
    new-instance v13, Ljava/lang/Thread;

    new-instance v14, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;

    move-object v0, v14

    move-object v1, p0

    move-object v2, v10

    move v3, v11

    move-object v4, v8

    move-object v5, v9

    move-object v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/io/File;ZLjava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    invoke-direct {v13, v14}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 297
    invoke-virtual {v13}, Ljava/lang/Thread;->start()V

    .line 298
    return-void

    .line 273
    .end local v10    # "project":Ljava/io/File;
    .end local v11    # "html":Z
    .end local v12    # "icon":Ljava/io/File;
    :cond_1
    :goto_0
    const-string v0, "\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0633\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0648\u0627\u0633\u0645 \u0627\u0644\u062d\u0632\u0645\u0629"

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildLocalApk$7$com-mimax-ai-DeveloperStudioActivity()V
    .locals 2

    .line 260
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 261
    .local v0, "pick":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 262
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 263
    const/16 v1, 0x3a4

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 264
    return-void
.end method

.method synthetic lambda$buildLocalApk$8$com-mimax-ai-DeveloperStudioActivity(Ljava/io/File;)V
    .locals 3
    .param p1, "apk"    # Ljava/io/File;

    .line 283
    iput-object p1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->pendingApk:Ljava/io/File;

    .line 284
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 285
    .local v0, "save":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 286
    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 287
    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 288
    const-string v1, "\u0627\u0643\u062a\u0645\u0644 \u0627\u0644\u0628\u0646\u0627\u0621. \u0627\u062e\u062a\u0631 \u0645\u0643\u0627\u0646 \u062d\u0641\u0638 APK."

    invoke-direct {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->statusUpdate(Ljava/lang/String;)V

    .line 289
    const/16 v1, 0x3a2

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 290
    return-void
.end method

.method synthetic lambda$buildLocalApk$9$com-mimax-ai-DeveloperStudioActivity(Ljava/lang/Exception;)V
    .locals 2
    .param p1, "e"    # Ljava/lang/Exception;

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0641\u0634\u0644 \u0627\u0644\u0628\u0646\u0627\u0621 \u0627\u0644\u0645\u062d\u0644\u064a: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->statusUpdate(Ljava/lang/String;)V

    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0641\u0634\u0644 \u0628\u0646\u0627\u0621 APK \u0645\u062d\u0644\u064a\u0627\u064b: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 295
    return-void
.end method

.method synthetic lambda$createProject$4$com-mimax-ai-DeveloperStudioActivity(Z[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "html"    # Z
    .param p2, "ids"    # [Ljava/lang/String;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 135
    aget-object v0, p2, p4

    invoke-direct {p0, p1, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->promptProjectName(ZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$previewHtml$6$com-mimax-ai-DeveloperStudioActivity()V
    .locals 2

    .line 234
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->openProject(Ljava/io/File;Z)V

    return-void
.end method

.method synthetic lambda$promptProjectName$5$com-mimax-ai-DeveloperStudioActivity(Landroid/widget/EditText;Ljava/lang/String;ZLandroid/content/DialogInterface;I)V
    .locals 6
    .param p1, "name"    # Landroid/widget/EditText;
    .param p2, "templateId"    # Ljava/lang/String;
    .param p3, "html"    # Z
    .param p4, "d"    # Landroid/content/DialogInterface;
    .param p5, "w"    # I

    .line 142
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 143
    .local v0, "raw":Ljava/lang/String;
    const-string v1, "[^a-z0-9_-]"

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 144
    .local v1, "safe":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    const-string v2, "\u0627\u0643\u062a\u0628 \u0627\u0633\u0645\u0627\u064b \u0635\u0627\u0644\u062d\u0627\u064b \u0645\u0646 \u062d\u0631\u0641\u064a\u0646 \u0639\u0644\u0649 \u0627\u0644\u0623\u0642\u0644"

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 145
    :cond_0
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/mimax/ai/DeveloperStudioActivity;->workspace:Ljava/io/File;

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 146
    .local v2, "dir":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "\u064a\u0648\u062c\u062f \u0645\u0634\u0631\u0648\u0639 \u0628\u0647\u0630\u0627 \u0627\u0644\u0627\u0633\u0645"

    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 147
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u0645\u0634\u0631\u0648\u0639"

    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 149
    :cond_2
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "project-templates/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->copyAssetTree(Ljava/lang/String;Ljava/io/File;)V

    .line 150
    new-instance v3, Ljava/io/File;

    if-eqz p3, :cond_3

    const-string v4, "main.html"

    goto :goto_0

    :cond_3
    const-string v4, "main.py"

    :goto_0
    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 151
    invoke-direct {p0, v2, p3}, Lcom/mimax/ai/DeveloperStudioActivity;->openProject(Ljava/io/File;Z)V

    .line 152
    goto :goto_1

    .line 150
    :cond_4
    new-instance v3, Ljava/lang/Exception;

    const-string v4, "\u0645\u0644\u0641 \u0627\u0644\u0628\u062f\u0627\u064a\u0629 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f \u0641\u064a \u0627\u0644\u0642\u0627\u0644\u0628"

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "raw":Ljava/lang/String;
    .end local v1    # "safe":Ljava/lang/String;
    .end local v2    # "dir":Ljava/io/File;
    .end local p1    # "name":Landroid/widget/EditText;
    .end local p2    # "templateId":Ljava/lang/String;
    .end local p3    # "html":Z
    .end local p4    # "d":Landroid/content/DialogInterface;
    .end local p5    # "w":I
    throw v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    .restart local v0    # "raw":Ljava/lang/String;
    .restart local v1    # "safe":Ljava/lang/String;
    .restart local v2    # "dir":Ljava/io/File;
    .restart local p1    # "name":Landroid/widget/EditText;
    .restart local p2    # "templateId":Ljava/lang/String;
    .restart local p3    # "html":Z
    .restart local p4    # "d":Landroid/content/DialogInterface;
    .restart local p5    # "w":I
    :catch_0
    move-exception v3

    .local v3, "ex":Ljava/lang/Exception;
    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->deleteTree(Ljava/io/File;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0641\u0634\u0644 \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u0645\u0634\u0631\u0648\u0639: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 153
    .end local v3    # "ex":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method synthetic lambda$showCloudBuildDialog$14$com-mimax-ai-DeveloperStudioActivity()V
    .locals 3

    .line 383
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 384
    const-string v1, "\u062a\u0645 \u0631\u0641\u0639 \u0627\u0644\u0645\u0634\u0631\u0648\u0639"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 385
    const-string v1, "\u062a\u0645 \u0631\u0641\u0639 \u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0645\u0634\u0631\u0648\u0639 \u0648\u0628\u062f\u0623 GitHub Actions \u0627\u0644\u0628\u0646\u0627\u0621 \u062a\u0644\u0642\u0627\u0626\u064a\u0627\u064b \u0639\u0646\u062f \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062a\u063a\u064a\u064a\u0631. \u0627\u0641\u062a\u062d \u0635\u0641\u062d\u0629 Actions \u0641\u064a \u0627\u0644\u0645\u0633\u062a\u0648\u062f\u0639 \u0644\u0645\u062a\u0627\u0628\u0639\u0629 \u0627\u0644\u0646\u062a\u064a\u062c\u0629 \u0648\u062a\u0646\u0632\u064a\u0644 APK \u0645\u0646 Artifacts. \u0647\u0630\u0627 \u0628\u0646\u0627\u0621 \u0633\u062d\u0627\u0628\u064a \u0648\u0644\u064a\u0633 \u0645\u062d\u0644\u064a\u0627\u064b."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 386
    const-string v1, "\u062d\u0633\u0646\u0627\u064b"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 383
    return-void
.end method

.method synthetic lambda$showCloudBuildDialog$15$com-mimax-ai-DeveloperStudioActivity(Ljava/lang/Exception;)V
    .locals 2
    .param p1, "e"    # Ljava/lang/Exception;

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0641\u0634\u0644 \u0631\u0641\u0639/\u0628\u062f\u0621 \u0627\u0644\u0628\u0646\u0627\u0621: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showCloudBuildDialog$16$com-mimax-ai-DeveloperStudioActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "pat"    # Ljava/lang/String;

    .line 382
    :try_start_0
    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    iget-boolean v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentHtml:Z

    if-eqz v0, :cond_0

    const-string v0, "html"

    goto :goto_0

    :cond_0
    const-string v0, "python"

    :goto_0
    move-object v2, v0

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/DeveloperStudioActivity;->uploadForCloudBuild(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    new-instance v0, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 389
    goto :goto_1

    .line 387
    :catch_0
    move-exception v0

    .line 388
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 390
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method synthetic lambda$showCloudBuildDialog$17$com-mimax-ai-DeveloperStudioActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 5
    .param p1, "appTitle"    # Landroid/widget/EditText;
    .param p2, "packageName"    # Landroid/widget/EditText;
    .param p3, "token"    # Landroid/widget/EditText;
    .param p4, "d"    # Landroid/content/DialogInterface;
    .param p5, "w"    # I

    .line 374
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 375
    .local v0, "title":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 376
    .local v1, "pkg":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 377
    .local v2, "pat":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*){1,7}"

    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 380
    :cond_0
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda10;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/mimax/ai/DeveloperStudioActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/DeveloperStudioActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 390
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 391
    return-void

    .line 378
    :cond_1
    :goto_0
    const-string v3, "\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0633\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0648\u0627\u0644\u062d\u0632\u0645\u0629 \u0648\u0631\u0645\u0632 GitHub"

    invoke-direct {p0, v3}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showHome$1$com-mimax-ai-DeveloperStudioActivity()V
    .locals 1

    .line 92
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->createProject(Z)V

    return-void
.end method

.method synthetic lambda$showHome$2$com-mimax-ai-DeveloperStudioActivity()V
    .locals 1

    .line 93
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->createProject(Z)V

    return-void
.end method

.method synthetic lambda$showHome$3$com-mimax-ai-DeveloperStudioActivity(Ljava/io/File;Z)V
    .locals 0
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "isHtml"    # Z

    .line 112
    invoke-direct {p0, p1, p2}, Lcom/mimax/ai/DeveloperStudioActivity;->openProject(Ljava/io/File;Z)V

    return-void
.end method

.method synthetic lambda$showProjectFiles$12$com-mimax-ai-DeveloperStudioActivity(Ljava/io/File;)V
    .locals 0
    .param p1, "f"    # Ljava/io/File;

    .line 321
    invoke-direct {p0, p1}, Lcom/mimax/ai/DeveloperStudioActivity;->openProjectFile(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$showProjectFiles$13$com-mimax-ai-DeveloperStudioActivity()V
    .locals 2

    .line 325
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 326
    .local v0, "pick":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 327
    const/16 v1, 0x3a3

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 328
    return-void
.end method

.method synthetic lambda$statusUpdate$18$com-mimax-ai-DeveloperStudioActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 451
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 12
    .param p1, "request"    # I
    .param p2, "result"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 563
    const-string v0, "mimax-project-icon.png"

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 564
    const/16 v1, 0x3a3

    const/4 v2, 0x0

    const/16 v3, 0x2000

    const/4 v4, -0x1

    if-ne p1, v1, :cond_3

    if-ne p2, v4, :cond_3

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    if-eqz v1, :cond_3

    .line 565
    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 566
    .local v1, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "imported_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 567
    .local v5, "name":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v6

    .line 568
    .local v6, "display":Ljava/lang/String;
    if-eqz v6, :cond_0

    const-string v7, "[A-Za-z0-9._-]{1,100}"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v5, v6

    .line 569
    :cond_0
    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Lcom/mimax/ai/DeveloperStudioActivity;->currentProject:Ljava/io/File;

    invoke-direct {v7, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 570
    .local v7, "dest":Ljava/io/File;
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .local v8, "out":Ljava/io/FileOutputStream;
    :try_start_2
    new-array v9, v3, [B

    .local v9, "buf":[B
    :goto_0
    invoke-virtual {v1, v9}, Ljava/io/InputStream;->read([B)I

    move-result v10

    move v11, v10

    .local v11, "n":I
    if-eq v10, v4, :cond_1

    invoke-virtual {v8, v9, v2, v11}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .end local v9    # "buf":[B
    .end local v11    # "n":I
    :cond_1
    :try_start_3
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 571
    .end local v8    # "out":Ljava/io/FileOutputStream;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u062a\u0645 \u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 572
    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->showProjectFiles()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 573
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "display":Ljava/lang/String;
    .end local v7    # "dest":Ljava/io/File;
    if-eqz v1, :cond_3

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    .line 570
    .restart local v5    # "name":Ljava/lang/String;
    .restart local v6    # "display":Ljava/lang/String;
    .restart local v7    # "dest":Ljava/io/File;
    .restart local v8    # "out":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v9

    :try_start_5
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v10

    :try_start_6
    invoke-virtual {v9, v10}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "in":Ljava/io/InputStream;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :goto_1
    throw v9
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 565
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "display":Ljava/lang/String;
    .end local v7    # "dest":Ljava/io/File;
    .end local v8    # "out":Ljava/io/FileOutputStream;
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catchall_2
    move-exception v5

    if-eqz v1, :cond_2

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v6

    :try_start_8
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :cond_2
    :goto_2
    throw v5
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 573
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0641\u0634\u0644 \u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 575
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_3
    :goto_3
    const/16 v1, 0x3a4

    if-ne p1, v1, :cond_6

    if-ne p2, v4, :cond_6

    if-eqz p3, :cond_6

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 576
    :try_start_9
    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    .line 577
    .local v1, "in":Ljava/io/InputStream;
    :try_start_a
    new-instance v5, Ljava/io/FileOutputStream;

    new-instance v6, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getCacheDir()Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 578
    .local v5, "out":Ljava/io/FileOutputStream;
    :try_start_b
    new-array v6, v3, [B

    .line 579
    .local v6, "buffer":[B
    :goto_4
    invoke-virtual {v1, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    move v8, v7

    .local v8, "n":I
    if-eq v7, v4, :cond_4

    invoke-virtual {v5, v6, v2, v8}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_4

    .line 580
    :cond_4
    new-instance v7, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getCacheDir()Ljava/io/File;

    move-result-object v9

    invoke-direct {v7, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v7, p0, Lcom/mimax/ai/DeveloperStudioActivity;->selectedProjectIcon:Ljava/io/File;

    .line 581
    const-string v0, "\u062a\u0645 \u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0629. \u0627\u0636\u063a\u0637 \u0625\u0646\u0634\u0627\u0621 APK \u0644\u0644\u0645\u062a\u0627\u0628\u0639\u0629."

    invoke-direct {p0, v0}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 582
    .end local v6    # "buffer":[B
    .end local v8    # "n":I
    :try_start_c
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .end local v5    # "out":Ljava/io/FileOutputStream;
    if-eqz v1, :cond_6

    :try_start_d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1

    goto :goto_7

    .line 576
    .restart local v5    # "out":Ljava/io/FileOutputStream;
    :catchall_4
    move-exception v0

    :try_start_e
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v6

    :try_start_f
    invoke-virtual {v0, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "in":Ljava/io/InputStream;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :goto_5
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .end local v5    # "out":Ljava/io/FileOutputStream;
    .restart local v1    # "in":Ljava/io/InputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catchall_6
    move-exception v0

    if-eqz v1, :cond_5

    :try_start_10
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception v5

    :try_start_11
    invoke-virtual {v0, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :cond_5
    :goto_6
    throw v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_1

    .line 582
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catch_1
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0629: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 584
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_6
    :goto_7
    const/16 v0, 0x3a2

    if-ne p1, v0, :cond_a

    if-ne p2, v4, :cond_a

    if-eqz p3, :cond_a

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->pendingApk:Ljava/io/File;

    if-eqz v0, :cond_a

    .line 585
    :try_start_12
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lcom/mimax/ai/DeveloperStudioActivity;->pendingApk:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_2

    .local v0, "in":Ljava/io/InputStream;
    :try_start_13
    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    .line 586
    .local v1, "out":Ljava/io/OutputStream;
    :try_start_14
    new-array v3, v3, [B

    .local v3, "buffer":[B
    :goto_8
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    move v6, v5

    .local v6, "n":I
    if-eq v5, v4, :cond_7

    invoke-virtual {v1, v3, v2, v6}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_8

    .line 587
    :cond_7
    const-string v2, "\u062a\u0645 \u062d\u0641\u0638 \u0645\u0644\u0641 APK \u0628\u0646\u062c\u0627\u062d"

    invoke-direct {p0, v2}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    .line 588
    .end local v3    # "buffer":[B
    .end local v6    # "n":I
    if-eqz v1, :cond_8

    :try_start_15
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    .end local v1    # "out":Ljava/io/OutputStream;
    :cond_8
    :try_start_16
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_2

    goto :goto_b

    .line 585
    .restart local v1    # "out":Ljava/io/OutputStream;
    :catchall_8
    move-exception v2

    if-eqz v1, :cond_9

    :try_start_17
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_9

    goto :goto_9

    :catchall_9
    move-exception v3

    :try_start_18
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "in":Ljava/io/InputStream;
    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :cond_9
    :goto_9
    throw v2
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_a

    .end local v1    # "out":Ljava/io/OutputStream;
    .restart local v0    # "in":Ljava/io/InputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catchall_a
    move-exception v1

    :try_start_19
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_b

    goto :goto_a

    :catchall_b
    move-exception v2

    :try_start_1a
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "request":I
    .end local p2    # "result":I
    .end local p3    # "data":Landroid/content/Intent;
    :goto_a
    throw v1
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_2

    .line 588
    .end local v0    # "in":Ljava/io/InputStream;
    .restart local p1    # "request":I
    .restart local p2    # "result":I
    .restart local p3    # "data":Landroid/content/Intent;
    :catch_2
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u062d\u0641\u0638 APK: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/DeveloperStudioActivity;->toast(Ljava/lang/String;)V

    .line 590
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_a
    :goto_b
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "state"    # Landroid/os/Bundle;

    .line 68
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 69
    invoke-static {p0}, Lcom/mimax/ai/Store;->init(Landroid/content/Context;)V

    .line 70
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "workspace"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->workspace:Ljava/io/File;

    .line 71
    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->workspace:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/DeveloperStudioActivity;->workspace:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xe8ded3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 73
    invoke-virtual {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 74
    invoke-direct {p0}, Lcom/mimax/ai/DeveloperStudioActivity;->showHome()V

    .line 75
    return-void
.end method
