.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Lcom/mimax/ai/engine/Lp$Part;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Lcom/mimax/ai/engine/Lp$Part;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda32;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda32;->f$1:Lcom/mimax/ai/engine/Lp$Part;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda32;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda32;->f$1:Lcom/mimax/ai/engine/Lp$Part;

    invoke-virtual {v0, v1, p1}, Lcom/mimax/ai/ImgScreen;->lambda$superSection$10$com-mimax-ai-ImgScreen(Lcom/mimax/ai/engine/Lp$Part;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
