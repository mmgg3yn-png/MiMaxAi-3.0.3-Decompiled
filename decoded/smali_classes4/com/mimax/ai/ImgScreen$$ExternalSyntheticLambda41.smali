.class public final synthetic Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/ImgScreen;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/mimax/ai/engine/Ext4$Node;

.field public final synthetic f$3:[J


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/ImgScreen;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;[J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;->f$0:Lcom/mimax/ai/ImgScreen;

    iput-object p2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;->f$2:Lcom/mimax/ai/engine/Ext4$Node;

    iput-object p4, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;->f$3:[J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;->f$0:Lcom/mimax/ai/ImgScreen;

    iget-object v1, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;->f$2:Lcom/mimax/ai/engine/Ext4$Node;

    iget-object v3, p0, Lcom/mimax/ai/ImgScreen$$ExternalSyntheticLambda41;->f$3:[J

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/ImgScreen;->lambda$props$51$com-mimax-ai-ImgScreen(Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Node;[J)V

    return-void
.end method
