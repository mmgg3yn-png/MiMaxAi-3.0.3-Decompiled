.class Lcom/mimax/ai/BrowserActivity$4;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Lcom/mimax/ai/FastDownloadTask$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimax/ai/BrowserActivity;->download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/BrowserActivity;

.field final synthetic val$mime:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/BrowserActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 479
    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    iput-object p2, p0, Lcom/mimax/ai/BrowserActivity$4;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/BrowserActivity$4;->val$mime:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onComplete$0$com-mimax-ai-BrowserActivity$4(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "file"    # Ljava/io/File;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "mime"    # Ljava/lang/String;

    .line 485
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0, p1}, Lcom/mimax/ai/BrowserActivity;->access$1602(Lcom/mimax/ai/BrowserActivity;Ljava/io/File;)Ljava/io/File;

    .line 486
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v1, p1, p2, p3}, Lcom/mimax/ai/BrowserActivity;->access$1800(Lcom/mimax/ai/BrowserActivity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$1702(Lcom/mimax/ai/BrowserActivity;Landroid/net/Uri;)Landroid/net/Uri;

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    const-string v1, "\u0627\u0643\u062a\u0645\u0644"

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$1202(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0643\u062a\u0645\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u0633\u0631\u064a\u0639: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$1500(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 487
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    const-string v2, "\u0627\u0643\u062a\u0645\u0644 \u062f\u0627\u062e\u0644 \u0645\u062c\u0644\u062f \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-static {v1, v2}, Lcom/mimax/ai/BrowserActivity;->access$1202(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    const-string v2, "\u0627\u0643\u062a\u0645\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644\u060c \u0644\u0643\u0646 \u062a\u0639\u0630\u0631 \u0646\u0642\u0644\u0647 \u0625\u0644\u0649 \u0645\u062c\u0644\u062f Downloads"

    invoke-static {v1, v2}, Lcom/mimax/ai/BrowserActivity;->access$1500(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)V

    .line 488
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$1402(Lcom/mimax/ai/BrowserActivity;Lcom/mimax/ai/FastDownloadTask;)Lcom/mimax/ai/FastDownloadTask;

    .line 489
    return-void
.end method

.method synthetic lambda$onError$1$com-mimax-ai-BrowserActivity$4(Ljava/lang/String;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/String;

    .line 492
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    const-string v1, "\u0641\u0634\u0644"

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$1202(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$1402(Lcom/mimax/ai/BrowserActivity;Lcom/mimax/ai/FastDownloadTask;)Lcom/mimax/ai/FastDownloadTask;

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u0633\u0631\u064a\u0639: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$1500(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onComplete(Ljava/io/File;)V
    .locals 4
    .param p1, "file"    # Ljava/io/File;

    .line 484
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0}, Lcom/mimax/ai/BrowserActivity;->access$1300(Lcom/mimax/ai/BrowserActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$4;->val$name:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity$4;->val$mime:Ljava/lang/String;

    new-instance v3, Lcom/mimax/ai/BrowserActivity$4$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1, v1, v2}, Lcom/mimax/ai/BrowserActivity$4$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/BrowserActivity$4;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 490
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 2
    .param p1, "message"    # Ljava/lang/String;

    .line 492
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0}, Lcom/mimax/ai/BrowserActivity;->access$1300(Lcom/mimax/ai/BrowserActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/BrowserActivity$4$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/BrowserActivity$4$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/BrowserActivity$4;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 493
    return-void
.end method

.method public onProgress(JJI)V
    .locals 3
    .param p1, "got"    # J
    .param p3, "total"    # J
    .param p5, "connections"    # I

    .line 481
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0, p1, p2}, Lcom/mimax/ai/BrowserActivity;->access$1002(Lcom/mimax/ai/BrowserActivity;J)J

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    invoke-static {v0, p3, p4}, Lcom/mimax/ai/BrowserActivity;->access$1102(Lcom/mimax/ai/BrowserActivity;J)J

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$4;->this$0:Lcom/mimax/ai/BrowserActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u064a\u0646\u0632\u0651\u0644 \u2022 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0627\u062a\u0635\u0627\u0644\u0627\u062a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/BrowserActivity;->access$1202(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 482
    return-void
.end method
