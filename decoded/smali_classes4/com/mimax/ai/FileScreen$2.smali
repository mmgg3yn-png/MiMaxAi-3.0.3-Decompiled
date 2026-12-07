.class Lcom/mimax/ai/FileScreen$2;
.super Landroid/view/View;
.source "FileScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/FileScreen;->gap()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/FileScreen;


# direct methods
.method constructor <init>(Lcom/mimax/ai/FileScreen;Landroid/content/Context;)V
    .locals 2
    .param p1, "this$0"    # Lcom/mimax/ai/FileScreen;
    .param p2, "arg0"    # Landroid/content/Context;

    .line 202
    iput-object p1, p0, Lcom/mimax/ai/FileScreen$2;->this$0:Lcom/mimax/ai/FileScreen;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/mimax/ai/FileScreen$2;->this$0:Lcom/mimax/ai/FileScreen;

    iget-object v0, v0, Lcom/mimax/ai/FileScreen;->a:Lcom/mimax/ai/MainActivity;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/FileScreen$2;->setMinimumWidth(I)V

    return-void
.end method
