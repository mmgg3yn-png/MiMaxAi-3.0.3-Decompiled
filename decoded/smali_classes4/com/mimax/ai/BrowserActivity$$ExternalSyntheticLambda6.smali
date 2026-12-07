.class public final synthetic Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BrowserActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BrowserActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda6;->f$0:Lcom/mimax/ai/BrowserActivity;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda6;->f$0:Lcom/mimax/ai/BrowserActivity;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/BrowserActivity;->lambda$showDownloads$25$com-mimax-ai-BrowserActivity(Landroid/content/DialogInterface;)V

    return-void
.end method
