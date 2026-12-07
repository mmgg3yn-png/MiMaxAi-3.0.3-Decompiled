.class public Lcom/mimax/ai/engine/Cpio$Entry;
.super Ljava/lang/Object;
.source "Cpio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Cpio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Entry"
.end annotation


# instance fields
.field public dataOff:J

.field hdr:[J

.field public mode:J

.field public name:Ljava/lang/String;

.field public size:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const/16 v0, 0xd

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/mimax/ai/engine/Cpio$Entry;->hdr:[J

    return-void
.end method


# virtual methods
.method public isDir()Z
    .locals 4

    .line 22
    iget-wide v0, p0, Lcom/mimax/ai/engine/Cpio$Entry;->mode:J

    const-wide/32 v2, 0xf000

    and-long/2addr v0, v2

    const-wide/16 v2, 0x4000

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLink()Z
    .locals 4

    .line 24
    iget-wide v0, p0, Lcom/mimax/ai/engine/Cpio$Entry;->mode:J

    const-wide/32 v2, 0xf000

    and-long/2addr v0, v2

    const-wide/32 v2, 0xa000

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isReg()Z
    .locals 4

    .line 23
    iget-wide v0, p0, Lcom/mimax/ai/engine/Cpio$Entry;->mode:J

    const-wide/32 v2, 0xf000

    and-long/2addr v0, v2

    const-wide/32 v2, 0x8000

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
