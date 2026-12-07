.class public final Lcom/mimax/ai/FastDownloadTask;
.super Ljava/lang/Object;
.source "FastDownloadTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/FastDownloadTask$Listener;
    }
.end annotation


# instance fields
.field private final active:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final context:Landroid/content/Context;

.field private final cookie:Ljava/lang/String;

.field private final downloaded:Ljava/util/concurrent/atomic/AtomicLong;

.field private volatile failed:Z

.field private final fileName:Ljava/lang/String;

.field private final listener:Lcom/mimax/ai/FastDownloadTask$Listener;

.field private volatile output:Ljava/io/RandomAccessFile;

.field private pool:Ljava/util/concurrent/ExecutorService;

.field private final referer:Ljava/lang/String;

.field private final url:Ljava/lang/String;

.field private final userAgent:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$OhjwtHUBiokiB55XvS8QejaaK1A(Lcom/mimax/ai/FastDownloadTask;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/FastDownloadTask;->prepare()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/FastDownloadTask$Listener;)V
    .locals 1
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "u"    # Ljava/lang/String;
    .param p3, "ua"    # Ljava/lang/String;
    .param p4, "ck"    # Ljava/lang/String;
    .param p5, "ref"    # Ljava/lang/String;
    .param p6, "name"    # Ljava/lang/String;
    .param p7, "l"    # Lcom/mimax/ai/FastDownloadTask$Listener;

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->downloaded:Ljava/util/concurrent/atomic/AtomicLong;

    .line 29
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 30
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 36
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/mimax/ai/FastDownloadTask;->url:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimax/ai/FastDownloadTask;->userAgent:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimax/ai/FastDownloadTask;->cookie:Ljava/lang/String;

    iput-object p5, p0, Lcom/mimax/ai/FastDownloadTask;->referer:Ljava/lang/String;

    iput-object p6, p0, Lcom/mimax/ai/FastDownloadTask;->fileName:Ljava/lang/String;

    iput-object p7, p0, Lcom/mimax/ai/FastDownloadTask;->listener:Lcom/mimax/ai/FastDownloadTask$Listener;

    .line 37
    return-void
.end method

.method private connect(JJZ)Ljava/net/HttpURLConnection;
    .locals 3
    .param p1, "start"    # J
    .param p3, "end"    # J
    .param p5, "range"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->url:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 43
    .local v0, "c":Ljava/net/HttpURLConnection;
    const/16 v1, 0x4e20

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 44
    const-string v1, "Accept-Encoding"

    const-string v2, "identity"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->userAgent:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v1, "User-Agent"

    iget-object v2, p0, Lcom/mimax/ai/FastDownloadTask;->userAgent:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->cookie:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->cookie:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "Cookie"

    iget-object v2, p0, Lcom/mimax/ai/FastDownloadTask;->cookie:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->referer:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->referer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "Referer"

    iget-object v2, p0, Lcom/mimax/ai/FastDownloadTask;->referer:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    :cond_2
    if-eqz p5, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Range"

    invoke-virtual {v0, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    :cond_3
    return-object v0
.end method

.method private parseTotal(Ljava/lang/String;)J
    .locals 3
    .param p1, "value"    # Ljava/lang/String;

    .line 82
    const-wide/16 v0, -0x1

    if-nez p1, :cond_0

    return-wide v0

    .line 83
    :cond_0
    const/16 v2, 0x2f

    :try_start_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 84
    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    return-wide v0
.end method

.method private prepare()V
    .locals 14

    .line 53
    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    const-wide/16 v1, 0x0

    move-object v0, p0

    :try_start_0
    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/FastDownloadTask;->connect(JJZ)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 54
    .local v0, "probe":Ljava/net/HttpURLConnection;
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 55
    .local v1, "code":I
    const-string v2, "Content-Range"

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 56
    .local v2, "cr":Ljava/lang/String;
    invoke-direct {p0, v2}, Lcom/mimax/ai/FastDownloadTask;->parseTotal(Ljava/lang/String;)J

    move-result-wide v3

    .line 57
    .local v3, "total":J
    const/16 v5, 0xce

    if-ne v1, v5, :cond_0

    const-wide/16 v5, 0x1

    cmp-long v5, v3, v5

    if-lez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 58
    .local v5, "ranges":Z
    :goto_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 59
    iget-object v6, p0, Lcom/mimax/ai/FastDownloadTask;->context:Landroid/content/Context;

    sget-object v7, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    .line 60
    .local v6, "dir":Ljava/io/File;
    if-nez v6, :cond_1

    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Lcom/mimax/ai/FastDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "downloads"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v6, v7

    .line 61
    :cond_1
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_1

    :cond_2
    new-instance v7, Ljava/lang/Exception;

    const-string v8, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u062c\u0644\u062f \u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a"

    invoke-direct {v7, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v7

    .line 62
    :cond_3
    :goto_1
    iget-object v7, p0, Lcom/mimax/ai/FastDownloadTask;->fileName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "_"

    if-eqz v7, :cond_5

    :try_start_1
    iget-object v7, p0, Lcom/mimax/ai/FastDownloadTask;->fileName:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_2

    :cond_4
    iget-object v7, p0, Lcom/mimax/ai/FastDownloadTask;->fileName:Ljava/lang/String;

    const-string v9, "[\\\\/:*?\"<>|]"

    invoke-virtual {v7, v9, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    :cond_5
    :goto_2
    const-string v7, "download.bin"

    .line 63
    .local v7, "safe":Ljava/lang/String;
    :goto_3
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    .local v9, "file":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_6

    new-instance v10, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v10, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v10

    .line 65
    :cond_6
    new-instance v8, Ljava/io/RandomAccessFile;

    const-string v10, "rw"

    invoke-direct {v8, v9, v10}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v8, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    .line 66
    if-eqz v5, :cond_7

    .line 67
    iget-object v8, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    invoke-virtual {v8, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 68
    const/4 v8, 0x4

    invoke-direct {p0, v9, v3, v4, v8}, Lcom/mimax/ai/FastDownloadTask;->runRanges(Ljava/io/File;JI)V

    goto :goto_4

    .line 70
    :cond_7
    iget-object v8, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    const-wide/16 v10, 0x0

    invoke-virtual {v8, v10, v11}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 71
    invoke-direct {p0, v9}, Lcom/mimax/ai/FastDownloadTask;->runSingle(Ljava/io/File;)V

    .line 73
    :goto_4
    iget-object v8, p0, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    if-nez v8, :cond_8

    iget-boolean v8, p0, Lcom/mimax/ai/FastDownloadTask;->failed:Z

    if-nez v8, :cond_8

    iget-object v8, p0, Lcom/mimax/ai/FastDownloadTask;->listener:Lcom/mimax/ai/FastDownloadTask$Listener;

    invoke-interface {v8, v9}, Lcom/mimax/ai/FastDownloadTask$Listener;->onComplete(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    .end local v0    # "probe":Ljava/net/HttpURLConnection;
    .end local v1    # "code":I
    .end local v2    # "cr":Ljava/lang/String;
    .end local v3    # "total":J
    .end local v5    # "ranges":Z
    .end local v6    # "dir":Ljava/io/File;
    .end local v7    # "safe":Ljava/lang/String;
    .end local v9    # "file":Ljava/io/File;
    :cond_8
    :try_start_2
    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    .line 78
    :cond_9
    :goto_5
    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_d

    goto :goto_8

    .line 77
    :catchall_0
    move-exception v0

    goto :goto_9

    .line 74
    :catch_1
    move-exception v0

    .line 75
    .local v0, "e":Ljava/lang/Exception;
    :try_start_3
    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_b

    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->listener:Lcom/mimax/ai/FastDownloadTask$Listener;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_a

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    goto :goto_6

    :cond_a
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_6
    invoke-interface {v1, v2}, Lcom/mimax/ai/FastDownloadTask$Listener;->onError(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 77
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_b
    :try_start_4
    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_7

    :catch_2
    move-exception v0

    .line 78
    :cond_c
    :goto_7
    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_d

    :goto_8
    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 80
    :cond_d
    return-void

    .line 77
    :goto_9
    :try_start_5
    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_a

    :catch_3
    move-exception v1

    .line 78
    :cond_e
    :goto_a
    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_f

    iget-object v1, p0, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 79
    :cond_f
    throw v0
.end method

.method private runRanges(Ljava/io/File;JI)V
    .locals 19
    .param p1, "file"    # Ljava/io/File;
    .param p2, "total"    # J
    .param p4, "parts"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 87
    move-object/from16 v9, p0

    move/from16 v10, p4

    invoke-static/range {p4 .. p4}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, v9, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    .line 88
    int-to-long v0, v10

    add-long v0, p2, v0

    const-wide/16 v11, 0x1

    sub-long/2addr v0, v11

    int-to-long v2, v10

    div-long v13, v0, v2

    .line 89
    .local v13, "chunk":J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v10, :cond_1

    .line 90
    int-to-long v1, v0

    mul-long v15, v1, v13

    .local v15, "start":J
    sub-long v1, p2, v11

    add-long v3, v15, v13

    sub-long/2addr v3, v11

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v17

    .line 91
    .local v17, "end":J
    cmp-long v1, v15, p2

    if-ltz v1, :cond_0

    goto :goto_1

    .line 92
    :cond_0
    iget-object v7, v9, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v8, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;

    move-object v1, v8

    move-object/from16 v2, p0

    move-wide v3, v15

    move-wide/from16 v5, v17

    move-object v11, v7

    move-object v12, v8

    move-wide/from16 v7, p2

    invoke-direct/range {v1 .. v8}, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/FastDownloadTask;JJJ)V

    invoke-interface {v11, v12}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 89
    .end local v15    # "start":J
    .end local v17    # "end":J
    add-int/lit8 v0, v0, 0x1

    const-wide/16 v11, 0x1

    goto :goto_0

    .line 119
    .end local v0    # "i":I
    :cond_1
    :goto_1
    iget-object v0, v9, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 120
    :goto_2
    iget-object v0, v9, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    move-result v0

    if-nez v0, :cond_2

    const-wide/16 v0, 0x96

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    iget-object v1, v9, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 121
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_2
    iget-object v0, v9, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_4

    iget-boolean v0, v9, Lcom/mimax/ai/FastDownloadTask;->failed:Z

    if-nez v0, :cond_4

    .line 122
    iget-object v0, v9, Lcom/mimax/ai/FastDownloadTask;->downloaded:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v0, p2

    if-nez v0, :cond_3

    .line 123
    return-void

    .line 122
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u062d\u062c\u0645 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0645\u0633\u062a\u0644\u0645 \u063a\u064a\u0631 \u0645\u0643\u062a\u0645\u0644"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_4
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0623\u0648 \u0641\u0634\u0644 \u0623\u062d\u062f \u0623\u062c\u0632\u0627\u0626\u0647"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private runSingle(Ljava/io/File;)V
    .locals 11
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 125
    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const-wide/16 v1, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/mimax/ai/FastDownloadTask;->connect(JJZ)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 127
    .local v0, "c":Ljava/net/HttpURLConnection;
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .local v1, "code":I
    const/16 v2, 0xc8

    if-lt v1, v2, :cond_4

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_4

    .line 128
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v6

    .line 129
    .local v6, "total":J
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 130
    .local v2, "in":Ljava/io/InputStream;
    const/high16 v3, 0x10000

    :try_start_1
    new-array v3, v3, [B

    move-object v9, v3

    .line 131
    .local v9, "b":[B
    :goto_0
    iget-object v3, p0, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2, v9}, Ljava/io/InputStream;->read([B)I

    move-result v3

    move v10, v3

    .local v10, "n":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 132
    iget-object v3, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    const/4 v4, 0x0

    invoke-virtual {v3, v9, v4, v10}, Ljava/io/RandomAccessFile;->write([BII)V

    iget-object v3, p0, Lcom/mimax/ai/FastDownloadTask;->downloaded:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v4, v10

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v4

    .line 133
    .local v4, "now":J
    iget-object v3, p0, Lcom/mimax/ai/FastDownloadTask;->listener:Lcom/mimax/ai/FastDownloadTask$Listener;

    const/4 v8, 0x1

    invoke-interface/range {v3 .. v8}, Lcom/mimax/ai/FastDownloadTask$Listener;->onProgress(JJI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 134
    .end local v4    # "now":J
    goto :goto_0

    .line 135
    .end local v9    # "b":[B
    .end local v10    # "n":I
    :cond_0
    if-eqz v2, :cond_1

    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 136
    .end local v2    # "in":Ljava/io/InputStream;
    :cond_1
    iget-object v2, p0, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v2, :cond_2

    .line 137
    .end local v1    # "code":I
    .end local v6    # "total":J
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 138
    return-void

    .line 136
    .restart local v1    # "code":I
    .restart local v6    # "total":J
    :cond_2
    :try_start_3
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u0623\u064f\u0644\u063a\u064a \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "file":Ljava/io/File;
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 129
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local v2    # "in":Ljava/io/InputStream;
    .restart local p1    # "file":Ljava/io/File;
    :catchall_0
    move-exception v3

    if-eqz v2, :cond_3

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    :try_start_5
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "file":Ljava/io/File;
    :cond_3
    :goto_1
    throw v3

    .line 127
    .end local v2    # "in":Ljava/io/InputStream;
    .end local v6    # "total":J
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "file":Ljava/io/File;
    :cond_4
    new-instance v2, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "file":Ljava/io/File;
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 137
    .end local v1    # "code":I
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "file":Ljava/io/File;
    :catchall_2
    move-exception v1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v1
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$runRanges$0$com-mimax-ai-FastDownloadTask(JJJ)V
    .locals 22
    .param p1, "start"    # J
    .param p3, "end"    # J
    .param p5, "total"    # J

    .line 93
    move-object/from16 v7, p0

    move-wide/from16 v8, p3

    iget-object v0, v7, Lcom/mimax/ai/FastDownloadTask;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 94
    const/4 v10, 0x0

    .line 96
    .local v10, "c":Ljava/net/HttpURLConnection;
    const/4 v6, 0x1

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    :try_start_0
    invoke-direct/range {v1 .. v6}, Lcom/mimax/ai/FastDownloadTask;->connect(JJZ)Ljava/net/HttpURLConnection;

    move-result-object v0

    move-object v10, v0

    .line 97
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    move v1, v0

    .line 98
    .local v1, "code":I
    const-string v0, "Content-Range"

    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 99
    .local v2, "rangeHeader":Ljava/lang/String;
    const/16 v0, 0xce

    if-ne v1, v0, :cond_4

    if-eqz v2, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bytes "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-wide/from16 v3, p1

    :try_start_1
    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "-"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "/"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 101
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-object v5, v0

    .line 102
    .local v5, "in":Ljava/io/InputStream;
    const/high16 v0, 0x10000

    :try_start_2
    new-array v0, v0, [B

    move-object v6, v0

    .local v6, "b":[B
    move-wide/from16 v11, p1

    .line 103
    .local v11, "pos":J
    :goto_0
    iget-object v0, v7, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v5, v6}, Ljava/io/InputStream;->read([B)I

    move-result v0

    move v13, v0

    .local v13, "n":I
    const/4 v14, -0x1

    if-eq v0, v14, :cond_0

    .line 104
    iget-object v14, v7, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    monitor-enter v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v0, v7, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, v11, v12}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v0, v7, Lcom/mimax/ai/FastDownloadTask;->output:Ljava/io/RandomAccessFile;

    const/4 v15, 0x0

    invoke-virtual {v0, v6, v15, v13}, Ljava/io/RandomAccessFile;->write([BII)V

    monitor-exit v14
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 105
    int-to-long v14, v13

    add-long/2addr v11, v14

    :try_start_4
    iget-object v0, v7, Lcom/mimax/ai/FastDownloadTask;->downloaded:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v14, v13

    invoke-virtual {v0, v14, v15}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v17

    .line 106
    .local v17, "now":J
    iget-object v0, v7, Lcom/mimax/ai/FastDownloadTask;->listener:Lcom/mimax/ai/FastDownloadTask$Listener;

    iget-object v14, v7, Lcom/mimax/ai/FastDownloadTask;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v21

    move-object/from16 v16, v0

    move-wide/from16 v19, p5

    invoke-interface/range {v16 .. v21}, Lcom/mimax/ai/FastDownloadTask$Listener;->onProgress(JJI)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 107
    .end local v17    # "now":J
    goto :goto_0

    .line 104
    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .end local v1    # "code":I
    .end local v2    # "rangeHeader":Ljava/lang/String;
    .end local v5    # "in":Ljava/io/InputStream;
    .end local v10    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "start":J
    .end local p3    # "end":J
    .end local p5    # "total":J
    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 108
    .end local v13    # "n":I
    .restart local v1    # "code":I
    .restart local v2    # "rangeHeader":Ljava/lang/String;
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v10    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "start":J
    .restart local p3    # "end":J
    .restart local p5    # "total":J
    :cond_0
    const-wide/16 v13, 0x1

    add-long/2addr v13, v8

    cmp-long v0, v11, v13

    if-nez v0, :cond_2

    .line 109
    .end local v6    # "b":[B
    .end local v11    # "pos":J
    if-eqz v5, :cond_1

    :try_start_7
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 116
    .end local v1    # "code":I
    .end local v2    # "rangeHeader":Ljava/lang/String;
    .end local v5    # "in":Ljava/io/InputStream;
    :cond_1
    if-eqz v10, :cond_8

    goto :goto_4

    .line 108
    .restart local v1    # "code":I
    .restart local v2    # "rangeHeader":Ljava/lang/String;
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v6    # "b":[B
    .restart local v11    # "pos":J
    :cond_2
    :try_start_8
    new-instance v0, Ljava/lang/Exception;

    const-string v13, "\u0627\u0633\u062a\u062c\u0627\u0628\u0629 \u063a\u064a\u0631 \u0645\u0643\u062a\u0645\u0644\u0629 \u0645\u0646 \u0627\u0644\u062e\u0627\u062f\u0645"

    invoke-direct {v0, v13}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v1    # "code":I
    .end local v2    # "rangeHeader":Ljava/lang/String;
    .end local v5    # "in":Ljava/io/InputStream;
    .end local v10    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "start":J
    .end local p3    # "end":J
    .end local p5    # "total":J
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 101
    .end local v6    # "b":[B
    .end local v11    # "pos":J
    .restart local v1    # "code":I
    .restart local v2    # "rangeHeader":Ljava/lang/String;
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v10    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "start":J
    .restart local p3    # "end":J
    .restart local p5    # "total":J
    :catchall_1
    move-exception v0

    move-object v6, v0

    if-eqz v5, :cond_3

    :try_start_9
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v11, v0

    :try_start_a
    invoke-virtual {v6, v11}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v10    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "start":J
    .end local p3    # "end":J
    .end local p5    # "total":J
    :cond_3
    :goto_1
    throw v6

    .line 99
    .end local v5    # "in":Ljava/io/InputStream;
    .restart local v10    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "start":J
    .restart local p3    # "end":J
    .restart local p5    # "total":J
    :cond_4
    move-wide/from16 v3, p1

    .line 100
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    const-string v5, "\u0627\u0644\u062e\u0627\u062f\u0645 \u0644\u0645 \u064a\u0624\u0643\u062f \u0646\u0637\u0627\u0642 \u0627\u0644\u062c\u0632\u0621 \u0627\u0644\u0645\u0637\u0644\u0648\u0628"

    invoke-direct {v0, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v10    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "start":J
    .end local p3    # "end":J
    .end local p5    # "total":J
    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 110
    .end local v1    # "code":I
    .end local v2    # "rangeHeader":Ljava/lang/String;
    .restart local v10    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "start":J
    .restart local p3    # "end":J
    .restart local p5    # "total":J
    :catch_0
    move-exception v0

    goto :goto_2

    .line 116
    :catchall_3
    move-exception v0

    move-wide/from16 v3, p1

    goto :goto_5

    .line 110
    :catch_1
    move-exception v0

    move-wide/from16 v3, p1

    .line 111
    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    :try_start_b
    iget-object v1, v7, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_7

    .line 112
    const/4 v1, 0x1

    iput-boolean v1, v7, Lcom/mimax/ai/FastDownloadTask;->failed:Z

    iget-object v2, v7, Lcom/mimax/ai/FastDownloadTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 113
    iget-object v1, v7, Lcom/mimax/ai/FastDownloadTask;->listener:Lcom/mimax/ai/FastDownloadTask$Listener;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6

    const-string v2, "\u0641\u0634\u0644 \u062c\u0632\u0621 \u0645\u0646 \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    goto :goto_3

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_3
    invoke-interface {v1, v2}, Lcom/mimax/ai/FastDownloadTask$Listener;->onError(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 116
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_7
    if-eqz v10, :cond_8

    :goto_4
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_8
    iget-object v0, v7, Lcom/mimax/ai/FastDownloadTask;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 117
    return-void

    .line 116
    :catchall_4
    move-exception v0

    :goto_5
    if-eqz v10, :cond_9

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    iget-object v1, v7, Lcom/mimax/ai/FastDownloadTask;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    throw v0
.end method

.method public start()V
    .locals 3

    .line 38
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/mimax/ai/FastDownloadTask$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/FastDownloadTask;)V

    const-string v2, "MiMax-FastPrepare"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
