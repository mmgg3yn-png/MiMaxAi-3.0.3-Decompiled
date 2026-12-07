.class public final synthetic Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/mimax/ai/engine/Io$Progress;


# instance fields
.field public final synthetic f$0:Lcom/mimax/ai/engine/Io$Progress;

.field public final synthetic f$1:J

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/mimax/ai/engine/Io$Progress;JJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;->f$0:Lcom/mimax/ai/engine/Io$Progress;

    iput-wide p2, p0, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;->f$1:J

    iput-wide p4, p0, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final on(JJ)V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;->f$0:Lcom/mimax/ai/engine/Io$Progress;

    iget-wide v1, p0, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;->f$1:J

    iget-wide v3, p0, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;->f$2:J

    move-wide v5, p1

    move-wide v7, p3

    invoke-static/range {v0 .. v8}, Lcom/mimax/ai/engine/Ext4;->lambda$extractDir$1(Lcom/mimax/ai/engine/Io$Progress;JJJJ)V

    return-void
.end method
