.class Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;
.super Ljava/lang/Object;
.source "XmlNode.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/xmlimpl/XmlNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "InternalList"
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x326b8bba71b12252L


# instance fields
.field private list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/xmlimpl/XmlNode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 791
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 792
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->list:Ljava/util/List;

    .line 793
    return-void
.end method

.method private _add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V
    .locals 1
    .param p1, "n"    # Lorg/mozilla/javascript/xmlimpl/XmlNode;

    .line 796
    iget-object v0, p0, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 797
    return-void
.end method


# virtual methods
.method add(Lorg/mozilla/javascript/xmlimpl/XML;)V
    .locals 1
    .param p1, "xml"    # Lorg/mozilla/javascript/xmlimpl/XML;

    .line 825
    invoke-virtual {p1}, Lorg/mozilla/javascript/xmlimpl/XML;->getAnnotation()Lorg/mozilla/javascript/xmlimpl/XmlNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->_add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V

    .line 826
    return-void
.end method

.method add(Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;)V
    .locals 2
    .param p1, "other"    # Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;

    .line 808
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 809
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->item(I)Lorg/mozilla/javascript/xmlimpl/XmlNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->_add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V

    .line 808
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 811
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method add(Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;II)V
    .locals 2
    .param p1, "from"    # Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;
    .param p2, "startInclusive"    # I
    .param p3, "endExclusive"    # I

    .line 814
    move v0, p2

    .local v0, "i":I
    :goto_0
    if-ge v0, p3, :cond_0

    .line 815
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->item(I)Lorg/mozilla/javascript/xmlimpl/XmlNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->_add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V

    .line 814
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 817
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/xmlimpl/XmlNode;

    .line 820
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->_add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V

    .line 821
    return-void
.end method

.method addToList(Ljava/lang/Object;)V
    .locals 3
    .param p1, "toAdd"    # Ljava/lang/Object;

    .line 830
    instance-of v0, p1, Lorg/mozilla/javascript/Undefined;

    if-eqz v0, :cond_0

    .line 832
    return-void

    .line 835
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/xmlimpl/XMLList;

    if-eqz v0, :cond_2

    .line 836
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/xmlimpl/XMLList;

    .line 837
    .local v0, "xmlSrc":Lorg/mozilla/javascript/xmlimpl/XMLList;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/xmlimpl/XMLList;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 838
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/xmlimpl/XMLList;->item(I)Lorg/mozilla/javascript/xmlimpl/XML;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/javascript/xmlimpl/XML;->getAnnotation()Lorg/mozilla/javascript/xmlimpl/XmlNode;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->_add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V

    .line 837
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 840
    .end local v0    # "xmlSrc":Lorg/mozilla/javascript/xmlimpl/XMLList;
    .end local v1    # "i":I
    :cond_1
    goto :goto_1

    :cond_2
    instance-of v0, p1, Lorg/mozilla/javascript/xmlimpl/XML;

    if-eqz v0, :cond_3

    .line 841
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/xmlimpl/XML;

    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/xmlimpl/XML;

    invoke-virtual {v0}, Lorg/mozilla/javascript/xmlimpl/XML;->getAnnotation()Lorg/mozilla/javascript/xmlimpl/XmlNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->_add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V

    goto :goto_1

    .line 842
    :cond_3
    instance-of v0, p1, Lorg/mozilla/javascript/xmlimpl/XmlNode;

    if-eqz v0, :cond_4

    .line 843
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/xmlimpl/XmlNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->_add(Lorg/mozilla/javascript/xmlimpl/XmlNode;)V

    .line 845
    :cond_4
    :goto_1
    return-void
.end method

.method item(I)Lorg/mozilla/javascript/xmlimpl/XmlNode;
    .locals 1
    .param p1, "index"    # I

    .line 800
    iget-object v0, p0, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/xmlimpl/XmlNode;

    return-object v0
.end method

.method length()I
    .locals 1

    .line 848
    iget-object v0, p0, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method remove(I)V
    .locals 1
    .param p1, "index"    # I

    .line 804
    iget-object v0, p0, Lorg/mozilla/javascript/xmlimpl/XmlNode$InternalList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 805
    return-void
.end method
