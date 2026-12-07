.class Lcom/mimax/ai/FileScreen$1;
.super Landroid/widget/BaseAdapter;
.source "FileScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/FileScreen;

.field final synthetic val$list:Ljava/util/List;

.field final synthetic val$off:I

.field final synthetic val$parent:Ljava/io/File;

.field final synthetic val$up:Z


# direct methods
.method constructor <init>(Lcom/mimax/ai/FileScreen;Ljava/util/List;IZLjava/io/File;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/FileScreen;

    .line 179
    iput-object p1, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iput-object p2, p0, Lcom/mimax/ai/FileScreen$1;->val$list:Ljava/util/List;

    iput p3, p0, Lcom/mimax/ai/FileScreen$1;->val$off:I

    iput-boolean p4, p0, Lcom/mimax/ai/FileScreen$1;->val$up:Z

    iput-object p5, p0, Lcom/mimax/ai/FileScreen$1;->val$parent:Ljava/io/File;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$1;->val$list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/mimax/ai/FileScreen$1;->val$off:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I

    .line 181
    const/4 v0, 0x0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "i"    # I

    .line 182
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7
    .param p1, "i"    # I
    .param p2, "c"    # Landroid/view/View;
    .param p3, "vg"    # Landroid/view/ViewGroup;

    .line 184
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v1, v1, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 185
    .local v0, "w":Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v1, v1, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    iget-object v3, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v3, v3, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    iget-object v5, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v5, v5, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v5, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    iget-object v5, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v5, v5, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v5, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 187
    iget-boolean v1, p0, Lcom/mimax/ai/FileScreen$1;->val$up:Z

    if-eqz v1, :cond_0

    if-nez p1, :cond_0

    .line 188
    iget-object v1, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v1, v1, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    iget-object v2, p0, Lcom/mimax/ai/FileScreen$1;->val$parent:Ljava/io/File;

    new-instance v3, Lcom/mimax/ai/FileScreen$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v2}, Lcom/mimax/ai/FileScreen$1$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/FileScreen$1;Ljava/io/File;)V

    const-string v2, "\u2191"

    const-string v4, ".."

    const-string v5, "\u0627\u0644\u0645\u062c\u0644\u062f \u0627\u0644\u0623\u0639\u0644\u0649"

    invoke-virtual {v1, v2, v4, v5, v3}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .local v1, "r":Landroid/view/View;
    goto :goto_1

    .line 190
    .end local v1    # "r":Landroid/view/View;
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/FileScreen$1;->val$list:Ljava/util/List;

    iget v2, p0, Lcom/mimax/ai/FileScreen$1;->val$off:I

    sub-int v2, p1, v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 191
    .local v1, "f":Ljava/io/File;
    iget-object v2, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v2, v2, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "DIR"

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mimax/ai/ZipScreen;->tagOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    invoke-virtual {v5, v1}, Lcom/mimax/ai/FileScreen;->subOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/mimax/ai/FileScreen$1$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0, v1}, Lcom/mimax/ai/FileScreen$1$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/FileScreen$1;Ljava/io/File;)V

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    .line 192
    .local v2, "r":Landroid/view/View;
    new-instance v3, Lcom/mimax/ai/FileScreen$1$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v1}, Lcom/mimax/ai/FileScreen$1$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/FileScreen$1;Ljava/io/File;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    move-object v1, v2

    .line 194
    .end local v2    # "r":Landroid/view/View;
    .local v1, "r":Landroid/view/View;
    :goto_1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    return-object v0
.end method

.method synthetic lambda$getView$0$com-mimax-ai-FileScreen$1(Ljava/io/File;)V
    .locals 1
    .param p1, "parent"    # Ljava/io/File;

    .line 188
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/FileScreen;->renderDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$getView$1$com-mimax-ai-FileScreen$1(Ljava/io/File;Landroid/view/View;)V
    .locals 3
    .param p1, "parent"    # Ljava/io/File;
    .param p2, "v"    # Landroid/view/View;

    .line 188
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v0, v0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/FileScreen$1$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/FileScreen$1$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/FileScreen$1;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity;->openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$getView$2$com-mimax-ai-FileScreen$1(Ljava/io/File;Landroid/view/View;)V
    .locals 1
    .param p1, "f"    # Ljava/io/File;
    .param p2, "v"    # Landroid/view/View;

    .line 191
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/FileScreen;->open(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$getView$3$com-mimax-ai-FileScreen$1(Ljava/io/File;Landroid/view/View;)Z
    .locals 1
    .param p1, "f"    # Ljava/io/File;
    .param p2, "v"    # Landroid/view/View;

    .line 192
    iget-object v0, p0, Lcom/mimax/ai/FileScreen$1;->this$0:Lcom/mimax/ai/FileScreen;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/FileScreen;->menu(Ljava/io/File;)V

    const/4 v0, 0x1

    return v0
.end method
