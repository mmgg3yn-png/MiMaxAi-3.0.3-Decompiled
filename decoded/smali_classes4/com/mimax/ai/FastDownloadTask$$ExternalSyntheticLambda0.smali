.class public final synthetic Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/FastDownloadTask;

.field public final synthetic f$1:J

.field public final synthetic f$2:J

.field public final synthetic f$3:J


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/FastDownloadTask;JJJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;->f$0:Lcom/mimax/ai/FastDownloadTask;

    iput-wide p2, p0, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;->f$1:J

    iput-wide p4, p0, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;->f$2:J

    iput-wide p6, p0, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;->f$3:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;->f$0:Lcom/mimax/ai/FastDownloadTask;

    iget-wide v1, p0, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;->f$1:J

    iget-wide v3, p0, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;->f$2:J

    iget-wide v5, p0, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;->f$3:J

    invoke-virtual/range {v0 .. v6}, Lcom/mimax/ai/FastDownloadTask;->lambda$runRanges$0$com-mimax-ai-FastDownloadTask(JJJ)V

    return-void
.end method
