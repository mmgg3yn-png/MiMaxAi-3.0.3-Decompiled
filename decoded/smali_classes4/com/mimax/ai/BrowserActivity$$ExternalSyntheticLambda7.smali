.class public final synthetic Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BrowserActivity;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BrowserActivity;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;->f$0:Lcom/mimax/ai/BrowserActivity;

    iput-object p2, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;->f$0:Lcom/mimax/ai/BrowserActivity;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;->f$2:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, p1}, Lcom/mimax/ai/BrowserActivity;->lambda$showDownloads$26$com-mimax-ai-BrowserActivity(Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
