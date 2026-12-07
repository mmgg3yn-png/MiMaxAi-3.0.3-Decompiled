.class final Lorg/mozilla/classfile/ConstantEntry;
.super Ljava/lang/Object;
.source "ConstantEntry.java"


# instance fields
.field private hashcode:I

.field private intval:I

.field private longval:J

.field private str1:Ljava/lang/String;

.field private str2:Ljava/lang/String;

.field private type:I


# direct methods
.method constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "type"    # I
    .param p2, "intval"    # I
    .param p3, "str1"    # Ljava/lang/String;
    .param p4, "str2"    # Ljava/lang/String;

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lorg/mozilla/classfile/ConstantEntry;->type:I

    .line 19
    iput p2, p0, Lorg/mozilla/classfile/ConstantEntry;->intval:I

    .line 20
    iput-object p3, p0, Lorg/mozilla/classfile/ConstantEntry;->str1:Ljava/lang/String;

    .line 21
    iput-object p4, p0, Lorg/mozilla/classfile/ConstantEntry;->str2:Ljava/lang/String;

    .line 22
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {p4}, Ljava/lang/String;->hashCode()I

    move-result v1

    mul-int/2addr v0, v1

    add-int/2addr v0, p2

    xor-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/classfile/ConstantEntry;->hashcode:I

    .line 23
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 8
    .param p1, "obj"    # Ljava/lang/Object;

    .line 32
    instance-of v0, p1, Lorg/mozilla/classfile/ConstantEntry;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 33
    return v1

    .line 35
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/classfile/ConstantEntry;

    .line 36
    .local v0, "entry":Lorg/mozilla/classfile/ConstantEntry;
    iget v2, p0, Lorg/mozilla/classfile/ConstantEntry;->type:I

    iget v3, v0, Lorg/mozilla/classfile/ConstantEntry;->type:I

    if-eq v2, v3, :cond_1

    .line 37
    return v1

    .line 39
    :cond_1
    iget v2, p0, Lorg/mozilla/classfile/ConstantEntry;->type:I

    const/4 v3, 0x1

    sparse-switch v2, :sswitch_data_0

    .line 51
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "unsupported constant type"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 49
    :sswitch_0
    iget v2, p0, Lorg/mozilla/classfile/ConstantEntry;->intval:I

    iget v4, v0, Lorg/mozilla/classfile/ConstantEntry;->intval:I

    if-ne v2, v4, :cond_2

    iget-object v2, p0, Lorg/mozilla/classfile/ConstantEntry;->str1:Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/classfile/ConstantEntry;->str1:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lorg/mozilla/classfile/ConstantEntry;->str2:Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/classfile/ConstantEntry;->str2:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v1, v3

    :cond_2
    return v1

    .line 47
    :sswitch_1
    iget-object v2, p0, Lorg/mozilla/classfile/ConstantEntry;->str1:Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/classfile/ConstantEntry;->str1:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/mozilla/classfile/ConstantEntry;->str2:Ljava/lang/String;

    iget-object v4, v0, Lorg/mozilla/classfile/ConstantEntry;->str2:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    move v1, v3

    :cond_3
    return v1

    .line 45
    :sswitch_2
    iget-wide v4, p0, Lorg/mozilla/classfile/ConstantEntry;->longval:J

    iget-wide v6, v0, Lorg/mozilla/classfile/ConstantEntry;->longval:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_4

    move v1, v3

    :cond_4
    return v1

    .line 42
    :sswitch_3
    iget v2, p0, Lorg/mozilla/classfile/ConstantEntry;->intval:I

    iget v4, v0, Lorg/mozilla/classfile/ConstantEntry;->intval:I

    if-ne v2, v4, :cond_5

    move v1, v3

    :cond_5
    return v1

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_3
        0x4 -> :sswitch_3
        0x5 -> :sswitch_2
        0x6 -> :sswitch_2
        0xc -> :sswitch_1
        0x12 -> :sswitch_0
    .end sparse-switch
.end method

.method public hashCode()I
    .locals 1

    .line 27
    iget v0, p0, Lorg/mozilla/classfile/ConstantEntry;->hashcode:I

    return v0
.end method
