.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/engine/Io$Progress;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:[J

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;[JLandroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;->f$1:[J

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final on(JJ)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;->f$1:[J

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;->f$3:Ljava/lang/String;

    move-wide v4, p1

    move-wide v6, p3

    invoke-virtual/range {v0 .. v7}, Lcom/mimax/ai/MainActivity;->lambda$runBgP$7$com-mimax-ai-MainActivity([JLandroid/widget/TextView;Ljava/lang/String;JJ)V

    return-void
.end method
