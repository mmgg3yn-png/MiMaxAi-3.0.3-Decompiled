.class public abstract Lorg/mozilla/javascript/ast/Loop;
.super Lorg/mozilla/javascript/ast/Scope;
.source "Loop.java"


# instance fields
.field protected body:Lorg/mozilla/javascript/ast/AstNode;

.field protected lp:I

.field protected rp:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/Scope;-><init>()V

    .line 13
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/ast/Loop;->lp:I

    .line 14
    iput v0, p0, Lorg/mozilla/javascript/ast/Loop;->rp:I

    .line 16
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "pos"    # I

    .line 19
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ast/Scope;-><init>(I)V

    .line 13
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/ast/Loop;->lp:I

    .line 14
    iput v0, p0, Lorg/mozilla/javascript/ast/Loop;->rp:I

    .line 20
    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 23
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/Scope;-><init>(II)V

    .line 13
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/ast/Loop;->lp:I

    .line 14
    iput v0, p0, Lorg/mozilla/javascript/ast/Loop;->rp:I

    .line 24
    return-void
.end method


# virtual methods
.method public getBody()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1

    .line 28
    iget-object v0, p0, Lorg/mozilla/javascript/ast/Loop;->body:Lorg/mozilla/javascript/ast/AstNode;

    return-object v0
.end method

.method public getLp()I
    .locals 1

    .line 44
    iget v0, p0, Lorg/mozilla/javascript/ast/Loop;->lp:I

    return v0
.end method

.method public getRp()I
    .locals 1

    .line 54
    iget v0, p0, Lorg/mozilla/javascript/ast/Loop;->rp:I

    return v0
.end method

.method public setBody(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 2
    .param p1, "body"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 36
    iput-object p1, p0, Lorg/mozilla/javascript/ast/Loop;->body:Lorg/mozilla/javascript/ast/AstNode;

    .line 37
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v1

    add-int/2addr v0, v1

    .line 38
    .local v0, "end":I
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/Loop;->getPosition()I

    move-result v1

    sub-int v1, v0, v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/ast/Loop;->setLength(I)V

    .line 39
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ast/AstNode;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 40
    return-void
.end method

.method public setLp(I)V
    .locals 0
    .param p1, "lp"    # I

    .line 49
    iput p1, p0, Lorg/mozilla/javascript/ast/Loop;->lp:I

    .line 50
    return-void
.end method

.method public setParens(II)V
    .locals 0
    .param p1, "lp"    # I
    .param p2, "rp"    # I

    .line 64
    iput p1, p0, Lorg/mozilla/javascript/ast/Loop;->lp:I

    .line 65
    iput p2, p0, Lorg/mozilla/javascript/ast/Loop;->rp:I

    .line 66
    return-void
.end method

.method public setRp(I)V
    .locals 0
    .param p1, "rp"    # I

    .line 59
    iput p1, p0, Lorg/mozilla/javascript/ast/Loop;->rp:I

    .line 60
    return-void
.end method
