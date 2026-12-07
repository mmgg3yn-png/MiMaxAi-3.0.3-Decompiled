.class Lorg/mozilla/javascript/optimizer/Optimizer;
.super Ljava/lang/Object;
.source "Optimizer.java"


# static fields
.field static final AnyType:I = 0x3

.field static final NoType:I = 0x0

.field static final NumberType:I = 0x1


# instance fields
.field private inDirectCallFunction:Z

.field private parameterUsedInNumberContext:Z

.field theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildStatementList_r(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ObjArray;)V
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/Node;
    .param p1, "statements"    # Lorg/mozilla/javascript/ObjArray;

    .line 423
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 424
    .local v0, "type":I
    const/16 v1, 0x85

    if-eq v0, v1, :cond_1

    const/16 v1, 0x91

    if-eq v0, v1, :cond_1

    const/16 v1, 0x88

    if-eq v0, v1, :cond_1

    const/16 v1, 0x71

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 434
    :cond_0
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    goto :goto_2

    .line 428
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 429
    .local v1, "child":Lorg/mozilla/javascript/Node;
    :goto_1
    if-eqz v1, :cond_2

    .line 430
    invoke-static {v1, p1}, Lorg/mozilla/javascript/optimizer/Optimizer;->buildStatementList_r(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ObjArray;)V

    .line 431
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_1

    .line 433
    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    :cond_2
    nop

    .line 436
    :goto_2
    return-void
.end method

.method private convertParameter(Lorg/mozilla/javascript/Node;)Z
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/Node;

    .line 98
    iget-boolean v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x37

    if-ne v0, v1, :cond_0

    .line 99
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 100
    .local v0, "varIndex":I
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isParameter(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 101
    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->removeProp(I)V

    .line 102
    const/4 v1, 0x1

    return v1

    .line 105
    .end local v0    # "varIndex":I
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private markDCPNumberContext(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/Node;

    .line 89
    iget-boolean v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x37

    if-ne v0, v1, :cond_0

    .line 90
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 91
    .local v0, "varIndex":I
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isParameter(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 92
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->parameterUsedInNumberContext:Z

    .line 95
    .end local v0    # "varIndex":I
    :cond_0
    return-void
.end method

.method private optimizeFunction(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V
    .locals 6
    .param p1, "theFunction"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 30
    iget-object v0, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 32
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isTargetOfDirectCall()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    .line 33
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 35
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    .line 36
    .local v0, "statementsArray":Lorg/mozilla/javascript/ObjArray;
    iget-object v1, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-static {v1, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->buildStatementList_r(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ObjArray;)V

    .line 37
    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v1

    new-array v1, v1, [Lorg/mozilla/javascript/Node;

    .line 38
    .local v1, "theStatementNodes":[Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ObjArray;->toArray([Ljava/lang/Object;)V

    .line 40
    invoke-static {p1, v1}, Lorg/mozilla/javascript/optimizer/Block;->runFlowAnalyzes(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;)V

    .line 42
    iget-object v2, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v2

    if-nez v2, :cond_2

    .line 50
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->parameterUsedInNumberContext:Z

    .line 51
    array-length v3, v1

    :goto_0
    if-ge v2, v3, :cond_1

    aget-object v4, v1, v2

    .line 52
    .local v4, "theStatementNode":Lorg/mozilla/javascript/Node;
    const/4 v5, 0x1

    invoke-direct {p0, v4, v5}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    .line 51
    .end local v4    # "theStatementNode":Lorg/mozilla/javascript/Node;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 54
    :cond_1
    iget-boolean v2, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->parameterUsedInNumberContext:Z

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->setParameterNumberContext(Z)V

    .line 56
    :cond_2
    return-void
.end method

.method private rewriteAsObjectChildren(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p1, "n"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 407
    nop

    :goto_0
    if-eqz p2, :cond_2

    .line 408
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 409
    .local v0, "nextChild":Lorg/mozilla/javascript/Node;
    const/4 v1, 0x0

    invoke-direct {p0, p2, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v1

    .line 410
    .local v1, "type":I
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 411
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 412
    invoke-virtual {p1, p2}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 413
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x99

    invoke-direct {v2, v3, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 414
    .local v2, "nuChild":Lorg/mozilla/javascript/Node;
    if-nez v0, :cond_0

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    goto :goto_1

    .line 415
    :cond_0
    invoke-virtual {p1, v2, v0}, Lorg/mozilla/javascript/Node;->addChildBefore(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 418
    .end local v2    # "nuChild":Lorg/mozilla/javascript/Node;
    :cond_1
    :goto_1
    move-object p2, v0

    .line 419
    .end local v0    # "nextChild":Lorg/mozilla/javascript/Node;
    .end local v1    # "type":I
    goto :goto_0

    .line 420
    :cond_2
    return-void
.end method

.method private rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I
    .locals 10
    .param p1, "n"    # Lorg/mozilla/javascript/Node;
    .param p2, "desired"    # I

    .line 109
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x9a

    const/16 v2, 0x99

    const/4 v3, 0x2

    const/16 v4, 0x8

    const/4 v5, 0x0

    const/4 v6, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 399
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteAsObjectChildren(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 400
    return v5

    .line 112
    :sswitch_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 113
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v1

    .line 114
    .local v1, "type":I
    if-ne v1, v6, :cond_0

    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 115
    :cond_0
    return v5

    .line 139
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "type":I
    :sswitch_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 140
    .restart local v0    # "child":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v1

    .line 141
    .restart local v1    # "type":I
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x37

    if-ne v2, v3, :cond_2

    .line 142
    if-ne v1, v6, :cond_1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 143
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 144
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 145
    return v6

    .line 147
    :cond_1
    return v5

    .line 148
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x24

    if-eq v2, v3, :cond_4

    .line 149
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x21

    if-ne v2, v3, :cond_3

    goto :goto_0

    .line 152
    :cond_3
    return v5

    .line 150
    :cond_4
    :goto_0
    return v1

    .line 157
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "type":I
    :sswitch_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 158
    .local v0, "lChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 159
    .local v3, "rChild":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v3, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 160
    .local v7, "rType":I
    iget-object v8, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v8, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v8

    .line 161
    .local v8, "varIndex":I
    iget-boolean v9, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    if-eqz v9, :cond_7

    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v9, v8}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isParameter(I)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 162
    if-ne v7, v6, :cond_6

    .line 163
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 164
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 165
    return v6

    .line 167
    :cond_5
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 168
    return v5

    .line 170
    :cond_6
    return v7

    .line 171
    :cond_7
    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v9, v8}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isNumberVar(I)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 172
    if-eq v7, v6, :cond_8

    .line 173
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 174
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, v1, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 176
    :cond_8
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 177
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 178
    return v6

    .line 180
    :cond_9
    if-ne v7, v6, :cond_a

    .line 181
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 182
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 183
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v2, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 186
    :cond_a
    return v5

    .line 123
    .end local v0    # "lChild":Lorg/mozilla/javascript/Node;
    .end local v3    # "rChild":Lorg/mozilla/javascript/Node;
    .end local v7    # "rType":I
    .end local v8    # "varIndex":I
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 124
    .local v0, "varIndex":I
    iget-boolean v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    if-eqz v1, :cond_b

    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 125
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isParameter(I)Z

    move-result v1

    if-eqz v1, :cond_b

    if-ne p2, v6, :cond_b

    .line 127
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 128
    return v6

    .line 129
    :cond_b
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isNumberVar(I)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 130
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 131
    return v6

    .line 133
    :cond_c
    return v5

    .line 118
    .end local v0    # "varIndex":I
    :sswitch_4
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 119
    return v6

    .line 374
    :sswitch_5
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 376
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteAsObjectChildren(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 377
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 379
    const/16 v1, 0x9

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 380
    .local v1, "target":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    if-eqz v1, :cond_e

    .line 385
    :goto_1
    if-eqz v0, :cond_f

    .line 386
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v2

    .line 387
    .local v2, "type":I
    if-ne v2, v6, :cond_d

    .line 388
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 390
    :cond_d
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 391
    .end local v2    # "type":I
    goto :goto_1

    .line 393
    :cond_e
    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteAsObjectChildren(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 395
    :cond_f
    return v5

    .line 322
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "target":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    :sswitch_6
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 323
    .local v0, "arrayBase":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 324
    .local v1, "arrayIndex":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 325
    .local v3, "rValue":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 326
    .local v7, "baseType":I
    if-ne v7, v6, :cond_10

    .line 327
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-nez v8, :cond_10

    .line 328
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 329
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v2, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v8}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 332
    :cond_10
    invoke-direct {p0, v1, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v8

    .line 333
    .local v8, "indexType":I
    if-ne v8, v6, :cond_11

    .line 334
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v9

    if-nez v9, :cond_11

    .line 338
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 341
    :cond_11
    invoke-direct {p0, v3, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v4

    .line 342
    .local v4, "rValueType":I
    if-ne v4, v6, :cond_12

    .line 343
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v6

    if-nez v6, :cond_12

    .line 344
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 345
    new-instance v6, Lorg/mozilla/javascript/Node;

    invoke-direct {v6, v2, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 348
    :cond_12
    return v5

    .line 352
    .end local v0    # "arrayBase":Lorg/mozilla/javascript/Node;
    .end local v1    # "arrayIndex":Lorg/mozilla/javascript/Node;
    .end local v3    # "rValue":Lorg/mozilla/javascript/Node;
    .end local v4    # "rValueType":I
    .end local v7    # "baseType":I
    .end local v8    # "indexType":I
    :sswitch_7
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 353
    .restart local v0    # "arrayBase":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 354
    .restart local v1    # "arrayIndex":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 355
    .restart local v7    # "baseType":I
    if-ne v7, v6, :cond_13

    .line 356
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-nez v8, :cond_13

    .line 357
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 358
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v2, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v8}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 361
    :cond_13
    invoke-direct {p0, v1, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v2

    .line 362
    .local v2, "indexType":I
    if-ne v2, v6, :cond_14

    .line 363
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v6

    if-nez v6, :cond_14

    .line 367
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 370
    :cond_14
    return v5

    .line 309
    .end local v0    # "arrayBase":Lorg/mozilla/javascript/Node;
    .end local v1    # "arrayIndex":Lorg/mozilla/javascript/Node;
    .end local v2    # "indexType":I
    .end local v7    # "baseType":I
    :sswitch_8
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 310
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v1

    .line 311
    .local v1, "type":I
    if-ne v1, v6, :cond_15

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v2

    if-nez v2, :cond_15

    .line 312
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 313
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 314
    return v6

    .line 316
    :cond_15
    return v5

    .line 230
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "type":I
    :sswitch_9
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 231
    .local v0, "lChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 232
    .local v1, "rChild":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v2

    .line 233
    .local v2, "lType":I
    invoke-direct {p0, v1, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 235
    .local v7, "rType":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 236
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_16

    .line 237
    return v5

    .line 239
    :cond_16
    if-ne v7, v6, :cond_1b

    .line 240
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_2

    .line 243
    :cond_17
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_18

    .line 244
    if-ne v2, v6, :cond_1b

    .line 245
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_2

    .line 248
    :cond_18
    if-ne v2, v6, :cond_1a

    .line 249
    if-ne v7, v6, :cond_19

    .line 250
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 251
    return v6

    .line 253
    :cond_19
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_2

    .line 255
    :cond_1a
    if-ne v7, v6, :cond_1b

    .line 256
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 261
    :cond_1b
    :goto_2
    return v5

    .line 194
    .end local v0    # "lChild":Lorg/mozilla/javascript/Node;
    .end local v1    # "rChild":Lorg/mozilla/javascript/Node;
    .end local v2    # "lType":I
    .end local v7    # "rType":I
    :sswitch_a
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 195
    .restart local v0    # "lChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 196
    .restart local v1    # "rChild":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v2

    .line 197
    .restart local v2    # "lType":I
    invoke-direct {p0, v1, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 198
    .restart local v7    # "rType":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 199
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 201
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_1d

    .line 202
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_1c

    .line 203
    return v5

    .line 204
    :cond_1c
    if-ne v7, v6, :cond_21

    .line 205
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_3

    .line 207
    :cond_1d
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_1e

    .line 208
    if-ne v2, v6, :cond_21

    .line 209
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_3

    .line 212
    :cond_1e
    if-ne v2, v6, :cond_20

    .line 213
    if-ne v7, v6, :cond_1f

    .line 214
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_3

    .line 216
    :cond_1f
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_3

    .line 219
    :cond_20
    if-ne v7, v6, :cond_21

    .line 220
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 225
    :cond_21
    :goto_3
    return v5

    .line 275
    .end local v0    # "lChild":Lorg/mozilla/javascript/Node;
    .end local v1    # "rChild":Lorg/mozilla/javascript/Node;
    .end local v2    # "lType":I
    .end local v7    # "rType":I
    :sswitch_b
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 276
    .restart local v0    # "lChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 277
    .local v2, "rChild":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v3

    .line 278
    .local v3, "lType":I
    invoke-direct {p0, v2, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 279
    .restart local v7    # "rType":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 280
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 281
    if-ne v3, v6, :cond_24

    .line 282
    if-ne v7, v6, :cond_22

    .line 283
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 284
    return v6

    .line 286
    :cond_22
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-nez v8, :cond_23

    .line 287
    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 288
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v1, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v8}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 289
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 291
    :cond_23
    return v6

    .line 293
    :cond_24
    if-ne v7, v6, :cond_26

    .line 294
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-nez v8, :cond_25

    .line 295
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 296
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v1, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v8}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 297
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 299
    :cond_25
    return v6

    .line 302
    :cond_26
    const/4 v1, 0x3

    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_b
        0xa -> :sswitch_b
        0xb -> :sswitch_b
        0xe -> :sswitch_a
        0xf -> :sswitch_a
        0x10 -> :sswitch_a
        0x11 -> :sswitch_a
        0x12 -> :sswitch_b
        0x13 -> :sswitch_b
        0x15 -> :sswitch_9
        0x16 -> :sswitch_b
        0x17 -> :sswitch_b
        0x18 -> :sswitch_b
        0x19 -> :sswitch_b
        0x1b -> :sswitch_8
        0x1c -> :sswitch_8
        0x1d -> :sswitch_8
        0x24 -> :sswitch_7
        0x25 -> :sswitch_6
        0x26 -> :sswitch_5
        0x28 -> :sswitch_4
        0x37 -> :sswitch_3
        0x38 -> :sswitch_2
        0x4b -> :sswitch_b
        0x6e -> :sswitch_1
        0x6f -> :sswitch_1
        0x89 -> :sswitch_0
        0x90 -> :sswitch_6
        0xa0 -> :sswitch_2
    .end sparse-switch
.end method


# virtual methods
.method optimize(Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 3
    .param p1, "scriptOrFn"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 22
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v0

    .line 23
    .local v0, "functionCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_0

    .line 24
    invoke-static {p1, v1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;I)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v2

    .line 25
    .local v2, "f":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/optimizer/Optimizer;->optimizeFunction(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V

    .line 23
    .end local v2    # "f":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 27
    .end local v1    # "i":I
    :cond_0
    return-void
.end method
