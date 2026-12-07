.class public final synthetic Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BrowserActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Landroid/app/DownloadManager;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BrowserActivity;Landroid/app/AlertDialog;Landroid/app/DownloadManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;->f$0:Lcom/mimax/ai/BrowserActivity;

    iput-object p2, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;->f$2:Landroid/app/DownloadManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;->f$0:Lcom/mimax/ai/BrowserActivity;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;->f$2:Landroid/app/DownloadManager;

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/BrowserActivity;->lambda$showDownloads$24$com-mimax-ai-BrowserActivity(Landroid/app/AlertDialog;Landroid/app/DownloadManager;)V

    return-void
.end method
