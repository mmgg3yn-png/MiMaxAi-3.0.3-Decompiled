.class public Lorg/mozilla/javascript/ast/UpdateExpression;
.super Lorg/mozilla/javascript/ast/AstNode;
.source "UpdateExpression.java"


# instance fields
.field private isPostfix:Z

.field private operand:Lorg/mozilla/javascript/ast/AstNode;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/AstNode;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0
    .param p1, "pos"    # I

    .line 25
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ast/AstNode;-><init>(I)V

    .line 26
    return-void
.end method

.method public constructor <init>(II)V
    .locals 0
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 30
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/AstNode;-><init>(II)V

    .line 31
    return-void
.end method

.method public constructor <init>(IILorg/mozilla/javascript/ast/AstNode;)V
    .locals 1
    .param p1, "operator"    # I
    .param p2, "operatorPosition"    # I
    .param p3, "operand"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 35
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/ast/UpdateExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;Z)V

    .line 36
    return-void
.end method

.method public constructor <init>(IILorg/mozilla/javascript/ast/AstNode;Z)V
    .locals 3
    .param p1, "operator"    # I
    .param p2, "operatorPosition"    # I
    .param p3, "operand"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p4, "postFix"    # Z

    .line 48
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/AstNode;-><init>()V

    .line 49
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/ast/UpdateExpression;->assertNotNull(Ljava/lang/Object;)V

    .line 50
    if-eqz p4, :cond_0

    invoke-virtual {p3}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p2

    .line 52
    .local v0, "beg":I
    :goto_0
    if-eqz p4, :cond_1

    add-int/lit8 v1, p2, 0x2

    goto :goto_1

    :cond_1
    invoke-virtual {p3}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v1

    invoke-virtual {p3}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v2

    add-int/2addr v1, v2

    .line 53
    .local v1, "end":I
    :goto_1
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/ast/UpdateExpression;->setBounds(II)V

    .line 54
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->setOperator(I)V

    .line 55
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/ast/UpdateExpression;->setOperand(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 56
    iput-boolean p4, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix:Z

    .line 57
    return-void
.end method


# virtual methods
.method public getOperand()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1

    .line 77
    iget-object v0, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->operand:Lorg/mozilla/javascript/ast/AstNode;

    return-object v0
.end method

.method public getOperator()I
    .locals 1

    .line 61
    iget v0, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->type:I

    return v0
.end method

.method public isPostfix()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix:Z

    return v0
.end method

.method public isPrefix()Z
    .locals 1

    .line 98
    iget-boolean v0, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public setIsPostfix(Z)V
    .locals 0
    .param p1, "isPostfix"    # Z

    .line 103
    iput-boolean p1, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix:Z

    .line 104
    return-void
.end method

.method public setOperand(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 0
    .param p1, "operand"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 86
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->assertNotNull(Ljava/lang/Object;)V

    .line 87
    iput-object p1, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->operand:Lorg/mozilla/javascript/ast/AstNode;

    .line 88
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ast/AstNode;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 89
    return-void
.end method

.method public setOperator(I)V
    .locals 3
    .param p1, "operator"    # I

    .line 71
    invoke-static {p1}, Lorg/mozilla/javascript/Token;->isValidToken(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->setType(I)Lorg/mozilla/javascript/Node;

    .line 74
    return-void

    .line 72
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid token: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toSource(I)Ljava/lang/String;
    .locals 3
    .param p1, "depth"    # I

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 109
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->makeIndent(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/UpdateExpression;->getType()I

    move-result v1

    .line 111
    .local v1, "type":I
    iget-boolean v2, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix:Z

    if-nez v2, :cond_0

    .line 112
    invoke-static {v1}, Lorg/mozilla/javascript/ast/UpdateExpression;->operatorToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    :cond_0
    iget-object v2, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->operand:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/AstNode;->toSource()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    iget-boolean v2, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix:Z

    if-eqz v2, :cond_1

    .line 116
    invoke-static {v1}, Lorg/mozilla/javascript/ast/UpdateExpression;->operatorToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V
    .locals 1
    .param p1, "v"    # Lorg/mozilla/javascript/ast/NodeVisitor;

    .line 124
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/ast/NodeVisitor;->visit(Lorg/mozilla/javascript/ast/AstNode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, Lorg/mozilla/javascript/ast/UpdateExpression;->operand:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/AstNode;->visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V

    .line 127
    :cond_0
    return-void
.end method
