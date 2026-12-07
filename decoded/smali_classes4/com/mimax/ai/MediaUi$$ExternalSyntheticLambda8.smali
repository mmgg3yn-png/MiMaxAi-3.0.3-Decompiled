.class public final synthetic Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/VideoView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/VideoView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda8;->f$0:Landroid/widget/VideoView;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MediaUi$$ExternalSyntheticLambda8;->f$0:Landroid/widget/VideoView;

    invoke-static {v0, p1}, Lcom/mimax/ai/MediaUi;->lambda$playVideo$8(Landroid/widget/VideoView;Landroid/content/DialogInterface;)V

    return-void
.end method
