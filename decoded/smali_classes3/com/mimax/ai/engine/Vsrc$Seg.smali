.class public Lcom/mimax/ai/engine/Vsrc$Seg;
.super Ljava/lang/Object;
.source "Vsrc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Vsrc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Seg"
.end annotation


# instance fields
.field public final fill:I

.field public final len:J

.field public final src:J

.field public final v:J

.field public final zero:Z


# direct methods
.method public constructor <init>(JJI)V
    .locals 2
    .param p1, "v"    # J
    .param p3, "len"    # J
    .param p5, "fill"    # I

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->v:J

    iput-wide p3, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->len:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->src:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->zero:Z

    iput p5, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->fill:I

    return-void
.end method

.method public constructor <init>(JJJ)V
    .locals 1
    .param p1, "v"    # J
    .param p3, "len"    # J
    .param p5, "src"    # J

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->v:J

    iput-wide p3, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->len:J

    iput-wide p5, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->src:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->zero:Z

    iput v0, p0, Lcom/mimax/ai/engine/Vsrc$Seg;->fill:I

    return-void
.end method
