.class Lcom/mimax/ai/ApkInstaller$1;
.super Landroid/content/BroadcastReceiver;
.source "ApkInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/ApkInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimax/ai/ApkInstaller;


# direct methods
.method constructor <init>(Lcom/mimax/ai/ApkInstaller;)V
    .locals 0
    .param p1, "this$0"    # Lcom/mimax/ai/ApkInstaller;

    .line 34
    iput-object p1, p0, Lcom/mimax/ai/ApkInstaller$1;->this$0:Lcom/mimax/ai/ApkInstaller;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "i"    # Landroid/content/Intent;

    .line 36
    const-string v0, "android.content.pm.extra.STATUS"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 37
    .local v0, "st":I
    const-string v2, "android.content.pm.extra.STATUS_MESSAGE"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 38
    .local v2, "msg":Ljava/lang/String;
    if-ne v0, v1, :cond_1

    .line 39
    const-string v1, "android.intent.extra.INTENT"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    .line 40
    .local v1, "confirm":Landroid/content/Intent;
    if-eqz v1, :cond_0

    const/high16 v3, 0x10000000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v3, p0, Lcom/mimax/ai/ApkInstaller$1;->this$0:Lcom/mimax/ai/ApkInstaller;

    iget-object v3, v3, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    invoke-virtual {v3, v1}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 41
    .end local v1    # "confirm":Landroid/content/Intent;
    :cond_0
    goto :goto_1

    :cond_1
    if-nez v0, :cond_2

    .line 42
    iget-object v1, p0, Lcom/mimax/ai/ApkInstaller$1;->this$0:Lcom/mimax/ai/ApkInstaller;

    iget-object v1, v1, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    const-string v3, "\u062a\u0645 \u062a\u062b\u0628\u064a\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-virtual {v1, v3}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_1

    .line 44
    :cond_2
    iget-object v1, p0, Lcom/mimax/ai/ApkInstaller$1;->this$0:Lcom/mimax/ai/ApkInstaller;

    iget-object v1, v1, Lcom/mimax/ai/ApkInstaller;->a:Lcom/mimax/ai/MainActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0644\u0645 \u064a\u0643\u062a\u0645\u0644 \u0627\u0644\u062a\u062b\u0628\u064a\u062a ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v2, :cond_3

    const-string v4, ""

    goto :goto_0

    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ":\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 46
    :goto_1
    return-void
.end method
