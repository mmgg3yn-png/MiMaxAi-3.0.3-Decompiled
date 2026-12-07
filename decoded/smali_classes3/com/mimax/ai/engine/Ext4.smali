.class public final Lcom/mimax/ai/engine/Ext4;
.super Ljava/lang/Object;
.source "Ext4.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/engine/Ext4$Node;,
        Lcom/mimax/ai/engine/Ext4$Run;,
        Lcom/mimax/ai/engine/Ext4$Entry;,
        Lcom/mimax/ai/engine/Ext4$Stats;,
        Lcom/mimax/ai/engine/Ext4$Report;
    }
.end annotation


# static fields
.field static final BAD:[I

.field static final BAD_NAMES:[Ljava/lang/String;


# instance fields
.field public blocks:J

.field public bs:I

.field public compat:I

.field public csumSeed:I

.field public dsz:I

.field public firstData:J

.field public gdtBlock:J

.field public incompat:I

.field public inodes:J

.field public ipg:J

.field public is64:Z

.field public isz:I

.field public label:Ljava/lang/String;

.field public roCompat:I

.field final src:Lcom/mimax/ai/engine/Vsrc;

.field public uuid:[B


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 51
    const/4 v0, 0x7

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/mimax/ai/engine/Ext4;->BAD:[I

    .line 52
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "compression"

    aput-object v2, v0, v1

    const-string v1, "journal_dev"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, "meta_bg"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "mmp"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "dirdata"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "inline_data"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "encrypt"

    aput-object v2, v0, v1

    sput-object v0, Lcom/mimax/ai/engine/Ext4;->BAD_NAMES:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x1
        0x8
        0x10
        0x100
        0x1000
        0x8000
        0x10000
    .end array-data
.end method

.method private constructor <init>(Lcom/mimax/ai/engine/Vsrc;)V
    .locals 1
    .param p1, "s"    # Lcom/mimax/ai/engine/Vsrc;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const-string v0, ""

    iput-object v0, p0, Lcom/mimax/ai/engine/Ext4;->label:Ljava/lang/String;

    .line 46
    const/16 v0, 0x10

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/mimax/ai/engine/Ext4;->uuid:[B

    .line 49
    iput-object p1, p0, Lcom/mimax/ai/engine/Ext4;->src:Lcom/mimax/ai/engine/Vsrc;

    return-void
.end method

.method static addBlk(Ljava/util/List;JJ)V
    .locals 7
    .param p1, "lb"    # J
    .param p3, "pb"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Ext4$Run;",
            ">;JJ)V"
        }
    .end annotation

    .line 159
    .local p0, "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-nez v0, :cond_0

    return-void

    .line 160
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-wide/16 v1, 0x1

    if-nez v0, :cond_1

    .line 161
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/engine/Ext4$Run;

    .line 162
    .local v0, "l":Lcom/mimax/ai/engine/Ext4$Run;
    iget-wide v3, v0, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    iget-wide v5, v0, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    add-long/2addr v3, v5

    cmp-long v3, v3, p1

    if-nez v3, :cond_1

    iget-wide v3, v0, Lcom/mimax/ai/engine/Ext4$Run;->pb:J

    iget-wide v5, v0, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    add-long/2addr v3, v5

    cmp-long v3, v3, p3

    if-nez v3, :cond_1

    iget-boolean v3, v0, Lcom/mimax/ai/engine/Ext4$Run;->zero:Z

    if-nez v3, :cond_1

    iget-wide v3, v0, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    add-long/2addr v3, v1

    iput-wide v3, v0, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    return-void

    .line 164
    .end local v0    # "l":Lcom/mimax/ai/engine/Ext4$Run;
    :cond_1
    new-instance v0, Lcom/mimax/ai/engine/Ext4$Run;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Ext4$Run;-><init>()V

    .local v0, "r":Lcom/mimax/ai/engine/Ext4$Run;
    iput-wide p1, v0, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    iput-wide v1, v0, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    iput-wide p3, v0, Lcom/mimax/ai/engine/Ext4$Run;->pb:J

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    return-void
.end method

.method static synthetic lambda$extractDir$1(Lcom/mimax/ai/engine/Io$Progress;JJJJ)V
    .locals 2
    .param p0, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p1, "base"    # J
    .param p3, "total"    # J
    .param p5, "dn"    # J
    .param p7, "tt"    # J

    .line 301
    if-eqz p0, :cond_0

    add-long v0, p1, p5

    invoke-interface {p0, v0, v1, p3, p4}, Lcom/mimax/ai/engine/Io$Progress;->on(JJ)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$runs$0(Lcom/mimax/ai/engine/Ext4$Run;Lcom/mimax/ai/engine/Ext4$Run;)I
    .locals 4
    .param p0, "a"    # Lcom/mimax/ai/engine/Ext4$Run;
    .param p1, "b"    # Lcom/mimax/ai/engine/Ext4$Run;

    .line 172
    iget-wide v0, p0, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    iget-wide v2, p1, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    return v0
.end method

.method public static looksLikeExt(Lcom/mimax/ai/engine/Vsrc;)Z
    .locals 5
    .param p0, "s"    # Lcom/mimax/ai/engine/Vsrc;

    .line 55
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x800

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    const-wide/16 v1, 0x438

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v2, v3}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const v2, 0xffff

    and-int/2addr v1, v2

    const v2, 0xef53

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/io/IOException;
    return v0
.end method

.method public static open(Lcom/mimax/ai/engine/Vsrc;)Lcom/mimax/ai/engine/Ext4;
    .locals 18
    .param p0, "s"    # Lcom/mimax/ai/engine/Vsrc;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x800

    cmp-long v1, v1, v3

    if-ltz v1, :cond_e

    .line 62
    const-wide/16 v3, 0x400

    const/16 v1, 0x400

    invoke-virtual {v0, v3, v4, v1}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 63
    .local v3, "b":Ljava/nio/ByteBuffer;
    const/16 v4, 0x38

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v4

    const v5, 0xffff

    and-int/2addr v4, v5

    const v6, 0xef53

    if-ne v4, v6, :cond_d

    .line 64
    new-instance v4, Lcom/mimax/ai/engine/Ext4;

    invoke-direct {v4, v0}, Lcom/mimax/ai/engine/Ext4;-><init>(Lcom/mimax/ai/engine/Vsrc;)V

    .line 65
    .local v4, "e":Lcom/mimax/ai/engine/Ext4;
    const/16 v6, 0x18

    invoke-virtual {v3, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    int-to-long v6, v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    .line 66
    .local v6, "logBs":J
    const-wide/16 v10, 0x6

    cmp-long v10, v6, v10

    if-gtz v10, :cond_c

    .line 67
    long-to-int v10, v6

    shl-int/2addr v1, v10

    iput v1, v4, Lcom/mimax/ai/engine/Ext4;->bs:I

    .line 68
    const/16 v1, 0x28

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v10, v1

    and-long/2addr v10, v8

    iput-wide v10, v4, Lcom/mimax/ai/engine/Ext4;->ipg:J

    .line 69
    const/16 v1, 0x20

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    .line 70
    .local v10, "bpg":J
    const/16 v12, 0x14

    invoke-virtual {v3, v12}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v12

    int-to-long v12, v12

    and-long/2addr v12, v8

    iput-wide v12, v4, Lcom/mimax/ai/engine/Ext4;->firstData:J

    .line 71
    const/4 v12, 0x0

    invoke-virtual {v3, v12}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v13

    int-to-long v13, v13

    and-long/2addr v13, v8

    iput-wide v13, v4, Lcom/mimax/ai/engine/Ext4;->inodes:J

    .line 72
    const/16 v13, 0x4c

    invoke-virtual {v3, v13}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v13

    int-to-long v13, v13

    and-long/2addr v13, v8

    .line 73
    .local v13, "rev":J
    const-wide/16 v15, 0x0

    cmp-long v17, v13, v15

    const/16 v2, 0x80

    if-nez v17, :cond_0

    move v15, v2

    goto :goto_0

    :cond_0
    const/16 v15, 0x58

    invoke-virtual {v3, v15}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v15

    and-int/2addr v15, v5

    :goto_0
    iput v15, v4, Lcom/mimax/ai/engine/Ext4;->isz:I

    .line 74
    const/16 v15, 0x5c

    invoke-virtual {v3, v15}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v15

    iput v15, v4, Lcom/mimax/ai/engine/Ext4;->compat:I

    const/16 v15, 0x60

    invoke-virtual {v3, v15}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v15

    iput v15, v4, Lcom/mimax/ai/engine/Ext4;->incompat:I

    const/16 v15, 0x64

    invoke-virtual {v3, v15}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v15

    iput v15, v4, Lcom/mimax/ai/engine/Ext4;->roCompat:I

    .line 75
    iget v15, v4, Lcom/mimax/ai/engine/Ext4;->incompat:I

    and-int/2addr v15, v2

    if-eqz v15, :cond_1

    const/4 v15, 0x1

    goto :goto_1

    :cond_1
    move v15, v12

    :goto_1
    iput-boolean v15, v4, Lcom/mimax/ai/engine/Ext4;->is64:Z

    .line 76
    iget-boolean v15, v4, Lcom/mimax/ai/engine/Ext4;->is64:Z

    if-eqz v15, :cond_2

    const/16 v15, 0xfe

    invoke-virtual {v3, v15}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v15

    and-int/2addr v5, v15

    goto :goto_2

    :cond_2
    move v5, v1

    :goto_2
    iput v5, v4, Lcom/mimax/ai/engine/Ext4;->dsz:I

    .line 77
    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    move-wide/from16 v16, v13

    .end local v13    # "rev":J
    .local v16, "rev":J
    int-to-long v12, v5

    and-long/2addr v12, v8

    iget-boolean v5, v4, Lcom/mimax/ai/engine/Ext4;->is64:Z

    if-eqz v5, :cond_3

    const/16 v5, 0x150

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    move-object v14, v3

    .end local v3    # "b":Ljava/nio/ByteBuffer;
    .local v14, "b":Ljava/nio/ByteBuffer;
    int-to-long v2, v5

    and-long/2addr v2, v8

    shl-long v1, v2, v1

    goto :goto_3

    .end local v14    # "b":Ljava/nio/ByteBuffer;
    .restart local v3    # "b":Ljava/nio/ByteBuffer;
    :cond_3
    move-object v14, v3

    .end local v3    # "b":Ljava/nio/ByteBuffer;
    .restart local v14    # "b":Ljava/nio/ByteBuffer;
    const-wide/16 v1, 0x0

    :goto_3
    add-long/2addr v12, v1

    iput-wide v12, v4, Lcom/mimax/ai/engine/Ext4;->blocks:J

    .line 78
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/16 v2, 0x78

    const/16 v3, 0x10

    invoke-static {v1, v2, v3}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lcom/mimax/ai/engine/Ext4;->label:Ljava/lang/String;

    .line 79
    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/16 v2, 0x68

    iget-object v5, v4, Lcom/mimax/ai/engine/Ext4;->uuid:[B

    const/4 v8, 0x0

    invoke-static {v1, v2, v5, v8, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 80
    iget v1, v4, Lcom/mimax/ai/engine/Ext4;->incompat:I

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_4

    const/16 v1, 0x270

    invoke-virtual {v14, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_4

    :cond_4
    const/4 v1, -0x1

    iget-object v2, v4, Lcom/mimax/ai/engine/Ext4;->uuid:[B

    const/4 v5, 0x0

    invoke-static {v1, v2, v5, v3}, Lcom/mimax/ai/engine/Ext4Edit;->crc32c(I[BII)I

    move-result v1

    :goto_4
    iput v1, v4, Lcom/mimax/ai/engine/Ext4;->csumSeed:I

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 82
    .local v1, "bad":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_5
    sget-object v3, Lcom/mimax/ai/engine/Ext4;->BAD:[I

    array-length v3, v3

    if-ge v2, v3, :cond_7

    iget v3, v4, Lcom/mimax/ai/engine/Ext4;->incompat:I

    sget-object v5, Lcom/mimax/ai/engine/Ext4;->BAD:[I

    aget v5, v5, v2

    and-int/2addr v3, v5

    if-eqz v3, :cond_6

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_5

    const-string v3, ", "

    goto :goto_6

    :cond_5
    const-string v3, ""

    :goto_6
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/mimax/ai/engine/Ext4;->BAD_NAMES:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 83
    .end local v2    # "i":I
    :cond_7
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-gtz v2, :cond_b

    .line 84
    iget-wide v2, v4, Lcom/mimax/ai/engine/Ext4;->ipg:J

    const-wide/16 v8, 0x0

    cmp-long v2, v2, v8

    if-eqz v2, :cond_a

    cmp-long v2, v10, v8

    if-eqz v2, :cond_a

    iget v2, v4, Lcom/mimax/ai/engine/Ext4;->isz:I

    const/16 v3, 0x80

    if-lt v2, v3, :cond_a

    iget v2, v4, Lcom/mimax/ai/engine/Ext4;->isz:I

    iget v3, v4, Lcom/mimax/ai/engine/Ext4;->bs:I

    if-gt v2, v3, :cond_a

    iget v2, v4, Lcom/mimax/ai/engine/Ext4;->isz:I

    iget v3, v4, Lcom/mimax/ai/engine/Ext4;->isz:I

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    and-int/2addr v2, v3

    if-nez v2, :cond_a

    iget-boolean v2, v4, Lcom/mimax/ai/engine/Ext4;->is64:Z

    if-eqz v2, :cond_8

    iget v2, v4, Lcom/mimax/ai/engine/Ext4;->dsz:I

    const/16 v3, 0x40

    if-lt v2, v3, :cond_a

    :cond_8
    iget-wide v2, v4, Lcom/mimax/ai/engine/Ext4;->inodes:J

    const-wide/16 v8, 0x0

    cmp-long v2, v2, v8

    if-eqz v2, :cond_a

    iget-wide v2, v4, Lcom/mimax/ai/engine/Ext4;->blocks:J

    cmp-long v2, v2, v8

    if-eqz v2, :cond_a

    .line 86
    iget-wide v2, v4, Lcom/mimax/ai/engine/Ext4;->blocks:J

    iget v5, v4, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v8, v5

    mul-long/2addr v2, v8

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v8

    cmp-long v2, v2, v8

    if-gtz v2, :cond_9

    .line 88
    iget-wide v2, v4, Lcom/mimax/ai/engine/Ext4;->firstData:J

    const-wide/16 v8, 0x1

    add-long/2addr v2, v8

    iput-wide v2, v4, Lcom/mimax/ai/engine/Ext4;->gdtBlock:J

    .line 89
    return-object v4

    .line 87
    :cond_9
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0627\u0644\u0635\u0648\u0631\u0629 \u0623\u0642\u0635\u0631 ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ") \u0645\u0646 \u062d\u062c\u0645 \u0646\u0638\u0627\u0645 \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0645\u0639\u0644\u0646 ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v8, v4, Lcom/mimax/ai/engine/Ext4;->blocks:J

    iget v5, v4, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v12, v5

    mul-long/2addr v8, v12

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ") \u2014 \u0645\u0628\u062a\u0648\u0631\u0629"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    invoke-direct {v2, v3, v5}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v2

    .line 85
    :cond_a
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v3, "\u062a\u0631\u0648\u064a\u0633\u0629 ext4 \u062a\u062d\u062a\u0648\u064a \u0642\u064a\u0645\u0627\u064b \u063a\u064a\u0631 \u0645\u0646\u0637\u0642\u064a\u0629"

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v2

    .line 83
    :cond_b
    new-instance v2, Lcom/mimax/ai/engine/Io$Unsupported;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0646\u0638\u0627\u0645 \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u064a\u0633\u062a\u062e\u062f\u0645 \u0645\u064a\u0632\u0627\u062a ext4 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v2

    .line 66
    .end local v1    # "bad":Ljava/lang/StringBuilder;
    .end local v10    # "bpg":J
    .end local v14    # "b":Ljava/nio/ByteBuffer;
    .end local v16    # "rev":J
    .restart local v3    # "b":Ljava/nio/ByteBuffer;
    :cond_c
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u062d\u062c\u0645 \u0643\u062a\u0644\u0629 ext4 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 63
    .end local v4    # "e":Lcom/mimax/ai/engine/Ext4;
    .end local v6    # "logBs":J
    :cond_d
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u062a\u0648\u0642\u064a\u0639 ext4 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-direct {v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1

    .line 61
    .end local v3    # "b":Ljava/nio/ByteBuffer;
    :cond_e
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "\u0627\u0644\u0645\u0644\u0641 \u0623\u0635\u063a\u0631 \u0645\u0646 \u0623\u0646 \u064a\u0643\u0648\u0646 ext4"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v1
.end method


# virtual methods
.method public content(Lcom/mimax/ai/engine/Ext4$Node;)Lcom/mimax/ai/engine/Vsrc$Ext;
    .locals 18
    .param p1, "nd"    # Lcom/mimax/ai/engine/Ext4$Node;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 178
    .local v2, "segs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Vsrc$Seg;>;"
    invoke-virtual/range {p0 .. p1}, Lcom/mimax/ai/engine/Ext4;->runs(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimax/ai/engine/Ext4$Run;

    .line 179
    .local v4, "r":Lcom/mimax/ai/engine/Ext4$Run;
    iget-wide v5, v4, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    iget v7, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v7, v7

    mul-long/2addr v5, v7

    .local v5, "v":J
    iget-wide v7, v4, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    iget v9, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v9, v9

    mul-long/2addr v7, v9

    .line 180
    .local v7, "len":J
    iget-wide v9, v1, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    cmp-long v9, v5, v9

    if-ltz v9, :cond_0

    goto :goto_0

    .line 181
    :cond_0
    iget-boolean v9, v4, Lcom/mimax/ai/engine/Ext4$Run;->zero:Z

    if-eqz v9, :cond_1

    new-instance v15, Lcom/mimax/ai/engine/Vsrc$Seg;

    const/4 v14, 0x0

    move-object v9, v15

    move-wide v10, v5

    move-wide v12, v7

    invoke-direct/range {v9 .. v14}, Lcom/mimax/ai/engine/Vsrc$Seg;-><init>(JJI)V

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 182
    :cond_1
    iget-wide v9, v4, Lcom/mimax/ai/engine/Ext4$Run;->pb:J

    iget-wide v11, v4, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    add-long/2addr v9, v11

    iget v11, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v11, v11

    mul-long/2addr v9, v11

    iget-object v11, v0, Lcom/mimax/ai/engine/Ext4;->src:Lcom/mimax/ai/engine/Vsrc;

    invoke-virtual {v11}, Lcom/mimax/ai/engine/Vsrc;->size()J

    move-result-wide v11

    cmp-long v9, v9, v11

    if-gtz v9, :cond_2

    .line 183
    new-instance v14, Lcom/mimax/ai/engine/Vsrc$Seg;

    iget-wide v9, v4, Lcom/mimax/ai/engine/Ext4$Run;->pb:J

    iget v11, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v11, v11

    mul-long v15, v9, v11

    move-object v9, v14

    move-wide v10, v5

    move-wide v12, v7

    move-object/from16 v17, v3

    move-object v3, v14

    move-wide v14, v15

    invoke-direct/range {v9 .. v15}, Lcom/mimax/ai/engine/Vsrc$Seg;-><init>(JJJ)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    .end local v4    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    .end local v5    # "v":J
    .end local v7    # "len":J
    move-object/from16 v3, v17

    goto :goto_0

    .line 182
    .restart local v4    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    .restart local v5    # "v":J
    .restart local v7    # "len":J
    :cond_2
    new-instance v3, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0627\u0645\u062a\u062f\u0627\u062f \u0645\u0644\u0641 \u062e\u0627\u0631\u062c \u062d\u062f\u0648\u062f \u0627\u0644\u0635\u0648\u0631\u0629 (inode "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-wide v10, v1, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ") \u2014 \u0627\u0644\u0635\u0648\u0631\u0629 \u062a\u0627\u0644\u0641\u0629 \u0623\u0648 \u0645\u0628\u062a\u0648\u0631\u0629"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    invoke-direct {v3, v9, v10}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;Z)V

    throw v3

    .line 185
    .end local v4    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    .end local v5    # "v":J
    .end local v7    # "len":J
    :cond_3
    new-instance v3, Lcom/mimax/ai/engine/Vsrc$Ext;

    iget-object v4, v0, Lcom/mimax/ai/engine/Ext4;->src:Lcom/mimax/ai/engine/Vsrc;

    iget-wide v5, v1, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    invoke-direct {v3, v4, v2, v5, v6}, Lcom/mimax/ai/engine/Vsrc$Ext;-><init>(Lcom/mimax/ai/engine/Vsrc;Ljava/util/List;J)V

    return-object v3
.end method

.method public extractAll(Ljava/io/File;Lcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Ext4$Report;
    .locals 19
    .param p1, "dest"    # Ljava/io/File;
    .param p2, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    move-object/from16 v12, p1

    move-object/from16 v13, p0

    move-object/from16 v14, p3

    invoke-virtual {v13, v14}, Lcom/mimax/ai/engine/Ext4;->scan(Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Ext4$Stats;

    move-result-object v15

    .line 257
    .local v15, "st":Lcom/mimax/ai/engine/Ext4$Stats;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    .line 258
    iget-wide v0, v15, Lcom/mimax/ai/engine/Ext4$Stats;->bytes:J

    invoke-static {v12, v0, v1}, Lcom/mimax/ai/engine/Io;->checkSpace(Ljava/io/File;J)V

    .line 259
    new-instance v0, Lcom/mimax/ai/engine/Ext4$Report;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Ext4$Report;-><init>()V

    move-object v11, v0

    .line 260
    .local v11, "r":Lcom/mimax/ai/engine/Ext4$Report;
    const/4 v0, 0x1

    new-array v7, v0, [J

    const/4 v10, 0x0

    const-wide/16 v0, 0x0

    aput-wide v0, v7, v10

    .line 261
    .local v7, "done":[J
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v0

    .line 262
    .local v9, "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/engine/Ext4;->root()Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v1

    iget-wide v5, v15, Lcom/mimax/ai/engine/Ext4$Stats;->bytes:J

    new-instance v16, Ljava/util/HashSet;

    invoke-direct/range {v16 .. v16}, Ljava/util/HashSet;-><init>()V

    const-string v3, ""

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object v4, v11

    move-object/from16 v8, p2

    move-object/from16 v17, v9

    .end local v9    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v17, "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v9, p3

    move v13, v10

    move-object/from16 v10, v16

    move-object/from16 v18, v11

    .end local v11    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .local v18, "r":Lcom/mimax/ai/engine/Ext4$Report;
    move-object/from16 v11, v17

    invoke-virtual/range {v0 .. v11}, Lcom/mimax/ai/engine/Ext4;->extractDir(Lcom/mimax/ai/engine/Ext4$Node;Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Report;J[JLcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;Ljava/util/Set;Ljava/util/List;)V

    .line 263
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "_symlinks.txt"

    invoke-direct {v0, v12, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const-string v1, "\n"

    move-object/from16 v2, v17

    .end local v17    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v2, "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {v1, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    new-array v3, v13, [Ljava/nio/file/OpenOption;

    invoke-static {v0, v1, v3}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    goto :goto_0

    .end local v2    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v17    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_0
    move-object/from16 v2, v17

    .line 264
    .end local v17    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_0
    move-object/from16 v0, v18

    .end local v18    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .local v0, "r":Lcom/mimax/ai/engine/Ext4$Report;
    iget-object v1, v0, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-wide v3, v0, Lcom/mimax/ai/engine/Ext4$Report;->files:J

    iget-wide v5, v15, Lcom/mimax/ai/engine/Ext4$Stats;->files:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_1

    iget-wide v3, v0, Lcom/mimax/ai/engine/Ext4$Report;->bytes:J

    iget-wide v5, v15, Lcom/mimax/ai/engine/Ext4$Stats;->bytes:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    .line 265
    :cond_1
    iget-object v1, v0, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0639\u062f\u0645 \u062a\u0637\u0627\u0628\u0642 \u0627\u0644\u0625\u062c\u0645\u0627\u0644\u064a\u0627\u062a: \u0627\u0644\u0645\u062a\u0648\u0642\u0639 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v15, Lcom/mimax/ai/engine/Ext4$Stats;->files:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0645\u0644\u0641/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v15, Lcom/mimax/ai/engine/Ext4$Stats;->bytes:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u0628\u0627\u064a\u062a\u060c \u0627\u0644\u0641\u0639\u0644\u064a "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/mimax/ai/engine/Ext4$Report;->files:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/mimax/ai/engine/Ext4$Report;->bytes:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 266
    :cond_2
    return-object v0
.end method

.method extractDir(Lcom/mimax/ai/engine/Ext4$Node;Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Report;J[JLcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;Ljava/util/Set;Ljava/util/List;)V
    .locals 29
    .param p1, "d"    # Lcom/mimax/ai/engine/Ext4$Node;
    .param p2, "out"    # Ljava/io/File;
    .param p3, "rel"    # Ljava/lang/String;
    .param p4, "r"    # Lcom/mimax/ai/engine/Ext4$Report;
    .param p5, "total"    # J
    .param p7, "done"    # [J
    .param p8, "p"    # Lcom/mimax/ai/engine/Io$Progress;
    .param p9, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimax/ai/engine/Ext4$Node;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Lcom/mimax/ai/engine/Ext4$Report;",
            "J[J",
            "Lcom/mimax/ai/engine/Io$Progress;",
            "Lcom/mimax/ai/engine/Io$Cancel;",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 285
    .local p10, "path":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .local p11, "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move-object/from16 v15, p4

    move-object/from16 v12, p10

    iget-wide v0, v14, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 286
    iget-wide v0, v15, Lcom/mimax/ai/engine/Ext4$Report;->dirs:J

    const-wide/16 v16, 0x1

    add-long v0, v0, v16

    iput-wide v0, v15, Lcom/mimax/ai/engine/Ext4$Report;->dirs:J

    .line 287
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->mkdirs()Z

    .line 288
    invoke-virtual/range {p0 .. p1}, Lcom/mimax/ai/engine/Ext4;->list(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/mimax/ai/engine/Ext4$Entry;

    .line 289
    .local v11, "e":Lcom/mimax/ai/engine/Ext4$Entry;
    if-eqz p9, :cond_0

    invoke-virtual/range {p9 .. p9}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 290
    :cond_0
    iget-object v10, v11, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    .local v10, "nm":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v9, p3

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 292
    .local v8, "relPath":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "."

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, ".."

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const/16 v0, 0x2f

    invoke-virtual {v10, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_5

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_5

    .line 293
    move-object/from16 v6, p2

    invoke-static {v6, v10}, Lcom/mimax/ai/engine/Io;->safeChild(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    move-object v7, v1

    .line 294
    .local v7, "f":Ljava/io/File;
    iget-wide v1, v11, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-virtual {v13, v1, v2}, Lcom/mimax/ai/engine/Ext4;->inode(J)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v1

    move-object v5, v1

    .line 295
    .local v5, "n":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {v5}, Lcom/mimax/ai/engine/Ext4$Node;->isDir()Z

    move-result v1
    :try_end_0
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_0 .. :try_end_0} :catch_9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_8

    if-eqz v1, :cond_1

    move-object/from16 v1, p0

    move-object v2, v5

    move-object v3, v7

    move-object v4, v8

    move-object/from16 v19, v5

    .end local v5    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .local v19, "n":Lcom/mimax/ai/engine/Ext4$Node;
    move-object/from16 v5, p4

    move-object v14, v7

    .end local v7    # "f":Ljava/io/File;
    .local v14, "f":Ljava/io/File;
    move-wide/from16 v6, p5

    move-object/from16 v20, v8

    .end local v8    # "relPath":Ljava/lang/String;
    .local v20, "relPath":Ljava/lang/String;
    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v21, v10

    .end local v10    # "nm":Ljava/lang/String;
    .local v21, "nm":Ljava/lang/String;
    move-object/from16 v10, p9

    move-object/from16 v22, v11

    .end local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .local v22, "e":Lcom/mimax/ai/engine/Ext4$Entry;
    move-object/from16 v11, p10

    move-object/from16 v12, p11

    :try_start_1
    invoke-virtual/range {v1 .. v12}, Lcom/mimax/ai/engine/Ext4;->extractDir(Lcom/mimax/ai/engine/Ext4$Node;Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Report;J[JLcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;Ljava/util/Set;Ljava/util/List;)V
    :try_end_1
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v4, p11

    move-object/from16 v3, v20

    goto/16 :goto_3

    .line 314
    .end local v14    # "f":Ljava/io/File;
    .end local v19    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    :catch_0
    move-exception v0

    move-object/from16 v4, p11

    move-object/from16 v3, v20

    goto/16 :goto_4

    .line 313
    :catch_1
    move-exception v0

    move-object/from16 v4, p11

    move-object/from16 v3, v20

    goto/16 :goto_6

    .line 296
    .end local v20    # "relPath":Ljava/lang/String;
    .end local v21    # "nm":Ljava/lang/String;
    .end local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .restart local v5    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v7    # "f":Ljava/io/File;
    .restart local v8    # "relPath":Ljava/lang/String;
    .restart local v10    # "nm":Ljava/lang/String;
    .restart local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :cond_1
    move-object/from16 v19, v5

    move-object v14, v7

    move-object/from16 v20, v8

    move-object/from16 v21, v10

    move-object/from16 v22, v11

    .end local v5    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v7    # "f":Ljava/io/File;
    .end local v8    # "relPath":Ljava/lang/String;
    .end local v10    # "nm":Ljava/lang/String;
    .end local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .restart local v14    # "f":Ljava/io/File;
    .restart local v19    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v20    # "relPath":Ljava/lang/String;
    .restart local v21    # "nm":Ljava/lang/String;
    .restart local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :try_start_2
    invoke-virtual/range {v19 .. v19}, Lcom/mimax/ai/engine/Ext4$Node;->isReg()Z

    move-result v1
    :try_end_2
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4

    if-eqz v1, :cond_3

    .line 297
    move-object/from16 v7, v19

    .end local v19    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .local v7, "n":Lcom/mimax/ai/engine/Ext4$Node;
    :try_start_3
    invoke-virtual {v13, v7}, Lcom/mimax/ai/engine/Ext4;->content(Lcom/mimax/ai/engine/Ext4$Node;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v1

    .line 298
    .local v1, "ex":Lcom/mimax/ai/engine/Vsrc$Ext;
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, v14, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    move-object v8, v2

    .line 299
    .local v8, "raf":Ljava/io/RandomAccessFile;
    const-wide/16 v2, 0x0

    :try_start_4
    invoke-virtual {v8, v2, v3}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 300
    aget-wide v25, p7, v0

    .line 301
    .local v25, "base":J
    new-instance v6, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;

    move-object/from16 v23, v6

    move-object/from16 v24, p8

    move-wide/from16 v27, p5

    invoke-direct/range {v23 .. v28}, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/engine/Io$Progress;JJ)V

    const-wide/16 v3, 0x0

    move-object v2, v8

    move-object/from16 v5, p9

    invoke-virtual/range {v1 .. v6}, Lcom/mimax/ai/engine/Vsrc$Ext;->writeTo(Ljava/io/RandomAccessFile;JLcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V

    .line 302
    iget-wide v2, v7, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    invoke-virtual {v8, v2, v3}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 303
    .end local v25    # "base":J
    :try_start_5
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V

    .line 304
    .end local v8    # "raf":Ljava/io/RandomAccessFile;
    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide v4, v7, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    .line 305
    aget-wide v2, p7, v0

    iget-wide v4, v7, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    add-long/2addr v2, v4

    aput-wide v2, p7, v0

    .line 306
    iget-wide v2, v15, Lcom/mimax/ai/engine/Ext4$Report;->files:J

    add-long v2, v2, v16

    iput-wide v2, v15, Lcom/mimax/ai/engine/Ext4$Report;->files:J

    iget-wide v2, v15, Lcom/mimax/ai/engine/Ext4$Report;->bytes:J

    iget-wide v4, v7, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    add-long/2addr v2, v4

    iput-wide v2, v15, Lcom/mimax/ai/engine/Ext4$Report;->bytes:J

    .line 307
    iget-wide v2, v7, Lcom/mimax/ai/engine/Ext4$Node;->mtime:J

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-virtual {v14, v2, v3}, Ljava/io/File;->setLastModified(J)Z

    .line 308
    move-object/from16 v4, p11

    move-object/from16 v3, v20

    .end local v1    # "ex":Lcom/mimax/ai/engine/Vsrc$Ext;
    goto/16 :goto_3

    .line 304
    .restart local v1    # "ex":Lcom/mimax/ai/engine/Vsrc$Ext;
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062d\u062c\u0645 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0646\u0627\u062a\u062c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2260 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v7, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v20    # "relPath":Ljava/lang/String;
    .end local v21    # "nm":Ljava/lang/String;
    .end local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .end local p1    # "d":Lcom/mimax/ai/engine/Ext4$Node;
    .end local p2    # "out":Ljava/io/File;
    .end local p3    # "rel":Ljava/lang/String;
    .end local p4    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .end local p5    # "total":J
    .end local p7    # "done":[J
    .end local p8    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p9    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p10    # "path":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local p11    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    throw v0
    :try_end_5
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 298
    .restart local v8    # "raf":Ljava/io/RandomAccessFile;
    .restart local v20    # "relPath":Ljava/lang/String;
    .restart local v21    # "nm":Ljava/lang/String;
    .restart local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .restart local p1    # "d":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local p2    # "out":Ljava/io/File;
    .restart local p3    # "rel":Ljava/lang/String;
    .restart local p4    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .restart local p5    # "total":J
    .restart local p7    # "done":[J
    .restart local p8    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p9    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p10    # "path":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local p11    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_6
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_7
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v20    # "relPath":Ljava/lang/String;
    .end local v21    # "nm":Ljava/lang/String;
    .end local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .end local p1    # "d":Lcom/mimax/ai/engine/Ext4$Node;
    .end local p2    # "out":Ljava/io/File;
    .end local p3    # "rel":Ljava/lang/String;
    .end local p4    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .end local p5    # "total":J
    .end local p7    # "done":[J
    .end local p8    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p9    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p10    # "path":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local p11    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_1
    throw v2
    :try_end_7
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0

    .line 308
    .end local v1    # "ex":Lcom/mimax/ai/engine/Vsrc$Ext;
    .end local v7    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v8    # "raf":Ljava/io/RandomAccessFile;
    .restart local v19    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v20    # "relPath":Ljava/lang/String;
    .restart local v21    # "nm":Ljava/lang/String;
    .restart local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .restart local p1    # "d":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local p2    # "out":Ljava/io/File;
    .restart local p3    # "rel":Ljava/lang/String;
    .restart local p4    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .restart local p5    # "total":J
    .restart local p7    # "done":[J
    .restart local p8    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p9    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p10    # "path":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local p11    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    move-object/from16 v7, v19

    .end local v19    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v7    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    :try_start_8
    invoke-virtual {v7}, Lcom/mimax/ai/engine/Ext4$Node;->isLink()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 309
    invoke-virtual {v13, v7}, Lcom/mimax/ai/engine/Ext4;->readLink(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/lang/String;

    move-result-object v1
    :try_end_8
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_8 .. :try_end_8} :catch_5
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4

    .line 310
    .local v1, "target":Ljava/lang/String;
    :try_start_9
    invoke-virtual {v14}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v3

    new-array v0, v0, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v2, v3, v0}, Ljava/nio/file/Files;->createSymbolicLink(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    iget-wide v2, v15, Lcom/mimax/ai/engine/Ext4$Report;->links:J

    add-long v2, v2, v16

    iput-wide v2, v15, Lcom/mimax/ai/engine/Ext4$Report;->links:J
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 311
    move-object/from16 v4, p11

    move-object/from16 v3, v20

    goto :goto_2

    :catchall_2
    move-exception v0

    .local v0, "t":Ljava/lang/Throwable;
    :try_start_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_a
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_a .. :try_end_a} :catch_5
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_4

    move-object/from16 v3, v20

    .end local v20    # "relPath":Ljava/lang/String;
    .local v3, "relPath":Ljava/lang/String;
    :try_start_b
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " -> "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_b
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_2

    move-object/from16 v4, p11

    :try_start_c
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-wide v5, v15, Lcom/mimax/ai/engine/Ext4$Report;->symlinkManifest:J

    add-long v5, v5, v16

    iput-wide v5, v15, Lcom/mimax/ai/engine/Ext4$Report;->symlinkManifest:J

    goto :goto_2

    .line 314
    .end local v0    # "t":Ljava/lang/Throwable;
    .end local v1    # "target":Ljava/lang/String;
    .end local v7    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v14    # "f":Ljava/io/File;
    :catch_2
    move-exception v0

    move-object/from16 v4, p11

    goto :goto_4

    .line 313
    :catch_3
    move-exception v0

    move-object/from16 v4, p11

    goto/16 :goto_6

    .line 312
    .end local v3    # "relPath":Ljava/lang/String;
    .restart local v7    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local v14    # "f":Ljava/io/File;
    .restart local v20    # "relPath":Ljava/lang/String;
    :cond_4
    move-object/from16 v4, p11

    move-object/from16 v3, v20

    .end local v20    # "relPath":Ljava/lang/String;
    .restart local v3    # "relPath":Ljava/lang/String;
    iget-wide v0, v15, Lcom/mimax/ai/engine/Ext4$Report;->special:J

    add-long v0, v0, v16

    iput-wide v0, v15, Lcom/mimax/ai/engine/Ext4$Report;->special:J

    :goto_2
    nop

    .line 314
    .end local v7    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    .end local v14    # "f":Ljava/io/File;
    :goto_3
    goto :goto_5

    .end local v3    # "relPath":Ljava/lang/String;
    .restart local v20    # "relPath":Ljava/lang/String;
    :catch_4
    move-exception v0

    move-object/from16 v4, p11

    move-object/from16 v3, v20

    .end local v20    # "relPath":Ljava/lang/String;
    .restart local v3    # "relPath":Ljava/lang/String;
    goto :goto_4

    .line 313
    .end local v3    # "relPath":Ljava/lang/String;
    .restart local v20    # "relPath":Ljava/lang/String;
    :catch_5
    move-exception v0

    move-object/from16 v4, p11

    move-object/from16 v3, v20

    .end local v20    # "relPath":Ljava/lang/String;
    .restart local v3    # "relPath":Ljava/lang/String;
    goto :goto_6

    .line 292
    .end local v3    # "relPath":Ljava/lang/String;
    .end local v21    # "nm":Ljava/lang/String;
    .end local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .local v8, "relPath":Ljava/lang/String;
    .restart local v10    # "nm":Ljava/lang/String;
    .restart local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :cond_5
    move-object/from16 v4, p11

    move-object v3, v8

    move-object/from16 v21, v10

    move-object/from16 v22, v11

    .end local v8    # "relPath":Ljava/lang/String;
    .end local v10    # "nm":Ljava/lang/String;
    .end local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .restart local v3    # "relPath":Ljava/lang/String;
    .restart local v21    # "nm":Ljava/lang/String;
    .restart local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0627\u0633\u0645 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v3    # "relPath":Ljava/lang/String;
    .end local v21    # "nm":Ljava/lang/String;
    .end local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .end local p1    # "d":Lcom/mimax/ai/engine/Ext4$Node;
    .end local p2    # "out":Ljava/io/File;
    .end local p3    # "rel":Ljava/lang/String;
    .end local p4    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .end local p5    # "total":J
    .end local p7    # "done":[J
    .end local p8    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .end local p9    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p10    # "path":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local p11    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    throw v0
    :try_end_c
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_c .. :try_end_c} :catch_7
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_6

    .line 314
    .restart local v3    # "relPath":Ljava/lang/String;
    .restart local v21    # "nm":Ljava/lang/String;
    .restart local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .restart local p1    # "d":Lcom/mimax/ai/engine/Ext4$Node;
    .restart local p2    # "out":Ljava/io/File;
    .restart local p3    # "rel":Ljava/lang/String;
    .restart local p4    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .restart local p5    # "total":J
    .restart local p7    # "done":[J
    .restart local p8    # "p":Lcom/mimax/ai/engine/Io$Progress;
    .restart local p9    # "c":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p10    # "path":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local p11    # "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_6
    move-exception v0

    goto :goto_4

    .line 313
    :catch_7
    move-exception v0

    goto :goto_6

    .line 314
    .end local v3    # "relPath":Ljava/lang/String;
    .end local v21    # "nm":Ljava/lang/String;
    .end local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .restart local v8    # "relPath":Ljava/lang/String;
    .restart local v10    # "nm":Ljava/lang/String;
    .restart local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :catch_8
    move-exception v0

    move-object/from16 v4, p11

    move-object v3, v8

    move-object/from16 v21, v10

    move-object/from16 v22, v11

    .end local v8    # "relPath":Ljava/lang/String;
    .end local v10    # "nm":Ljava/lang/String;
    .end local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .local v0, "ex":Ljava/io/IOException;
    .restart local v3    # "relPath":Ljava/lang/String;
    .restart local v21    # "nm":Ljava/lang/String;
    .restart local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :goto_4
    iget-object v1, v15, Lcom/mimax/ai/engine/Ext4$Report;->errors:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ": "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 315
    .end local v0    # "ex":Ljava/io/IOException;
    .end local v3    # "relPath":Ljava/lang/String;
    .end local v21    # "nm":Ljava/lang/String;
    .end local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :goto_5
    move-object/from16 v14, p1

    move-object/from16 v12, p10

    goto/16 :goto_0

    .line 313
    .restart local v8    # "relPath":Ljava/lang/String;
    .restart local v10    # "nm":Ljava/lang/String;
    .restart local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :catch_9
    move-exception v0

    move-object/from16 v4, p11

    move-object v3, v8

    move-object/from16 v21, v10

    move-object/from16 v22, v11

    .end local v8    # "relPath":Ljava/lang/String;
    .end local v10    # "nm":Ljava/lang/String;
    .end local v11    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .local v0, "ce":Lcom/mimax/ai/engine/Io$CancelledException;
    .restart local v3    # "relPath":Ljava/lang/String;
    .restart local v21    # "nm":Ljava/lang/String;
    .restart local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :goto_6
    throw v0

    .line 316
    .end local v0    # "ce":Lcom/mimax/ai/engine/Io$CancelledException;
    .end local v3    # "relPath":Ljava/lang/String;
    .end local v21    # "nm":Ljava/lang/String;
    .end local v22    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :cond_6
    move-object/from16 v4, p11

    move-object/from16 v1, p1

    iget-wide v2, v1, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v2, p10

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 317
    return-void

    .line 285
    :cond_7
    move-object/from16 v4, p11

    move-object v2, v12

    move-object v1, v14

    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u062d\u0644\u0642\u0629 \u0641\u064a \u0628\u0646\u064a\u0629 \u0627\u0644\u0645\u062c\u0644\u062f\u0627\u062a (inode "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v5, v1, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ")"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public extractPath(Ljava/lang/String;Ljava/io/File;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Ext4$Report;
    .locals 17
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "dest"    # Ljava/io/File;
    .param p3, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p0 .. p1}, Lcom/mimax/ai/engine/Ext4;->lookup(Ljava/lang/String;)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v15

    .line 272
    .local v15, "n":Lcom/mimax/ai/engine/Ext4$Node;
    new-instance v0, Lcom/mimax/ai/engine/Ext4$Report;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Ext4$Report;-><init>()V

    move-object v13, v0

    .line 273
    .local v13, "r":Lcom/mimax/ai/engine/Ext4$Report;
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->mkdirs()Z

    .line 274
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 275
    .local v14, "manifest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v15}, Lcom/mimax/ai/engine/Ext4$Node;->isDir()Z

    move-result v0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_2

    new-instance v5, Ljava/io/File;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "root"

    :goto_1
    invoke-direct {v5, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v10, v0, [J

    const/4 v0, 0x0

    aput-wide v3, v10, v0

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const-string v6, ""

    const-wide/16 v8, 0x0

    const/4 v11, 0x0

    move-object/from16 v3, p0

    move-object v4, v15

    move-object v7, v13

    move-object/from16 v12, p3

    move-object/from16 v16, v13

    .end local v13    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .local v16, "r":Lcom/mimax/ai/engine/Ext4$Report;
    move-object v13, v0

    invoke-virtual/range {v3 .. v14}, Lcom/mimax/ai/engine/Ext4;->extractDir(Lcom/mimax/ai/engine/Ext4$Node;Ljava/io/File;Ljava/lang/String;Lcom/mimax/ai/engine/Ext4$Report;J[JLcom/mimax/ai/engine/Io$Progress;Lcom/mimax/ai/engine/Io$Cancel;Ljava/util/Set;Ljava/util/List;)V

    move-object/from16 v4, v16

    goto :goto_2

    .line 277
    .end local v16    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .restart local v13    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    :cond_2
    move-object/from16 v16, v13

    .end local v13    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .restart local v16    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 278
    .local v5, "f":Ljava/io/File;
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v6, "rw"

    invoke-direct {v0, v5, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v6, v0

    .local v6, "raf":Ljava/io/RandomAccessFile;
    :try_start_0
    invoke-virtual {v6, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v3, p0

    :try_start_1
    invoke-virtual {v3, v15}, Lcom/mimax/ai/engine/Ext4;->content(Lcom/mimax/ai/engine/Ext4$Node;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v7

    const-wide/16 v9, 0x0

    const/4 v12, 0x0

    move-object v8, v6

    move-object/from16 v11, p3

    invoke-virtual/range {v7 .. v12}, Lcom/mimax/ai/engine/Vsrc$Ext;->writeTo(Ljava/io/RandomAccessFile;JLcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/engine/Io$Progress;)V

    iget-wide v7, v15, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    invoke-virtual {v6, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V

    .line 279
    .end local v6    # "raf":Ljava/io/RandomAccessFile;
    const-wide/16 v6, 0x1

    move-object/from16 v4, v16

    .end local v16    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .local v4, "r":Lcom/mimax/ai/engine/Ext4$Report;
    iput-wide v6, v4, Lcom/mimax/ai/engine/Ext4$Report;->files:J

    iget-wide v6, v15, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    iput-wide v6, v4, Lcom/mimax/ai/engine/Ext4$Report;->bytes:J

    .line 281
    .end local v5    # "f":Ljava/io/File;
    :goto_2
    return-object v4

    .line 278
    .end local v4    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .restart local v5    # "f":Ljava/io/File;
    .restart local v6    # "raf":Ljava/io/RandomAccessFile;
    .restart local v16    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object/from16 v3, p0

    :goto_3
    move-object/from16 v4, v16

    move-object v7, v0

    .end local v16    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    .restart local v4    # "r":Lcom/mimax/ai/engine/Ext4$Report;
    :try_start_2
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v8, v0

    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v7
.end method

.method public hasMetadataCsum()Z
    .locals 1

    .line 58
    iget v0, p0, Lcom/mimax/ai/engine/Ext4;->roCompat:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method indirect(JI[JJLjava/util/List;)V
    .locals 18
    .param p1, "blk"    # J
    .param p3, "lvl"    # I
    .param p4, "lb"    # [J
    .param p5, "nb"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI[JJ",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Ext4$Run;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    .local p7, "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    move-object/from16 v8, p0

    move/from16 v9, p3

    const/4 v10, 0x0

    aget-wide v0, p4, v10

    cmp-long v0, v0, p5

    if-ltz v0, :cond_0

    return-void

    .line 149
    :cond_0
    iget v0, v8, Lcom/mimax/ai/engine/Ext4;->bs:I

    div-int/lit8 v0, v0, 0x4

    int-to-long v11, v0

    .line 150
    .local v11, "per":J
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_2

    const-wide/16 v0, 0x1

    .local v0, "span":J
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v9, :cond_1

    mul-long/2addr v0, v11

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .end local v2    # "i":I
    :cond_1
    aget-wide v2, p4, v10

    add-long/2addr v2, v0

    aput-wide v2, p4, v10

    return-void

    .line 151
    .end local v0    # "span":J
    :cond_2
    iget-object v0, v8, Lcom/mimax/ai/engine/Ext4;->src:Lcom/mimax/ai/engine/Vsrc;

    iget v1, v8, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v1, v1

    mul-long v1, v1, p1

    iget v3, v8, Lcom/mimax/ai/engine/Ext4;->bs:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v13

    .line 152
    .local v13, "d":Ljava/nio/ByteBuffer;
    const/4 v0, 0x0

    move v14, v0

    .local v14, "i":I
    :goto_1
    int-to-long v0, v14

    cmp-long v0, v0, v11

    if-gez v0, :cond_4

    aget-wide v0, p4, v10

    cmp-long v0, v0, p5

    if-gez v0, :cond_4

    .line 153
    mul-int/lit8 v0, v14, 0x4

    invoke-virtual {v13, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long v5, v0, v2

    .line 154
    .local v5, "p":J
    const/4 v0, 0x1

    if-ne v9, v0, :cond_3

    aget-wide v0, p4, v10

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    aput-wide v2, p4, v10

    move-object/from16 v15, p7

    invoke-static {v15, v0, v1, v5, v6}, Lcom/mimax/ai/engine/Ext4;->addBlk(Ljava/util/List;JJ)V

    goto :goto_2

    :cond_3
    move-object/from16 v15, p7

    add-int/lit8 v3, v9, -0x1

    move-object/from16 v0, p0

    move-wide v1, v5

    move-object/from16 v4, p4

    move-wide/from16 v16, v5

    .end local v5    # "p":J
    .local v16, "p":J
    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/mimax/ai/engine/Ext4;->indirect(JI[JJLjava/util/List;)V

    .line 152
    .end local v16    # "p":J
    :goto_2
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_4
    move-object/from16 v15, p7

    .line 156
    .end local v14    # "i":I
    return-void
.end method

.method public inode(J)Lcom/mimax/ai/engine/Ext4$Node;
    .locals 15
    .param p1, "n"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    move-object v0, p0

    iget-object v1, v0, Lcom/mimax/ai/engine/Ext4;->src:Lcom/mimax/ai/engine/Vsrc;

    invoke-virtual/range {p0 .. p2}, Lcom/mimax/ai/engine/Ext4;->inodePos(J)J

    move-result-wide v2

    iget v4, v0, Lcom/mimax/ai/engine/Ext4;->isz:I

    invoke-virtual {v1, v2, v3, v4}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v1

    .line 102
    .local v1, "raw":[B
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 103
    .local v2, "d":Ljava/nio/ByteBuffer;
    new-instance v3, Lcom/mimax/ai/engine/Ext4$Node;

    invoke-direct {v3}, Lcom/mimax/ai/engine/Ext4$Node;-><init>()V

    .line 104
    .local v3, "nd":Lcom/mimax/ai/engine/Ext4$Node;
    move-wide/from16 v4, p1

    iput-wide v4, v3, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    iput-object v1, v3, Lcom/mimax/ai/engine/Ext4$Node;->raw:[B

    .line 105
    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    const v8, 0xffff

    and-int/2addr v7, v8

    iput v7, v3, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    .line 106
    const/4 v7, 0x4

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    int-to-long v9, v7

    const-wide v11, 0xffffffffL

    and-long/2addr v9, v11

    iget v7, v3, Lcom/mimax/ai/engine/Ext4$Node;->mode:I

    const v13, 0xf000

    and-int/2addr v7, v13

    const v13, 0x8000

    const/16 v14, 0x20

    if-ne v7, v13, :cond_0

    const/16 v7, 0x6c

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    int-to-long v6, v7

    and-long/2addr v6, v11

    shl-long/2addr v6, v14

    goto :goto_0

    :cond_0
    const-wide/16 v6, 0x0

    :goto_0
    or-long/2addr v6, v9

    iput-wide v6, v3, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    .line 107
    const/16 v6, 0x10

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    int-to-long v9, v7

    and-long/2addr v9, v11

    iput-wide v9, v3, Lcom/mimax/ai/engine/Ext4$Node;->mtime:J

    .line 108
    invoke-virtual {v2, v14}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    iput v7, v3, Lcom/mimax/ai/engine/Ext4$Node;->flags:I

    .line 109
    const/4 v7, 0x2

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    and-int/2addr v7, v8

    const/16 v9, 0x78

    invoke-virtual {v2, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v9

    and-int/2addr v9, v8

    shl-int/2addr v9, v6

    or-int/2addr v7, v9

    iput v7, v3, Lcom/mimax/ai/engine/Ext4$Node;->uid:I

    .line 110
    const/16 v7, 0x18

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    and-int/2addr v7, v8

    const/16 v9, 0x7a

    invoke-virtual {v2, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v9

    and-int/2addr v8, v9

    shl-int/lit8 v6, v8, 0x10

    or-int/2addr v6, v7

    iput v6, v3, Lcom/mimax/ai/engine/Ext4$Node;->gid:I

    .line 111
    const/16 v6, 0x3c

    new-array v7, v6, [B

    iput-object v7, v3, Lcom/mimax/ai/engine/Ext4$Node;->iblock:[B

    .line 112
    const/16 v7, 0x28

    iget-object v8, v3, Lcom/mimax/ai/engine/Ext4$Node;->iblock:[B

    const/4 v9, 0x0

    invoke-static {v1, v7, v8, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 113
    return-object v3
.end method

.method public inodePos(J)J
    .locals 11
    .param p1, "n"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    const-wide/16 v0, 0x1

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    iget-wide v2, p0, Lcom/mimax/ai/engine/Ext4;->inodes:J

    cmp-long v2, p1, v2

    if-gtz v2, :cond_1

    .line 94
    sub-long v2, p1, v0

    iget-wide v4, p0, Lcom/mimax/ai/engine/Ext4;->ipg:J

    div-long/2addr v2, v4

    .local v2, "g":J
    sub-long v0, p1, v0

    iget-wide v4, p0, Lcom/mimax/ai/engine/Ext4;->ipg:J

    rem-long/2addr v0, v4

    .line 95
    .local v0, "idx":J
    iget-object v4, p0, Lcom/mimax/ai/engine/Ext4;->src:Lcom/mimax/ai/engine/Vsrc;

    iget-wide v5, p0, Lcom/mimax/ai/engine/Ext4;->gdtBlock:J

    iget v7, p0, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v7, v7

    mul-long/2addr v5, v7

    iget v7, p0, Lcom/mimax/ai/engine/Ext4;->dsz:I

    int-to-long v7, v7

    mul-long/2addr v7, v2

    add-long/2addr v5, v7

    iget v7, p0, Lcom/mimax/ai/engine/Ext4;->dsz:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/mimax/ai/engine/Vsrc;->le(JI)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 96
    .local v4, "gd":Ljava/nio/ByteBuffer;
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    int-to-long v5, v5

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    iget-boolean v9, p0, Lcom/mimax/ai/engine/Ext4;->is64:Z

    if-eqz v9, :cond_0

    const/16 v9, 0x28

    invoke-virtual {v4, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    int-to-long v9, v9

    and-long/2addr v7, v9

    const/16 v9, 0x20

    shl-long/2addr v7, v9

    goto :goto_0

    :cond_0
    const-wide/16 v7, 0x0

    :goto_0
    add-long/2addr v5, v7

    .line 97
    .local v5, "tbl":J
    iget v7, p0, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v7, v7

    mul-long/2addr v7, v5

    iget v9, p0, Lcom/mimax/ai/engine/Ext4;->isz:I

    int-to-long v9, v9

    mul-long/2addr v9, v0

    add-long/2addr v7, v9

    return-wide v7

    .line 93
    .end local v0    # "idx":J
    .end local v2    # "g":J
    .end local v4    # "gd":Ljava/nio/ByteBuffer;
    .end local v5    # "tbl":J
    :cond_1
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0631\u0642\u0645 inode \u062e\u0627\u0631\u062c \u0627\u0644\u0646\u0637\u0627\u0642: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public list(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;
    .locals 14
    .param p1, "dir"    # Lcom/mimax/ai/engine/Ext4$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimax/ai/engine/Ext4$Node;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Ext4$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    invoke-virtual {p1}, Lcom/mimax/ai/engine/Ext4$Node;->isDir()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 190
    iget-wide v0, p1, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    const-wide/32 v2, 0x10000000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    .line 191
    invoke-virtual {p0, p1}, Lcom/mimax/ai/engine/Ext4;->content(Lcom/mimax/ai/engine/Ext4$Node;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v0

    iget-wide v1, p1, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    long-to-int v1, v1

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3, v1}, Lcom/mimax/ai/engine/Vsrc$Ext;->read(JI)[B

    move-result-object v0

    .line 192
    .local v0, "data":[B
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 193
    .local v1, "b":Ljava/nio/ByteBuffer;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 194
    .local v4, "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Entry;>;"
    const/4 v5, 0x0

    .line 195
    .local v5, "o":I
    :goto_0
    add-int/lit8 v6, v5, 0x8

    array-length v7, v0

    if-gt v6, v7, :cond_2

    .line 196
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    int-to-long v6, v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    .line 197
    .local v6, "ino":J
    add-int/lit8 v8, v5, 0x4

    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v8

    const v9, 0xffff

    and-int/2addr v8, v9

    .local v8, "rec":I
    add-int/lit8 v9, v5, 0x6

    aget-byte v9, v0, v9

    and-int/lit16 v9, v9, 0xff

    .line 198
    .local v9, "nl":I
    const/16 v10, 0x8

    if-lt v8, v10, :cond_1

    and-int/lit8 v10, v8, 0x3

    if-nez v10, :cond_1

    add-int v10, v5, v8

    array-length v11, v0

    if-gt v10, v11, :cond_1

    add-int/lit8 v10, v9, 0x8

    if-gt v10, v8, :cond_1

    .line 199
    cmp-long v10, v6, v2

    if-eqz v10, :cond_0

    .line 200
    new-instance v10, Lcom/mimax/ai/engine/Ext4$Entry;

    invoke-direct {v10}, Lcom/mimax/ai/engine/Ext4$Entry;-><init>()V

    .line 201
    .local v10, "e":Lcom/mimax/ai/engine/Ext4$Entry;
    iput-wide v6, v10, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    .line 202
    new-instance v11, Ljava/lang/String;

    add-int/lit8 v12, v5, 0x8

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v11, v0, v12, v9, v13}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v11, v10, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    .line 203
    add-int/lit8 v11, v5, 0x7

    aget-byte v11, v0, v11

    and-int/lit16 v11, v11, 0xff

    iput v11, v10, Lcom/mimax/ai/engine/Ext4$Entry;->ftype:I

    .line 204
    iget-object v11, v10, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    const-string v12, "."

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_0

    iget-object v11, v10, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    const-string v12, ".."

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_0

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    .end local v10    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :cond_0
    add-int/2addr v5, v8

    .line 207
    .end local v6    # "ino":J
    .end local v8    # "rec":I
    .end local v9    # "nl":I
    goto :goto_0

    .line 198
    .restart local v6    # "ino":J
    .restart local v8    # "rec":I
    .restart local v9    # "nl":I
    :cond_1
    new-instance v2, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0645\u062f\u062e\u0644\u0627\u062a \u0627\u0644\u0645\u062c\u0644\u062f (inode "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v10, p1, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, ") \u062a\u0627\u0644\u0641\u0629 \u0639\u0646\u062f \u0627\u0644\u0625\u0632\u0627\u062d\u0629 "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v2

    .line 208
    .end local v6    # "ino":J
    .end local v8    # "rec":I
    .end local v9    # "nl":I
    :cond_2
    return-object v4

    .line 190
    .end local v0    # "data":[B
    .end local v1    # "b":Ljava/nio/ByteBuffer;
    .end local v4    # "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Entry;>;"
    .end local v5    # "o":I
    :cond_3
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v1, "\u062d\u062c\u0645 \u0627\u0644\u0645\u062c\u0644\u062f \u063a\u064a\u0631 \u0645\u0646\u0637\u0642\u064a"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0

    .line 189
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0644\u064a\u0633 \u0645\u062c\u0644\u062f\u0627\u064b"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public lookup(Ljava/lang/String;)Lcom/mimax/ai/engine/Ext4$Node;
    .locals 10
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Ext4;->root()Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v0

    .line 224
    .local v0, "cur":Lcom/mimax/ai/engine/Ext4$Node;
    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    .line 225
    .local v4, "part":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_3

    .line 226
    :cond_0
    const/4 v5, 0x0

    .line 227
    .local v5, "next":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {p0, v0}, Lcom/mimax/ai/engine/Ext4;->list(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mimax/ai/engine/Ext4$Entry;

    .local v7, "e":Lcom/mimax/ai/engine/Ext4$Entry;
    iget-object v8, v7, Lcom/mimax/ai/engine/Ext4$Entry;->name:Ljava/lang/String;

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    iget-wide v8, v7, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-virtual {p0, v8, v9}, Lcom/mimax/ai/engine/Ext4;->inode(J)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v5

    goto :goto_2

    .end local v7    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    :cond_1
    goto :goto_1

    .line 228
    :cond_2
    :goto_2
    if-eqz v5, :cond_3

    .line 229
    move-object v0, v5

    .line 224
    .end local v4    # "part":Ljava/lang/String;
    .end local v5    # "next":Lcom/mimax/ai/engine/Ext4$Node;
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 228
    .restart local v4    # "part":Ljava/lang/String;
    .restart local v5    # "next":Lcom/mimax/ai/engine/Ext4$Node;
    :cond_3
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0627\u0644\u0645\u0633\u0627\u0631 \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 231
    .end local v4    # "part":Ljava/lang/String;
    .end local v5    # "next":Lcom/mimax/ai/engine/Ext4$Node;
    :cond_4
    return-object v0
.end method

.method mapBlocks(Lcom/mimax/ai/engine/Ext4$Node;Ljava/util/List;)V
    .locals 17
    .param p1, "nd"    # Lcom/mimax/ai/engine/Ext4$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimax/ai/engine/Ext4$Node;",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Ext4$Run;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    .local p2, "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-object v0, v9, Lcom/mimax/ai/engine/Ext4$Node;->iblock:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 141
    .local v10, "p":Ljava/nio/ByteBuffer;
    iget-wide v0, v9, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    iget v2, v8, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    iget v4, v8, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v4, v4

    div-long v11, v0, v4

    .line 142
    .local v11, "nb":J
    const/4 v0, 0x1

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    aput-wide v4, v0, v1

    move-object v13, v0

    .line 143
    .local v13, "lb":[J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v4, 0xc

    const-wide v14, 0xffffffffL

    if-ge v0, v4, :cond_0

    aget-wide v4, v13, v1

    cmp-long v4, v4, v11

    if-gez v4, :cond_0

    aget-wide v4, v13, v1

    add-long v6, v4, v2

    aput-wide v6, v13, v1

    mul-int/lit8 v6, v0, 0x4

    invoke-virtual {v10, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v14

    move-object/from16 v14, p2

    invoke-static {v14, v4, v5, v6, v7}, Lcom/mimax/ai/engine/Ext4;->addBlk(Ljava/util/List;JJ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 144
    .end local v0    # "i":I
    :cond_0
    const/4 v0, 0x1

    move v7, v0

    .local v7, "lvl":I
    :goto_1
    const/4 v0, 0x3

    if-gt v7, v0, :cond_1

    add-int/lit8 v0, v7, 0xb

    mul-int/lit8 v0, v0, 0x4

    invoke-virtual {v10, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    and-long v1, v0, v14

    move-object/from16 v0, p0

    move v3, v7

    move-object v4, v13

    move-wide v5, v11

    move/from16 v16, v7

    .end local v7    # "lvl":I
    .local v16, "lvl":I
    move-object/from16 v7, p2

    invoke-virtual/range {v0 .. v7}, Lcom/mimax/ai/engine/Ext4;->indirect(JI[JJLjava/util/List;)V

    add-int/lit8 v7, v16, 0x1

    .end local v16    # "lvl":I
    .restart local v7    # "lvl":I
    goto :goto_1

    .line 145
    .end local v7    # "lvl":I
    :cond_1
    return-void
.end method

.method public readLink(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/lang/String;
    .locals 5
    .param p1, "nd"    # Lcom/mimax/ai/engine/Ext4$Node;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    iget-wide v0, p1, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    const-wide/16 v2, 0x3c

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget v0, p1, Lcom/mimax/ai/engine/Ext4$Node;->flags:I

    const/high16 v1, 0x80000

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/mimax/ai/engine/Ext4$Node;->iblock:[B

    iget-wide v1, p1, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    long-to-int v1, v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/mimax/ai/engine/Io;->cstr([BII)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 213
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mimax/ai/engine/Ext4;->content(Lcom/mimax/ai/engine/Ext4$Node;)Lcom/mimax/ai/engine/Vsrc$Ext;

    move-result-object v1

    iget-wide v2, p1, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    long-to-int v2, v2

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v3, v4, v2}, Lcom/mimax/ai/engine/Vsrc$Ext;->read(JI)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public root()Lcom/mimax/ai/engine/Ext4$Node;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    const-wide/16 v0, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/engine/Ext4;->inode(J)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v0

    .line 218
    .local v0, "r":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {v0}, Lcom/mimax/ai/engine/Ext4$Node;->isDir()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 219
    return-object v0

    .line 218
    :cond_0
    new-instance v1, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v2, "inode \u0627\u0644\u062c\u0630\u0631 (2) \u0644\u064a\u0633 \u0645\u062c\u0644\u062f\u0627\u064b"

    invoke-direct {v1, v2}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public runs(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;
    .locals 3
    .param p1, "nd"    # Lcom/mimax/ai/engine/Ext4$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimax/ai/engine/Ext4$Node;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Ext4$Run;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    iget v0, p1, Lcom/mimax/ai/engine/Ext4$Node;->flags:I

    const/high16 v1, 0x10000000

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    .line 170
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 171
    .local v0, "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    iget v1, p1, Lcom/mimax/ai/engine/Ext4$Node;->flags:I

    const/high16 v2, 0x80000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/mimax/ai/engine/Ext4$Node;->iblock:[B

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0, v2}, Lcom/mimax/ai/engine/Ext4;->walk([BILjava/util/List;I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/mimax/ai/engine/Ext4;->mapBlocks(Lcom/mimax/ai/engine/Ext4$Node;Ljava/util/List;)V

    .line 172
    :goto_0
    new-instance v1, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Ext4$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 173
    return-object v0

    .line 169
    .end local v0    # "runs":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    :cond_1
    new-instance v0, Lcom/mimax/ai/engine/Io$Unsupported;

    const-string v1, "\u0627\u0644\u0645\u0644\u0641 \u064a\u0633\u062a\u062e\u062f\u0645 inline-data (\u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645)"

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public scan(Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Ext4$Stats;
    .locals 3
    .param p1, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    new-instance v0, Lcom/mimax/ai/engine/Ext4$Stats;

    invoke-direct {v0}, Lcom/mimax/ai/engine/Ext4$Stats;-><init>()V

    .line 236
    .local v0, "s":Lcom/mimax/ai/engine/Ext4$Stats;
    invoke-virtual {p0}, Lcom/mimax/ai/engine/Ext4;->root()Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v1

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p0, v1, v0, v2, p1}, Lcom/mimax/ai/engine/Ext4;->scanDir(Lcom/mimax/ai/engine/Ext4$Node;Lcom/mimax/ai/engine/Ext4$Stats;Ljava/util/Set;Lcom/mimax/ai/engine/Io$Cancel;)V

    .line 237
    return-object v0
.end method

.method scanDir(Lcom/mimax/ai/engine/Ext4$Node;Lcom/mimax/ai/engine/Ext4$Stats;Ljava/util/Set;Lcom/mimax/ai/engine/Io$Cancel;)V
    .locals 9
    .param p1, "d"    # Lcom/mimax/ai/engine/Ext4$Node;
    .param p2, "s"    # Lcom/mimax/ai/engine/Ext4$Stats;
    .param p4, "c"    # Lcom/mimax/ai/engine/Io$Cancel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimax/ai/engine/Ext4$Node;",
            "Lcom/mimax/ai/engine/Ext4$Stats;",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/mimax/ai/engine/Io$Cancel;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    .local p3, "path":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    iget-wide v0, p1, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 242
    iget-wide v0, p2, Lcom/mimax/ai/engine/Ext4$Stats;->dirs:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p2, Lcom/mimax/ai/engine/Ext4$Stats;->dirs:J

    .line 243
    invoke-virtual {p0, p1}, Lcom/mimax/ai/engine/Ext4;->list(Lcom/mimax/ai/engine/Ext4$Node;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/engine/Ext4$Entry;

    .line 244
    .local v1, "e":Lcom/mimax/ai/engine/Ext4$Entry;
    if-eqz p4, :cond_0

    invoke-virtual {p4}, Lcom/mimax/ai/engine/Io$Cancel;->check()V

    .line 245
    :cond_0
    iget-wide v4, v1, Lcom/mimax/ai/engine/Ext4$Entry;->ino:J

    invoke-virtual {p0, v4, v5}, Lcom/mimax/ai/engine/Ext4;->inode(J)Lcom/mimax/ai/engine/Ext4$Node;

    move-result-object v4

    .line 246
    .local v4, "n":Lcom/mimax/ai/engine/Ext4$Node;
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Ext4$Node;->isDir()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p0, v4, p2, p3, p4}, Lcom/mimax/ai/engine/Ext4;->scanDir(Lcom/mimax/ai/engine/Ext4$Node;Lcom/mimax/ai/engine/Ext4$Stats;Ljava/util/Set;Lcom/mimax/ai/engine/Io$Cancel;)V

    goto :goto_1

    .line 247
    :cond_1
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Ext4$Node;->isReg()Z

    move-result v5

    if-eqz v5, :cond_2

    iget-wide v5, p2, Lcom/mimax/ai/engine/Ext4$Stats;->files:J

    add-long/2addr v5, v2

    iput-wide v5, p2, Lcom/mimax/ai/engine/Ext4$Stats;->files:J

    iget-wide v5, p2, Lcom/mimax/ai/engine/Ext4$Stats;->bytes:J

    iget-wide v7, v4, Lcom/mimax/ai/engine/Ext4$Node;->size:J

    add-long/2addr v5, v7

    iput-wide v5, p2, Lcom/mimax/ai/engine/Ext4$Stats;->bytes:J

    goto :goto_1

    .line 248
    :cond_2
    invoke-virtual {v4}, Lcom/mimax/ai/engine/Ext4$Node;->isLink()Z

    move-result v5

    if-eqz v5, :cond_3

    iget-wide v5, p2, Lcom/mimax/ai/engine/Ext4$Stats;->links:J

    add-long/2addr v5, v2

    iput-wide v5, p2, Lcom/mimax/ai/engine/Ext4$Stats;->links:J

    goto :goto_1

    .line 249
    :cond_3
    iget-wide v5, p2, Lcom/mimax/ai/engine/Ext4$Stats;->special:J

    add-long/2addr v5, v2

    iput-wide v5, p2, Lcom/mimax/ai/engine/Ext4$Stats;->special:J

    .line 250
    .end local v1    # "e":Lcom/mimax/ai/engine/Ext4$Entry;
    .end local v4    # "n":Lcom/mimax/ai/engine/Ext4$Node;
    :goto_1
    goto :goto_0

    .line 251
    :cond_4
    iget-wide v0, p1, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 252
    return-void

    .line 241
    :cond_5
    new-instance v0, Lcom/mimax/ai/engine/Io$Corrupt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062d\u0644\u0642\u0629 \u0641\u064a \u0628\u0646\u064a\u0629 \u0627\u0644\u0645\u062c\u0644\u062f\u0627\u062a (inode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lcom/mimax/ai/engine/Ext4$Node;->ino:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method walk([BILjava/util/List;I)V
    .locals 19
    .param p1, "data"    # [B
    .param p2, "base"    # I
    .param p4, "depth"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Ext4$Run;",
            ">;I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    .local p3, "out":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/engine/Ext4$Run;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    invoke-static/range {p1 .. p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 118
    .local v4, "d":Ljava/nio/ByteBuffer;
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v5

    const v6, 0xffff

    and-int/2addr v5, v6

    const v7, 0xf30a

    if-ne v5, v7, :cond_5

    .line 119
    add-int/lit8 v5, v1, 0x2

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v5

    and-int/2addr v5, v6

    .local v5, "n":I
    add-int/lit8 v7, v1, 0x6

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    and-int/2addr v7, v6

    .line 120
    .local v7, "dep":I
    const/4 v8, 0x5

    if-gt v3, v8, :cond_4

    .line 121
    add-int/lit8 v8, v1, 0xc

    mul-int/lit8 v9, v5, 0xc

    add-int/2addr v8, v9

    move-object/from16 v9, p1

    array-length v10, v9

    if-gt v8, v10, :cond_3

    .line 122
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    if-ge v8, v5, :cond_2

    .line 123
    add-int/lit8 v10, v1, 0xc

    mul-int/lit8 v11, v8, 0xc

    add-int/2addr v10, v11

    .line 124
    .local v10, "o":I
    const/16 v11, 0x20

    const-wide v12, 0xffffffffL

    if-nez v7, :cond_1

    .line 125
    new-instance v14, Lcom/mimax/ai/engine/Ext4$Run;

    invoke-direct {v14}, Lcom/mimax/ai/engine/Ext4$Run;-><init>()V

    .line 126
    .local v14, "r":Lcom/mimax/ai/engine/Ext4$Run;
    invoke-virtual {v4, v10}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v15

    move/from16 v16, v7

    .end local v7    # "dep":I
    .local v16, "dep":I
    int-to-long v6, v15

    and-long/2addr v6, v12

    iput-wide v6, v14, Lcom/mimax/ai/engine/Ext4$Run;->lb:J

    .line 127
    add-int/lit8 v6, v10, 0x4

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v6

    const v7, 0xffff

    and-int/2addr v6, v7

    .line 128
    .local v6, "len":I
    const v7, 0x8000

    if-le v6, v7, :cond_0

    const/4 v7, 0x1

    iput-boolean v7, v14, Lcom/mimax/ai/engine/Ext4$Run;->zero:Z

    add-int/lit16 v6, v6, -0x8000

    .line 129
    :cond_0
    int-to-long v12, v6

    iput-wide v12, v14, Lcom/mimax/ai/engine/Ext4$Run;->len:J

    .line 130
    add-int/lit8 v7, v10, 0x6

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    const v12, 0xffff

    and-int/2addr v7, v12

    int-to-long v12, v7

    shl-long v11, v12, v11

    add-int/lit8 v7, v10, 0x8

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    move v13, v5

    move v15, v6

    .end local v5    # "n":I
    .end local v6    # "len":I
    .local v13, "n":I
    .local v15, "len":I
    int-to-long v5, v7

    const-wide v17, 0xffffffffL

    and-long v5, v5, v17

    or-long/2addr v5, v11

    iput-wide v5, v14, Lcom/mimax/ai/engine/Ext4$Run;->pb:J

    .line 131
    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    .end local v14    # "r":Lcom/mimax/ai/engine/Ext4$Run;
    .end local v15    # "len":I
    const v12, 0xffff

    goto :goto_1

    .line 133
    .end local v13    # "n":I
    .end local v16    # "dep":I
    .restart local v5    # "n":I
    .restart local v7    # "dep":I
    :cond_1
    move v13, v5

    move/from16 v16, v7

    .end local v5    # "n":I
    .end local v7    # "dep":I
    .restart local v13    # "n":I
    .restart local v16    # "dep":I
    add-int/lit8 v5, v10, 0x4

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    int-to-long v5, v5

    const-wide v14, 0xffffffffL

    and-long/2addr v5, v14

    add-int/lit8 v7, v10, 0x8

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    const v12, 0xffff

    and-int/2addr v7, v12

    int-to-long v14, v7

    shl-long/2addr v14, v11

    or-long/2addr v5, v14

    .line 134
    .local v5, "leaf":J
    iget-object v7, v0, Lcom/mimax/ai/engine/Ext4;->src:Lcom/mimax/ai/engine/Vsrc;

    iget v11, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    int-to-long v14, v11

    mul-long/2addr v14, v5

    iget v11, v0, Lcom/mimax/ai/engine/Ext4;->bs:I

    invoke-virtual {v7, v14, v15, v11}, Lcom/mimax/ai/engine/Vsrc;->read(JI)[B

    move-result-object v7

    add-int/lit8 v11, v3, 0x1

    const/4 v14, 0x0

    invoke-virtual {v0, v7, v14, v2, v11}, Lcom/mimax/ai/engine/Ext4;->walk([BILjava/util/List;I)V

    .line 122
    .end local v5    # "leaf":J
    .end local v10    # "o":I
    :goto_1
    add-int/lit8 v8, v8, 0x1

    move v6, v12

    move v5, v13

    move/from16 v7, v16

    goto/16 :goto_0

    .line 137
    .end local v8    # "i":I
    .end local v13    # "n":I
    .end local v16    # "dep":I
    .local v5, "n":I
    .restart local v7    # "dep":I
    :cond_2
    return-void

    .line 121
    :cond_3
    move v13, v5

    .end local v5    # "n":I
    .restart local v13    # "n":I
    new-instance v5, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v6, "\u0639\u062f\u062f \u0645\u062f\u062e\u0644\u0627\u062a extents \u064a\u062a\u062c\u0627\u0648\u0632 \u0627\u0644\u0643\u062a\u0644\u0629"

    invoke-direct {v5, v6}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v5

    .line 120
    .end local v13    # "n":I
    .restart local v5    # "n":I
    :cond_4
    move v13, v5

    .end local v5    # "n":I
    .restart local v13    # "n":I
    new-instance v5, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v6, "\u0639\u0645\u0642 \u0634\u062c\u0631\u0629 extents \u063a\u064a\u0631 \u0645\u0646\u0637\u0642\u064a"

    invoke-direct {v5, v6}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v5

    .line 118
    .end local v7    # "dep":I
    .end local v13    # "n":I
    :cond_5
    move-object/from16 v9, p1

    new-instance v5, Lcom/mimax/ai/engine/Io$Corrupt;

    const-string v6, "\u0634\u062c\u0631\u0629 extents \u062a\u0627\u0644\u0641\u0629 (\u062a\u0648\u0642\u064a\u0639 \u062e\u0627\u0637\u0626)"

    invoke-direct {v5, v6}, Lcom/mimax/ai/engine/Io$Corrupt;-><init>(Ljava/lang/String;)V

    throw v5
.end method
