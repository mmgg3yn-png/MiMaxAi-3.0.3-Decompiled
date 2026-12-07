.class public final synthetic Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$10:Ljava/util/concurrent/atomic/AtomicReference;

.field public final synthetic f$11:[Z

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:J

.field public final synthetic f$4:J

.field public final synthetic f$5:Lcom/mimax/ai/engine/Fetch$Info;

.field public final synthetic f$6:Lcom/mimax/ai/engine/Fetch$Opts;

.field public final synthetic f$7:Ljava/util/Set;

.field public final synthetic f$8:Ljava/nio/channels/FileChannel;

.field public final synthetic f$9:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method public synthetic constructor <init>([ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;JJLcom/mimax/ai/engine/Fetch$Info;Lcom/mimax/ai/engine/Fetch$Opts;Ljava/util/Set;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicReference;[Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$0:[Z

    iput-object p2, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    iput-wide p4, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$3:J

    iput-wide p6, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$4:J

    iput-object p8, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$5:Lcom/mimax/ai/engine/Fetch$Info;

    iput-object p9, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$6:Lcom/mimax/ai/engine/Fetch$Opts;

    iput-object p10, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$7:Ljava/util/Set;

    iput-object p11, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$8:Ljava/nio/channels/FileChannel;

    iput-object p12, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$9:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p13, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$10:Ljava/util/concurrent/atomic/AtomicReference;

    iput-object p14, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$11:[Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$0:[Z

    iget-object v1, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    iget-wide v3, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$3:J

    iget-wide v5, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$4:J

    iget-object v7, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$5:Lcom/mimax/ai/engine/Fetch$Info;

    iget-object v8, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$6:Lcom/mimax/ai/engine/Fetch$Opts;

    iget-object v9, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$7:Ljava/util/Set;

    iget-object v10, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$8:Ljava/nio/channels/FileChannel;

    iget-object v11, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$9:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v12, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$10:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v13, p0, Lcom/mimax/ai/engine/Fetch$$ExternalSyntheticLambda1;->f$11:[Z

    invoke-static/range {v0 .. v13}, Lcom/mimax/ai/engine/Fetch;->lambda$multi$0([ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;JJLcom/mimax/ai/engine/Fetch$Info;Lcom/mimax/ai/engine/Fetch$Opts;Ljava/util/Set;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicReference;[Z)V

    return-void
.end method
