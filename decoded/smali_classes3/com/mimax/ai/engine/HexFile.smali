.class public final Lcom/mimax/ai/engine/HexFile;
.super Ljava/lang/Object;
.source "HexFile.java"

# interfaces
.implements Ljava/io/Closeable;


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

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/engine/HexFile;->raf:Ljava/io/RandomAccessFile;

    iget-object v0, p0, Lcom/mimax/ai/engine/HexFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimax/ai/engine/HexFile;->size:J

    return-void
.end method

.method public static applyInPlace(Ljava/io/File;Ljava/util/Map;Z)V
    .locals 8
    .param p0, "f"    # Ljava/io/File;
    .param p2, "backup"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Byte;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    .local p1, "changes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Byte;>;"
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 100
    .local v0, "size":J
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .local v3, "k":J
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-ltz v5, :cond_0

    cmp-long v5, v3, v0

    if-gez v5, :cond_0

    .end local v3    # "k":J
    goto :goto_0

    .restart local v3    # "k":J
    :cond_0
    new-instance v2, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u062a\u0639\u062f\u064a\u0644 \u062e\u0627\u0631\u062c \u062d\u062f\u0648\u062f \u0627\u0644\u0645\u0644\u0641 \u0639\u0646\u062f "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 101
    .end local v3    # "k":J
    :cond_1
    if-eqz p2, :cond_3

    .line 102
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".bak"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 103
    .local v2, "bak":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3

    .line 104
    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-static {v3, v0, v1}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 105
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .local v3, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 106
    .local v4, "o":Ljava/io/OutputStream;
    const/high16 v5, 0x100000

    :try_start_1
    new-array v5, v5, [B

    .line 108
    .local v5, "b":[B
    :goto_1
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    if-lez v6, :cond_2

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v7}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 109
    .end local v5    # "b":[B
    .end local v7    # "n":I
    :cond_2
    :try_start_2
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v4    # "o":Ljava/io/OutputStream;
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    goto :goto_4

    .line 105
    .restart local v4    # "o":Ljava/io/OutputStream;
    :catchall_0
    move-exception v5

    :try_start_3
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v6

    :try_start_4
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "size":J
    .end local v2    # "bak":Ljava/io/File;
    .end local v3    # "in":Ljava/io/InputStream;
    .end local p0    # "f":Ljava/io/File;
    .end local p1    # "changes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .end local p2    # "backup":Z
    :goto_2
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v4    # "o":Ljava/io/OutputStream;
    .restart local v0    # "size":J
    .restart local v2    # "bak":Ljava/io/File;
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local p0    # "f":Ljava/io/File;
    .restart local p1    # "changes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .restart local p2    # "backup":Z
    :catchall_2
    move-exception v4

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v5

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v4

    .line 112
    .end local v2    # "bak":Ljava/io/File;
    .end local v3    # "in":Ljava/io/InputStream;
    :cond_3
    :goto_4
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, p0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 113
    .local v2, "r":Ljava/io/RandomAccessFile;
    :try_start_6
    new-instance v3, Ljava/util/TreeMap;

    invoke-direct {v3, p1}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .local v4, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Ljava/lang/Byte;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Byte;

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    invoke-virtual {v2, v5}, Ljava/io/RandomAccessFile;->write(I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .end local v4    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Ljava/lang/Byte;>;"
    goto :goto_5

    .line 114
    :cond_4
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    .line 115
    .end local v2    # "r":Ljava/io/RandomAccessFile;
    return-void

    .line 112
    .restart local v2    # "r":Ljava/io/RandomAccessFile;
    :catchall_4
    move-exception v3

    :try_start_7
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v4

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v3
.end method

.method public static hex([BII)Ljava/lang/String;
    .locals 4
    .param p0, "b"    # [B
    .param p1, "off"    # I
    .param p2, "len"    # I

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 69
    .local v0, "sb":Ljava/lang/StringBuilder;
    move v1, p1

    .local v1, "i":I
    :goto_0
    add-int v2, p1, p2

    if-ge v1, v2, :cond_0

    aget-byte v2, p0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02X"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 70
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static parseHex(Ljava/lang/String;)[B
    .locals 5
    .param p0, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    const-string v0, "(?i)0x"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "[\\s,:-]"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 59
    .local v0, "h":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_1

    const-string v1, "[0-9a-fA-F]+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 60
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [B

    .line 61
    .local v1, "b":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    mul-int/lit8 v3, v2, 0x2

    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x2

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 62
    .end local v2    # "i":I
    :cond_0
    return-object v1

    .line 59
    .end local v1    # "b":[B
    :cond_1
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0633\u0644\u0633\u0644 \u0633\u062f\u0627\u0633\u064a \u0639\u0634\u0631\u064a \u063a\u064a\u0631 \u0635\u0627\u0644\u062d: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static saveCopy(Ljava/io/File;Ljava/io/File;Ljava/util/Map;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 18
    .param p0, "src"    # Ljava/io/File;
    .param p1, "dst"    # Ljava/io/File;
    .param p3, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Byte;",
            ">;",
            "Lcom/mimax/ai/engine/Io$Progress;",
            "Lcom/mimax/ai/engine/Io$Cancel;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    .local p2, "changes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Byte;>;"
    move-object/from16 v1, p3

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 76
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 77
    .local v2, "size":J
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .local v4, "k":J
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-ltz v6, :cond_0

    cmp-long v6, v4, v2

    if-gez v6, :cond_0

    .end local v4    # "k":J
    goto :goto_0

    .restart local v4    # "k":J
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062a\u0639\u062f\u064a\u0644 \u062e\u0627\u0631\u062c \u062d\u062f\u0648\u062f \u0627\u0644\u0645\u0644\u0641 \u0639\u0646\u062f "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    .end local v4    # "k":J
    :cond_1
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, v2, v3}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 79
    const/4 v4, 0x0

    .line 80
    .local v4, "ok":Z
    new-instance v0, Ljava/util/TreeMap;

    move-object/from16 v5, p2

    invoke-direct {v0, v5}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    move-object v6, v0

    .line 81
    .local v6, "ch":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/Long;Ljava/lang/Byte;>;"
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v7, Ljava/io/FileInputStream;

    move-object/from16 v8, p0

    invoke-direct {v7, v8}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v9, 0x100000

    invoke-direct {v0, v7, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    move-object v7, v0

    .local v7, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    move-object/from16 v11, p1

    :try_start_2
    invoke-direct {v10, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v10, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    move-object v10, v0

    .line 82
    .local v10, "o":Ljava/io/OutputStream;
    :try_start_3
    new-array v0, v9, [B

    .line 83
    .local v0, "b":[B
    const-wide/16 v12, 0x0

    .line 85
    .local v12, "pos":J
    :goto_1
    invoke-virtual {v7, v0}, Ljava/io/InputStream;->read([B)I

    move-result v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move v14, v9

    .local v14, "n":I
    if-lez v9, :cond_5

    .line 86
    if-eqz p4, :cond_2

    :try_start_4
    invoke-virtual/range {p4 .. p4}, Lcom/mimax/ai/engine/Io$Cancel;->check()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    .line 81
    .end local v0    # "b":[B
    .end local v12    # "pos":J
    .end local v14    # "n":I
    :catchall_0
    move-exception v0

    move v15, v4

    move-object v4, v0

    goto/16 :goto_4

    .line 87
    .restart local v0    # "b":[B
    .restart local v12    # "pos":J
    .restart local v14    # "n":I
    :cond_2
    :goto_2
    :try_start_5
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move v15, v4

    .end local v4    # "ok":Z
    .local v15, "ok":Z
    int-to-long v4, v14

    add-long/2addr v4, v12

    :try_start_6
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v6, v9, v4}, Ljava/util/TreeMap;->subMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedMap;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/SortedMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .local v5, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Ljava/lang/Byte;>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    sub-long v8, v16, v12

    long-to-int v8, v8

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Byte;

    invoke-virtual {v9}, Ljava/lang/Byte;->byteValue()B

    move-result v9

    aput-byte v9, v0, v8

    move-object/from16 v8, p0

    .end local v5    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Ljava/lang/Byte;>;"
    goto :goto_3

    .line 88
    :cond_3
    const/4 v4, 0x0

    invoke-virtual {v10, v0, v4, v14}, Ljava/io/OutputStream;->write([BII)V

    .line 89
    int-to-long v4, v14

    add-long/2addr v12, v4

    .line 90
    if-eqz v1, :cond_4

    invoke-interface {v1, v12, v13, v2, v3}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 85
    .end local v14    # "n":I
    :cond_4
    move-object/from16 v8, p0

    move-object/from16 v5, p2

    move v4, v15

    goto :goto_1

    .line 81
    .end local v0    # "b":[B
    .end local v12    # "pos":J
    :catchall_1
    move-exception v0

    move-object v4, v0

    goto :goto_4

    .line 92
    .end local v15    # "ok":Z
    .restart local v0    # "b":[B
    .restart local v4    # "ok":Z
    .restart local v12    # "pos":J
    .restart local v14    # "n":I
    :cond_5
    move v15, v4

    .end local v4    # "ok":Z
    .restart local v15    # "ok":Z
    const/4 v4, 0x1

    .line 93
    .end local v0    # "b":[B
    .end local v12    # "pos":J
    .end local v14    # "n":I
    .end local v15    # "ok":Z
    .restart local v4    # "ok":Z
    :try_start_7
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v10    # "o":Ljava/io/OutputStream;
    :try_start_8
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    .end local v7    # "in":Ljava/io/InputStream;
    if-nez v4, :cond_6

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 94
    :cond_6
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v0, v7, v2

    if-nez v0, :cond_7

    .line 95
    return-void

    .line 94
    :cond_7
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    const-string v5, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642: \u062d\u062c\u0645 \u0627\u0644\u0646\u0627\u062a\u062c \u0644\u0627 \u064a\u0637\u0627\u0628\u0642"

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    .restart local v7    # "in":Ljava/io/InputStream;
    :catchall_2
    move-exception v0

    move-object v5, v0

    goto :goto_7

    .restart local v10    # "o":Ljava/io/OutputStream;
    :catchall_3
    move-exception v0

    move v15, v4

    move-object v4, v0

    .end local v4    # "ok":Z
    .restart local v15    # "ok":Z
    :goto_4
    :try_start_9
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object v5, v0

    :try_start_a
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "size":J
    .end local v6    # "ch":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .end local v7    # "in":Ljava/io/InputStream;
    .end local v15    # "ok":Z
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "changes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .end local p3    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_5
    throw v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .end local v10    # "o":Ljava/io/OutputStream;
    .restart local v2    # "size":J
    .restart local v6    # "ch":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .restart local v7    # "in":Ljava/io/InputStream;
    .restart local v15    # "ok":Z
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "changes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .restart local p3    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_5
    move-exception v0

    move-object v5, v0

    move v4, v15

    goto :goto_7

    .end local v15    # "ok":Z
    .restart local v4    # "ok":Z
    :catchall_6
    move-exception v0

    goto :goto_6

    :catchall_7
    move-exception v0

    move-object/from16 v11, p1

    :goto_6
    move v15, v4

    move-object v5, v0

    :goto_7
    :try_start_b
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v0

    move-object v8, v0

    :try_start_c
    invoke-virtual {v5, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "size":J
    .end local v4    # "ok":Z
    .end local v6    # "ch":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "changes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .end local p3    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :goto_8
    throw v5
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    .line 93
    .end local v7    # "in":Ljava/io/InputStream;
    .restart local v2    # "size":J
    .restart local v4    # "ok":Z
    .restart local v6    # "ch":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "changes":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Ljava/lang/Byte;>;"
    .restart local p3    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p4    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    :catchall_9
    move-exception v0

    goto :goto_9

    :catchall_a
    move-exception v0

    move-object/from16 v11, p1

    move v15, v4

    :goto_9
    if-nez v4, :cond_8

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    :cond_8
    throw v0

    .line 75
    .end local v2    # "size":J
    .end local v4    # "ok":Z
    .end local v6    # "ch":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/Long;Ljava/lang/Byte;>;"
    :cond_9
    move-object/from16 v11, p1

    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0641\u0648\u0642 \u0627\u0644\u0623\u0635\u0644 \u0645\u0628\u0627\u0634\u0631\u0629"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static textBytes(Ljava/lang/String;)[B
    .locals 1
    .param p0, "s"    # Ljava/lang/String;

    .line 65
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/mimax/ai/engine/HexFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-void
.end method

.method public find([BJLcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)J
    .locals 16
    .param p1, "pat"    # [B
    .param p2, "from"    # J
    .param p4, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p5, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    array-length v0, v2

    const-wide/16 v4, -0x1

    if-nez v0, :cond_0

    return-wide v4

    .line 36
    :cond_0
    const/high16 v6, 0x100000

    .line 37
    .local v6, "CH":I
    const/high16 v0, 0x100000

    array-length v7, v2

    add-int/2addr v7, v0

    new-array v7, v7, [B

    .line 38
    .local v7, "buf":[B
    const-wide/16 v8, 0x0

    move-wide/from16 v10, p2

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 39
    .local v8, "pos":J
    :goto_0
    iget-wide v12, v1, Lcom/mimax/ai/engine/HexFile;->size:J

    cmp-long v0, v8, v12

    if-gez v0, :cond_7

    .line 40
    if-eqz p5, :cond_1

    invoke-virtual/range {p5 .. p5}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 41
    :cond_1
    array-length v0, v7

    int-to-long v12, v0

    iget-wide v14, v1, Lcom/mimax/ai/engine/HexFile;->size:J

    sub-long/2addr v14, v8

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v12, v12

    .line 42
    .local v12, "n":I
    monitor-enter p0

    :try_start_0
    iget-object v0, v1, Lcom/mimax/ai/engine/HexFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v0, v1, Lcom/mimax/ai/engine/HexFile;->raf:Ljava/io/RandomAccessFile;

    const/4 v13, 0x0

    invoke-virtual {v0, v7, v13, v12}, Ljava/io/RandomAccessFile;->readFully([BII)V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v13, v2

    add-int/2addr v13, v0

    if-gt v13, v12, :cond_4

    .line 44
    const/4 v13, 0x0

    .line 45
    .local v13, "j":I
    :goto_2
    array-length v14, v2

    if-ge v13, v14, :cond_2

    add-int v14, v0, v13

    aget-byte v14, v7, v14

    aget-byte v15, v2, v13

    if-ne v14, v15, :cond_2

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 46
    :cond_2
    array-length v14, v2

    if-ne v13, v14, :cond_3

    int-to-long v4, v0

    add-long/2addr v4, v8

    return-wide v4

    .line 43
    .end local v13    # "j":I
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 48
    .end local v0    # "i":I
    :cond_4
    array-length v0, v7

    if-ge v12, v0, :cond_5

    goto :goto_3

    .line 49
    :cond_5
    const-wide/32 v13, 0x100000

    add-long/2addr v8, v13

    .line 50
    if-eqz v3, :cond_6

    iget-wide v13, v1, Lcom/mimax/ai/engine/HexFile;->size:J

    invoke-interface {v3, v8, v9, v13, v14}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    .line 51
    .end local v12    # "n":I
    :cond_6
    goto :goto_0

    .line 42
    .restart local v12    # "n":I
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 52
    .end local v12    # "n":I
    :cond_7
    :goto_3
    return-wide v4
.end method

.method public declared-synchronized read(JI)[B
    .locals 4
    .param p1, "off"    # J
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 25
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    :try_start_0
    iget-wide v0, p0, Lcom/mimax/ai/engine/HexFile;->size:J

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    .line 26
    int-to-long v0, p3

    iget-wide v2, p0, Lcom/mimax/ai/engine/HexFile;->size:J

    sub-long/2addr v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 27
    .local v0, "n":I
    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-array v1, v1, [B

    .line 28
    .local v1, "b":[B
    iget-object v2, p0, Lcom/mimax/ai/engine/HexFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 29
    iget-object v2, p0, Lcom/mimax/ai/engine/HexFile;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v1}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    monitor-exit p0

    return-object v1

    .line 25
    .end local v0    # "n":I
    .end local v1    # "b":[B
    .end local p0    # "this":Lcom/mimax/ai/engine/HexFile;
    :cond_0
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0625\u0632\u0627\u062d\u0629 \u062e\u0627\u0631\u062c \u0627\u0644\u0645\u0644\u0641"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 24
    .end local p1    # "off":J
    .end local p3    # "len":I
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
