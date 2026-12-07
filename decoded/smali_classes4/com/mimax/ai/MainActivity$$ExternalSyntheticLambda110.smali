.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity$IntCb;

.field public final synthetic f$1:[I

.field public final synthetic f$2:[F


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity$IntCb;[I[F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;->f$0:Lcom/mimax/ai/MainActivity$IntCb;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;->f$1:[I

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;->f$2:[F

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;->f$0:Lcom/mimax/ai/MainActivity$IntCb;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;->f$1:[I

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;->f$2:[F

    invoke-static {v0, v1, v2, p1, p2}, Lcom/mimax/ai/MainActivity;->lambda$pickColor$93(Lcom/mimax/ai/MainActivity$IntCb;[I[FLandroid/content/DialogInterface;I)V

    return-void
.end method
