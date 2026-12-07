.class public final synthetic Lcom/mimax/ai/Backdrop$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/Backdrop;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/Backdrop;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/Backdrop$$ExternalSyntheticLambda0;->f$0:Lcom/mimax/ai/Backdrop;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/Backdrop$$ExternalSyntheticLambda0;->f$0:Lcom/mimax/ai/Backdrop;

    invoke-virtual {v0, p1}, Lcom/mimax/ai/Backdrop;->lambda$onAttachedToWindow$0$com-mimax-ai-Backdrop(Landroid/animation/ValueAnimator;)V

    return-void
.end method
