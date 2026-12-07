.class public abstract Lorg/mozilla/javascript/ast/XmlFragment;
.super Lorg/mozilla/javascript/ast/AstNode;
.source "XmlFragment.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/AstNode;-><init>()V

    .line 18
    const/16 v0, 0x95

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlFragment;->type:I

    .line 21
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "pos"    # I

    .line 24
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ast/AstNode;-><init>(I)V

    .line 18
    const/16 v0, 0x95

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlFragment;->type:I

    .line 25
    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 28
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/AstNode;-><init>(II)V

    .line 18
    const/16 v0, 0x95

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlFragment;->type:I

    .line 29
    return-void
.end method
