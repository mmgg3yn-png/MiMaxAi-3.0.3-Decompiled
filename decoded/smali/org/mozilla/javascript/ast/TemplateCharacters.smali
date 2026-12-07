.class public Lorg/mozilla/javascript/ast/TemplateCharacters;
.super Lorg/mozilla/javascript/ast/AstNode;
.source "TemplateCharacters.java"


# instance fields
.field private rawValue:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/AstNode;-><init>()V

    .line 20
    const/16 v0, 0xab

    iput v0, p0, Lorg/mozilla/javascript/ast/TemplateCharacters;->type:I

    .line 23
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "pos"    # I

    .line 26
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ast/AstNode;-><init>(I)V

    .line 20
    const/16 v0, 0xab

    iput v0, p0, Lorg/mozilla/javascript/ast/TemplateCharacters;->type:I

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
    const/16 v0, 0xab

    iput v0, p0, Lorg/mozilla/javascript/ast/TemplateCharacters;->type:I

    .line 31
    return-void
.end method


# virtual methods
.method public getRawValue()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lorg/mozilla/javascript/ast/TemplateCharacters;->rawValue:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lorg/mozilla/javascript/ast/TemplateCharacters;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setRawValue(Ljava/lang/String;)V
    .locals 0
    .param p1, "rawValue"    # Ljava/lang/String;

    .line 68
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/TemplateCharacters;->assertNotNull(Ljava/lang/Object;)V

    .line 69
    iput-object p1, p0, Lorg/mozilla/javascript/ast/TemplateCharacters;->rawValue:Ljava/lang/String;

    .line 70
    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 49
    iput-object p1, p0, Lorg/mozilla/javascript/ast/TemplateCharacters;->value:Ljava/lang/String;

    .line 50
    return-void
.end method

.method public toSource(I)Ljava/lang/String;
    .locals 2
    .param p1, "depth"    # I

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/TemplateCharacters;->makeIndent(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/mozilla/javascript/ast/TemplateCharacters;->rawValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public visit(Lorg/mozilla/javascript/ast/NodeVisitor;)V
    .locals 0
    .param p1, "v"    # Lorg/mozilla/javascript/ast/NodeVisitor;

    .line 80
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/ast/NodeVisitor;->visit(Lorg/mozilla/javascript/ast/AstNode;)Z

    .line 81
    return-void
.end method
