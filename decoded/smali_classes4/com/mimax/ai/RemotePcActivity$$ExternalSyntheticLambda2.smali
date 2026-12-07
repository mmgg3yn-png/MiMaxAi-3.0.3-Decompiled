.class public final synthetic Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/RemotePcActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/RemotePcActivity;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$0:Lcom/mimax/ai/RemotePcActivity;

    iput-object p2, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$2:Z

    iput-object p4, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$0:Lcom/mimax/ai/RemotePcActivity;

    iget-object v1, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$2:Z

    iget-object v3, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/mimax/ai/RemotePcActivity$$ExternalSyntheticLambda2;->f$5:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/mimax/ai/RemotePcActivity;->lambda$request$5$com-mimax-ai-RemotePcActivity(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
