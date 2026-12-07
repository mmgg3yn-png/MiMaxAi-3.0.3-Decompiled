.class public abstract Lorg/mozilla/javascript/ast/XmlRef;
.super Lorg/mozilla/javascript/ast/AstNode;
.source "XmlRef.java"


# instance fields
.field protected atPos:I

.field protected colonPos:I

.field protected namespace:Lorg/mozilla/javascript/ast/Name;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lorg/mozilla/javascript/ast/AstNode;-><init>()V

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->atPos:I

    .line 34
    iput v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->colonPos:I

    .line 36
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "pos"    # I

    .line 39
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ast/AstNode;-><init>(I)V

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->atPos:I

    .line 34
    iput v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->colonPos:I

    .line 40
    return-void
.end method

.method public constructor <init>(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 43
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ast/AstNode;-><init>(II)V

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->atPos:I

    .line 34
    iput v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->colonPos:I

    .line 44
    return-void
.end method


# virtual methods
.method public getAtPos()I
    .locals 1

    .line 64
    iget v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->atPos:I

    return v0
.end method

.method public getColonPos()I
    .locals 1

    .line 77
    iget v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->colonPos:I

    return v0
.end method

.method public getNamespace()Lorg/mozilla/javascript/ast/Name;
    .locals 1

    .line 48
    iget-object v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->namespace:Lorg/mozilla/javascript/ast/Name;

    return-object v0
.end method

.method public isAttributeAccess()Z
    .locals 1

    .line 59
    iget v0, p0, Lorg/mozilla/javascript/ast/XmlRef;->atPos:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setAtPos(I)V
    .locals 0
    .param p1, "atPos"    # I

    .line 69
    iput p1, p0, Lorg/mozilla/javascript/ast/XmlRef;->atPos:I

    .line 70
    return-void
.end method

.method public setColonPos(I)V
    .locals 0
    .param p1, "colonPos"    # I

    .line 82
    iput p1, p0, Lorg/mozilla/javascript/ast/XmlRef;->colonPos:I

    .line 83
    return-void
.end method

.method public setNamespace(Lorg/mozilla/javascript/ast/Name;)V
    .locals 0
    .param p1, "namespace"    # Lorg/mozilla/javascript/ast/Name;

    .line 53
    iput-object p1, p0, Lorg/mozilla/javascript/ast/XmlRef;->namespace:Lorg/mozilla/javascript/ast/Name;

    .line 54
    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ast/Name;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 55
    :cond_0
    return-void
.end method
