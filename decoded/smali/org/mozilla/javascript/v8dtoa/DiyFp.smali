.class Lorg/mozilla/javascript/v8dtoa/DiyFp;
.super Ljava/lang/Object;
.source "DiyFp.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field static final kSignificandSize:I = 0x40

.field static final kUint64MSB:J = -0x8000000000000000L


# instance fields
.field private e:I

.field private f:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 38
    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    .line 48
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    .line 49
    return-void
.end method

.method constructor <init>(JI)V
    .locals 0
    .param p1, "f"    # J
    .param p3, "e"    # I

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-wide p1, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    .line 53
    iput p3, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    .line 54
    return-void
.end method

.method static minus(Lorg/mozilla/javascript/v8dtoa/DiyFp;Lorg/mozilla/javascript/v8dtoa/DiyFp;)Lorg/mozilla/javascript/v8dtoa/DiyFp;
    .locals 4
    .param p0, "a"    # Lorg/mozilla/javascript/v8dtoa/DiyFp;
    .param p1, "b"    # Lorg/mozilla/javascript/v8dtoa/DiyFp;

    .line 75
    new-instance v0, Lorg/mozilla/javascript/v8dtoa/DiyFp;

    iget-wide v1, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    iget v3, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/javascript/v8dtoa/DiyFp;-><init>(JI)V

    .line 76
    .local v0, "result":Lorg/mozilla/javascript/v8dtoa/DiyFp;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/v8dtoa/DiyFp;->subtract(Lorg/mozilla/javascript/v8dtoa/DiyFp;)V

    .line 77
    return-object v0
.end method

.method static normalize(Lorg/mozilla/javascript/v8dtoa/DiyFp;)Lorg/mozilla/javascript/v8dtoa/DiyFp;
    .locals 4
    .param p0, "a"    # Lorg/mozilla/javascript/v8dtoa/DiyFp;

    .line 132
    new-instance v0, Lorg/mozilla/javascript/v8dtoa/DiyFp;

    iget-wide v1, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    iget v3, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/javascript/v8dtoa/DiyFp;-><init>(JI)V

    .line 133
    .local v0, "result":Lorg/mozilla/javascript/v8dtoa/DiyFp;
    invoke-virtual {v0}, Lorg/mozilla/javascript/v8dtoa/DiyFp;->normalize()V

    .line 134
    return-object v0
.end method

.method static times(Lorg/mozilla/javascript/v8dtoa/DiyFp;Lorg/mozilla/javascript/v8dtoa/DiyFp;)Lorg/mozilla/javascript/v8dtoa/DiyFp;
    .locals 4
    .param p0, "a"    # Lorg/mozilla/javascript/v8dtoa/DiyFp;
    .param p1, "b"    # Lorg/mozilla/javascript/v8dtoa/DiyFp;

    .line 106
    new-instance v0, Lorg/mozilla/javascript/v8dtoa/DiyFp;

    iget-wide v1, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    iget v3, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/javascript/v8dtoa/DiyFp;-><init>(JI)V

    .line 107
    .local v0, "result":Lorg/mozilla/javascript/v8dtoa/DiyFp;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/v8dtoa/DiyFp;->multiply(Lorg/mozilla/javascript/v8dtoa/DiyFp;)V

    .line 108
    return-object v0
.end method

.method private static uint64_gte(JJ)Z
    .locals 6
    .param p0, "a"    # J
    .param p2, "b"    # J

    .line 58
    cmp-long v0, p0, p2

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    cmp-long v0, p0, p2

    const/4 v2, 0x0

    if-lez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const-wide/16 v3, 0x0

    cmp-long v5, p0, v3

    if-gez v5, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    xor-int/2addr v0, v5

    cmp-long v3, p2, v3

    if-gez v3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    xor-int/2addr v0, v3

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    move v1, v2

    :cond_4
    :goto_3
    return v1
.end method


# virtual methods
.method e()I
    .locals 1

    .line 142
    iget v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    return v0
.end method

.method f()J
    .locals 2

    .line 138
    iget-wide v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    return-wide v0
.end method

.method multiply(Lorg/mozilla/javascript/v8dtoa/DiyFp;)V
    .locals 27
    .param p1, "other"    # Lorg/mozilla/javascript/v8dtoa/DiyFp;

    .line 86
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide v2, 0xffffffffL

    .line 87
    .local v2, "kM32":J
    iget-wide v4, v0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    const/16 v6, 0x20

    ushr-long/2addr v4, v6

    .line 88
    .local v4, "a":J
    iget-wide v7, v0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    const-wide v9, 0xffffffffL

    and-long/2addr v7, v9

    .line 89
    .local v7, "b":J
    iget-wide v11, v1, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    ushr-long/2addr v11, v6

    .line 90
    .local v11, "c":J
    iget-wide v13, v1, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    and-long/2addr v13, v9

    .line 91
    .local v13, "d":J
    mul-long v15, v4, v11

    .line 92
    .local v15, "ac":J
    mul-long v17, v7, v11

    .line 93
    .local v17, "bc":J
    mul-long v19, v4, v13

    .line 94
    .local v19, "ad":J
    mul-long v21, v7, v13

    .line 95
    .local v21, "bd":J
    ushr-long v23, v21, v6

    and-long v25, v19, v9

    add-long v23, v23, v25

    and-long v9, v17, v9

    add-long v23, v23, v9

    .line 98
    .local v23, "tmp":J
    const-wide v9, 0x80000000L

    add-long v23, v23, v9

    .line 99
    ushr-long v9, v19, v6

    add-long/2addr v9, v15

    ushr-long v25, v17, v6

    add-long v9, v9, v25

    ushr-long v25, v23, v6

    add-long v9, v9, v25

    .line 100
    .local v9, "result_f":J
    iget v6, v0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    move-wide/from16 v25, v2

    .end local v2    # "kM32":J
    .local v25, "kM32":J
    iget v2, v1, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    add-int/lit8 v2, v2, 0x40

    add-int/2addr v6, v2

    iput v6, v0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    .line 101
    iput-wide v9, v0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    .line 102
    return-void
.end method

.method normalize()V
    .locals 9

    .line 112
    iget-wide v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_2

    .line 113
    iget-wide v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    .line 114
    .local v0, "f":J
    iget v4, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    .line 118
    .local v4, "e":I
    const-wide/high16 v5, -0x40000000000000L

    .line 119
    .local v5, "k10MSBits":J
    :goto_0
    const-wide/high16 v7, -0x40000000000000L

    and-long/2addr v7, v0

    cmp-long v7, v7, v2

    if-nez v7, :cond_0

    .line 120
    const/16 v7, 0xa

    shl-long/2addr v0, v7

    .line 121
    add-int/lit8 v4, v4, -0xa

    goto :goto_0

    .line 123
    :cond_0
    :goto_1
    const-wide/high16 v7, -0x8000000000000000L

    and-long/2addr v7, v0

    cmp-long v7, v7, v2

    if-nez v7, :cond_1

    .line 124
    const/4 v7, 0x1

    shl-long/2addr v0, v7

    .line 125
    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    .line 127
    :cond_1
    iput-wide v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    .line 128
    iput v4, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    .line 129
    return-void

    .line 112
    .end local v0    # "f":J
    .end local v4    # "e":I
    .end local v5    # "k10MSBits":J
    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method setE(I)V
    .locals 0
    .param p1, "new_value"    # I

    .line 150
    iput p1, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    .line 151
    return-void
.end method

.method setF(J)V
    .locals 0
    .param p1, "new_value"    # J

    .line 146
    iput-wide p1, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    .line 147
    return-void
.end method

.method subtract(Lorg/mozilla/javascript/v8dtoa/DiyFp;)V
    .locals 4
    .param p1, "other"    # Lorg/mozilla/javascript/v8dtoa/DiyFp;

    .line 66
    iget v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    iget v1, p1, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    if-ne v0, v1, :cond_1

    .line 67
    iget-wide v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    iget-wide v2, p1, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/v8dtoa/DiyFp;->uint64_gte(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    iget-wide v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    iget-wide v2, p1, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    .line 69
    return-void

    .line 67
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 66
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[DiyFp f:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", e:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/javascript/v8dtoa/DiyFp;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
