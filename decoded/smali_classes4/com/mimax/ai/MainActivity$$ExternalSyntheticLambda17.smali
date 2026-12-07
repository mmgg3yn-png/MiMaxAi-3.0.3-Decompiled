.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Lcom/mimax/ai/MainActivity$Job;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/MainActivity$Job;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;->f$1:Lcom/mimax/ai/MainActivity$Job;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;->f$1:Lcom/mimax/ai/MainActivity$Job;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;->f$3:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->lambda$runBg$4$com-mimax-ai-MainActivity(Lcom/mimax/ai/MainActivity$Job;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    return-void
.end method
