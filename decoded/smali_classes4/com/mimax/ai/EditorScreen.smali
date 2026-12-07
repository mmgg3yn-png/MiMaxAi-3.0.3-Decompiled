.class Lcom/mimax/ai/EditorScreen;
.super Ljava/lang/Object;
.source "EditorScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/EditorScreen$Saver;
    }
.end annotation


# static fields
.field static final CS:[Ljava/lang/String;

.field static final MAX:I = 0x200000


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 17
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "UTF-8"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "windows-1256"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "ISO-8859-1"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "UTF-16LE"

    aput-object v2, v0, v1

    sput-object v0, Lcom/mimax/ai/EditorScreen;->CS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static build(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V
    .locals 16
    .param p0, "a"    # Lcom/mimax/ai/MainActivity;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "editable"    # Z
    .param p4, "saver"    # Lcom/mimax/ai/EditorScreen$Saver;

    .line 37
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v5, p1

    invoke-virtual {v0, v5, v3, v4}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 38
    iget-object v6, v0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 39
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 40
    .local v6, "col":Landroid/widget/LinearLayout;
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 41
    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    const/16 v9, 0x8

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v6, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 42
    new-array v8, v3, [Ljava/lang/String;

    const-string v10, "UTF-8"

    aput-object v10, v8, v4

    .line 43
    .local v8, "cs":[Ljava/lang/String;
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 44
    .local v10, "ed":Landroid/widget/EditText;
    sget-object v11, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 45
    sget v11, Lcom/mimax/ai/R$id;->mm_font:I

    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v10, v11, v12}, Landroid/widget/EditText;->setTag(ILjava/lang/Object;)V

    .line 46
    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setTextSize(F)V

    .line 47
    iget v12, v0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v10, v12}, Landroid/widget/EditText;->setTextColor(I)V

    .line 48
    const/16 v12, 0x33

    invoke-virtual {v10, v12}, Landroid/widget/EditText;->setGravity(I)V

    .line 49
    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 50
    const v12, 0xa0001

    invoke-virtual {v10, v12}, Landroid/widget/EditText;->setInputType(I)V

    .line 51
    iget v12, v0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v13, v0, Lcom/mimax/ai/MainActivity;->LN:I

    const/16 v14, 0xe

    invoke-virtual {v0, v12, v14, v13}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 52
    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v15

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v10, v12, v13, v15, v7}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 53
    aget-object v7, v8, v4

    invoke-static {v1, v7}, Lcom/mimax/ai/EditorScreen;->decode([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 54
    if-nez p3, :cond_0

    const/4 v7, 0x0

    invoke-virtual {v10, v7}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setTextIsSelectable(Z)V

    .line 56
    :cond_0
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 57
    .local v7, "tool":Landroid/widget/LinearLayout;
    const/16 v12, 0x10

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 58
    new-instance v12, Landroid/widget/EditText;

    invoke-direct {v12, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 59
    .local v12, "q":Landroid/widget/EditText;
    const-string v13, "\u0628\u062d\u062b"

    invoke-virtual {v12, v13}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 60
    iget v13, v0, Lcom/mimax/ai/MainActivity;->MUT:I

    invoke-virtual {v12, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 61
    iget v13, v0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v12, v13}, Landroid/widget/EditText;->setTextColor(I)V

    .line 62
    invoke-virtual {v12, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 63
    invoke-virtual {v12, v11}, Landroid/widget/EditText;->setTextSize(F)V

    .line 64
    iget v3, v0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v11, v0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {v0, v3, v14, v11}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 65
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v11

    const/4 v13, 0x6

    invoke-virtual {v0, v13}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v13}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v12, v11, v14, v3, v13}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 66
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x28

    invoke-virtual {v0, v11}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v3, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda2;

    invoke-direct {v3, v10, v12, v0}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda2;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/mimax/ai/MainActivity;)V

    const-string v13, "\u0627\u0644\u062a\u0627\u0644\u064a"

    invoke-virtual {v0, v13, v3}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    .line 75
    invoke-virtual {v0, v11}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v15

    const/4 v9, -0x2

    invoke-direct {v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 67
    invoke-virtual {v7, v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v3, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, v8, v10, v1}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/MainActivity;[Ljava/lang/String;Landroid/widget/EditText;[B)V

    const-string v13, "\u0627\u0644\u062a\u0631\u0645\u064a\u0632"

    invoke-virtual {v0, v13, v3}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    .line 80
    invoke-virtual {v0, v11}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 76
    invoke-virtual {v7, v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    if-eqz p3, :cond_1

    if-eqz v2, :cond_1

    .line 82
    new-instance v3, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;

    invoke-direct {v3, v10, v8, v0, v2}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda4;-><init>(Landroid/widget/EditText;[Ljava/lang/String;Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/EditorScreen$Saver;)V

    const-string v13, "\u062d\u0641\u0638"

    invoke-virtual {v0, v13, v3}, Lcom/mimax/ai/MainActivity;->small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    .line 85
    invoke-virtual {v0, v11}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v13, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 82
    invoke-virtual {v7, v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    :cond_1
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v3, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 89
    .local v3, "ep":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 90
    invoke-virtual {v6, v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    return-void
.end method

.method static decode([BLjava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "d"    # [B
    .param p1, "cs"    # Ljava/lang/String;

    .line 33
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-static {p1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method static synthetic lambda$build$3(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/mimax/ai/MainActivity;Landroid/view/View;)V
    .locals 4
    .param p0, "ed"    # Landroid/widget/EditText;
    .param p1, "q"    # Landroid/widget/EditText;
    .param p2, "a"    # Lcom/mimax/ai/MainActivity;
    .param p3, "v"    # Landroid/view/View;

    .line 68
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .local v0, "t":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 69
    .local v1, "s":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 70
    :cond_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 71
    .local v2, "i":I
    if-gez v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 72
    :cond_1
    if-gez v2, :cond_2

    const-string v3, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0646\u062a\u0627\u0626\u062c"

    invoke-virtual {p2, v3}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 73
    :cond_2
    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    .line 74
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {p0, v2, v3}, Landroid/widget/EditText;->setSelection(II)V

    .line 75
    return-void
.end method

.method static synthetic lambda$build$4([Ljava/lang/String;Landroid/widget/EditText;[BLcom/mimax/ai/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p0, "cs"    # [Ljava/lang/String;
    .param p1, "ed"    # Landroid/widget/EditText;
    .param p2, "data"    # [B
    .param p3, "a"    # Lcom/mimax/ai/MainActivity;
    .param p4, "d0"    # Landroid/content/DialogInterface;
    .param p5, "w"    # I

    .line 77
    sget-object v0, Lcom/mimax/ai/EditorScreen;->CS:[Ljava/lang/String;

    aget-object v0, v0, p5

    const/4 v1, 0x0

    aput-object v0, p0, v1

    .line 78
    aget-object v0, p0, v1

    invoke-static {p2, v0}, Lcom/mimax/ai/EditorScreen;->decode([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0625\u0639\u0627\u062f\u0629 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0623\u0635\u0644 \u0628\u062a\u0631\u0645\u064a\u0632 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (\u062a\u064f\u0641\u0642\u062f \u0627\u0644\u062a\u0639\u062f\u064a\u0644\u0627\u062a \u063a\u064a\u0631 \u0627\u0644\u0645\u062d\u0641\u0648\u0638\u0629)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 80
    return-void
.end method

.method static synthetic lambda$build$5(Lcom/mimax/ai/MainActivity;[Ljava/lang/String;Landroid/widget/EditText;[BLandroid/view/View;)V
    .locals 3
    .param p0, "a"    # Lcom/mimax/ai/MainActivity;
    .param p1, "cs"    # [Ljava/lang/String;
    .param p2, "ed"    # Landroid/widget/EditText;
    .param p3, "data"    # [B
    .param p4, "v"    # Landroid/view/View;

    .line 76
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    const-string v1, "\u062a\u0631\u0645\u064a\u0632 \u0627\u0644\u0646\u0635"

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    sget-object v1, Lcom/mimax/ai/EditorScreen;->CS:[Ljava/lang/String;

    new-instance v2, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda8;

    invoke-direct {v2, p1, p2, p3, p0}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda8;-><init>([Ljava/lang/String;Landroid/widget/EditText;[BLcom/mimax/ai/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 76
    return-void
.end method

.method static synthetic lambda$build$6(Lcom/mimax/ai/EditorScreen$Saver;[B)V
    .locals 0
    .param p0, "saver"    # Lcom/mimax/ai/EditorScreen$Saver;
    .param p1, "out"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    invoke-interface {p0, p1}, Lcom/mimax/ai/EditorScreen$Saver;->save([B)V

    return-void
.end method

.method static synthetic lambda$build$7(Lcom/mimax/ai/MainActivity;)V
    .locals 1
    .param p0, "a"    # Lcom/mimax/ai/MainActivity;

    .line 84
    const-string v0, "\u062a\u0645 \u0627\u0644\u062d\u0641\u0638"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$build$8(Landroid/widget/EditText;[Ljava/lang/String;Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/EditorScreen$Saver;Landroid/view/View;)V
    .locals 5
    .param p0, "ed"    # Landroid/widget/EditText;
    .param p1, "cs"    # [Ljava/lang/String;
    .param p2, "a"    # Lcom/mimax/ai/MainActivity;
    .param p3, "saver"    # Lcom/mimax/ai/EditorScreen$Saver;
    .param p4, "v"    # Landroid/view/View;

    .line 83
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 84
    .local v0, "out":[B
    new-instance v1, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda5;

    invoke-direct {v1, p3, v0}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/EditorScreen$Saver;[B)V

    new-instance v2, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda6;

    invoke-direct {v2, p2}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "\u062c\u0627\u0631\u064d \u0627\u0644\u062d\u0641\u0638\u2026"

    const/4 v4, 0x0

    invoke-virtual {p2, v3, v4, v1, v2}, Lcom/mimax/ai/MainActivity;->runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V

    .line 85
    return-void
.end method

.method static synthetic lambda$open$0(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V
    .locals 0
    .param p0, "a"    # Lcom/mimax/ai/MainActivity;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "editable"    # Z
    .param p4, "saver"    # Lcom/mimax/ai/EditorScreen$Saver;

    .line 26
    invoke-static {p0, p1, p2, p3, p4}, Lcom/mimax/ai/EditorScreen;->build(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    return-void
.end method

.method static synthetic lambda$open$1(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V
    .locals 7
    .param p0, "a"    # Lcom/mimax/ai/MainActivity;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "editable"    # Z
    .param p4, "saver"    # Lcom/mimax/ai/EditorScreen$Saver;

    .line 26
    new-instance v6, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    invoke-virtual {p0, p1, v6}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$open$2(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V
    .locals 0
    .param p0, "a"    # Lcom/mimax/ai/MainActivity;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "editable"    # Z
    .param p4, "saver"    # Lcom/mimax/ai/EditorScreen$Saver;

    .line 29
    invoke-static {p0, p1, p2, p3, p4}, Lcom/mimax/ai/EditorScreen;->build(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    return-void
.end method

.method static open(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V
    .locals 8
    .param p0, "a"    # Lcom/mimax/ai/MainActivity;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "editable"    # Z
    .param p4, "saver"    # Lcom/mimax/ai/EditorScreen$Saver;

    .line 21
    array-length v0, p2

    const/high16 v1, 0x200000

    if-le v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0627\u0644\u0645\u0644\u0641 \u0643\u0628\u064a\u0631 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p2

    int-to-long v1, v1

    invoke-static {v1, v2}, Lcom/mimax/ai/engine/Io;->human(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") \u0644\u0644\u062a\u062d\u0631\u064a\u0631 \u0627\u0644\u0646\u0635\u064a. \u0627\u0644\u062d\u062f 2MB."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    return-void

    .line 22
    :cond_0
    const/4 v0, 0x0

    .line 23
    .local v0, "bin":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p2

    const/16 v3, 0x1f40

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_2

    aget-byte v2, p2, v1

    if-nez v2, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    move v6, v0

    .line 24
    .end local v0    # "bin":Z
    .end local v1    # "i":I
    .local v6, "bin":Z
    if-eqz v6, :cond_3

    .line 25
    new-instance v7, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda0;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    const-string v0, "\u0627\u0644\u0645\u0644\u0641 \u064a\u0628\u062f\u0648 \u062b\u0646\u0627\u0626\u064a\u0627\u064b \u0648\u0644\u064a\u0633 \u0646\u0635\u0627\u064b \u0639\u0627\u062f\u064a\u0627\u064b. \u0641\u062a\u062d\u0647 \u0643\u0646\u0635 \u0642\u062f \u064a\u0639\u0631\u0636 \u0631\u0645\u0648\u0632\u0627\u064b \u063a\u0631\u064a\u0628\u0629\u060c \u0648\u062d\u0641\u0638\u0647 \u0642\u062f \u064a\u0641\u0633\u062f\u0647. \u0627\u0644\u0645\u062a\u0627\u0628\u0639\u0629\u061f"

    invoke-virtual {p0, v0, v7}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 27
    return-void

    .line 29
    :cond_3
    new-instance v7, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda1;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/EditorScreen$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;[BZLcom/mimax/ai/EditorScreen$Saver;)V

    invoke-virtual {p0, p1, v7}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 30
    return-void
.end method
