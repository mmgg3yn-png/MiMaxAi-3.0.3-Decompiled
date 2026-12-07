.class public Lorg/mozilla/javascript/ast/XmlMemberGet;
.super Lorg/mozilla/javascript/ast/InfixExpression;
.source "XmlMemberGet.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>()V

    .line 20
    const/16 v0, 0x93

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlMemberGet;->type:I

    .line 23
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "pos"    # I

    .line 26
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(I)V

    .line 20
    const/16 v0, 0x93

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlMemberGet;->type:I

    .line 27
    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 30
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(II)V

    .line 20
    const/16 v0, 0x93

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlMemberGet;->type:I

    .line 31
    return-void
.end method

.method public constructor <init>(IILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/XmlRef;)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "len"    # I
    .param p3, "target"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p4, "ref"    # Lorg/mozilla/javascript/ast/XmlRef;

    .line 34
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)V

    .line 20
    const/16 v0, 0x93

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlMemberGet;->type:I

    .line 35
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/XmlRef;)V
    .locals 1
    .param p1, "target"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "ref"    # Lorg/mozilla/javascript/ast/XmlRef;

    .line 42
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)V

    .line 20
    const/16 v0, 0x93

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlMemberGet;->type:I

    .line 43
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/XmlRef;I)V
    .locals 1
    .param p1, "target"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "ref"    # Lorg/mozilla/javascript/ast/XmlRef;
    .param p3, "opPos"    # I

    .line 46
    const/16 v0, 0x93

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    .line 20
    iput v0, p0, Lorg/mozilla/javascript/ast/XmlMemberGet;->type:I

    .line 47
    return-void
.end method

.method private dotsToString()Ljava/lang/String;
    .locals 3

    .line 100
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 106
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid type of XmlMemberGet: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :sswitch_0
    const-string v0, ".."

    return-object v0

    .line 102
    :sswitch_1
    const-string v0, "."

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x70 -> :sswitch_1
        0x93 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public getMemberRef()Lorg/mozilla/javascript/ast/XmlRef;
    .locals 1

    .line 71
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/XmlRef;

    return-object v0
.end method

.method public getTarget()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    return-object v0
.end method

.method public setProperty(Lorg/mozilla/javascript/ast/XmlRef;)V
    .locals 0
    .param p1, "ref"    # Lorg/mozilla/javascript/ast/XmlRef;

    .line 80
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 81
    return-void
.end method

.method public setTarget(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 0
    .param p1, "target"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 63
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 64
    return-void
.end method

.method public toSource(I)Ljava/lang/String;
    .locals 3
    .param p1, "depth"    # I

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 86
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->makeIndent(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->toSource(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/XmlMemberGet;->dotsToString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->toSource(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
