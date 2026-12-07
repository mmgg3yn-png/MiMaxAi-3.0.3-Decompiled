.class Lorg/mozilla/javascript/optimizer/Block;
.super Ljava/lang/Object;
.source "Block.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    }
.end annotation


# static fields
.field static final DEBUG:Z = false

.field private static debug_blockCount:I


# instance fields
.field private itsBlockID:I

.field private itsEndNodeIndex:I

.field private itsLiveOnEntrySet:Ljava/util/BitSet;

.field private itsLiveOnExitSet:Ljava/util/BitSet;

.field private itsNotDefSet:Ljava/util/BitSet;

.field private itsPredecessors:[Lorg/mozilla/javascript/optimizer/Block;

.field private itsStartNodeIndex:I

.field private itsSuccessors:[Lorg/mozilla/javascript/optimizer/Block;

.field private itsUseBeforeDefSet:Ljava/util/BitSet;


# direct methods
.method constructor <init>(II)V
    .locals 0
    .param p1, "startNodeIndex"    # I
    .param p2, "endNodeIndex"    # I

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput p1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsStartNodeIndex:I

    .line 62
    iput p2, p0, Lorg/mozilla/javascript/optimizer/Block;->itsEndNodeIndex:I

    .line 63
    return-void
.end method

.method private static assignType([III)Z
    .locals 2
    .param p0, "varTypes"    # [I
    .param p1, "index"    # I
    .param p2, "type"    # I

    .line 338
    aget v0, p0, p1

    .line 339
    .local v0, "prev":I
    aget v1, p0, p1

    or-int/2addr v1, p2

    aput v1, p0, p1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static buildBlocks([Lorg/mozilla/javascript/Node;)[Lorg/mozilla/javascript/optimizer/Block;
    .locals 11
    .param p0, "statementNodes"    # [Lorg/mozilla/javascript/Node;

    .line 116
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 117
    .local v0, "theTargetBlocks":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/optimizer/Block$FatBlock;>;"
    new-instance v1, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v1}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    .line 120
    .local v1, "theBlocks":Lorg/mozilla/javascript/ObjArray;
    const/4 v2, 0x0

    .line 122
    .local v2, "beginNodeIndex":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, p0

    const/16 v5, 0x87

    if-ge v3, v4, :cond_3

    .line 123
    aget-object v4, p0, v3

    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    goto :goto_1

    .line 126
    :sswitch_0
    if-eq v3, v2, :cond_2

    .line 127
    add-int/lit8 v4, v3, -0x1

    invoke-static {v2, v4}, Lorg/mozilla/javascript/optimizer/Block;->newFatBlock(II)Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    move-result-object v4

    .line 128
    .local v4, "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    aget-object v6, p0, v2

    invoke-virtual {v6}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v6

    if-ne v6, v5, :cond_0

    .line 129
    aget-object v5, p0, v2

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    :cond_0
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 133
    move v2, v3

    .line 134
    .end local v4    # "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    goto :goto_1

    .line 141
    :sswitch_1
    invoke-static {v2, v3}, Lorg/mozilla/javascript/optimizer/Block;->newFatBlock(II)Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    move-result-object v4

    .line 142
    .restart local v4    # "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    aget-object v6, p0, v2

    invoke-virtual {v6}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v6

    if-ne v6, v5, :cond_1

    .line 143
    aget-object v5, p0, v2

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    :cond_1
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 147
    add-int/lit8 v2, v3, 0x1

    .line 122
    .end local v4    # "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 153
    .end local v3    # "i":I
    :cond_3
    array-length v3, p0

    if-eq v2, v3, :cond_5

    .line 154
    array-length v3, p0

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Lorg/mozilla/javascript/optimizer/Block;->newFatBlock(II)Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    move-result-object v3

    .line 155
    .local v3, "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    aget-object v4, p0, v2

    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-ne v4, v5, :cond_4

    .line 156
    aget-object v4, p0, v2

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    :cond_4
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 163
    .end local v3    # "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    :cond_5
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 164
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    check-cast v4, Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    .line 166
    .restart local v4    # "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    iget-object v5, v4, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->realBlock:Lorg/mozilla/javascript/optimizer/Block;

    iget v5, v5, Lorg/mozilla/javascript/optimizer/Block;->itsEndNodeIndex:I

    aget-object v5, p0, v5

    .line 167
    .local v5, "blockEndNode":Lorg/mozilla/javascript/Node;
    invoke-virtual {v5}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v6

    .line 169
    .local v6, "blockEndNodeType":I
    const/4 v7, 0x5

    if-eq v6, v7, :cond_6

    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    if-ge v3, v8, :cond_6

    .line 170
    add-int/lit8 v8, v3, 0x1

    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    check-cast v8, Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    .line 171
    .local v8, "fallThruTarget":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    invoke-virtual {v4, v8}, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->addSuccessor(Lorg/mozilla/javascript/optimizer/Block$FatBlock;)V

    .line 172
    invoke-virtual {v8, v4}, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->addPredecessor(Lorg/mozilla/javascript/optimizer/Block$FatBlock;)V

    .line 175
    .end local v8    # "fallThruTarget":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    :cond_6
    const/4 v8, 0x7

    const/4 v9, 0x6

    if-eq v6, v8, :cond_7

    if-eq v6, v9, :cond_7

    if-ne v6, v7, :cond_8

    .line 178
    :cond_7
    move-object v7, v5

    check-cast v7, Lorg/mozilla/javascript/ast/Jump;

    iget-object v7, v7, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 179
    .local v7, "target":Lorg/mozilla/javascript/Node;
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    .line 180
    .local v8, "branchTargetBlock":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    iget-object v10, v8, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->realBlock:Lorg/mozilla/javascript/optimizer/Block;

    invoke-virtual {v7, v9, v10}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 181
    invoke-virtual {v4, v8}, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->addSuccessor(Lorg/mozilla/javascript/optimizer/Block$FatBlock;)V

    .line 182
    invoke-virtual {v8, v4}, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->addPredecessor(Lorg/mozilla/javascript/optimizer/Block$FatBlock;)V

    .line 163
    .end local v4    # "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    .end local v5    # "blockEndNode":Lorg/mozilla/javascript/Node;
    .end local v6    # "blockEndNodeType":I
    .end local v7    # "target":Lorg/mozilla/javascript/Node;
    .end local v8    # "branchTargetBlock":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 186
    .end local v3    # "i":I
    :cond_9
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v3

    new-array v3, v3, [Lorg/mozilla/javascript/optimizer/Block;

    .line 188
    .local v3, "result":[Lorg/mozilla/javascript/optimizer/Block;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_a

    .line 189
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/ObjArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    check-cast v5, Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    .line 190
    .local v5, "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    iget-object v6, v5, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->realBlock:Lorg/mozilla/javascript/optimizer/Block;

    .line 191
    .local v6, "b":Lorg/mozilla/javascript/optimizer/Block;
    invoke-virtual {v5}, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->getSuccessors()[Lorg/mozilla/javascript/optimizer/Block;

    move-result-object v7

    iput-object v7, v6, Lorg/mozilla/javascript/optimizer/Block;->itsSuccessors:[Lorg/mozilla/javascript/optimizer/Block;

    .line 192
    invoke-virtual {v5}, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->getPredecessors()[Lorg/mozilla/javascript/optimizer/Block;

    move-result-object v7

    iput-object v7, v6, Lorg/mozilla/javascript/optimizer/Block;->itsPredecessors:[Lorg/mozilla/javascript/optimizer/Block;

    .line 193
    iput v4, v6, Lorg/mozilla/javascript/optimizer/Block;->itsBlockID:I

    .line 194
    aput-object v6, v3, v4

    .line 188
    .end local v5    # "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    .end local v6    # "b":Lorg/mozilla/javascript/optimizer/Block;
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 197
    .end local v4    # "i":I
    :cond_a
    return-object v3

    :sswitch_data_0
    .sparse-switch
        0x5 -> :sswitch_1
        0x6 -> :sswitch_1
        0x7 -> :sswitch_1
        0x87 -> :sswitch_0
    .end sparse-switch
.end method

.method private doReachedUseDataFlow()Z
    .locals 6

    .line 432
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Block;->itsLiveOnExitSet:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->clear()V

    .line 433
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Block;->itsSuccessors:[Lorg/mozilla/javascript/optimizer/Block;

    if-eqz v0, :cond_0

    .line 434
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Block;->itsSuccessors:[Lorg/mozilla/javascript/optimizer/Block;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 435
    .local v3, "itsSuccessor":Lorg/mozilla/javascript/optimizer/Block;
    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Block;->itsLiveOnExitSet:Ljava/util/BitSet;

    iget-object v5, v3, Lorg/mozilla/javascript/optimizer/Block;->itsLiveOnEntrySet:Ljava/util/BitSet;

    invoke-virtual {v4, v5}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    .line 434
    .end local v3    # "itsSuccessor":Lorg/mozilla/javascript/optimizer/Block;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 438
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Block;->itsLiveOnEntrySet:Ljava/util/BitSet;

    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsLiveOnExitSet:Ljava/util/BitSet;

    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Block;->itsUseBeforeDefSet:Ljava/util/BitSet;

    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Block;->itsNotDefSet:Ljava/util/BitSet;

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/optimizer/Block;->updateEntrySet(Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/BitSet;)Z

    move-result v0

    return v0
.end method

.method private doTypeFlow(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;[I)Z
    .locals 4
    .param p1, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .param p2, "statementNodes"    # [Lorg/mozilla/javascript/Node;
    .param p3, "varTypes"    # [I

    .line 606
    const/4 v0, 0x0

    .line 608
    .local v0, "changed":Z
    iget v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsStartNodeIndex:I

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/optimizer/Block;->itsEndNodeIndex:I

    if-gt v1, v2, :cond_1

    .line 609
    aget-object v2, p2, v1

    .line 610
    .local v2, "n":Lorg/mozilla/javascript/Node;
    if-eqz v2, :cond_0

    .line 611
    invoke-static {p1, v2, p3}, Lorg/mozilla/javascript/optimizer/Block;->findDefPoints(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)Z

    move-result v3

    or-int/2addr v0, v3

    .line 608
    .end local v2    # "n":Lorg/mozilla/javascript/Node;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 615
    .end local v1    # "i":I
    :cond_1
    return v0
.end method

.method private static findDefPoints(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)Z
    .locals 7
    .param p0, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .param p1, "n"    # Lorg/mozilla/javascript/Node;
    .param p2, "varTypes"    # [I

    .line 574
    const/4 v0, 0x0

    .line 575
    .local v0, "result":Z
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 576
    .local v1, "first":Lorg/mozilla/javascript/Node;
    move-object v2, v1

    .local v2, "next":Lorg/mozilla/javascript/Node;
    :goto_0
    if-eqz v2, :cond_0

    .line 577
    invoke-static {p0, v2, p2}, Lorg/mozilla/javascript/optimizer/Block;->findDefPoints(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)Z

    move-result v3

    or-int/2addr v0, v3

    .line 576
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    goto :goto_0

    .line 579
    .end local v2    # "next":Lorg/mozilla/javascript/Node;
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_1

    .line 582
    :sswitch_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x37

    if-ne v2, v3, :cond_3

    .line 584
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 585
    .local v2, "i":I
    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamAndVarConst()[Z

    move-result-object v3

    aget-boolean v3, v3, v2

    if-nez v3, :cond_1

    .line 586
    const/4 v3, 0x1

    invoke-static {p2, v2, v3}, Lorg/mozilla/javascript/optimizer/Block;->assignType([III)Z

    move-result v3

    or-int/2addr v0, v3

    .line 588
    .end local v2    # "i":I
    :cond_1
    goto :goto_1

    .line 593
    :sswitch_1
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 594
    .local v2, "rValue":Lorg/mozilla/javascript/Node;
    invoke-static {p0, v2, p2}, Lorg/mozilla/javascript/optimizer/Block;->findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I

    move-result v3

    .line 595
    .local v3, "theType":I
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v4

    .line 596
    .local v4, "i":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    const/16 v6, 0x38

    if-ne v5, v6, :cond_2

    iget-object v5, p0, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamAndVarConst()[Z

    move-result-object v5

    aget-boolean v5, v5, v4

    if-nez v5, :cond_3

    .line 597
    :cond_2
    invoke-static {p2, v4, v3}, Lorg/mozilla/javascript/optimizer/Block;->assignType([III)Z

    move-result v5

    or-int/2addr v0, v5

    .line 602
    .end local v2    # "rValue":Lorg/mozilla/javascript/Node;
    .end local v3    # "theType":I
    .end local v4    # "i":I
    :cond_3
    :goto_1
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x38 -> :sswitch_1
        0x6e -> :sswitch_0
        0x6f -> :sswitch_0
        0xa0 -> :sswitch_1
    .end sparse-switch
.end method

.method private static findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I
    .locals 5
    .param p0, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .param p1, "n"    # Lorg/mozilla/javascript/Node;
    .param p2, "varTypes"    # [I

    .line 459
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    sparse-switch v0, :sswitch_data_0

    .line 570
    return v2

    .line 497
    :sswitch_0
    return v2

    .line 563
    :sswitch_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 564
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-static {p0, v0, p2}, Lorg/mozilla/javascript/optimizer/Block;->findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I

    move-result v1

    .line 565
    .local v1, "lType":I
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-static {p0, v2, p2}, Lorg/mozilla/javascript/optimizer/Block;->findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I

    move-result v2

    .line 566
    .local v2, "rType":I
    or-int v3, v1, v2

    return v3

    .line 545
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "lType":I
    .end local v2    # "rType":I
    :sswitch_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 546
    .local v0, "ifTrue":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 547
    .local v1, "ifFalse":Lorg/mozilla/javascript/Node;
    invoke-static {p0, v0, p2}, Lorg/mozilla/javascript/optimizer/Block;->findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I

    move-result v2

    .line 548
    .local v2, "ifTrueType":I
    invoke-static {p0, v1, p2}, Lorg/mozilla/javascript/optimizer/Block;->findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I

    move-result v3

    .line 549
    .local v3, "ifFalseType":I
    or-int v4, v2, v3

    return v4

    .line 475
    .end local v0    # "ifTrue":Lorg/mozilla/javascript/Node;
    .end local v1    # "ifFalse":Lorg/mozilla/javascript/Node;
    .end local v2    # "ifTrueType":I
    .end local v3    # "ifFalseType":I
    :sswitch_3
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v0

    aget v0, p2, v0

    return v0

    .line 530
    :sswitch_4
    return v2

    .line 461
    :sswitch_5
    return v1

    .line 472
    :sswitch_6
    return v2

    .line 521
    :sswitch_7
    return v2

    .line 466
    :sswitch_8
    return v2

    .line 537
    :sswitch_9
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 538
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-static {p0, v0, p2}, Lorg/mozilla/javascript/optimizer/Block;->findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I

    move-result v1

    .line 539
    .local v1, "lType":I
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-static {p0, v2, p2}, Lorg/mozilla/javascript/optimizer/Block;->findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I

    move-result v2

    .line 540
    .local v2, "rType":I
    or-int v3, v1, v2

    return v3

    .line 515
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "lType":I
    .end local v2    # "rType":I
    :sswitch_a
    return v2

    .line 493
    :sswitch_b
    return v1

    .line 558
    :sswitch_c
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lorg/mozilla/javascript/optimizer/Block;->findExpressionType(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;[I)I

    move-result v0

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_c
        0x9 -> :sswitch_b
        0xa -> :sswitch_b
        0xb -> :sswitch_b
        0xc -> :sswitch_a
        0xd -> :sswitch_a
        0xe -> :sswitch_a
        0xf -> :sswitch_a
        0x10 -> :sswitch_a
        0x11 -> :sswitch_a
        0x12 -> :sswitch_b
        0x13 -> :sswitch_b
        0x14 -> :sswitch_b
        0x15 -> :sswitch_9
        0x16 -> :sswitch_b
        0x17 -> :sswitch_b
        0x18 -> :sswitch_b
        0x19 -> :sswitch_b
        0x1a -> :sswitch_a
        0x1b -> :sswitch_b
        0x1c -> :sswitch_b
        0x1d -> :sswitch_b
        0x1e -> :sswitch_8
        0x1f -> :sswitch_a
        0x20 -> :sswitch_7
        0x21 -> :sswitch_6
        0x23 -> :sswitch_c
        0x24 -> :sswitch_6
        0x25 -> :sswitch_c
        0x26 -> :sswitch_8
        0x27 -> :sswitch_6
        0x28 -> :sswitch_5
        0x29 -> :sswitch_7
        0x2a -> :sswitch_4
        0x2b -> :sswitch_6
        0x2c -> :sswitch_a
        0x2d -> :sswitch_a
        0x2e -> :sswitch_a
        0x2f -> :sswitch_a
        0x30 -> :sswitch_4
        0x34 -> :sswitch_a
        0x35 -> :sswitch_a
        0x37 -> :sswitch_3
        0x38 -> :sswitch_c
        0x42 -> :sswitch_4
        0x43 -> :sswitch_4
        0x46 -> :sswitch_a
        0x47 -> :sswitch_8
        0x4b -> :sswitch_b
        0x53 -> :sswitch_4
        0x5c -> :sswitch_c
        0x6a -> :sswitch_2
        0x6c -> :sswitch_1
        0x6d -> :sswitch_1
        0x6e -> :sswitch_b
        0x6f -> :sswitch_b
        0x82 -> :sswitch_0
        0x8d -> :sswitch_7
        0xa0 -> :sswitch_c
        0xa1 -> :sswitch_4
        0xaa -> :sswitch_4
    .end sparse-switch
.end method

.method private initLiveOnEntrySets(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;)V
    .locals 3
    .param p1, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .param p2, "statementNodes"    # [Lorg/mozilla/javascript/Node;

    .line 413
    invoke-virtual {p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarCount()I

    move-result v0

    .line 414
    .local v0, "listLength":I
    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1, v0}, Ljava/util/BitSet;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsUseBeforeDefSet:Ljava/util/BitSet;

    .line 415
    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1, v0}, Ljava/util/BitSet;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsNotDefSet:Ljava/util/BitSet;

    .line 416
    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1, v0}, Ljava/util/BitSet;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsLiveOnEntrySet:Ljava/util/BitSet;

    .line 417
    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1, v0}, Ljava/util/BitSet;-><init>(I)V

    iput-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsLiveOnExitSet:Ljava/util/BitSet;

    .line 418
    iget v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsStartNodeIndex:I

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/optimizer/Block;->itsEndNodeIndex:I

    if-gt v1, v2, :cond_0

    .line 419
    aget-object v2, p2, v1

    .line 420
    .local v2, "n":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, p1, v2}, Lorg/mozilla/javascript/optimizer/Block;->lookForVariableAccess(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;)V

    .line 418
    .end local v2    # "n":Lorg/mozilla/javascript/Node;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 422
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsNotDefSet:Ljava/util/BitSet;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/util/BitSet;->flip(II)V

    .line 423
    return-void
.end method

.method private lookForVariableAccess(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p1, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .param p2, "n"    # Lorg/mozilla/javascript/Node;

    .line 359
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 398
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .local v0, "child":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 364
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_0
    iget-object v0, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/ast/FunctionNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 365
    .local v0, "varIndex":I
    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsNotDefSet:Ljava/util/BitSet;

    invoke-virtual {v1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 366
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsUseBeforeDefSet:Ljava/util/BitSet;

    invoke-virtual {v1, v0}, Ljava/util/BitSet;->set(I)V

    .line 368
    .end local v0    # "varIndex":I
    :cond_0
    goto :goto_2

    .line 372
    :sswitch_1
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 373
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x37

    if-ne v1, v2, :cond_2

    .line 374
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v1

    .line 375
    .local v1, "varIndex":I
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Block;->itsNotDefSet:Ljava/util/BitSet;

    invoke-virtual {v2, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Block;->itsUseBeforeDefSet:Ljava/util/BitSet;

    invoke-virtual {v2, v1}, Ljava/util/BitSet;->set(I)V

    .line 376
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Block;->itsNotDefSet:Ljava/util/BitSet;

    invoke-virtual {v2, v1}, Ljava/util/BitSet;->set(I)V

    .line 377
    .end local v1    # "varIndex":I
    goto :goto_0

    .line 378
    :cond_2
    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/optimizer/Block;->lookForVariableAccess(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;)V

    .line 381
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    :goto_0
    goto :goto_2

    .line 385
    :sswitch_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 386
    .local v0, "lhs":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 387
    .local v1, "rhs":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/optimizer/Block;->lookForVariableAccess(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;)V

    .line 388
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Block;->itsNotDefSet:Ljava/util/BitSet;

    invoke-virtual {p1, p2}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 390
    .end local v0    # "lhs":Lorg/mozilla/javascript/Node;
    .end local v1    # "rhs":Lorg/mozilla/javascript/Node;
    goto :goto_2

    .line 393
    :sswitch_3
    invoke-virtual {p1, p2}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 394
    .local v0, "varIndex":I
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsNotDefSet:Ljava/util/BitSet;

    invoke-virtual {v1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsUseBeforeDefSet:Ljava/util/BitSet;

    invoke-virtual {v1, v0}, Ljava/util/BitSet;->set(I)V

    .line 396
    .end local v0    # "varIndex":I
    :cond_3
    goto :goto_2

    .line 399
    .local v0, "child":Lorg/mozilla/javascript/Node;
    :goto_1
    if-eqz v0, :cond_4

    .line 400
    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/optimizer/Block;->lookForVariableAccess(Lorg/mozilla/javascript/optimizer/OptFunctionNode;Lorg/mozilla/javascript/Node;)V

    .line 401
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    goto :goto_1

    .line 405
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    :cond_4
    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        0x37 -> :sswitch_3
        0x38 -> :sswitch_2
        0x6e -> :sswitch_1
        0x6f -> :sswitch_1
        0x8d -> :sswitch_0
        0xa0 -> :sswitch_2
    .end sparse-switch
.end method

.method private markAnyTypeVariables([I)V
    .locals 2
    .param p1, "varTypes"    # [I

    .line 343
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p1

    if-eq v0, v1, :cond_1

    .line 344
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Block;->itsLiveOnEntrySet:Ljava/util/BitSet;

    invoke-virtual {v1, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 345
    const/4 v1, 0x3

    invoke-static {p1, v0, v1}, Lorg/mozilla/javascript/optimizer/Block;->assignType([III)Z

    .line 343
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 348
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method private static newFatBlock(II)Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    .locals 2
    .param p0, "startNodeIndex"    # I
    .param p1, "endNodeIndex"    # I

    .line 201
    new-instance v0, Lorg/mozilla/javascript/optimizer/Block$FatBlock;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/optimizer/Block$FatBlock;-><init>(Lorg/mozilla/javascript/optimizer/Block$1;)V

    .line 202
    .local v0, "fb":Lorg/mozilla/javascript/optimizer/Block$FatBlock;
    new-instance v1, Lorg/mozilla/javascript/optimizer/Block;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/javascript/optimizer/Block;-><init>(II)V

    iput-object v1, v0, Lorg/mozilla/javascript/optimizer/Block$FatBlock;->realBlock:Lorg/mozilla/javascript/optimizer/Block;

    .line 203
    return-object v0
.end method

.method private printLiveOnEntrySet(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V
    .locals 0
    .param p1, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 628
    return-void
.end method

.method private static reachingDefDataFlow(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;[Lorg/mozilla/javascript/optimizer/Block;[I)V
    .locals 12
    .param p0, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .param p1, "statementNodes"    # [Lorg/mozilla/javascript/Node;
    .param p2, "theBlocks"    # [Lorg/mozilla/javascript/optimizer/Block;
    .param p3, "varTypes"    # [I

    .line 254
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v3, p2, v2

    .line 255
    .local v3, "theBlock":Lorg/mozilla/javascript/optimizer/Block;
    invoke-direct {v3, p0, p1}, Lorg/mozilla/javascript/optimizer/Block;->initLiveOnEntrySets(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;)V

    .line 254
    .end local v3    # "theBlock":Lorg/mozilla/javascript/optimizer/Block;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 262
    :cond_0
    array-length v0, p2

    new-array v0, v0, [Z

    .line 263
    .local v0, "visit":[Z
    array-length v2, p2

    new-array v2, v2, [Z

    .line 264
    .local v2, "doneOnce":[Z
    array-length v3, p2

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    .line 265
    .local v3, "vIndex":I
    const/4 v5, 0x0

    .line 266
    .local v5, "needRescan":Z
    aput-boolean v4, v0, v3

    .line 268
    :goto_1
    aget-boolean v6, v0, v3

    if-nez v6, :cond_1

    aget-boolean v6, v2, v3

    if-nez v6, :cond_3

    .line 269
    :cond_1
    aput-boolean v4, v2, v3

    .line 270
    aput-boolean v1, v0, v3

    .line 271
    aget-object v6, p2, v3

    invoke-direct {v6}, Lorg/mozilla/javascript/optimizer/Block;->doReachedUseDataFlow()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 272
    aget-object v6, p2, v3

    iget-object v6, v6, Lorg/mozilla/javascript/optimizer/Block;->itsPredecessors:[Lorg/mozilla/javascript/optimizer/Block;

    .line 273
    .local v6, "pred":[Lorg/mozilla/javascript/optimizer/Block;
    if-eqz v6, :cond_3

    .line 274
    array-length v7, v6

    move v8, v1

    :goto_2
    if-ge v8, v7, :cond_3

    aget-object v9, v6, v8

    .line 275
    .local v9, "block":Lorg/mozilla/javascript/optimizer/Block;
    iget v10, v9, Lorg/mozilla/javascript/optimizer/Block;->itsBlockID:I

    .line 276
    .local v10, "index":I
    aput-boolean v4, v0, v10

    .line 277
    if-le v10, v3, :cond_2

    move v11, v4

    goto :goto_3

    :cond_2
    move v11, v1

    :goto_3
    or-int/2addr v5, v11

    .line 274
    .end local v9    # "block":Lorg/mozilla/javascript/optimizer/Block;
    .end local v10    # "index":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 282
    .end local v6    # "pred":[Lorg/mozilla/javascript/optimizer/Block;
    :cond_3
    if-nez v3, :cond_5

    .line 283
    if-eqz v5, :cond_4

    .line 284
    array-length v6, p2

    add-int/lit8 v3, v6, -0x1

    .line 285
    const/4 v5, 0x0

    goto :goto_1

    .line 299
    :cond_4
    aget-object v1, p2, v1

    invoke-direct {v1, p3}, Lorg/mozilla/javascript/optimizer/Block;->markAnyTypeVariables([I)V

    .line 300
    return-void

    .line 290
    :cond_5
    add-int/lit8 v3, v3, -0x1

    goto :goto_1
.end method

.method static runFlowAnalyzes(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;)V
    .locals 7
    .param p0, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .param p1, "statementNodes"    # [Lorg/mozilla/javascript/Node;

    .line 66
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v0

    .line 67
    .local v0, "paramCount":I
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamAndVarCount()I

    move-result v1

    .line 68
    .local v1, "varCount":I
    new-array v2, v1, [I

    .line 70
    .local v2, "varTypes":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eq v3, v0, :cond_0

    .line 71
    const/4 v4, 0x3

    aput v4, v2, v3

    .line 70
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 75
    .end local v3    # "i":I
    :cond_0
    move v3, v0

    .restart local v3    # "i":I
    :goto_1
    if-eq v3, v1, :cond_1

    .line 76
    const/4 v4, 0x0

    aput v4, v2, v3

    .line 75
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 79
    .end local v3    # "i":I
    :cond_1
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Block;->buildBlocks([Lorg/mozilla/javascript/Node;)[Lorg/mozilla/javascript/optimizer/Block;

    move-result-object v3

    .line 93
    .local v3, "theBlocks":[Lorg/mozilla/javascript/optimizer/Block;
    invoke-static {p0, p1, v3, v2}, Lorg/mozilla/javascript/optimizer/Block;->reachingDefDataFlow(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;[Lorg/mozilla/javascript/optimizer/Block;[I)V

    .line 94
    invoke-static {p0, p1, v3, v2}, Lorg/mozilla/javascript/optimizer/Block;->typeFlow(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;[Lorg/mozilla/javascript/optimizer/Block;[I)V

    .line 107
    move v4, v0

    .local v4, "i":I
    :goto_2
    if-eq v4, v1, :cond_3

    .line 108
    aget v5, v2, v4

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    .line 109
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->setIsNumberVar(I)V

    .line 107
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 112
    .end local v4    # "i":I
    :cond_3
    return-void
.end method

.method private static toString([Lorg/mozilla/javascript/optimizer/Block;[Lorg/mozilla/javascript/Node;)Ljava/lang/String;
    .locals 1
    .param p0, "blockList"    # [Lorg/mozilla/javascript/optimizer/Block;
    .param p1, "statementNodes"    # [Lorg/mozilla/javascript/Node;

    .line 207
    const/4 v0, 0x0

    return-object v0
.end method

.method private static typeFlow(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;[Lorg/mozilla/javascript/optimizer/Block;[I)V
    .locals 12
    .param p0, "fn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .param p1, "statementNodes"    # [Lorg/mozilla/javascript/Node;
    .param p2, "theBlocks"    # [Lorg/mozilla/javascript/optimizer/Block;
    .param p3, "varTypes"    # [I

    .line 304
    array-length v0, p2

    new-array v0, v0, [Z

    .line 305
    .local v0, "visit":[Z
    array-length v1, p2

    new-array v1, v1, [Z

    .line 306
    .local v1, "doneOnce":[Z
    const/4 v2, 0x0

    .line 307
    .local v2, "vIndex":I
    const/4 v3, 0x0

    .line 308
    .local v3, "needRescan":Z
    const/4 v4, 0x1

    aput-boolean v4, v0, v2

    .line 310
    :goto_0
    aget-boolean v5, v0, v2

    if-nez v5, :cond_0

    aget-boolean v5, v1, v2

    if-nez v5, :cond_2

    .line 311
    :cond_0
    aput-boolean v4, v1, v2

    .line 312
    const/4 v5, 0x0

    aput-boolean v5, v0, v2

    .line 313
    aget-object v6, p2, v2

    invoke-direct {v6, p0, p1, p3}, Lorg/mozilla/javascript/optimizer/Block;->doTypeFlow(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;[I)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 314
    aget-object v6, p2, v2

    iget-object v6, v6, Lorg/mozilla/javascript/optimizer/Block;->itsSuccessors:[Lorg/mozilla/javascript/optimizer/Block;

    .line 315
    .local v6, "succ":[Lorg/mozilla/javascript/optimizer/Block;
    if-eqz v6, :cond_2

    .line 316
    array-length v7, v6

    move v8, v5

    :goto_1
    if-ge v8, v7, :cond_2

    aget-object v9, v6, v8

    .line 317
    .local v9, "block":Lorg/mozilla/javascript/optimizer/Block;
    iget v10, v9, Lorg/mozilla/javascript/optimizer/Block;->itsBlockID:I

    .line 318
    .local v10, "index":I
    aput-boolean v4, v0, v10

    .line 319
    if-ge v10, v2, :cond_1

    move v11, v4

    goto :goto_2

    :cond_1
    move v11, v5

    :goto_2
    or-int/2addr v3, v11

    .line 316
    .end local v9    # "block":Lorg/mozilla/javascript/optimizer/Block;
    .end local v10    # "index":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 324
    .end local v6    # "succ":[Lorg/mozilla/javascript/optimizer/Block;
    :cond_2
    array-length v5, p2

    sub-int/2addr v5, v4

    if-ne v2, v5, :cond_4

    .line 325
    if-eqz v3, :cond_3

    .line 326
    const/4 v2, 0x0

    .line 327
    const/4 v3, 0x0

    goto :goto_0

    .line 335
    :cond_3
    return-void

    .line 332
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private static updateEntrySet(Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/BitSet;)Z
    .locals 2
    .param p0, "entrySet"    # Ljava/util/BitSet;
    .param p1, "exitSet"    # Ljava/util/BitSet;
    .param p2, "useBeforeDef"    # Ljava/util/BitSet;
    .param p3, "notDef"    # Ljava/util/BitSet;

    .line 445
    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    .line 446
    .local v0, "card":I
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    .line 447
    invoke-virtual {p0, p3}, Ljava/util/BitSet;->and(Ljava/util/BitSet;)V

    .line 448
    invoke-virtual {p0, p2}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    .line 449
    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result v1

    if-eq v1, v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
