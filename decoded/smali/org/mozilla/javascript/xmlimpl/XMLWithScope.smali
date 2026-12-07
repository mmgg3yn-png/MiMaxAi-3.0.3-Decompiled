.class final Lorg/mozilla/javascript/xmlimpl/XMLWithScope;
.super Lorg/mozilla/javascript/NativeWith;
.source "XMLWithScope.java"


# static fields
.field private static final serialVersionUID:J = -0x9aa36be02768547L


# instance fields
.field private _currIndex:I

.field private _dqPrototype:Lorg/mozilla/javascript/xml/XMLObject;

.field private _xmlList:Lorg/mozilla/javascript/xmlimpl/XMLList;

.field private lib:Lorg/mozilla/javascript/xmlimpl/XMLLibImpl;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/xmlimpl/XMLLibImpl;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/xml/XMLObject;)V
    .locals 0
    .param p1, "lib"    # Lorg/mozilla/javascript/xmlimpl/XMLLibImpl;
    .param p2, "parent"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "prototype"    # Lorg/mozilla/javascript/xml/XMLObject;

    .line 22
    invoke-direct {p0, p2, p3}, Lorg/mozilla/javascript/NativeWith;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V

    .line 23
    iput-object p1, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->lib:Lorg/mozilla/javascript/xmlimpl/XMLLibImpl;

    .line 24
    return-void
.end method


# virtual methods
.method initAsDotQuery()V
    .locals 4

    .line 27
    invoke-virtual {p0}, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/xml/XMLObject;

    .line 35
    .local v0, "prototype":Lorg/mozilla/javascript/xml/XMLObject;
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->_currIndex:I

    .line 36
    iput-object v0, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->_dqPrototype:Lorg/mozilla/javascript/xml/XMLObject;

    .line 37
    instance-of v2, v0, Lorg/mozilla/javascript/xmlimpl/XMLList;

    if-eqz v2, :cond_0

    .line 38
    move-object v2, v0

    check-cast v2, Lorg/mozilla/javascript/xmlimpl/XMLList;

    .line 39
    .local v2, "xl":Lorg/mozilla/javascript/xmlimpl/XMLList;
    invoke-virtual {v2}, Lorg/mozilla/javascript/xmlimpl/XMLList;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 40
    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lorg/mozilla/javascript/xmlimpl/XMLList;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    move-object v3, v1

    check-cast v3, Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 45
    .end local v2    # "xl":Lorg/mozilla/javascript/xmlimpl/XMLList;
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->lib:Lorg/mozilla/javascript/xmlimpl/XMLLibImpl;

    invoke-virtual {v1}, Lorg/mozilla/javascript/xmlimpl/XMLLibImpl;->newXMLList()Lorg/mozilla/javascript/xmlimpl/XMLList;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->_xmlList:Lorg/mozilla/javascript/xmlimpl/XMLList;

    .line 46
    return-void
.end method

.method protected updateDotQuery(Z)Ljava/lang/Object;
    .locals 7
    .param p1, "value"    # Z

    .line 52
    iget-object v0, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->_dqPrototype:Lorg/mozilla/javascript/xml/XMLObject;

    .line 53
    .local v0, "seed":Lorg/mozilla/javascript/xml/XMLObject;
    iget-object v1, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->_xmlList:Lorg/mozilla/javascript/xmlimpl/XMLList;

    .line 55
    .local v1, "xmlL":Lorg/mozilla/javascript/xmlimpl/XMLList;
    instance-of v2, v0, Lorg/mozilla/javascript/xmlimpl/XMLList;

    if-eqz v2, :cond_2

    .line 59
    move-object v2, v0

    check-cast v2, Lorg/mozilla/javascript/xmlimpl/XMLList;

    .line 61
    .local v2, "orgXmlL":Lorg/mozilla/javascript/xmlimpl/XMLList;
    iget v3, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->_currIndex:I

    .line 63
    .local v3, "idx":I
    const/4 v4, 0x0

    if-eqz p1, :cond_0

    .line 64
    invoke-virtual {v2, v3, v4}, Lorg/mozilla/javascript/xmlimpl/XMLList;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/xmlimpl/XMLList;->addToList(Ljava/lang/Object;)V

    .line 68
    :cond_0
    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2}, Lorg/mozilla/javascript/xmlimpl/XMLList;->length()I

    move-result v5

    if-ge v3, v5, :cond_1

    .line 72
    iput v3, p0, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->_currIndex:I

    .line 73
    invoke-virtual {v2, v3, v4}, Lorg/mozilla/javascript/xmlimpl/XMLList;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/Scriptable;

    move-object v6, v5

    check-cast v6, Lorg/mozilla/javascript/Scriptable;

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/xmlimpl/XMLWithScope;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 76
    return-object v4

    .line 78
    .end local v2    # "orgXmlL":Lorg/mozilla/javascript/xmlimpl/XMLList;
    .end local v3    # "idx":I
    :cond_1
    goto :goto_0

    .line 81
    :cond_2
    if-eqz p1, :cond_3

    .line 82
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/xmlimpl/XMLList;->addToList(Ljava/lang/Object;)V

    .line 86
    :cond_3
    :goto_0
    return-object v1
.end method
