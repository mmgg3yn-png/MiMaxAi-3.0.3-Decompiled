.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Lcom/mimax/ai/Store$Msg;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;[Ljava/lang/String;Lcom/mimax/ai/Store$Msg;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;->f$2:Lcom/mimax/ai/Store$Msg;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;->f$2:Lcom/mimax/ai/Store$Msg;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/mimax/ai/MainActivity;->lambda$msgMenu$24$com-mimax-ai-MainActivity([Ljava/lang/String;Lcom/mimax/ai/Store$Msg;Landroid/content/DialogInterface;I)V

    return-void
.end method
