.class Lcom/mimax/ai/BrowserActivity$1;
.super Landroid/webkit/WebViewClient;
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

    .line 150
    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "u"    # Ljava/lang/String;

    .line 154
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0}, Lcom/mimax/ai/BrowserActivity;->access$100(Lcom/mimax/ai/BrowserActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 155
    .local v0, "index":I
    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$200(Lcom/mimax/ai/BrowserActivity;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$300(Lcom/mimax/ai/BrowserActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 156
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1, p2}, Lcom/mimax/ai/BrowserActivity;->access$400(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)V

    .line 157
    if-ltz v0, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$500(Lcom/mimax/ai/BrowserActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$500(Lcom/mimax/ai/BrowserActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "\u0639\u0644\u0627\u0645\u0629 \u062c\u062f\u064a\u062f\u0629"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 158
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$500(Lcom/mimax/ai/BrowserActivity;)Ljava/util/ArrayList;

    move-result-object v1

    const-string v2, "\u0635\u0641\u062d\u0629"

    invoke-virtual {v1, v0, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 159
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1}, Lcom/mimax/ai/BrowserActivity;->access$600(Lcom/mimax/ai/BrowserActivity;)V

    .line 161
    :cond_2
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 2
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "r"    # Landroid/webkit/WebResourceRequest;

    .line 151
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$000(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "u"    # Ljava/lang/String;

    .line 152
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$1;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0, p2}, Lcom/mimax/ai/BrowserActivity;->access$000(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
