.class public final synthetic Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ExtensionActivity;

.field public final synthetic f$1:Lcom/mimax/ai/ExtensionEngine$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ExtensionActivity;Lcom/mimax/ai/ExtensionEngine$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda8;->f$0:Lcom/mimax/ai/ExtensionActivity;

    iput-object p2, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda8;->f$1:Lcom/mimax/ai/ExtensionEngine$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda8;->f$0:Lcom/mimax/ai/ExtensionActivity;

    iget-object v1, p0, Lcom/mimax/ai/ExtensionActivity$$ExternalSyntheticLambda8;->f$1:Lcom/mimax/ai/ExtensionEngine$Item;

    invoke-virtual {v0, v1, p1, p2}, Lcom/mimax/ai/ExtensionActivity;->lambda$refresh$4$com-mimax-ai-ExtensionActivity(Lcom/mimax/ai/ExtensionEngine$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
