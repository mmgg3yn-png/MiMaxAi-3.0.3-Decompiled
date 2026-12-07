.class Lcom/mimax/ai/BrowserActivity$2;
.super Landroid/webkit/WebChromeClient;
.source "BrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/BrowserActivity;->createTab(Ljava/lang/String;Z)Landroid/webkit/WebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/BrowserActivity;


# direct methods
.method constructor <init>(Lcom/mimax/ai/BrowserActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/BrowserActivity;

    .line 163
    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)Z
    .locals 3
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "dialog"    # Z
    .param p3, "gesture"    # Z
    .param p4, "resultMsg"    # Landroid/os/Message;

    .line 176
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/mimax/ai/BrowserActivity;->access$900(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;Z)Landroid/webkit/WebView;

    move-result-object v0

    .line 177
    .local v0, "child":Landroid/webkit/WebView;
    iget-object v1, p4, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/webkit/WebView$WebViewTransport;

    .line 178
    .local v1, "transport":Landroid/webkit/WebView$WebViewTransport;
    invoke-virtual {v1, v0}, Landroid/webkit/WebView$WebViewTransport;->setWebView(Landroid/webkit/WebView;)V

    .line 179
    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    .line 180
    return v2
.end method

.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 2
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "p"    # I

    .line 165
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0}, Lcom/mimax/ai/BrowserActivity;->access$700(Lcom/mimax/ai/BrowserActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0}, Lcom/mimax/ai/BrowserActivity;->access$800(Lcom/mimax/ai/BrowserActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0}, Lcom/mimax/ai/BrowserActivity;->access$800(Lcom/mimax/ai/BrowserActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x64

    if-lt p2, v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 166
    :cond_1
    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "title"    # Ljava/lang/String;

    .line 168
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0}, Lcom/mimax/ai/BrowserActivity;->access$100(Lcom/mimax/ai/BrowserActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 169
    .local v0, "index":I
    if-ltz v0, :cond_2

    .line 170
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$500(Lcom/mimax/ai/BrowserActivity;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, p2

    goto :goto_1

    :cond_1
    :goto_0
    const-string v2, "\u0635\u0641\u062d\u0629"

    :goto_1
    invoke-virtual {v1, v0, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 171
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$600(Lcom/mimax/ai/BrowserActivity;)V

    .line 173
    :cond_2
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$700(Lcom/mimax/ai/BrowserActivity;)Landroid/webkit/WebView;

    move-result-object v1

    if-ne p1, v1, :cond_4

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$2;->this$0:Lcom/mimax/ai/BrowserActivity;

    if-nez p2, :cond_3

    const-string v2, "Mi_Max Browser"

    goto :goto_2

    :cond_3
    move-object v2, p2

    :goto_2
    invoke-virtual {v1, v2}, Lcom/mimax/ai/BrowserActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 174
    :cond_4
    return-void
.end method
