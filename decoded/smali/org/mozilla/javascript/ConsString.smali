.class public Lorg/mozilla/javascript/ConsString;
.super Ljava/lang/Object;
.source "ConsString.java"

# interfaces
.implements Ljava/lang/CharSequence;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x750759072398571aL


# instance fields
.field private isFlat:Z

.field private left:Ljava/lang/CharSequence;

.field private final length:I

.field private right:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 2
    .param p1, "str1"    # Ljava/lang/CharSequence;
    .param p2, "str2"    # Ljava/lang/CharSequence;

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    instance-of v0, p1, Ljava/lang/String;

    if-nez v0, :cond_0

    instance-of v0, p1, Lorg/mozilla/javascript/ConsString;

    if-nez v0, :cond_0

    .line 36
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 38
    :cond_0
    instance-of v0, p2, Ljava/lang/String;

    if-nez v0, :cond_1

    instance-of v0, p2, Lorg/mozilla/javascript/ConsString;

    if-nez v0, :cond_1

    .line 39
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 41
    :cond_1
    iput-object p1, p0, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    .line 42
    iput-object p2, p0, Lorg/mozilla/javascript/ConsString;->right:Ljava/lang/CharSequence;

    .line 43
    iget-object v0, p0, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    iget-object v1, p0, Lorg/mozilla/javascript/ConsString;->right:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/javascript/ConsString;->length:I

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/ConsString;->isFlat:Z

    .line 45
    return-void
.end method

.method private declared-synchronized flatten()Ljava/lang/String;
    .locals 7

    monitor-enter p0

    .line 58
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/javascript/ConsString;->isFlat:Z

    if-nez v0, :cond_4

    .line 59
    iget v0, p0, Lorg/mozilla/javascript/ConsString;->length:I

    new-array v0, v0, [C

    .line 60
    .local v0, "chars":[C
    iget v1, p0, Lorg/mozilla/javascript/ConsString;->length:I

    .line 62
    .local v1, "charPos":I
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    .line 63
    .local v2, "stack":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Ljava/lang/CharSequence;>;"
    iget-object v3, p0, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 65
    iget-object v3, p0, Lorg/mozilla/javascript/ConsString;->right:Ljava/lang/CharSequence;

    .line 67
    .local v3, "next":Ljava/lang/CharSequence;
    :cond_0
    instance-of v4, v3, Lorg/mozilla/javascript/ConsString;

    if-eqz v4, :cond_2

    .line 68
    move-object v4, v3

    check-cast v4, Lorg/mozilla/javascript/ConsString;

    .line 69
    .local v4, "casted":Lorg/mozilla/javascript/ConsString;
    iget-boolean v5, v4, Lorg/mozilla/javascript/ConsString;->isFlat:Z

    if-eqz v5, :cond_1

    .line 70
    iget-object v5, v4, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    move-object v3, v5

    goto :goto_0

    .line 72
    .end local p0    # "this":Lorg/mozilla/javascript/ConsString;
    :cond_1
    iget-object v5, v4, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    invoke-virtual {v2, v5}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 73
    iget-object v5, v4, Lorg/mozilla/javascript/ConsString;->right:Ljava/lang/CharSequence;

    move-object v3, v5

    .line 74
    goto :goto_2

    .line 78
    .end local v4    # "casted":Lorg/mozilla/javascript/ConsString;
    :cond_2
    :goto_0
    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 79
    .local v4, "str":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v1, v5

    .line 80
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5, v0, v1}, Ljava/lang/String;->getChars(II[CI)V

    .line 81
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v5, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    :goto_1
    move-object v3, v5

    .line 82
    .end local v4    # "str":Ljava/lang/String;
    :goto_2
    if-nez v3, :cond_0

    .line 84
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v0}, Ljava/lang/String;-><init>([C)V

    iput-object v4, p0, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    .line 85
    const-string v4, ""

    iput-object v4, p0, Lorg/mozilla/javascript/ConsString;->right:Ljava/lang/CharSequence;

    .line 86
    const/4 v4, 0x1

    iput-boolean v4, p0, Lorg/mozilla/javascript/ConsString;->isFlat:Z

    .line 88
    .end local v0    # "chars":[C
    .end local v1    # "charPos":I
    .end local v2    # "stack":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Ljava/lang/CharSequence;>;"
    .end local v3    # "next":Ljava/lang/CharSequence;
    :cond_4
    iget-object v0, p0, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 57
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private writeReplace()Ljava/lang/Object;
    .locals 1

    .line 49
    invoke-virtual {p0}, Lorg/mozilla/javascript/ConsString;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public charAt(I)C
    .locals 2
    .param p1, "index"    # I

    .line 98
    iget-boolean v0, p0, Lorg/mozilla/javascript/ConsString;->isFlat:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/ConsString;->flatten()Ljava/lang/String;

    move-result-object v0

    .line 99
    .local v0, "str":Ljava/lang/String;
    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    return v1
.end method

.method public length()I
    .locals 1

    .line 93
    iget v0, p0, Lorg/mozilla/javascript/ConsString;->length:I

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 2
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 104
    iget-boolean v0, p0, Lorg/mozilla/javascript/ConsString;->isFlat:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/ConsString;->flatten()Ljava/lang/String;

    move-result-object v0

    .line 105
    .local v0, "str":Ljava/lang/String;
    :goto_0
    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 54
    iget-boolean v0, p0, Lorg/mozilla/javascript/ConsString;->isFlat:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/ConsString;->left:Ljava/lang/CharSequence;

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/ConsString;->flatten()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
