.class public final Lcom/mimax/ai/engine/Ext4Edit;
.super Ljava/lang/Object;
.source "Ext4Edit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Ext4Edit$Patch;
    }
.end annotation


# static fields
.field static final T:[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 18
    const/16 v0, 0x100

    new-array v1, v0, [I

    sput-object v1, Lcom/mimax/ai/engine/Ext4Edit;->T:[I

    .line 20
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_2

    .line 21
    move v2, v1

    .line 22
    .local v2, "c":I
    const/4 v3, 0x0

    .local v3, "k":I
    :goto_1
    const/16 v4, 0x8

    if-ge v3, v4, :cond_1

    and-int/lit8 v4, v2, 0x1

    if-eqz v4, :cond_0

    ushr-int/lit8 v4, v2, 0x1

    const v5, -0x7d09c488

    xor-int/2addr v4, v5

    goto :goto_2

    :cond_0
    ushr-int/lit8 v4, v2, 0x1

    :goto_2
    move v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 23
    .end local v3    # "k":I
    :cond_1
    sget-object v3, Lcom/mimax/ai/engine/Ext4Edit;->T:[I

    aput v2, v3, v1

    .line 20
    .end local v2    # "c":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 25
    .end local v1    # "i":I
    :cond_2
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static capacity(Ljava/util/List;I)J
    .locals 10
    .param p1, "bs"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Ext4$Run;",
            ">;I)J"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    .local p0, "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    const-wide/16 v0, 0x0

    .local v0, "expect":J
    const-wide/16 v2, 0x0

    .line 53
    .local v2, "cap":J
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimax/ai/engine/Ext4$Run;

    .line 54
    .local v5, "r":Lcom/mimax/ai/engine/Ext4$Run;
    iget-boolean v6, v5, Lcom/mimax/ai/engine/Ext4$Run;->zero:Z

    if-nez v6, :cond_1

    .line 55
    iget-wide v6, v5, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    cmp-long v6, v6, v0

    if-nez v6, :cond_0

    .line 56
    iget-wide v6, v5, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    add-long/2addr v0, v6

    iget-wide v6, v5, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    int-to-long v8, p1

    mul-long/2addr v6, v8

    add-long/2addr v2, v6

    .line 57
    .end local v5    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    goto :goto_0

    .line 55
    .restart local v5    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    :cond_0
    new-instance v4, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v6, "\u0627\u0644\u0645\u0644\u0641 \u0645\u062a\u0646\u0627\u062b\u0631 (\u0641\u064a\u0647 \u0641\u062c\u0648\u0627\u062a) \u2014 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0644\u0644\u062a\u0639\u062f\u064a\u0644"

    invoke-direct {v4, v6}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v4

    .line 54
    :cond_1
    new-instance v4, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v6, "\u0627\u0644\u0645\u0644\u0641 \u064a\u062d\u062a\u0648\u064a \u0643\u062a\u0644\u0627\u064b \u0645\u062d\u062c\u0648\u0632\u0629 \u063a\u064a\u0631 \u0645\u0647\u064a\u0623\u0629 (preallocated) \u2014 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u0644\u0644\u062a\u0639\u062f\u064a\u0644"

    invoke-direct {v4, v6}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v4

    .line 58
    .end local v5    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    :cond_2
    return-wide v2
.end method

.method public static capacityOf(Ljava/io/File;Ljava/lang/String;)J
    .locals 6
    .param p0, "img"    # Ljava/io/File;
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$FileV;

    invoke-direct {v0, p0}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V

    .line 63
    .local v0, "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :try_start_0
    invoke-static {v0}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v1

    .line 64
    .local v1, "e":Lcom/mimax/ai/engine/Ext4;
    invoke-virtual {v1, p1}, Lcom/mimax/ai/engine/Ext4;->lookup(Ljava/lang/String;)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v2

    .line 65
    .local v2, "n":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {v2}, Lcom/mimax/ai/engine/Ext4$Node;->isReg()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 66
    invoke-virtual {v1, v2}, Lcom/mimax/ai/engine/Ext4;->runs(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;

    move-result-object v3

    iget v4, v1, Lcom/mimax/ai/engine/Ext4;->bs:I

    invoke-static {v3, v4}, Lcom/mimax/ai/engine/Ext4Edit;->capacity(Ljava/util/List;I)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 66
    return-wide v3

    .line 65
    :cond_0
    :try_start_1
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0644\u064a\u0633 \u0645\u0644\u0641\u0627\u064b \u0639\u0627\u062f\u064a\u0627\u064b: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "path":Ljava/lang/String;
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    .end local v1    # "e":Lcom/mimax/ai/engine/Ext4;
    .end local v2    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v0    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "path":Ljava/lang/String;
    :catchall_0
    move-exception v1

    :try_start_2
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method public static crc32c(I[BII)I
    .locals 3
    .param p0, "crc"    # I
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .line 29
    move v0, p2

    .local v0, "i":I
    :goto_0
    add-int v1, p2, p3

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/mimax/ai/engine/Ext4Edit;->T:[I

    aget-byte v2, p1, v0

    xor-int/2addr v2, p0

    and-int/lit16 v2, v2, 0xff

    aget v1, v1, v2

    ushr-int/lit8 v2, p0, 0x8

    xor-int p0, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 30
    .end local v0    # "i":I
    :cond_0
    return p0
.end method

.method static fixCsum(Lcom/mimax/ai/engine/Ext4;J[B)V
    .locals 11
    .param p0, "e"    # Lcom/mimax/ai/engine/Ext4;
    .param p1, "ino"    # J
    .param p3, "raw"    # [B

    .line 36
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Ext4;->hasMetadataCsum()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 37
    :cond_0
    invoke-static {p3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 38
    .local v0, "d":Ljava/nio/ByteBuffer;
    array-length v1, p3

    const/16 v2, 0x80

    const/4 v3, 0x4

    const/4 v4, 0x0

    if-le v1, v2, :cond_1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    const v2, 0xffff

    and-int/2addr v1, v2

    if-lt v1, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v4

    .line 39
    .local v1, "hi":Z
    :goto_0
    const/16 v2, 0x7c

    aput-byte v4, p3, v2

    const/16 v5, 0x7d

    aput-byte v4, p3, v5

    .line 40
    const/16 v6, 0x83

    const/16 v7, 0x82

    if-eqz v1, :cond_2

    aput-byte v4, p3, v7

    aput-byte v4, p3, v6

    .line 41
    :cond_2
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-static {p1, p2}, Lcom/mimax/ai/engine/Ext4Edit;->le32(J)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    .line 42
    .local v8, "n4":[B
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    sget-object v10, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v9

    const/16 v10, 0x64

    invoke-virtual {v0, v10}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v9

    .line 43
    .local v9, "g4":[B
    iget v10, p0, Lcom/mimax/ai/engine/Ext4;->csumSeed:I

    invoke-static {v10, v8, v4, v3}, Lcom/mimax/ai/engine/Ext4Edit;->crc32c(I[BII)I

    move-result v10

    .line 44
    .local v10, "crc":I
    invoke-static {v10, v9, v4, v3}, Lcom/mimax/ai/engine/Ext4Edit;->crc32c(I[BII)I

    move-result v3

    .line 45
    .end local v10    # "crc":I
    .local v3, "crc":I
    array-length v10, p3

    invoke-static {v3, p3, v4, v10}, Lcom/mimax/ai/engine/Ext4Edit;->crc32c(I[BII)I

    move-result v3

    .line 46
    int-to-byte v4, v3

    aput-byte v4, p3, v2

    ushr-int/lit8 v2, v3, 0x8

    int-to-byte v2, v2

    aput-byte v2, p3, v5

    .line 47
    if-eqz v1, :cond_3

    ushr-int/lit8 v2, v3, 0x10

    int-to-byte v2, v2

    aput-byte v2, p3, v7

    ushr-int/lit8 v2, v3, 0x18

    int-to-byte v2, v2

    aput-byte v2, p3, v6

    .line 48
    :cond_3
    return-void
.end method

.method static synthetic lambda$setMode$0(ILjava/nio/ByteBuffer;[B)V
    .locals 4
    .param p0, "perm"    # I
    .param p1, "d"    # Ljava/nio/ByteBuffer;
    .param p2, "raw"    # [B

    .line 111
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    const v2, 0xffff

    and-int/2addr v1, v2

    .line 112
    .local v1, "old":I
    const v2, 0xf000

    and-int/2addr v2, v1

    and-int/lit16 v3, p0, 0xfff

    or-int/2addr v2, v3

    int-to-short v2, v2

    invoke-virtual {p1, v0, v2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 113
    return-void
.end method

.method static synthetic lambda$setOwner$1(IILjava/nio/ByteBuffer;[B)V
    .locals 2
    .param p0, "uid"    # I
    .param p1, "gid"    # I
    .param p2, "d"    # Ljava/nio/ByteBuffer;
    .param p3, "raw"    # [B

    .line 118
    const/4 v0, 0x2

    int-to-short v1, p0

    invoke-virtual {p2, v0, v1}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    ushr-int/lit8 v0, p0, 0x10

    int-to-short v0, v0

    const/16 v1, 0x78

    invoke-virtual {p2, v1, v0}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 119
    const/16 v0, 0x18

    int-to-short v1, p1

    invoke-virtual {p2, v0, v1}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    ushr-int/lit8 v0, p1, 0x10

    int-to-short v0, v0

    const/16 v1, 0x7a

    invoke-virtual {p2, v1, v0}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 120
    return-void
.end method

.method static le32(J)I
    .locals 1
    .param p0, "v"    # J

    .line 33
    long-to-int v0, p0

    return v0
.end method

.method static patchInode(Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4Edit$Patch;)V
    .locals 7
    .param p0, "img"    # Ljava/io/File;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "p"    # Lcom/mimax/ai/engine/Ext4Edit$Patch;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$FileV;

    invoke-direct {v0, p0}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V

    .local v0, "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 127
    .local v1, "rw":Ljava/io/RandomAccessFile;
    :try_start_1
    invoke-static {v0}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v2

    .line 128
    .local v2, "e":Lcom/mimax/ai/engine/Ext4;
    invoke-virtual {v2, p1}, Lcom/mimax/ai/engine/Ext4;->lookup(Ljava/lang/String;)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v3

    .line 129
    .local v3, "n":Lcom/mimax/ai/engine/Ext4$Node;
    iget-object v4, v3, Lcom/mimax/ai/engine/Ext4$Node;->raw:[B

    invoke-virtual {v4}, [B->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 130
    .local v4, "raw":[B
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-interface {p2, v5, v4}, Lcom/mimax/ai/engine/Ext4Edit$Patch;->apply(Ljava/nio/ByteBuffer;[B)V

    .line 131
    iget-wide v5, v3, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-static {v2, v5, v6, v4}, Lcom/mimax/ai/engine/Ext4Edit;->fixCsum(Lcom/mimax/ai/engine/Ext4;J[B)V

    .line 132
    iget-wide v5, v3, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-virtual {v2, v5, v6}, Lcom/mimax/ai/engine/Ext4;->inodePos(J)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 133
    invoke-virtual {v1, v4}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 134
    .end local v2    # "e":Lcom/mimax/ai/engine/Ext4;
    .end local v3    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v4    # "raw":[B
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v1    # "rw":Ljava/io/RandomAccessFile;
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 135
    .end local v0    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    return-void

    .line 126
    .restart local v0    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v1    # "rw":Ljava/io/RandomAccessFile;
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "p":Lcom/mimax/ai/engine/Ext4Edit$Patch;
    :goto_0
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .end local v1    # "rw":Ljava/io/RandomAccessFile;
    .restart local v0    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "p":Lcom/mimax/ai/engine/Ext4Edit$Patch;
    :catchall_2
    move-exception v1

    :try_start_5
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
.end method

.method public static replaceContent(Ljava/io/File;Ljava/lang/String;[B)V
    .locals 24
    .param p0, "img"    # Ljava/io/File;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    new-instance v0, Lcom/mimax/ai/engine/Vsrc$FileV;

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V

    move-object v4, v0

    .local v4, "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v5, "rw"

    invoke-direct {v0, v1, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    move-object v5, v0

    .line 72
    .local v5, "rw":Ljava/io/RandomAccessFile;
    :try_start_1
    invoke-static {v4}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v0

    .line 73
    .local v0, "e":Lcom/mimax/ai/engine/Ext4;
    invoke-virtual {v0, v2}, Lcom/mimax/ai/engine/Ext4;->lookup(Ljava/lang/String;)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v6

    .line 74
    .local v6, "n":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {v6}, Lcom/mimax/ai/engine/Ext4$Node;->isReg()Z

    move-result v7

    if-eqz v7, :cond_9

    .line 75
    invoke-virtual {v0, v6}, Lcom/mimax/ai/engine/Ext4;->runs(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;

    move-result-object v7

    .line 76
    .local v7, "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    iget v8, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    invoke-static {v7, v8}, Lcom/mimax/ai/engine/Ext4Edit;->capacity(Ljava/util/List;I)J

    move-result-wide v8

    .line 77
    .local v8, "cap":J
    array-length v10, v3

    int-to-long v10, v10

    cmp-long v10, v10, v8

    if-gtz v10, :cond_8

    .line 80
    const-wide/16 v10, 0x0

    .line 81
    .local v10, "pos":J
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/mimax/ai/engine/Ext4$Run;

    .line 82
    .local v13, "r":Lcom/mimax/ai/engine/Ext4$Run;
    iget-wide v14, v13, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    move-object/from16 v18, v12

    iget v12, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    move-wide/from16 v19, v8

    .end local v8    # "cap":J
    .local v19, "cap":J
    int-to-long v8, v12

    mul-long/2addr v14, v8

    .local v14, "bytes":J
    array-length v8, v3

    int-to-long v8, v8

    sub-long/2addr v8, v10

    invoke-static {v14, v15, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    .line 83
    .local v8, "take":J
    const-wide/16 v16, 0x0

    cmp-long v12, v8, v16

    if-lez v12, :cond_0

    move-wide/from16 v16, v14

    .end local v14    # "bytes":J
    .local v16, "bytes":J
    iget-wide v14, v13, Lcom/mimax/ai/engine/Ext4$Run;->pb:J

    iget v12, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    move-object/from16 v21, v13

    .end local v13    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    .local v21, "r":Lcom/mimax/ai/engine/Ext4$Run;
    int-to-long v12, v12

    mul-long/2addr v14, v12

    invoke-virtual {v5, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    long-to-int v12, v10

    long-to-int v13, v8

    invoke-virtual {v5, v3, v12, v13}, Ljava/io/RandomAccessFile;->write([BII)V

    add-long/2addr v10, v8

    goto :goto_1

    .end local v16    # "bytes":J
    .end local v21    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    .restart local v13    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    .restart local v14    # "bytes":J
    :cond_0
    move-object/from16 v21, v13

    move-wide/from16 v16, v14

    .line 84
    .end local v8    # "take":J
    .end local v13    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    .end local v14    # "bytes":J
    :goto_1
    move-object/from16 v12, v18

    move-wide/from16 v8, v19

    goto :goto_0

    .line 86
    .end local v19    # "cap":J
    .local v8, "cap":J
    :cond_1
    move-wide/from16 v19, v8

    .end local v8    # "cap":J
    .restart local v19    # "cap":J
    array-length v8, v3

    iget v9, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    rem-int/2addr v8, v9

    if-nez v8, :cond_2

    const-wide/16 v8, 0x0

    goto :goto_2

    :cond_2
    iget v8, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    array-length v9, v3

    iget v12, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    rem-int/2addr v9, v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    sub-int/2addr v8, v9

    int-to-long v8, v8

    .line 87
    .local v8, "tail":J
    :goto_2
    const-wide/16 v12, 0x0

    cmp-long v14, v8, v12

    if-lez v14, :cond_5

    .line 88
    :try_start_2
    array-length v12, v3

    iget v13, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    div-int/2addr v12, v13

    int-to-long v12, v12

    .local v12, "lblk":J
    const-wide/16 v14, -0x1

    .line 89
    .local v14, "phys":J
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_3
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_4

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Lcom/mimax/ai/engine/Ext4$Run;

    move-object/from16 v22, v21

    move-object/from16 v21, v7

    move-object/from16 v7, v22

    move-wide/from16 v22, v10

    .end local v10    # "pos":J
    .local v7, "r":Lcom/mimax/ai/engine/Ext4$Run;
    .local v21, "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .local v22, "pos":J
    iget-wide v10, v7, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    cmp-long v10, v12, v10

    if-ltz v10, :cond_3

    iget-wide v10, v7, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    iget-wide v1, v7, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    add-long/2addr v10, v1

    cmp-long v1, v12, v10

    if-gez v1, :cond_3

    iget-wide v1, v7, Lcom/mimax/ai/engine/Ext4$Run;->pb:J

    iget-wide v10, v7, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    sub-long v10, v12, v10

    add-long/2addr v1, v10

    iget v10, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v10, v10

    mul-long/2addr v1, v10

    array-length v10, v3

    iget v11, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    rem-int/2addr v10, v11

    int-to-long v10, v10

    add-long/2addr v1, v10

    move-wide v14, v1

    .end local v7    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    :cond_3
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v7, v21

    move-wide/from16 v10, v22

    goto :goto_3

    .line 90
    .end local v21    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .end local v22    # "pos":J
    .local v7, "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .restart local v10    # "pos":J
    :cond_4
    move-object/from16 v21, v7

    move-wide/from16 v22, v10

    .end local v7    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .end local v10    # "pos":J
    .restart local v21    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .restart local v22    # "pos":J
    const-wide/16 v1, 0x0

    cmp-long v7, v14, v1

    if-ltz v7, :cond_6

    invoke-virtual {v5, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    long-to-int v1, v8

    new-array v1, v1, [B

    invoke-virtual {v5, v1}, Ljava/io/RandomAccessFile;->write([B)V

    goto :goto_4

    .line 87
    .end local v12    # "lblk":J
    .end local v14    # "phys":J
    .end local v21    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .end local v22    # "pos":J
    .restart local v7    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .restart local v10    # "pos":J
    :cond_5
    move-object/from16 v21, v7

    move-wide/from16 v22, v10

    .line 92
    .end local v7    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .end local v10    # "pos":J
    .restart local v21    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .restart local v22    # "pos":J
    :cond_6
    :goto_4
    iget-object v1, v6, Lcom/mimax/ai/engine/Ext4$Node;->raw:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 93
    .local v1, "raw":[B
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 94
    .local v2, "d":Ljava/nio/ByteBuffer;
    array-length v7, v3

    int-to-long v10, v7

    const-wide v12, 0xffffffffL

    and-long/2addr v10, v12

    long-to-int v7, v10

    const/4 v10, 0x4

    invoke-virtual {v2, v10, v7}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 95
    array-length v7, v3

    int-to-long v10, v7

    const/16 v7, 0x20

    ushr-long/2addr v10, v7

    long-to-int v7, v10

    const/16 v10, 0x6c

    invoke-virtual {v2, v10, v7}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 96
    iget-wide v10, v6, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-static {v0, v10, v11, v1}, Lcom/mimax/ai/engine/Ext4Edit;->fixCsum(Lcom/mimax/ai/engine/Ext4;J[B)V

    .line 97
    iget-wide v10, v6, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-virtual {v0, v10, v11}, Lcom/mimax/ai/engine/Ext4;->inodePos(J)J

    move-result-wide v10

    invoke-virtual {v5, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 98
    invoke-virtual {v5, v1}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 99
    .end local v0    # "e":Lcom/mimax/ai/engine/Ext4;
    .end local v1    # "raw":[B
    .end local v2    # "d":Ljava/nio/ByteBuffer;
    .end local v6    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v8    # "tail":J
    .end local v19    # "cap":J
    .end local v21    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .end local v22    # "pos":J
    :try_start_3
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .end local v5    # "rw":Ljava/io/RandomAccessFile;
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 101
    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    new-instance v0, Lcom/mimax/ai/engine/Vsrc$FileV;

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Vsrc$FileV;-><init>(Ljava/io/File;)V

    move-object v2, v0

    .line 102
    .local v2, "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :try_start_4
    invoke-static {v2}, Lcom/mimax/ai/engine/Ext4;->open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 103
    .restart local v0    # "e":Lcom/mimax/ai/engine/Ext4;
    move-object/from16 v7, p1

    :try_start_5
    invoke-virtual {v0, v7}, Lcom/mimax/ai/engine/Ext4;->lookup(Ljava/lang/String;)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v4

    .line 104
    .local v4, "n":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {v0, v4}, Lcom/mimax/ai/engine/Ext4;->content(Lcom/mimax/ai/engine/Ext4$Node;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v5

    iget-wide v8, v4, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    long-to-int v6, v8

    const-wide/16 v8, 0x0

    invoke-virtual {v5, v8, v9, v6}, Lcom/mimax/ai/engine/Vsrc$Ext;->read(JI)[B

    move-result-object v5

    .line 105
    .local v5, "back":[B
    iget-wide v8, v4, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    array-length v6, v3

    int-to-long v10, v6

    cmp-long v6, v8, v10

    if-nez v6, :cond_7

    invoke-static {v5, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v6, :cond_7

    .line 106
    .end local v0    # "e":Lcom/mimax/ai/engine/Ext4;
    .end local v4    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v5    # "back":[B
    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V

    .line 107
    .end local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    return-void

    .line 105
    .restart local v0    # "e":Lcom/mimax/ai/engine/Ext4;
    .restart local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v4    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v5    # "back":[B
    :cond_7
    :try_start_6
    new-instance v6, Ljava/io/IOException;

    const-string v8, "\u0641\u0634\u0644 \u0627\u0644\u062a\u062d\u0642\u0642 \u0628\u0639\u062f \u0627\u0644\u0643\u062a\u0627\u0628\u0629: \u0627\u0644\u0645\u062d\u062a\u0648\u0649 \u0644\u0627 \u064a\u0637\u0627\u0628\u0642"

    invoke-direct {v6, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "data":[B
    throw v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 101
    .end local v0    # "e":Lcom/mimax/ai/engine/Ext4;
    .end local v4    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v5    # "back":[B
    .restart local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "data":[B
    :catchall_0
    move-exception v0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object/from16 v7, p1

    :goto_5
    move-object v4, v0

    :try_start_7
    invoke-virtual {v2}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v4

    .line 71
    .end local v2    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .local v4, "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    :catchall_3
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v7, p1

    goto/16 :goto_9

    .local v5, "rw":Ljava/io/RandomAccessFile;
    :catchall_4
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v7, p1

    goto :goto_7

    .line 78
    .restart local v0    # "e":Lcom/mimax/ai/engine/Ext4;
    .restart local v6    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v7    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .local v8, "cap":J
    :cond_8
    move-object/from16 v21, v7

    move-wide/from16 v19, v8

    move-object v7, v2

    .end local v7    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .end local v8    # "cap":J
    .restart local v19    # "cap":J
    .restart local v21    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    :try_start_8
    new-instance v2, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u062c\u062f\u064a\u062f ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    array-length v9, v3

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u0628\u0627\u064a\u062a) \u0623\u0643\u0628\u0631 \u0645\u0646 \u0627\u0644\u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0645\u062e\u0635\u0635\u0629 \u0644\u0644\u0645\u0644\u0641 ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-wide/from16 v9, v19

    .end local v19    # "cap":J
    .local v9, "cap":J
    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " \u0628\u0627\u064a\u062a). \u0627\u0644\u0645\u062f\u0639\u0648\u0645 \u062d\u0627\u0644\u064a\u0627\u064b: \u0628\u0646\u0641\u0633 \u0627\u0644\u062d\u062c\u0645 \u0623\u0648 \u0623\u0642\u0644. \u0627\u0644\u0625\u0636\u0627\u0641\u0629 \u062a\u062a\u0637\u0644\u0628 \u062a\u062e\u0635\u064a\u0635 \u0643\u062a\u0644 \u062c\u062f\u064a\u062f\u0629."

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v2, v8}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v5    # "rw":Ljava/io/RandomAccessFile;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "data":[B
    throw v2

    .line 74
    .end local v9    # "cap":J
    .end local v21    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    .restart local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v5    # "rw":Ljava/io/RandomAccessFile;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "data":[B
    :cond_9
    move-object v7, v2

    new-instance v2, Ljava/io/IOException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0644\u064a\u0633 \u0645\u0644\u0641\u0627\u064b \u0639\u0627\u062f\u064a\u0627\u064b: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v2, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local v5    # "rw":Ljava/io/RandomAccessFile;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "data":[B
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 71
    .end local v0    # "e":Lcom/mimax/ai/engine/Ext4;
    .end local v6    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local v5    # "rw":Ljava/io/RandomAccessFile;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "data":[B
    :catchall_5
    move-exception v0

    goto :goto_7

    :catchall_6
    move-exception v0

    move-object v7, v2

    :goto_7
    move-object v2, v0

    :try_start_9
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_8

    :catchall_7
    move-exception v0

    move-object v6, v0

    :try_start_a
    invoke-virtual {v2, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .end local p0    # "img":Ljava/io/File;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "data":[B
    :goto_8
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    .end local v5    # "rw":Ljava/io/RandomAccessFile;
    .restart local v4    # "v":Lcom/mimax/ai/engine/Vsrc$FileV;
    .restart local p0    # "img":Ljava/io/File;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "data":[B
    :catchall_8
    move-exception v0

    goto :goto_9

    :catchall_9
    move-exception v0

    move-object v7, v2

    :goto_9
    move-object v2, v0

    :try_start_b
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Vsrc$FileV;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    goto :goto_a

    :catchall_a
    move-exception v0

    move-object v5, v0

    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a
    throw v2
.end method

.method public static setMode(Ljava/io/File;Ljava/lang/String;I)V
    .locals 1
    .param p0, "img"    # Ljava/io/File;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "perm"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    new-instance v0, Lcom/mimax/ai/engine/Ext4Edit$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/mimax/ai/engine/Ext4Edit$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-static {p0, p1, v0}, Lcom/mimax/ai/engine/Ext4Edit;->patchInode(Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4Edit$Patch;)V

    .line 114
    return-void
.end method

.method public static setOwner(Ljava/io/File;Ljava/lang/String;II)V
    .locals 1
    .param p0, "img"    # Ljava/io/File;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "gid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    new-instance v0, Lcom/mimax/ai/engine/Ext4Edit$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2, p3}, Lcom/mimax/ai/engine/Ext4Edit$$ExternalSyntheticLambda1;-><init>(II)V

    invoke-static {p0, p1, v0}, Lcom/mimax/ai/engine/Ext4Edit;->patchInode(Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4Edit$Patch;)V

    .line 121
    return-void
.end method
