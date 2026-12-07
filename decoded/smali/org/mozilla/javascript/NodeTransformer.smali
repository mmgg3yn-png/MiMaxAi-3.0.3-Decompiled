.class public Lorg/mozilla/javascript/NodeTransformer;
.super Ljava/lang/Object;
.source "NodeTransformer.java"


# instance fields
.field private hasFinally:Z

.field private loopEnds:Lorg/mozilla/javascript/ObjArray;

.field private loops:Lorg/mozilla/javascript/ObjArray;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addBeforeCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "parent"    # Lorg/mozilla/javascript/Node;
    .param p1, "previous"    # Lorg/mozilla/javascript/Node;
    .param p2, "current"    # Lorg/mozilla/javascript/Node;
    .param p3, "toAdd"    # Lorg/mozilla/javascript/Node;

    .line 512
    if-nez p1, :cond_1

    .line 513
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    if-eq p2, v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 514
    :cond_0
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    goto :goto_0

    .line 516
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    if-eq p2, v0, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 517
    :cond_2
    invoke-virtual {p0, p3, p1}, Lorg/mozilla/javascript/Node;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 519
    :goto_0
    return-object p3
.end method

.method private static replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "parent"    # Lorg/mozilla/javascript/Node;
    .param p1, "previous"    # Lorg/mozilla/javascript/Node;
    .param p2, "current"    # Lorg/mozilla/javascript/Node;
    .param p3, "replacement"    # Lorg/mozilla/javascript/Node;

    .line 523
    if-nez p1, :cond_1

    .line 524
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    if-eq p2, v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 525
    :cond_0
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/javascript/Node;->replaceChild(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    goto :goto_0

    .line 526
    :cond_1
    iget-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-ne v0, p2, :cond_2

    .line 529
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/Node;->replaceChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    goto :goto_0

    .line 531
    :cond_2
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/javascript/Node;->replaceChild(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 533
    :goto_0
    return-object p3
.end method

.method private transformCompilationUnit(Lorg/mozilla/javascript/ast/ScriptNode;Z)V
    .locals 10
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "inStrictMode"    # Z

    .line 46
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    .line 47
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Lorg/mozilla/javascript/ObjArray;

    .line 50
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/NodeTransformer;->hasFinally:Z

    .line 53
    nop

    .line 54
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v1

    const/16 v2, 0x71

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v3

    .line 55
    .local v1, "createScopeObjects":Z
    :goto_1
    if-nez v1, :cond_2

    move v0, v3

    :cond_2
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->flattenSymbolTable(Z)V

    .line 59
    move-object v4, p0

    move-object v5, p1

    move-object v6, p1

    move-object v7, p1

    move v8, v1

    move v9, p2

    invoke-direct/range {v4 .. v9}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V

    .line 60
    return-void
.end method

.method private transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V
    .locals 18
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "parent"    # Lorg/mozilla/javascript/Node;
    .param p3, "scope"    # Lorg/mozilla/javascript/ast/Scope;
    .param p4, "createScopeObjects"    # Z
    .param p5, "inStrictMode"    # Z

    .line 68
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    const/4 v0, 0x0

    .line 71
    .local v0, "node":Lorg/mozilla/javascript/Node;
    :goto_0
    const/4 v1, 0x0

    .line 72
    .local v1, "previous":Lorg/mozilla/javascript/Node;
    if-nez v0, :cond_0

    .line 73
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v10, v1

    goto :goto_1

    .line 75
    :cond_0
    move-object v1, v0

    .line 76
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v10, v1

    .line 78
    .end local v1    # "previous":Lorg/mozilla/javascript/Node;
    .local v10, "previous":Lorg/mozilla/javascript/Node;
    :goto_1
    if-nez v0, :cond_1

    .line 79
    nop

    .line 401
    .end local v10    # "previous":Lorg/mozilla/javascript/Node;
    return-void

    .line 82
    .restart local v10    # "previous":Lorg/mozilla/javascript/Node;
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    .line 83
    .local v1, "type":I
    const/16 v3, 0x9d

    const/16 v4, 0x85

    const/16 v5, 0x27

    if-eqz p4, :cond_5

    const/16 v11, 0xa1

    if-eq v1, v4, :cond_2

    const/16 v12, 0x88

    if-eq v1, v12, :cond_2

    if-ne v1, v11, :cond_5

    :cond_2
    instance-of v12, v0, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v12, :cond_5

    .line 86
    move-object v12, v0

    check-cast v12, Lorg/mozilla/javascript/ast/Scope;

    .line 87
    .local v12, "newScope":Lorg/mozilla/javascript/ast/Scope;
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/Scope;->getSymbolTable()Ljava/util/Map;

    move-result-object v13

    if-eqz v13, :cond_5

    .line 90
    new-instance v13, Lorg/mozilla/javascript/Node;

    if-ne v1, v11, :cond_3

    const/16 v11, 0xa2

    goto :goto_2

    :cond_3
    move v11, v3

    :goto_2
    invoke-direct {v13, v11}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v11, v13

    .line 91
    .local v11, "let":Lorg/mozilla/javascript/Node;
    new-instance v13, Lorg/mozilla/javascript/Node;

    invoke-direct {v13, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 92
    .local v13, "innerLet":Lorg/mozilla/javascript/Node;
    invoke-virtual {v11, v13}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 93
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/Scope;->getSymbolTable()Ljava/util/Map;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_4

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 94
    .local v15, "name":Ljava/lang/String;
    invoke-static {v5, v15}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-virtual {v13, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 95
    .end local v15    # "name":Ljava/lang/String;
    goto :goto_3

    .line 96
    :cond_4
    const/4 v2, 0x0

    invoke-virtual {v12, v2}, Lorg/mozilla/javascript/ast/Scope;->setSymbolTable(Ljava/util/Map;)V

    .line 97
    move-object v2, v0

    .line 98
    .local v2, "oldNode":Lorg/mozilla/javascript/Node;
    invoke-static {v8, v10, v0, v11}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    .line 100
    invoke-virtual {v11, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    move v11, v1

    goto :goto_4

    .line 104
    .end local v2    # "oldNode":Lorg/mozilla/javascript/Node;
    .end local v11    # "let":Lorg/mozilla/javascript/Node;
    .end local v12    # "newScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v13    # "innerLet":Lorg/mozilla/javascript/Node;
    :cond_5
    move v11, v1

    .end local v1    # "type":I
    .local v11, "type":I
    :goto_4
    const/16 v13, 0x7f

    const/16 v14, 0x31

    const/16 v17, 0x0

    const/16 v2, 0x71

    const/16 v12, 0x54

    const/4 v15, 0x3

    const/4 v1, 0x1

    sparse-switch v11, :sswitch_data_0

    goto/16 :goto_16

    .line 257
    :sswitch_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 258
    .local v12, "child":Lorg/mozilla/javascript/Node;
    invoke-virtual {v12}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v13

    if-ne v13, v3, :cond_a

    .line 261
    nop

    .line 262
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v3

    if-ne v3, v2, :cond_6

    move-object v2, v7

    check-cast v2, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 263
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_6
    move/from16 v17, v1

    :cond_7
    move/from16 v1, v17

    .line 264
    .local v1, "createWith":Z
    invoke-virtual {v6, v1, v8, v10, v0}, Lorg/mozilla/javascript/NodeTransformer;->visitLet(ZLorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 265
    move-object v12, v10

    move-object v10, v0

    goto/16 :goto_17

    .line 305
    .end local v1    # "createWith":Z
    .end local v12    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_1
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Lorg/mozilla/javascript/ast/Scope;->getDefiningScope(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v1

    .line 306
    .local v1, "defining":Lorg/mozilla/javascript/ast/Scope;
    if-eqz v1, :cond_8

    .line 307
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->setScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 310
    .end local v1    # "defining":Lorg/mozilla/javascript/ast/Scope;
    :cond_8
    goto/16 :goto_16

    .line 114
    :sswitch_2
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ObjArray;->push(Ljava/lang/Object;)V

    .line 115
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 116
    .local v1, "leave":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    if-eq v2, v15, :cond_9

    .line 117
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 119
    :cond_9
    iget-object v2, v6, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ObjArray;->push(Ljava/lang/Object;)V

    .line 120
    goto/16 :goto_16

    .line 273
    .end local v1    # "leave":Lorg/mozilla/javascript/Node;
    :cond_a
    :sswitch_3
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v4}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 274
    .local v1, "result":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .local v2, "cursor":Lorg/mozilla/javascript/Node;
    :goto_5
    if-eqz v2, :cond_f

    .line 277
    move-object v3, v2

    .line 278
    .local v3, "n":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 279
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-ne v4, v5, :cond_d

    .line 280
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->hasChildren()Z

    move-result v4

    if-nez v4, :cond_b

    const/16 v12, 0xa2

    goto :goto_5

    .line 281
    :cond_b
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 282
    .local v4, "init":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 283
    invoke-virtual {v3, v14}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 284
    new-instance v12, Lorg/mozilla/javascript/Node;

    const/16 v13, 0x9e

    if-ne v11, v13, :cond_c

    const/16 v13, 0x9f

    goto :goto_6

    :cond_c
    const/16 v13, 0x8

    :goto_6
    invoke-direct {v12, v13, v3, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v3, v12

    .line 291
    .end local v4    # "init":Lorg/mozilla/javascript/Node;
    const/16 v12, 0xa2

    goto :goto_7

    .line 294
    :cond_d
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    const/16 v12, 0xa2

    if-ne v4, v12, :cond_e

    .line 296
    :goto_7
    new-instance v4, Lorg/mozilla/javascript/Node;

    const/16 v13, 0x89

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v15

    invoke-direct {v4, v13, v3, v15}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    .line 297
    .local v4, "pop":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 298
    .end local v3    # "n":Lorg/mozilla/javascript/Node;
    .end local v4    # "pop":Lorg/mozilla/javascript/Node;
    goto :goto_5

    .line 294
    .restart local v3    # "n":Lorg/mozilla/javascript/Node;
    :cond_e
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4

    .line 299
    .end local v2    # "cursor":Lorg/mozilla/javascript/Node;
    .end local v3    # "n":Lorg/mozilla/javascript/Node;
    :cond_f
    invoke-static {v8, v10, v0, v1}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 300
    move-object v12, v10

    move-object v10, v0

    goto/16 :goto_17

    .line 207
    .end local v1    # "result":Lorg/mozilla/javascript/Node;
    :sswitch_4
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    .line 208
    .local v1, "jump":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Jump;->getJumpStatement()Lorg/mozilla/javascript/ast/Jump;

    move-result-object v2

    .line 209
    .local v2, "jumpStatement":Lorg/mozilla/javascript/ast/Jump;
    if-nez v2, :cond_10

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 211
    :cond_10
    iget-object v3, v6, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v3

    .line 212
    .local v3, "i":I
    :goto_8
    if-eqz v3, :cond_15

    .line 218
    add-int/lit8 v3, v3, -0x1

    .line 219
    iget-object v4, v6, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/Node;

    .line 220
    .local v4, "n":Lorg/mozilla/javascript/Node;
    if-ne v4, v2, :cond_12

    .line 221
    nop

    .line 236
    .end local v3    # "i":I
    .end local v4    # "n":Lorg/mozilla/javascript/Node;
    const/16 v3, 0x7c

    if-ne v11, v3, :cond_11

    .line 237
    iget-object v3, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    iput-object v3, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    goto :goto_9

    .line 239
    :cond_11
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Jump;->getContinue()Lorg/mozilla/javascript/Node;

    move-result-object v3

    iput-object v3, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 241
    :goto_9
    const/4 v3, 0x5

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/Jump;->setType(I)Lorg/mozilla/javascript/Node;

    .line 243
    move-object v12, v10

    move-object v10, v0

    goto/16 :goto_17

    .line 224
    .restart local v3    # "i":I
    .restart local v4    # "n":Lorg/mozilla/javascript/Node;
    :cond_12
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    .line 225
    .local v5, "elemtype":I
    if-ne v5, v13, :cond_13

    .line 226
    new-instance v14, Lorg/mozilla/javascript/Node;

    invoke-direct {v14, v15}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 227
    .local v14, "leave":Lorg/mozilla/javascript/Node;
    invoke-static {v8, v10, v0, v14}, Lorg/mozilla/javascript/NodeTransformer;->addBeforeCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .end local v14    # "leave":Lorg/mozilla/javascript/Node;
    goto :goto_a

    .line 228
    :cond_13
    if-ne v5, v12, :cond_14

    .line 229
    move-object v14, v4

    check-cast v14, Lorg/mozilla/javascript/ast/Jump;

    .line 230
    .local v14, "tryNode":Lorg/mozilla/javascript/ast/Jump;
    new-instance v15, Lorg/mozilla/javascript/ast/Jump;

    const/16 v13, 0x8b

    invoke-direct {v15, v13}, Lorg/mozilla/javascript/ast/Jump;-><init>(I)V

    move-object v13, v15

    .line 231
    .local v13, "jsrFinally":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v14}, Lorg/mozilla/javascript/ast/Jump;->getFinally()Lorg/mozilla/javascript/Node;

    move-result-object v15

    iput-object v15, v13, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 232
    invoke-static {v8, v10, v0, v13}, Lorg/mozilla/javascript/NodeTransformer;->addBeforeCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    goto :goto_b

    .line 228
    .end local v13    # "jsrFinally":Lorg/mozilla/javascript/ast/Jump;
    .end local v14    # "tryNode":Lorg/mozilla/javascript/ast/Jump;
    :cond_14
    :goto_a
    nop

    .line 234
    .end local v4    # "n":Lorg/mozilla/javascript/Node;
    .end local v5    # "elemtype":I
    :goto_b
    const/16 v13, 0x7f

    const/4 v15, 0x3

    goto :goto_8

    .line 216
    :cond_15
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4

    .line 108
    .end local v1    # "jump":Lorg/mozilla/javascript/ast/Jump;
    .end local v2    # "jumpStatement":Lorg/mozilla/javascript/ast/Jump;
    .end local v3    # "i":I
    :sswitch_5
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ObjArray;->push(Ljava/lang/Object;)V

    .line 109
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Lorg/mozilla/javascript/ObjArray;

    move-object v2, v0

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    iget-object v2, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ObjArray;->push(Ljava/lang/Object;)V

    .line 110
    goto/16 :goto_16

    .line 125
    :sswitch_6
    move-object v2, v0

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    .line 126
    .local v2, "jump":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Jump;->getFinally()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 127
    .local v3, "finallytarget":Lorg/mozilla/javascript/Node;
    if-eqz v3, :cond_2f

    .line 128
    iput-boolean v1, v6, Lorg/mozilla/javascript/NodeTransformer;->hasFinally:Z

    .line 129
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ObjArray;->push(Ljava/lang/Object;)V

    .line 130
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ObjArray;->push(Ljava/lang/Object;)V

    goto/16 :goto_16

    .line 145
    .end local v2    # "jump":Lorg/mozilla/javascript/ast/Jump;
    .end local v3    # "finallytarget":Lorg/mozilla/javascript/Node;
    :sswitch_7
    move-object v1, v7

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->addResumptionPoint(Lorg/mozilla/javascript/Node;)V

    .line 146
    goto/16 :goto_16

    .line 247
    :sswitch_8
    invoke-virtual {v6, v0, v7}, Lorg/mozilla/javascript/NodeTransformer;->visitCall(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 248
    goto/16 :goto_16

    .line 251
    :sswitch_9
    invoke-virtual {v6, v0, v7}, Lorg/mozilla/javascript/NodeTransformer;->visitNew(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 252
    goto/16 :goto_16

    .line 343
    :sswitch_a
    if-eqz p5, :cond_16

    .line 344
    const/16 v1, 0x4a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 352
    :cond_16
    :sswitch_b
    if-eqz p4, :cond_17

    .line 353
    goto/16 :goto_16

    .line 356
    :cond_17
    const/16 v1, 0x1f

    if-ne v11, v5, :cond_18

    .line 357
    move-object v2, v0

    .local v2, "nameSource":Lorg/mozilla/javascript/Node;
    goto :goto_c

    .line 359
    .end local v2    # "nameSource":Lorg/mozilla/javascript/Node;
    :cond_18
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 360
    .restart local v2    # "nameSource":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    if-eq v3, v14, :cond_1a

    .line 361
    if-ne v11, v1, :cond_19

    .line 362
    goto/16 :goto_16

    .line 364
    :cond_19
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 367
    :cond_1a
    :goto_c
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v3

    if-eqz v3, :cond_1b

    .line 368
    goto/16 :goto_16

    .line 370
    :cond_1b
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    .line 371
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {v9, v3}, Lorg/mozilla/javascript/ast/Scope;->getDefiningScope(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v4

    .line 372
    .local v4, "defining":Lorg/mozilla/javascript/ast/Scope;
    if-eqz v4, :cond_2f

    .line 373
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Node;->setScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 374
    if-ne v11, v5, :cond_1c

    .line 375
    const/16 v1, 0x37

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto/16 :goto_16

    .line 376
    :cond_1c
    const/16 v5, 0x29

    const/16 v12, 0x8

    if-eq v11, v12, :cond_20

    const/16 v12, 0x4a

    if-ne v11, v12, :cond_1d

    goto :goto_d

    .line 379
    :cond_1d
    const/16 v12, 0x9f

    if-ne v11, v12, :cond_1e

    .line 380
    const/16 v1, 0xa0

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 381
    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto/16 :goto_16

    .line 382
    :cond_1e
    if-ne v11, v1, :cond_1f

    .line 384
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v5, 0x2c

    invoke-direct {v1, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 385
    .local v1, "n":Lorg/mozilla/javascript/Node;
    invoke-static {v8, v10, v0, v1}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 386
    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    move-object v12, v10

    move-object v10, v0

    goto/16 :goto_17

    .line 387
    :cond_1f
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 377
    :cond_20
    :goto_d
    const/16 v1, 0x38

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 378
    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto/16 :goto_16

    .line 319
    .end local v2    # "nameSource":Lorg/mozilla/javascript/Node;
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "defining":Lorg/mozilla/javascript/ast/Scope;
    :sswitch_c
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 320
    .local v1, "child":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x7

    if-ne v11, v2, :cond_24

    .line 321
    :goto_e
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x1a

    if-ne v2, v3, :cond_21

    .line 322
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_e

    .line 324
    :cond_21
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0xc

    if-eq v2, v3, :cond_22

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0xd

    if-ne v2, v3, :cond_24

    .line 325
    :cond_22
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 326
    .local v2, "first":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 327
    .local v3, "last":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    const-string v12, "undefined"

    if-ne v4, v5, :cond_23

    .line 328
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 329
    move-object v1, v3

    goto :goto_f

    .line 330
    :cond_23
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-ne v4, v5, :cond_24

    .line 331
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    .line 332
    move-object v1, v2

    .line 336
    .end local v2    # "first":Lorg/mozilla/javascript/Node;
    .end local v3    # "last":Lorg/mozilla/javascript/Node;
    :cond_24
    :goto_f
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x21

    if-ne v2, v3, :cond_2f

    .line 337
    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto/16 :goto_16

    .line 150
    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_d
    nop

    .line 151
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v3

    if-ne v3, v2, :cond_25

    move-object v2, v7

    check-cast v2, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 152
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->isGenerator()Z

    move-result v2

    if-eqz v2, :cond_25

    move/from16 v17, v1

    goto :goto_10

    :cond_25
    nop

    :goto_10
    move/from16 v13, v17

    .line 153
    .local v13, "isGenerator":Z
    if-eqz v13, :cond_26

    .line 154
    const/16 v2, 0x14

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 163
    :cond_26
    iget-boolean v2, v6, Lorg/mozilla/javascript/NodeTransformer;->hasFinally:Z

    if-nez v2, :cond_27

    goto/16 :goto_16

    .line 164
    :cond_27
    const/4 v2, 0x0

    .line 165
    .local v2, "unwindBlock":Lorg/mozilla/javascript/Node;
    iget-object v3, v6, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v3

    sub-int/2addr v3, v1

    move-object v14, v2

    .end local v2    # "unwindBlock":Lorg/mozilla/javascript/Node;
    .local v3, "i":I
    .local v14, "unwindBlock":Lorg/mozilla/javascript/Node;
    :goto_11
    if-ltz v3, :cond_2c

    .line 166
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Node;

    .line 167
    .local v1, "n":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    .line 168
    .local v2, "elemtype":I
    if-eq v2, v12, :cond_28

    const/16 v5, 0x7f

    if-ne v2, v5, :cond_2b

    goto :goto_12

    :cond_28
    const/16 v5, 0x7f

    .line 170
    :goto_12
    if-ne v2, v12, :cond_29

    .line 171
    new-instance v15, Lorg/mozilla/javascript/ast/Jump;

    const/16 v5, 0x8b

    invoke-direct {v15, v5}, Lorg/mozilla/javascript/ast/Jump;-><init>(I)V

    .line 172
    .local v15, "jsrnode":Lorg/mozilla/javascript/ast/Jump;
    move-object/from16 v17, v1

    check-cast v17, Lorg/mozilla/javascript/ast/Jump;

    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/ast/Jump;->getFinally()Lorg/mozilla/javascript/Node;

    move-result-object v5

    iput-object v5, v15, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 173
    move-object v5, v15

    .line 174
    .end local v15    # "jsrnode":Lorg/mozilla/javascript/ast/Jump;
    .local v5, "unwind":Lorg/mozilla/javascript/Node;
    const/4 v15, 0x3

    goto :goto_13

    .line 175
    .end local v5    # "unwind":Lorg/mozilla/javascript/Node;
    :cond_29
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/4 v15, 0x3

    invoke-direct {v5, v15}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 177
    .restart local v5    # "unwind":Lorg/mozilla/javascript/Node;
    :goto_13
    if-nez v14, :cond_2a

    .line 178
    new-instance v12, Lorg/mozilla/javascript/Node;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v15

    invoke-direct {v12, v4, v15}, Lorg/mozilla/javascript/Node;-><init>(II)V

    move-object v14, v12

    .line 180
    :cond_2a
    invoke-virtual {v14, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 165
    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    .end local v2    # "elemtype":I
    .end local v5    # "unwind":Lorg/mozilla/javascript/Node;
    :cond_2b
    add-int/lit8 v3, v3, -0x1

    const/16 v12, 0x54

    goto :goto_11

    .line 183
    .end local v3    # "i":I
    :cond_2c
    if-eqz v14, :cond_2f

    .line 184
    move-object v1, v0

    .line 185
    .local v1, "returnNode":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 186
    .local v12, "returnExpr":Lorg/mozilla/javascript/Node;
    invoke-static {v8, v10, v0, v14}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v15

    .line 187
    .end local v0    # "node":Lorg/mozilla/javascript/Node;
    .local v15, "node":Lorg/mozilla/javascript/Node;
    if-eqz v12, :cond_2e

    if-eqz v13, :cond_2d

    goto :goto_14

    .line 190
    :cond_2d
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x8a

    invoke-direct {v0, v2, v12}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object v5, v0

    .line 191
    .local v5, "store":Lorg/mozilla/javascript/Node;
    invoke-virtual {v14, v5}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 192
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x41

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v4, v0

    .line 193
    .end local v1    # "returnNode":Lorg/mozilla/javascript/Node;
    .local v4, "returnNode":Lorg/mozilla/javascript/Node;
    invoke-virtual {v14, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 195
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v5

    move-object/from16 v3, p3

    move-object/from16 v16, v4

    .end local v4    # "returnNode":Lorg/mozilla/javascript/Node;
    .local v16, "returnNode":Lorg/mozilla/javascript/Node;
    move/from16 v4, p4

    move-object/from16 v17, v5

    .end local v5    # "store":Lorg/mozilla/javascript/Node;
    .local v17, "store":Lorg/mozilla/javascript/Node;
    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V

    .line 199
    .end local v17    # "store":Lorg/mozilla/javascript/Node;
    goto :goto_15

    .line 188
    .end local v16    # "returnNode":Lorg/mozilla/javascript/Node;
    .restart local v1    # "returnNode":Lorg/mozilla/javascript/Node;
    :cond_2e
    :goto_14
    invoke-virtual {v14, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 71
    .end local v1    # "returnNode":Lorg/mozilla/javascript/Node;
    .end local v10    # "previous":Lorg/mozilla/javascript/Node;
    .end local v11    # "type":I
    .end local v12    # "returnExpr":Lorg/mozilla/javascript/Node;
    .end local v13    # "isGenerator":Z
    .end local v14    # "unwindBlock":Lorg/mozilla/javascript/Node;
    :goto_15
    move-object v0, v15

    goto/16 :goto_0

    .line 137
    .end local v15    # "node":Lorg/mozilla/javascript/Node;
    .restart local v0    # "node":Lorg/mozilla/javascript/Node;
    .restart local v10    # "previous":Lorg/mozilla/javascript/Node;
    .restart local v11    # "type":I
    :sswitch_e
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2f

    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->peek()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2f

    .line 138
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->pop()Ljava/lang/Object;

    .line 139
    iget-object v1, v6, Lorg/mozilla/javascript/NodeTransformer;->loops:Lorg/mozilla/javascript/ObjArray;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->pop()Ljava/lang/Object;

    .line 394
    :cond_2f
    :goto_16
    move-object v12, v10

    move-object v10, v0

    .end local v0    # "node":Lorg/mozilla/javascript/Node;
    .local v10, "node":Lorg/mozilla/javascript/Node;
    .local v12, "previous":Lorg/mozilla/javascript/Node;
    :goto_17
    nop

    instance-of v0, v10, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v0, :cond_30

    move-object v0, v10

    check-cast v0, Lorg/mozilla/javascript/ast/Scope;

    move-object v3, v0

    goto :goto_18

    :cond_30
    move-object v3, v9

    :goto_18
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v10

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V

    .line 400
    .end local v11    # "type":I
    .end local v12    # "previous":Lorg/mozilla/javascript/Node;
    move-object v0, v10

    goto/16 :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_e
        0x4 -> :sswitch_d
        0x7 -> :sswitch_c
        0x8 -> :sswitch_a
        0x1e -> :sswitch_9
        0x1f -> :sswitch_b
        0x20 -> :sswitch_c
        0x26 -> :sswitch_8
        0x27 -> :sswitch_b
        0x49 -> :sswitch_7
        0x54 -> :sswitch_6
        0x76 -> :sswitch_5
        0x7c -> :sswitch_4
        0x7d -> :sswitch_4
        0x7e -> :sswitch_3
        0x7f -> :sswitch_2
        0x86 -> :sswitch_5
        0x87 -> :sswitch_e
        0x88 -> :sswitch_5
        0x8d -> :sswitch_1
        0x9d -> :sswitch_0
        0x9e -> :sswitch_3
        0x9f -> :sswitch_b
        0xa2 -> :sswitch_0
        0xa9 -> :sswitch_7
    .end sparse-switch
.end method


# virtual methods
.method public final transform(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 1
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 27
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lorg/mozilla/javascript/NodeTransformer;->transform(Lorg/mozilla/javascript/ast/ScriptNode;ZLorg/mozilla/javascript/CompilerEnvirons;)V

    .line 28
    return-void
.end method

.method public final transform(Lorg/mozilla/javascript/ast/ScriptNode;ZLorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 3
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "inStrictMode"    # Z
    .param p3, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 31
    move v0, p2

    .line 35
    .local v0, "useStrictMode":Z
    invoke-virtual {p3}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->isInStrictMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 36
    const/4 v0, 0x1

    .line 38
    :cond_0
    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit(Lorg/mozilla/javascript/ast/ScriptNode;Z)V

    .line 39
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 40
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v2

    .line 41
    .local v2, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {p0, v2, v0, p3}, Lorg/mozilla/javascript/NodeTransformer;->transform(Lorg/mozilla/javascript/ast/ScriptNode;ZLorg/mozilla/javascript/CompilerEnvirons;)V

    .line 39
    .end local v2    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 43
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method protected visitCall(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 405
    return-void
.end method

.method protected visitLet(ZLorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 20
    .param p1, "createWith"    # Z
    .param p2, "parent"    # Lorg/mozilla/javascript/Node;
    .param p3, "previous"    # Lorg/mozilla/javascript/Node;
    .param p4, "scopeNode"    # Lorg/mozilla/javascript/Node;

    .line 408
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-virtual/range {p4 .. p4}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 409
    .local v3, "vars":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 410
    .local v4, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 411
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 412
    invoke-virtual/range {p4 .. p4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    const/16 v6, 0xa2

    if-ne v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 415
    .local v5, "isExpression":Z
    :goto_0
    const/16 v7, 0x9d

    const/16 v12, 0x89

    const/16 v13, 0x5c

    if-eqz p1, :cond_9

    .line 416
    new-instance v15, Lorg/mozilla/javascript/Node;

    if-eqz v5, :cond_1

    const/16 v16, 0xa3

    move/from16 v8, v16

    goto :goto_1

    :cond_1
    const/16 v8, 0x85

    :goto_1
    invoke-direct {v15, v8}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v8, v15

    .line 417
    .local v8, "result":Lorg/mozilla/javascript/Node;
    invoke-static {v0, v1, v2, v8}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 418
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 419
    .local v15, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    new-instance v11, Lorg/mozilla/javascript/Node;

    const/16 v9, 0x43

    invoke-direct {v11, v9}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v9, v11

    .line 420
    .local v9, "objectLiteral":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v10

    .local v10, "v":Lorg/mozilla/javascript/Node;
    :goto_2
    if-eqz v10, :cond_8

    .line 421
    move-object v11, v10

    .line 422
    .local v11, "current":Lorg/mozilla/javascript/Node;
    invoke-virtual {v11}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v14

    if-ne v14, v6, :cond_5

    .line 424
    nop

    .line 425
    const/16 v14, 0x16

    invoke-virtual {v11, v14}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    .line 426
    .local v14, "destructuringNames":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-virtual {v11}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v19

    .line 427
    .local v19, "c":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v6

    if-ne v6, v7, :cond_4

    .line 429
    if-eqz v5, :cond_2

    .line 430
    new-instance v6, Lorg/mozilla/javascript/Node;

    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-direct {v6, v13, v7, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v4, v6

    goto :goto_3

    .line 432
    :cond_2
    new-instance v6, Lorg/mozilla/javascript/Node;

    new-instance v7, Lorg/mozilla/javascript/Node;

    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v13

    invoke-direct {v7, v12, v13}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    const/16 v13, 0x85

    invoke-direct {v6, v13, v7, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v4, v6

    .line 436
    :goto_3
    if-eqz v14, :cond_3

    .line 437
    invoke-virtual {v15, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 438
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_4
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 439
    new-instance v7, Lorg/mozilla/javascript/Node;

    const-wide/16 v17, 0x0

    invoke-static/range {v17 .. v18}, Lorg/mozilla/javascript/Node;->newNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v13

    const/16 v12, 0x82

    invoke-direct {v7, v12, v13}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v9, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 438
    add-int/lit8 v6, v6, 0x1

    const/16 v12, 0x89

    goto :goto_4

    .line 442
    .end local v6    # "i":I
    :cond_3
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v11

    goto :goto_5

    .line 427
    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 444
    .end local v14    # "destructuringNames":Ljava/util/List;, "Ljava/util/List<*>;"
    .end local v19    # "c":Lorg/mozilla/javascript/Node;
    :cond_5
    :goto_5
    invoke-virtual {v11}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v6

    const/16 v7, 0x27

    if-ne v6, v7, :cond_7

    .line 445
    invoke-virtual {v11}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->getIndexObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 446
    invoke-virtual {v11}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 447
    .local v6, "init":Lorg/mozilla/javascript/Node;
    if-nez v6, :cond_6

    .line 448
    new-instance v7, Lorg/mozilla/javascript/Node;

    const-wide/16 v12, 0x0

    invoke-static {v12, v13}, Lorg/mozilla/javascript/Node;->newNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v14

    const/16 v12, 0x82

    invoke-direct {v7, v12, v14}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object v6, v7

    .line 450
    :cond_6
    invoke-virtual {v9, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 420
    .end local v6    # "init":Lorg/mozilla/javascript/Node;
    .end local v11    # "current":Lorg/mozilla/javascript/Node;
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v10

    const/16 v6, 0xa2

    const/16 v7, 0x9d

    const/16 v12, 0x89

    const/16 v13, 0x5c

    goto/16 :goto_2

    .line 444
    .restart local v11    # "current":Lorg/mozilla/javascript/Node;
    :cond_7
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 452
    .end local v10    # "v":Lorg/mozilla/javascript/Node;
    .end local v11    # "current":Lorg/mozilla/javascript/Node;
    :cond_8
    const/16 v6, 0xc

    invoke-virtual {v15}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v9, v6, v7}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 453
    new-instance v6, Lorg/mozilla/javascript/Node;

    const/4 v7, 0x2

    invoke-direct {v6, v7, v9}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 454
    .local v6, "newVars":Lorg/mozilla/javascript/Node;
    invoke-virtual {v8, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 455
    new-instance v7, Lorg/mozilla/javascript/Node;

    const/16 v10, 0x7f

    invoke-direct {v7, v10, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 456
    new-instance v7, Lorg/mozilla/javascript/Node;

    const/4 v10, 0x3

    invoke-direct {v7, v10}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 457
    .end local v9    # "objectLiteral":Lorg/mozilla/javascript/Node;
    .end local v15    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    goto/16 :goto_b

    .line 458
    .end local v6    # "newVars":Lorg/mozilla/javascript/Node;
    .end local v8    # "result":Lorg/mozilla/javascript/Node;
    :cond_9
    new-instance v6, Lorg/mozilla/javascript/Node;

    if-eqz v5, :cond_a

    const/16 v7, 0x5c

    goto :goto_6

    :cond_a
    const/16 v7, 0x85

    :goto_6
    invoke-direct {v6, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 459
    .local v6, "result":Lorg/mozilla/javascript/Node;
    invoke-static {v0, v1, v2, v6}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 460
    .end local v6    # "result":Lorg/mozilla/javascript/Node;
    .restart local v8    # "result":Lorg/mozilla/javascript/Node;
    new-instance v6, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x5c

    invoke-direct {v6, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 461
    .local v6, "newVars":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v7

    .local v7, "v":Lorg/mozilla/javascript/Node;
    :goto_7
    if-eqz v7, :cond_10

    .line 462
    move-object v9, v7

    .line 463
    .local v9, "current":Lorg/mozilla/javascript/Node;
    invoke-virtual {v9}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v10

    const/16 v11, 0xa2

    if-ne v10, v11, :cond_d

    .line 465
    invoke-virtual {v9}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 466
    .local v10, "c":Lorg/mozilla/javascript/Node;
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v12

    const/16 v13, 0x9d

    if-ne v12, v13, :cond_c

    .line 468
    if-eqz v5, :cond_b

    .line 469
    new-instance v12, Lorg/mozilla/javascript/Node;

    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v14

    const/16 v15, 0x5c

    invoke-direct {v12, v15, v14, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v4, v12

    goto :goto_8

    .line 471
    :cond_b
    new-instance v12, Lorg/mozilla/javascript/Node;

    new-instance v14, Lorg/mozilla/javascript/Node;

    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v15

    const/16 v11, 0x89

    invoke-direct {v14, v11, v15}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    const/16 v11, 0x85

    invoke-direct {v12, v11, v14, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v4, v12

    .line 474
    :goto_8
    move-object v11, v9

    check-cast v11, Lorg/mozilla/javascript/ast/Scope;

    move-object v12, v2

    check-cast v12, Lorg/mozilla/javascript/ast/Scope;

    invoke-static {v11, v12}, Lorg/mozilla/javascript/ast/Scope;->joinScopes(Lorg/mozilla/javascript/ast/Scope;Lorg/mozilla/javascript/ast/Scope;)V

    .line 475
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v9

    goto :goto_9

    .line 466
    :cond_c
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v11

    throw v11

    .line 463
    .end local v10    # "c":Lorg/mozilla/javascript/Node;
    :cond_d
    const/16 v13, 0x9d

    .line 477
    :goto_9
    invoke-virtual {v9}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v10

    const/16 v11, 0x27

    if-ne v10, v11, :cond_f

    .line 478
    invoke-virtual {v9}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 479
    .local v10, "stringNode":Lorg/mozilla/javascript/Node;
    move-object v12, v2

    check-cast v12, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v10, v12}, Lorg/mozilla/javascript/Node;->setScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 480
    invoke-virtual {v9}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 481
    .local v12, "init":Lorg/mozilla/javascript/Node;
    if-nez v12, :cond_e

    .line 482
    new-instance v14, Lorg/mozilla/javascript/Node;

    const-wide/16 v15, 0x0

    invoke-static/range {v15 .. v16}, Lorg/mozilla/javascript/Node;->newNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v11

    const/16 v13, 0x82

    invoke-direct {v14, v13, v11}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object v12, v14

    goto :goto_a

    .line 481
    :cond_e
    const/16 v13, 0x82

    const-wide/16 v15, 0x0

    .line 484
    :goto_a
    new-instance v11, Lorg/mozilla/javascript/Node;

    const/16 v14, 0x38

    invoke-direct {v11, v14, v10, v12}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    invoke-virtual {v6, v11}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 461
    .end local v9    # "current":Lorg/mozilla/javascript/Node;
    .end local v10    # "stringNode":Lorg/mozilla/javascript/Node;
    .end local v12    # "init":Lorg/mozilla/javascript/Node;
    invoke-virtual {v7}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v7

    goto/16 :goto_7

    .line 477
    .restart local v9    # "current":Lorg/mozilla/javascript/Node;
    :cond_f
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v10

    throw v10

    .line 486
    .end local v7    # "v":Lorg/mozilla/javascript/Node;
    .end local v9    # "current":Lorg/mozilla/javascript/Node;
    :cond_10
    if-eqz v5, :cond_11

    .line 487
    invoke-virtual {v8, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 488
    const/16 v7, 0x5c

    invoke-virtual {v2, v7}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 489
    invoke-virtual {v8, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 490
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 491
    instance-of v7, v4, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v7, :cond_12

    .line 492
    move-object v7, v4

    check-cast v7, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/Scope;->getParentScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v7

    .line 493
    .local v7, "scopeParent":Lorg/mozilla/javascript/ast/Scope;
    move-object v9, v4

    check-cast v9, Lorg/mozilla/javascript/ast/Scope;

    move-object v10, v2

    check-cast v10, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/ast/Scope;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 494
    move-object v9, v2

    check-cast v9, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v9, v7}, Lorg/mozilla/javascript/ast/Scope;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 495
    .end local v7    # "scopeParent":Lorg/mozilla/javascript/ast/Scope;
    goto :goto_b

    .line 497
    :cond_11
    new-instance v7, Lorg/mozilla/javascript/Node;

    const/16 v9, 0x89

    invoke-direct {v7, v9, v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 498
    const/16 v7, 0x85

    invoke-virtual {v2, v7}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 499
    invoke-virtual {v8, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 500
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Node;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 501
    instance-of v7, v4, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v7, :cond_12

    .line 502
    move-object v7, v4

    check-cast v7, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/Scope;->getParentScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v7

    .line 503
    .restart local v7    # "scopeParent":Lorg/mozilla/javascript/ast/Scope;
    move-object v9, v4

    check-cast v9, Lorg/mozilla/javascript/ast/Scope;

    move-object v10, v2

    check-cast v10, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/ast/Scope;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 504
    move-object v9, v2

    check-cast v9, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v9, v7}, Lorg/mozilla/javascript/ast/Scope;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 508
    .end local v7    # "scopeParent":Lorg/mozilla/javascript/ast/Scope;
    :cond_12
    :goto_b
    return-object v8
.end method

.method protected visitNew(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 403
    return-void
.end method
