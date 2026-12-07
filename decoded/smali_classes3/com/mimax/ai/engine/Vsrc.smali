.class public abstract Lcom/mimax/ai/engine/Vsrc;
.super Ljava/lang/Object;
.source "Vsrc.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Vsrc$Ext;,
        Lcom/mimax/ai/engine/Vsrc$Seg;,
        Lcom/mimax/ai/engine/Vsrc$FileV;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    return-void
.end method

.method public le(JI)Ljava/nio/ByteBuffer;
    .locals 2
    .param p1, "off"    # J
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-virtual {p0, p1, p2, p3}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public read(JI)[B
    .locals 7
    .param p1, "off"    # J
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    new-array v6, p3, [B

    .local v6, "b":[B
    const/4 v4, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v3, v6

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/mimax/ai/engine/Vsrc;->readAt(J[BII)V

    return-object v6
.end method

.method public abstract readAt(J[BII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public readUpTo(JI)[B
    .locals 4
    .param p1, "off"    # J
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    int-to-long v0, p3

    invoke-virtual {p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v2

    sub-long/2addr v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 20
    .local v0, "n":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const/4 v2, 0x0

    new-array v2, v2, [B

    goto :goto_0

    :cond_0
    long-to-int v2, v0

    invoke-virtual {p0, p1, p2, v2}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v2

    :goto_0
    return-object v2
.end method

.method public abstract size()J
.end method
