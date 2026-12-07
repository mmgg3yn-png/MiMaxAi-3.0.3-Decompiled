.class Lcom/mimax/ai/MainActivity$GB;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GB"
.end annotation


# instance fields
.field final b:Landroid/app/AlertDialog$Builder;

.field final synthetic this$0:Lcom/mimax/ai/MainActivity;


# direct methods
.method constructor <init>(Lcom/mimax/ai/MainActivity;Landroid/content/Context;)V
    .locals 1
    .param p1, "this$0"    # Lcom/mimax/ai/MainActivity;
    .param p2, "c"    # Landroid/content/Context;

    .line 330
    iput-object p1, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    return-void
.end method


# virtual methods
.method setCancelable(Z)Lcom/mimax/ai/MainActivity$GB;
    .locals 1
    .param p1, "c"    # Z

    .line 334
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    return-object p0
.end method

.method setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;
    .locals 1
    .param p1, "i"    # [Ljava/lang/CharSequence;
    .param p2, "l"    # Landroid/content/DialogInterface$OnClickListener;

    .line 335
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    return-object p0
.end method

.method setMessage(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;
    .locals 1
    .param p1, "m"    # Ljava/lang/CharSequence;

    .line 331
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    return-object p0
.end method

.method setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;
    .locals 1
    .param p1, "t"    # Ljava/lang/CharSequence;
    .param p2, "l"    # Landroid/content/DialogInterface$OnClickListener;

    .line 337
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    return-object p0
.end method

.method setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;
    .locals 1
    .param p1, "t"    # Ljava/lang/CharSequence;
    .param p2, "l"    # Landroid/content/DialogInterface$OnClickListener;

    .line 336
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    return-object p0
.end method

.method setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;
    .locals 1
    .param p1, "t"    # Ljava/lang/CharSequence;

    .line 332
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    return-object p0
.end method

.method setView(Landroid/view/View;)Lcom/mimax/ai/MainActivity$GB;
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 333
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    return-object p0
.end method

.method show()Landroid/app/AlertDialog;
    .locals 10

    .line 339
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$GB;->b:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 340
    .local v0, "d":Landroid/app/AlertDialog;
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 341
    iget-object v1, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->applyFonts(Landroid/view/View;)V

    .line 342
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 343
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    iget v2, v2, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 344
    new-instance v2, Lcom/mimax/ai/Glass;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    const/16 v4, 0x1a

    invoke-virtual {v3, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    int-to-float v5, v3

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3}, Lcom/mimax/ai/MainActivity;->dialogBg()I

    move-result v6

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    iget-object v3, v3, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v8, v3, Lcom/mimax/ai/Theme;->dark:Z

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3}, Lcom/mimax/ai/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v9, v3, Landroid/util/DisplayMetrics;->density:F

    const/4 v7, 0x0

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/mimax/ai/Glass;-><init>(FIZZF)V

    goto :goto_0

    .line 345
    :cond_0
    iget-object v2, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    iget v3, v3, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v4, p0, Lcom/mimax/ai/MainActivity$GB;->this$0:Lcom/mimax/ai/MainActivity;

    iget v4, v4, Lcom/mimax/ai/MainActivity;->LN:I

    const/16 v5, 0x16

    invoke-virtual {v2, v3, v5, v4}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 343
    :goto_0
    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 346
    :cond_1
    return-object v0
.end method
