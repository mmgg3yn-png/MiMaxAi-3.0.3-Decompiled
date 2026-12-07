.class public Lcom/mimax/ai/engine/Io$FileSource;
.super Ljava/lang/Object;
.source "Io.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Io;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileSource"
.end annotation


# instance fields
.field private final raf:Ljava/io/RandomAccessFile;

.field public final size:J


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2
    .param p1, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/engine/Io$FileSource;->raf:Ljava/io/RandomAccessFile;

    iget-object v0, p0, Lcom/mimax/ai/engine/Io$FileSource;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimax/ai/engine/Io$FileSource;->size:J

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/mimax/ai/engine/Io$FileSource;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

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

    .line 50
    invoke-virtual {p0, p1, p2, p3}, Lcom/mimax/ai/engine/Io$FileSource;->read(JI)[B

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

    .line 45
    new-array v6, p3, [B

    .local v6, "b":[B
    const/4 v4, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v3, v6

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/mimax/ai/engine/Io$FileSource;->readAt(J[BII)V

    return-object v6
.end method

.method public declared-synchronized readAt(J[BII)V
    .locals 4
    .param p1, "off"    # J
    .param p3, "b"    # [B
    .param p4, "bo"    # I
    .param p5, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 40
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    if-ltz p5, :cond_0

    int-to-long v0, p5

    add-long/2addr v0, p1

    :try_start_0
    iget-wide v2, p0, Lcom/mimax/ai/engine/Io$FileSource;->size:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/mimax/ai/engine/Io$FileSource;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 43
    iget-object v0, p0, Lcom/mimax/ai/engine/Io$FileSource;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p3, p4, p5}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    monitor-exit p0

    return-void

    .line 41
    .end local p0    # "this":Lcom/mimax/ai/engine/Io$FileSource;
    :cond_0
    :try_start_1
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0642\u0631\u0627\u0621\u0629 \u062e\u0627\u0631\u062c \u062d\u062f\u0648\u062f \u0627\u0644\u0645\u0644\u0641 (\u0627\u0644\u0625\u0632\u0627\u062d\u0629 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u060c \u0627\u0644\u0637\u0648\u0644 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") \u2014 \u0627\u0644\u0645\u0644\u0641 \u0645\u0628\u062a\u0648\u0631 \u0623\u0648 \u062a\u0627\u0644\u0641"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    .line 39
    .end local p1    # "off":J
    .end local p3    # "b":[B
    .end local p4    # "bo":I
    .end local p5    # "len":I
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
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

    .line 47
    int-to-long v0, p3

    iget-wide v2, p0, Lcom/mimax/ai/engine/Io$FileSource;->size:J

    sub-long/2addr v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 48
    .local v0, "n":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const/4 v2, 0x0

    new-array v2, v2, [B

    goto :goto_0

    :cond_0
    long-to-int v2, v0

    invoke-virtual {p0, p1, p2, v2}, Lcom/mimax/ai/engine/Io$FileSource;->read(JI)[B

    move-result-object v2

    :goto_0
    return-object v2
.end method
