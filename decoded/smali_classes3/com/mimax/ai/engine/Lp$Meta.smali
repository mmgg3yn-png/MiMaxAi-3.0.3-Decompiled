.class public Lcom/mimax/ai/engine/Lp$Meta;
.super Ljava/lang/Object;
.source "Lp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Lp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Meta"
.end annotation


# instance fields
.field be:J

.field public blockDeviceSize:J

.field bn:J

.field bo:J

.field public deviceSize:J

.field ee:J

.field en:J

.field eo:J

.field public firstLogicalSector:J

.field ge:J

.field geometry:[B

.field gn:J

.field go:J

.field public groups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Lp$Group;",
            ">;"
        }
    .end annotation
.end field

.field header:[B

.field public logicalBlockSize:I

.field public major:I

.field public maxSize:J

.field public minor:I

.field public parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Lp$Part;",
            ">;"
        }
    .end annotation
.end field

.field pe:J

.field pn:J

.field po:J

.field public slotCount:I

.field tables:[B

.field public usedBackup:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/engine/Lp$Meta;->groups:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public totalSize()J
    .locals 6

    .line 39
    const-wide/16 v0, 0x0

    .local v0, "t":J
    iget-object v2, p0, Lcom/mimax/ai/engine/Lp$Meta;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/engine/Lp$Part;

    .local v3, "p":Lcom/mimax/ai/engine/Lp$Part;
    iget-wide v4, v3, Lcom/mimax/ai/engine/Lp$Part;->size:J

    add-long/2addr v0, v4

    .end local v3    # "p":Lcom/mimax/ai/engine/Lp$Part;
    goto :goto_0

    :cond_0
    return-wide v0
.end method
