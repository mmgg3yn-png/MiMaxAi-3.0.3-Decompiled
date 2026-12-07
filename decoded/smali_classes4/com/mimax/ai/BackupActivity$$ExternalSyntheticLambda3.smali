.class public final synthetic Lcom/mimax/ai/BackupActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/BackupActivity;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/BackupActivity;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/BackupActivity$$ExternalSyntheticLambda3;->f$0:Lcom/mimax/ai/BackupActivity;

    iput-object p2, p0, Lcom/mimax/ai/BackupActivity$$ExternalSyntheticLambda3;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/BackupActivity$$ExternalSyntheticLambda3;->f$0:Lcom/mimax/ai/BackupActivity;

    iget-object v1, p0, Lcom/mimax/ai/BackupActivity$$ExternalSyntheticLambda3;->f$1:Landroid/net/Uri;

    invoke-virtual {v0, v1, p1, p2}, Lcom/mimax/ai/BackupActivity;->lambda$onActivityResult$3$com-mimax-ai-BackupActivity(Landroid/net/Uri;Landroid/content/DialogInterface;I)V

    return-void
.end method
