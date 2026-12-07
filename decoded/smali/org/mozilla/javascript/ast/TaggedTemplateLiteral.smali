.class public Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;
.super Lorg/mozilla/javascript/ast/AstNode;
.source "TaggedTemplateLiteral.java"


# instance fields
.field private target:Lorg/mozilla/javascript/ast/AstNode;

.field private templateLiteral:Lorg/mozilla/javascript/ast/AstNode;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/AstNode;-><init>()V

    .line 20
    const/16 v0, 0xad

    iput v0, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->type:I

    .line 23
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "pos"    # I

    .line 26
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ast/AstNode;-><init>(I)V

    .line 20
    const/16 v0, 0xad

    iput v0, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->type:I

    .line 27
    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 30
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/AstNode;-><init>(II)V

    .line 20
    const/16 v0, 0xad

    iput v0, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->type:I

    .line 31
    return-void
.end method


# virtual methods
.method public getTarget()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->target:Lorg/mozilla/javascript/ast/AstNode;

    return-object v0
.end method

.method public getTemplateLiteral()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->templateLiteral:Lorg/mozilla/javascript/ast/AstNode;

    return-object v0
.end method

.method public setTarget(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 0
    .param p1, "target"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 38
    iput-object p1, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->target:Lorg/mozilla/javascript/ast/AstNode;

    .line 39
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ast/AstNode;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 40
    return-void
.end method

.method public setTemplateLiteral(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 0
    .param p1, "templateLiteral"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 47
    iput-object p1, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->templateLiteral:Lorg/mozilla/javascript/ast/AstNode;

    .line 48
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ast/AstNode;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 49
    return-void
.end method

.method public toSource(I)Ljava/lang/String;
    .locals 3
    .param p1, "depth"    # I

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->makeIndent(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    iget-object v1, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->target:Lorg/mozilla/javascript/ast/AstNode;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->toSource(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    iget-object v1, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->templateLiteral:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->toSource(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V
    .locals 1
    .param p1, "v"    # Lorg/mozilla/javascript/ast/NodeVisitor;

    .line 63
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/ast/NodeVisitor;->visit(Lorg/mozilla/javascript/ast/AstNode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->target:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/AstNode;->visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V

    .line 65
    iget-object v0, p0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->templateLiteral:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/AstNode;->visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V

    .line 67
    :cond_0
    return-void
.end method
