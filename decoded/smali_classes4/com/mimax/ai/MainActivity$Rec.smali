.class Lcom/mimax/ai/MainActivity$Rec;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimax/ai/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Rec"
.end annotation


# instance fields
.field ar:Landroid/media/AudioRecord;

.field volatile on:Z

.field final pcm:Ljava/io/ByteArrayOutputStream;

.field t0:J

.field th:Ljava/lang/Thread;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1338
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity$Rec;->pcm:Ljava/io/ByteArrayOutputStream;

    return-void
.end method


# virtual methods
.method synthetic lambda$start$0$com-mimax-ai-MainActivity$Rec()V
    .locals 8

    .line 1354
    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 1355
    .local v0, "b":[B
    :goto_0
    iget-boolean v1, p0, Lcom/mimax/ai/MainActivity$Rec;->on:Z

    if-eqz v1, :cond_2

    .line 1356
    iget-object v1, p0, Lcom/mimax/ai/MainActivity$Rec;->ar:Landroid/media/AudioRecord;

    array-length v2, v0

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Landroid/media/AudioRecord;->read([BII)I

    move-result v1

    .line 1357
    .local v1, "n":I
    if-lez v1, :cond_0

    iget-object v2, p0, Lcom/mimax/ai/MainActivity$Rec;->pcm:Ljava/io/ByteArrayOutputStream;

    monitor-enter v2

    :try_start_0
    iget-object v4, p0, Lcom/mimax/ai/MainActivity$Rec;->pcm:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v4, v0, v3, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3

    .line 1358
    :cond_0
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/mimax/ai/MainActivity$Rec;->t0:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x1d4c0

    cmp-long v2, v4, v6

    if-lez v2, :cond_1

    iput-boolean v3, p0, Lcom/mimax/ai/MainActivity$Rec;->on:Z

    .line 1359
    .end local v1    # "n":I
    :cond_1
    goto :goto_0

    .line 1360
    :cond_2
    return-void
.end method

.method start()Z
    .locals 9

    .line 1343
    const/16 v0, 0x10

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/16 v3, 0x3e80

    :try_start_0
    invoke-static {v3, v0, v1}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    .line 1344
    .local v0, "min":I
    new-instance v1, Landroid/media/AudioRecord;

    .line 1345
    const/16 v3, 0x2000

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/4 v4, 0x1

    const/16 v5, 0x3e80

    const/16 v6, 0x10

    const/4 v7, 0x2

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object v1, p0, Lcom/mimax/ai/MainActivity$Rec;->ar:Landroid/media/AudioRecord;

    .line 1346
    iget-object v1, p0, Lcom/mimax/ai/MainActivity$Rec;->ar:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->getState()I

    move-result v1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_0

    return v2

    .line 1347
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/MainActivity$Rec;->ar:Landroid/media/AudioRecord;

    invoke-virtual {v1}, Landroid/media/AudioRecord;->startRecording()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1350
    .end local v0    # "min":I
    nop

    .line 1351
    iput-boolean v3, p0, Lcom/mimax/ai/MainActivity$Rec;->on:Z

    .line 1352
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimax/ai/MainActivity$Rec;->t0:J

    .line 1353
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/MainActivity$Rec$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MainActivity$Rec$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/MainActivity$Rec;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity$Rec;->th:Ljava/lang/Thread;

    .line 1361
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$Rec;->th:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1362
    return v3

    .line 1348
    :catch_0
    move-exception v0

    .line 1349
    .local v0, "e":Ljava/lang/Exception;
    return v2
.end method

.method stop()[B
    .locals 4

    .line 1366
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity$Rec;->on:Z

    .line 1367
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$Rec;->th:Ljava/lang/Thread;

    const-wide/16 v1, 0x5dc

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1368
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$Rec;->ar:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    iget-object v0, p0, Lcom/mimax/ai/MainActivity$Rec;->ar:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 1370
    :goto_1
    iget-object v0, p0, Lcom/mimax/ai/MainActivity$Rec;->pcm:Ljava/io/ByteArrayOutputStream;

    monitor-enter v0

    :try_start_2
    iget-object v1, p0, Lcom/mimax/ai/MainActivity$Rec;->pcm:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .local v1, "d":[B
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1371
    array-length v0, v1

    add-int/lit8 v0, v0, 0x2c

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1372
    .local v0, "bb":Ljava/nio/ByteBuffer;
    const-string v2, "RIFF"

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1373
    array-length v2, v1

    add-int/lit8 v2, v2, 0x24

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1374
    const-string v2, "WAVE"

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1375
    const-string v2, "fmt "

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1376
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1377
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1378
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1379
    const/16 v3, 0x3e80

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1380
    const/16 v3, 0x7d00

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1381
    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1382
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1383
    const-string v2, "data"

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1384
    array-length v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1385
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1386
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    return-object v2

    .line 1370
    .end local v0    # "bb":Ljava/nio/ByteBuffer;
    .end local v1    # "d":[B
    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method
