.class public Lcom/mimax/ai/engine/Vsrc$FileV;
.super Lcom/mimax/ai/engine/Vsrc;
.source "Vsrc.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/engine/Vsrc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileV"
.end annotation


# instance fields
.field private final raf:Ljava/io/RandomAccessFile;

.field private final size:J


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2
    .param p1, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Lcom/mimax/ai/engine/Vsrc;-><init>()V

    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/engine/Vsrc$FileV;->raf:Ljava/io/RandomAccessFile;

    iget-object v0, p0, Lcom/mimax/ai/engine/Vsrc$FileV;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimax/ai/engine/Vsrc$FileV;->size:J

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

    .line 35
    iget-object v0, p0, Lcom/mimax/ai/engine/Vsrc$FileV;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-void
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

    .line 30
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    if-ltz p5, :cond_0

    int-to-long v0, p5

    add-long/2addr v0, p1

    :try_start_0
    iget-wide v2, p0, Lcom/mimax/ai/engine/Vsrc$FileV;->size:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 32
    iget-object v0, p0, Lcom/mimax/ai/engine/Vsrc$FileV;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 33
    iget-object v0, p0, Lcom/mimax/ai/engine/Vsrc$FileV;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p3, p4, p5}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    monitor-exit p0

    return-void

    .line 31
    .end local p0    # "this":Lcom/mimax/ai/engine/Vsrc$FileV;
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

    const-string v2, ") \u2014 \u0627\u0644\u0635\u0648\u0631\u0629 \u0645\u0628\u062a\u0648\u0631\u0629 \u0623\u0648 \u062a\u0627\u0644\u0641\u0629"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v0

    .line 29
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

.method public size()J
    .locals 2

    .line 28
    iget-wide v0, p0, Lcom/mimax/ai/engine/Vsrc$FileV;->size:J

    return-wide v0
.end method
