.class public final synthetic Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/mimax/ai/Store$Msg;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:[Z

.field public final synthetic f$5:Z

.field public final synthetic f$6:Lcom/mimax/ai/Store$Msg;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Lcom/mimax/ai/Store$Msg;Ljava/lang/String;[ZZLcom/mimax/ai/Store$Msg;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$0:Lcom/mimax/ai/MainActivity;

    iput-object p2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$2:Lcom/mimax/ai/Store$Msg;

    iput-object p4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$4:[Z

    iput-boolean p6, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$5:Z

    iput-object p7, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$6:Lcom/mimax/ai/Store$Msg;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$0:Lcom/mimax/ai/MainActivity;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$2:Lcom/mimax/ai/Store$Msg;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$4:[Z

    iget-boolean v5, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$5:Z

    iget-object v6, p0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;->f$6:Lcom/mimax/ai/Store$Msg;

    invoke-virtual/range {v0 .. v6}, Lcom/mimax/ai/MainActivity;->lambda$send$31$com-mimax-ai-MainActivity(Ljava/lang/String;Lcom/mimax/ai/Store$Msg;Ljava/lang/String;[ZZLcom/mimax/ai/Store$Msg;)V

    return-void
.end method
