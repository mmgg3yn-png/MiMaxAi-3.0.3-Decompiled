.class Lcom/mimax/ai/BrowserActivity$3;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/BrowserActivity;->showDownloads()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/BrowserActivity;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/mimax/ai/BrowserActivity;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/BrowserActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 421
    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$3;->this$0:Lcom/mimax/ai/BrowserActivity;

    iput-object p2, p0, Lcom/mimax/ai/BrowserActivity$3;->val$refresh:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/mimax/ai/BrowserActivity$3;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 421
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$3;->val$refresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$3;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$3;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0}, Lcom/mimax/ai/BrowserActivity;->access$1300(Lcom/mimax/ai/BrowserActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
