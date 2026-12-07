.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Lcom/mimax/ai/Store$Msg;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Msg;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;->f$1:Lcom/mimax/ai/Store$Msg;

    iput-boolean p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;->f$1:Lcom/mimax/ai/Store$Msg;

    iget-boolean v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lcom/mimax/ai/MainActivity;->lambda$bubble$23$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Msg;ZLandroid/view/View;)Z

    move-result p1

    return p1
.end method
