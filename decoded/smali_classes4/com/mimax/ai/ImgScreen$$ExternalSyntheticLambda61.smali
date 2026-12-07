.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/mimax/ai/engine/Ext4$Node;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;->f$2:Lcom/mimax/ai/engine/Ext4$Node;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda61;->f$2:Lcom/mimax/ai/engine/Ext4$Node;

    invoke-virtual {v0, v1, v2, p1}, Lcom/mimax/ai/ImgScreen;->lambda$renderExt$39$com-mimax-ai-ImgScreen(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;Landroid/view/View;)V

    return-void
.end method
