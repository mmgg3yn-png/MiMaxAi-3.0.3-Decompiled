.class public final synthetic Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BrowserActivity;

.field public final synthetic f$1:Landroid/app/DownloadManager;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BrowserActivity;Landroid/app/DownloadManager;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;->f$0:Lcom/mimax/ai/BrowserActivity;

    iput-object p2, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;->f$1:Landroid/app/DownloadManager;

    iput-wide p3, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;->f$2:J

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;->f$0:Lcom/mimax/ai/BrowserActivity;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;->f$1:Landroid/app/DownloadManager;

    iget-wide v2, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;->f$2:J

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/mimax/ai/BrowserActivity;->lambda$showDownloads$21$com-mimax-ai-BrowserActivity(Landroid/app/DownloadManager;JLandroid/view/View;)V

    return-void
.end method
