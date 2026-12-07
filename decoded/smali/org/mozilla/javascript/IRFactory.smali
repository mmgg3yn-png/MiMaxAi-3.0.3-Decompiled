.class public final Lorg/mozilla/javascript/IRFactory;
.super Ljava/lang/Object;
.source "IRFactory.java"


# static fields
.field private static final ALWAYS_FALSE_BOOLEAN:I = -0x1

.field private static final ALWAYS_TRUE_BOOLEAN:I = 0x1

.field private static final LOOP_DO_WHILE:I = 0x0

.field private static final LOOP_FOR:I = 0x2

.field private static final LOOP_WHILE:I = 0x1


# instance fields
.field private decompiler:Lorg/mozilla/javascript/Decompiler;

.field private parser:Lorg/mozilla/javascript/Parser;


# direct methods
.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 1
    .param p1, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 98
    invoke-virtual {p1}, Lorg/mozilla/javascript/CompilerEnvirons;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/IRFactory;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ErrorReporter;)V

    .line 99
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ErrorReporter;)V
    .locals 1
    .param p1, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "errorReporter"    # Lorg/mozilla/javascript/ErrorReporter;

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    new-instance v0, Lorg/mozilla/javascript/Decompiler;

    invoke-direct {v0}, Lorg/mozilla/javascript/Decompiler;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    .line 102
    new-instance v0, Lorg/mozilla/javascript/Parser;

    invoke-direct {v0, p1, p2}, Lorg/mozilla/javascript/Parser;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ErrorReporter;)V

    iput-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 103
    return-void
.end method

.method private static addSwitchCase(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p0, "switchBlock"    # Lorg/mozilla/javascript/Node;
    .param p1, "caseExpression"    # Lorg/mozilla/javascript/Node;
    .param p2, "statements"    # Lorg/mozilla/javascript/Node;

    .line 1483
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x85

    if-ne v0, v1, :cond_2

    .line 1484
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Jump;

    .line 1485
    .local v0, "switchNode":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Jump;->getType()I

    move-result v1

    const/16 v2, 0x76

    if-ne v1, v2, :cond_1

    .line 1487
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1488
    .local v1, "gotoTarget":Lorg/mozilla/javascript/Node;
    if-eqz p1, :cond_0

    .line 1489
    new-instance v2, Lorg/mozilla/javascript/ast/Jump;

    const/16 v3, 0x77

    invoke-direct {v2, v3, p1}, Lorg/mozilla/javascript/ast/Jump;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1490
    .local v2, "caseNode":Lorg/mozilla/javascript/ast/Jump;
    iput-object v1, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1491
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1492
    .end local v2    # "caseNode":Lorg/mozilla/javascript/ast/Jump;
    goto :goto_0

    .line 1493
    :cond_0
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/Jump;->setDefault(Lorg/mozilla/javascript/Node;)V

    .line 1495
    :goto_0
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1496
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1497
    return-void

    .line 1485
    .end local v1    # "gotoTarget":Lorg/mozilla/javascript/Node;
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1483
    .end local v0    # "switchNode":Lorg/mozilla/javascript/ast/Jump;
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private arrayCompTransformHelper(Lorg/mozilla/javascript/ast/ArrayComprehension;Ljava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 24
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ArrayComprehension;
    .param p2, "arrayName"    # Ljava/lang/String;

    .line 300
    move-object/from16 v9, p0

    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x56

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 301
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getLineno()I

    move-result v10

    .line 302
    .local v10, "lineno":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getResult()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {v9, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 304
    .local v0, "expr":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getLoops()Ljava/util/List;

    move-result-object v11

    .line 305
    .local v11, "loops":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    .line 308
    .local v12, "numLoops":I
    new-array v13, v12, [Lorg/mozilla/javascript/Node;

    .line 309
    .local v13, "iterators":[Lorg/mozilla/javascript/Node;
    new-array v14, v12, [Lorg/mozilla/javascript/Node;

    .line 311
    .local v14, "iteratedObjs":[Lorg/mozilla/javascript/Node;
    const/4 v1, 0x0

    move-object v15, v0

    .end local v0    # "expr":Lorg/mozilla/javascript/Node;
    .local v1, "i":I
    .local v15, "expr":Lorg/mozilla/javascript/Node;
    :goto_0
    const/16 v0, 0x5b

    const-string v2, " "

    const/16 v3, 0x5a

    const/4 v4, 0x0

    if-ge v1, v12, :cond_3

    .line 312
    invoke-interface {v11, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;

    .line 313
    .local v5, "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    iget-object v6, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 314
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x7b

    invoke-virtual {v2, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 315
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->isForEach()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 316
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v6, "each "

    invoke-virtual {v2, v6}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 318
    :cond_0
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 320
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->getIterator()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 321
    .local v2, "iter":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v6, 0x0

    .line 322
    .local v6, "name":Ljava/lang/String;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v7

    const/16 v8, 0x27

    if-ne v7, v8, :cond_1

    .line 323
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/AstNode;->getString()Ljava/lang/String;

    move-result-object v3

    .line 324
    .end local v6    # "name":Ljava/lang/String;
    .local v3, "name":Ljava/lang/String;
    iget-object v6, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v6, v3}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    goto :goto_1

    .line 327
    .end local v3    # "name":Ljava/lang/String;
    .restart local v6    # "name":Ljava/lang/String;
    :cond_1
    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 328
    iget-object v7, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v7, v7, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v6

    .line 329
    iget-object v7, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v7, v3, v6, v4}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 330
    iget-object v3, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 333
    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    const/16 v7, 0x5d

    invoke-direct {v9, v7, v2, v3}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 331
    const/16 v7, 0x5c

    invoke-static {v7, v3, v15}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    move-object v15, v3

    move-object v3, v6

    .line 336
    .end local v6    # "name":Ljava/lang/String;
    .restart local v3    # "name":Ljava/lang/String;
    :goto_1
    iget-object v6, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v6, v3}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 339
    .local v6, "init":Lorg/mozilla/javascript/Node;
    iget-object v7, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v8, 0x9d

    invoke-virtual {v7, v8, v3, v4}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 340
    aput-object v6, v13, v1

    .line 342
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->isForOf()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 343
    iget-object v4, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v7, "of "

    invoke-virtual {v4, v7}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    goto :goto_2

    .line 345
    :cond_2
    iget-object v4, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0x34

    invoke-virtual {v4, v7}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 347
    :goto_2
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->getIteratedObject()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-virtual {v9, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    aput-object v4, v14, v1

    .line 348
    iget-object v4, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 311
    .end local v2    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "name":Ljava/lang/String;
    .end local v5    # "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    .end local v6    # "init":Lorg/mozilla/javascript/Node;
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 352
    .end local v1    # "i":I
    :cond_3
    iget-object v1, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 355
    move-object/from16 v8, p2

    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    const-string v5, "push"

    const/4 v7, 0x0

    invoke-direct {v9, v1, v7, v5, v4}, Lorg/mozilla/javascript/IRFactory;->createPropertyGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 353
    const/16 v4, 0x26

    invoke-direct {v9, v4, v1}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 357
    .local v6, "call":Lorg/mozilla/javascript/Node;
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v4, 0x89

    invoke-direct {v1, v4, v6, v10}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    .line 359
    .local v1, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getFilter()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 360
    iget-object v4, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 361
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v4, 0x74

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 362
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 363
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getFilter()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-static {v2, v1, v7, v10}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 364
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 368
    :cond_4
    const/4 v0, 0x0

    .line 370
    .local v0, "pushed":I
    add-int/lit8 v2, v12, -0x1

    move-object/from16 v16, v1

    move v1, v0

    move v0, v2

    .local v0, "i":I
    .local v1, "pushed":I
    .local v16, "body":Lorg/mozilla/javascript/Node;
    :goto_3
    if-ltz v0, :cond_6

    .line 371
    :try_start_0
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;

    move-object/from16 v17, v2

    .line 372
    .local v17, "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    nop

    .line 375
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->getLineno()I

    move-result v2

    .line 373
    invoke-direct {v9, v7, v2}, Lorg/mozilla/javascript/IRFactory;->createLoopNode(Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v2

    move-object v5, v2

    .line 376
    .local v5, "loop":Lorg/mozilla/javascript/ast/Scope;
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 377
    add-int/lit8 v18, v1, 0x1

    .line 378
    .end local v1    # "pushed":I
    .local v18, "pushed":I
    :try_start_1
    aget-object v4, v13, v0

    aget-object v19, v14, v0

    .line 385
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->isForEach()Z

    move-result v20

    .line 386
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->isForOf()Z

    move-result v21
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 379
    const/16 v2, 0x9d

    move-object/from16 v1, p0

    move-object v3, v5

    move-object/from16 v22, v5

    .end local v5    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .local v22, "loop":Lorg/mozilla/javascript/ast/Scope;
    move-object/from16 v5, v19

    move-object/from16 v23, v6

    .end local v6    # "call":Lorg/mozilla/javascript/Node;
    .local v23, "call":Lorg/mozilla/javascript/Node;
    move-object/from16 v6, v16

    move-object/from16 v19, v7

    move/from16 v7, v20

    move/from16 v8, v21

    :try_start_2
    invoke-direct/range {v1 .. v8}, Lorg/mozilla/javascript/IRFactory;->createForIn(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;ZZ)Lorg/mozilla/javascript/Node;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v16, v1

    .line 370
    .end local v17    # "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    .end local v22    # "loop":Lorg/mozilla/javascript/ast/Scope;
    add-int/lit8 v0, v0, -0x1

    move-object/from16 v8, p2

    move/from16 v1, v18

    move-object/from16 v7, v19

    move-object/from16 v6, v23

    goto :goto_3

    .line 389
    .end local v0    # "i":I
    :catchall_0
    move-exception v0

    move/from16 v1, v18

    goto :goto_4

    .end local v23    # "call":Lorg/mozilla/javascript/Node;
    .restart local v6    # "call":Lorg/mozilla/javascript/Node;
    :catchall_1
    move-exception v0

    move-object/from16 v23, v6

    move/from16 v1, v18

    .end local v6    # "call":Lorg/mozilla/javascript/Node;
    .restart local v23    # "call":Lorg/mozilla/javascript/Node;
    goto :goto_4

    .end local v18    # "pushed":I
    .end local v23    # "call":Lorg/mozilla/javascript/Node;
    .restart local v1    # "pushed":I
    .restart local v6    # "call":Lorg/mozilla/javascript/Node;
    :catchall_2
    move-exception v0

    move-object/from16 v23, v6

    .end local v6    # "call":Lorg/mozilla/javascript/Node;
    .restart local v23    # "call":Lorg/mozilla/javascript/Node;
    :goto_4
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_5
    if-ge v2, v1, :cond_5

    .line 390
    iget-object v3, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 389
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 392
    .end local v2    # "i":I
    :cond_5
    throw v0

    .line 370
    .end local v23    # "call":Lorg/mozilla/javascript/Node;
    .restart local v0    # "i":I
    .restart local v6    # "call":Lorg/mozilla/javascript/Node;
    :cond_6
    move-object/from16 v23, v6

    .line 389
    .end local v0    # "i":I
    .end local v6    # "call":Lorg/mozilla/javascript/Node;
    .restart local v23    # "call":Lorg/mozilla/javascript/Node;
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_6
    if-ge v0, v1, :cond_7

    .line 390
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 389
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 392
    .end local v0    # "i":I
    :cond_7
    nop

    .line 394
    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x57

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 398
    move-object/from16 v2, v23

    .end local v23    # "call":Lorg/mozilla/javascript/Node;
    .local v2, "call":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2, v15}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 399
    return-object v16
.end method

.method private static closeSwitch(Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p0, "switchBlock"    # Lorg/mozilla/javascript/Node;

    .line 1500
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x85

    if-ne v0, v1, :cond_2

    .line 1501
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Jump;

    .line 1502
    .local v0, "switchNode":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Jump;->getType()I

    move-result v1

    const/16 v2, 0x76

    if-ne v1, v2, :cond_1

    .line 1504
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1507
    .local v1, "switchBreakTarget":Lorg/mozilla/javascript/Node;
    iput-object v1, v0, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1509
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Jump;->getDefault()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1510
    .local v2, "defaultTarget":Lorg/mozilla/javascript/Node;
    if-nez v2, :cond_0

    .line 1511
    move-object v2, v1

    .line 1514
    :cond_0
    const/4 v3, 0x5

    invoke-static {v3, v2}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v3

    invoke-virtual {p0, v3, v0}, Lorg/mozilla/javascript/Node;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1515
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1516
    return-void

    .line 1502
    .end local v1    # "switchBreakTarget":Lorg/mozilla/javascript/Node;
    .end local v2    # "defaultTarget":Lorg/mozilla/javascript/Node;
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1500
    .end local v0    # "switchNode":Lorg/mozilla/javascript/ast/Jump;
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 9
    .param p1, "assignType"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;

    .line 2295
    invoke-static {p2}, Lorg/mozilla/javascript/IRFactory;->makeReference(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 2296
    .local v0, "ref":Lorg/mozilla/javascript/Node;
    if-nez v0, :cond_3

    .line 2297
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x42

    if-eq v1, v2, :cond_1

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x43

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 2304
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.bad.assign.left"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2305
    return-object p3

    .line 2298
    :cond_1
    :goto_0
    const/16 v1, 0x5d

    if-eq p1, v1, :cond_2

    .line 2299
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.bad.destruct.op"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2300
    return-object p3

    .line 2302
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/4 v2, -0x1

    invoke-virtual {v1, v2, p2, p3}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1

    .line 2307
    :cond_3
    move-object p2, v0

    .line 2310
    packed-switch p1, :pswitch_data_0

    .line 2350
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 2347
    :pswitch_0
    const/16 v1, 0x4b

    .line 2348
    .local v1, "assignOp":I
    goto :goto_1

    .line 2344
    .end local v1    # "assignOp":I
    :pswitch_1
    const/16 v1, 0x19

    .line 2345
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2341
    .end local v1    # "assignOp":I
    :pswitch_2
    const/16 v1, 0x18

    .line 2342
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2338
    .end local v1    # "assignOp":I
    :pswitch_3
    const/16 v1, 0x17

    .line 2339
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2335
    .end local v1    # "assignOp":I
    :pswitch_4
    const/16 v1, 0x16

    .line 2336
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2332
    .end local v1    # "assignOp":I
    :pswitch_5
    const/16 v1, 0x15

    .line 2333
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2329
    .end local v1    # "assignOp":I
    :pswitch_6
    const/16 v1, 0x14

    .line 2330
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2326
    .end local v1    # "assignOp":I
    :pswitch_7
    const/16 v1, 0x13

    .line 2327
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2323
    .end local v1    # "assignOp":I
    :pswitch_8
    const/16 v1, 0x12

    .line 2324
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2320
    .end local v1    # "assignOp":I
    :pswitch_9
    const/16 v1, 0xb

    .line 2321
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2317
    .end local v1    # "assignOp":I
    :pswitch_a
    const/16 v1, 0xa

    .line 2318
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2314
    .end local v1    # "assignOp":I
    :pswitch_b
    const/16 v1, 0x9

    .line 2315
    .restart local v1    # "assignOp":I
    nop

    .line 2353
    :goto_1
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    .line 2354
    .local v2, "nodeType":I
    const/16 v3, 0x8e

    sparse-switch v2, :sswitch_data_0

    .line 2383
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 2375
    :sswitch_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 2376
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/Parser;->checkMutableReference(Lorg/mozilla/javascript/Node;)V

    .line 2377
    new-instance v4, Lorg/mozilla/javascript/Node;

    invoke-direct {v4, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v3, v4

    .line 2378
    .local v3, "opLeft":Lorg/mozilla/javascript/Node;
    new-instance v4, Lorg/mozilla/javascript/Node;

    invoke-direct {v4, v1, v3, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2379
    .local v4, "op":Lorg/mozilla/javascript/Node;
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v6, 0x92

    invoke-direct {v5, v6, v0, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v5

    .line 2357
    .end local v3    # "opLeft":Lorg/mozilla/javascript/Node;
    .end local v4    # "op":Lorg/mozilla/javascript/Node;
    :sswitch_1
    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-direct {v3, v1, p2, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2358
    .local v3, "op":Lorg/mozilla/javascript/Node;
    const/16 v4, 0x31

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 2359
    .local v4, "lvalueLeft":Lorg/mozilla/javascript/Node;
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v6, 0x8

    invoke-direct {v5, v6, v4, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v5

    .line 2364
    .end local v3    # "op":Lorg/mozilla/javascript/Node;
    .end local v4    # "lvalueLeft":Lorg/mozilla/javascript/Node;
    :sswitch_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 2365
    .local v4, "obj":Lorg/mozilla/javascript/Node;
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 2367
    .local v5, "id":Lorg/mozilla/javascript/Node;
    const/16 v6, 0x21

    if-ne v2, v6, :cond_4

    const/16 v6, 0x8f

    goto :goto_2

    :cond_4
    const/16 v6, 0x90

    .line 2369
    .local v6, "type":I
    :goto_2
    new-instance v7, Lorg/mozilla/javascript/Node;

    invoke-direct {v7, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v3, v7

    .line 2370
    .local v3, "opLeft":Lorg/mozilla/javascript/Node;
    new-instance v7, Lorg/mozilla/javascript/Node;

    invoke-direct {v7, v1, v3, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2371
    .local v7, "op":Lorg/mozilla/javascript/Node;
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v6, v4, v5, v7}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v8

    .line 2312
    .end local v1    # "assignOp":I
    .end local v2    # "nodeType":I
    .end local v3    # "opLeft":Lorg/mozilla/javascript/Node;
    .end local v4    # "obj":Lorg/mozilla/javascript/Node;
    .end local v5    # "id":Lorg/mozilla/javascript/Node;
    .end local v6    # "type":I
    .end local v7    # "op":Lorg/mozilla/javascript/Node;
    :pswitch_c
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, p2, p3}, Lorg/mozilla/javascript/Parser;->simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x5d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_2
        0x24 -> :sswitch_2
        0x27 -> :sswitch_1
        0x44 -> :sswitch_0
    .end sparse-switch
.end method

.method private static createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p0, "nodeType"    # I
    .param p1, "left"    # Lorg/mozilla/javascript/Node;
    .param p2, "right"    # Lorg/mozilla/javascript/Node;

    .line 2165
    const/4 v0, -0x1

    const/4 v1, 0x1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/16 v4, 0x1c

    const/16 v5, 0x28

    sparse-switch p0, :sswitch_data_0

    goto/16 :goto_3

    .line 2262
    :sswitch_0
    invoke-static {p1}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 2263
    .local v2, "leftStatus":I
    if-ne v2, v0, :cond_0

    .line 2265
    return-object p1

    .line 2266
    :cond_0
    if-ne v2, v1, :cond_f

    .line 2268
    return-object p2

    .line 2279
    .end local v2    # "leftStatus":I
    :sswitch_1
    invoke-static {p1}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 2280
    .restart local v2    # "leftStatus":I
    if-ne v2, v1, :cond_1

    .line 2282
    return-object p1

    .line 2283
    :cond_1
    if-ne v2, v0, :cond_f

    .line 2285
    return-object p2

    .line 2242
    .end local v2    # "leftStatus":I
    :sswitch_2
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_f

    .line 2243
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    .line 2244
    .local v0, "rd":D
    iget v6, p1, Lorg/mozilla/javascript/Node;->type:I

    if-ne v6, v5, :cond_2

    .line 2246
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    div-double/2addr v2, v0

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2247
    return-object p1

    .line 2248
    :cond_2
    cmpl-double v2, v0, v2

    if-nez v2, :cond_3

    .line 2251
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, v4, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v2

    .line 2253
    .end local v0    # "rd":D
    :cond_3
    goto/16 :goto_3

    .line 2220
    :sswitch_3
    iget v0, p1, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_6

    .line 2221
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    .line 2222
    .local v0, "ld":D
    iget v6, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v6, v5, :cond_4

    .line 2224
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    mul-double/2addr v2, v0

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2225
    return-object p1

    .line 2226
    :cond_4
    cmpl-double v2, v0, v2

    if-nez v2, :cond_5

    .line 2228
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, v4, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v2

    .line 2226
    .end local v0    # "ld":D
    :cond_5
    goto :goto_0

    .line 2230
    :cond_6
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_7

    .line 2231
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_f

    .line 2234
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-direct {v0, v4, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2230
    :cond_7
    :goto_0
    goto/16 :goto_3

    .line 2199
    :sswitch_4
    iget v0, p1, Lorg/mozilla/javascript/Node;->type:I

    const-wide/16 v1, 0x0

    if-ne v0, v5, :cond_a

    .line 2200
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v3

    .line 2201
    .local v3, "ld":D
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_8

    .line 2203
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    sub-double v0, v3, v0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2204
    return-object p1

    .line 2205
    :cond_8
    cmpl-double v0, v3, v1

    if-nez v0, :cond_9

    .line 2207
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x1d

    invoke-direct {v0, v1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2205
    .end local v3    # "ld":D
    :cond_9
    goto :goto_1

    .line 2209
    :cond_a
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_b

    .line 2210
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v5

    cmpl-double v0, v5, v1

    if-nez v0, :cond_f

    .line 2213
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-direct {v0, v4, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2209
    :cond_b
    :goto_1
    goto :goto_3

    .line 2168
    :sswitch_5
    iget v0, p1, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0xa

    const/16 v2, 0x29

    if-ne v0, v2, :cond_d

    .line 2170
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v2, :cond_c

    .line 2171
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v0

    .local v0, "s2":Ljava/lang/String;
    goto :goto_2

    .line 2172
    .end local v0    # "s2":Ljava/lang/String;
    :cond_c
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_f

    .line 2173
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->numberToString(DI)Ljava/lang/String;

    move-result-object v0

    .line 2177
    .restart local v0    # "s2":Ljava/lang/String;
    :goto_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 2178
    .local v1, "s1":Ljava/lang/String;
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->setString(Ljava/lang/String;)V

    .line 2179
    return-object p1

    .line 2180
    .end local v0    # "s2":Ljava/lang/String;
    .end local v1    # "s1":Ljava/lang/String;
    :cond_d
    iget v0, p1, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_f

    .line 2181
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_e

    .line 2182
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    add-double/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2183
    return-object p1

    .line 2184
    :cond_e
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v2, :cond_f

    .line 2186
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->numberToString(DI)Ljava/lang/String;

    move-result-object v0

    .line 2187
    .local v0, "s1":Ljava/lang/String;
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 2188
    .local v1, "s2":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lorg/mozilla/javascript/Node;->setString(Ljava/lang/String;)V

    .line 2189
    return-object p2

    .line 2291
    .end local v0    # "s1":Ljava/lang/String;
    .end local v1    # "s2":Ljava/lang/String;
    :cond_f
    :goto_3
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x15 -> :sswitch_5
        0x16 -> :sswitch_4
        0x17 -> :sswitch_3
        0x18 -> :sswitch_2
        0x6c -> :sswitch_1
        0x6d -> :sswitch_0
    .end sparse-switch
.end method

.method private createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "nodeType"    # I
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 2049
    const/4 v0, 0x0

    .line 2050
    .local v0, "type":I
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x27

    const-string v3, "eval"

    if-ne v1, v2, :cond_2

    .line 2051
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 2052
    .local v1, "name":Ljava/lang/String;
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2053
    const/4 v0, 0x1

    goto :goto_0

    .line 2054
    :cond_0
    const-string v2, "With"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2055
    const/4 v0, 0x2

    .line 2057
    .end local v1    # "name":Ljava/lang/String;
    :cond_1
    :goto_0
    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x21

    if-ne v1, v2, :cond_1

    .line 2058
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 2059
    .restart local v1    # "name":Ljava/lang/String;
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2060
    const/4 v0, 0x1

    .line 2063
    .end local v1    # "name":Ljava/lang/String;
    :cond_3
    :goto_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 2064
    .local v1, "node":Lorg/mozilla/javascript/Node;
    if-eqz v0, :cond_4

    .line 2066
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 2067
    const/16 v2, 0xa

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2069
    :cond_4
    return-object v1
.end method

.method private createCatch(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "varName"    # Lorg/mozilla/javascript/Node;
    .param p2, "catchCond"    # Lorg/mozilla/javascript/Node;
    .param p3, "stmts"    # Lorg/mozilla/javascript/Node;
    .param p4, "lineno"    # I

    .line 1536
    const/16 v0, 0x84

    if-nez p1, :cond_0

    .line 1537
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object p1, v1

    .line 1539
    :cond_0
    if-nez p2, :cond_1

    .line 1540
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object p2, v1

    .line 1542
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x80

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)V

    return-object v0
.end method

.method private static createCondExpr(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p0, "cond"    # Lorg/mozilla/javascript/Node;
    .param p1, "ifTrue"    # Lorg/mozilla/javascript/Node;
    .param p2, "ifFalse"    # Lorg/mozilla/javascript/Node;

    .line 1970
    invoke-static {p0}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 1971
    .local v0, "condStatus":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1972
    return-object p1

    .line 1973
    :cond_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 1974
    return-object p2

    .line 1976
    :cond_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x6a

    invoke-direct {v1, v2, p0, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v1
.end method

.method private createElementGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "target"    # Lorg/mozilla/javascript/Node;
    .param p2, "namespace"    # Ljava/lang/String;
    .param p3, "elem"    # Lorg/mozilla/javascript/Node;
    .param p4, "memberTypeFlags"    # I

    .line 2125
    if-nez p2, :cond_1

    if-nez p4, :cond_1

    .line 2128
    if-eqz p1, :cond_0

    .line 2129
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x24

    invoke-direct {v0, v1, p1, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2128
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 2131
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/IRFactory;->createMemberRefGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private static createExprStatementNoReturn(Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p0, "expr"    # Lorg/mozilla/javascript/Node;
    .param p1, "lineno"    # I

    .line 1519
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x89

    invoke-direct {v0, v1, p0, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    return-object v0
.end method

.method private static createFor(Lorg/mozilla/javascript/ast/Scope;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p0, "loop"    # Lorg/mozilla/javascript/ast/Scope;
    .param p1, "init"    # Lorg/mozilla/javascript/Node;
    .param p2, "test"    # Lorg/mozilla/javascript/Node;
    .param p3, "incr"    # Lorg/mozilla/javascript/Node;
    .param p4, "body"    # Lorg/mozilla/javascript/Node;

    .line 1604
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x9d

    if-ne v0, v1, :cond_0

    .line 1608
    invoke-static {p0}, Lorg/mozilla/javascript/ast/Scope;->splitScope(Lorg/mozilla/javascript/ast/Scope;)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 1609
    .local v0, "let":Lorg/mozilla/javascript/ast/Scope;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/Scope;->setType(I)Lorg/mozilla/javascript/Node;

    .line 1610
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Scope;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1611
    new-instance v6, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x84

    invoke-direct {v6, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    const/4 v3, 0x2

    move-object v2, p0

    move-object v4, p4

    move-object v5, p2

    move-object v7, p3

    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/Scope;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1612
    return-object v0

    .line 1614
    .end local v0    # "let":Lorg/mozilla/javascript/ast/Scope;
    :cond_0
    const/4 v3, 0x2

    move-object v2, p0

    move-object v4, p4

    move-object v5, p2

    move-object v6, p1

    move-object v7, p3

    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private createForIn(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;ZZ)Lorg/mozilla/javascript/Node;
    .locals 23
    .param p1, "declType"    # I
    .param p2, "loop"    # Lorg/mozilla/javascript/Node;
    .param p3, "lhs"    # Lorg/mozilla/javascript/Node;
    .param p4, "obj"    # Lorg/mozilla/javascript/Node;
    .param p5, "body"    # Lorg/mozilla/javascript/Node;
    .param p6, "isForEach"    # Z
    .param p7, "isForOf"    # Z

    .line 1676
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    const/4 v2, -0x1

    .line 1677
    .local v2, "destructuring":I
    const/4 v3, 0x0

    .line 1679
    .local v3, "destructuringLen":I
    invoke-virtual/range {p3 .. p3}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    .line 1680
    .local v4, "type":I
    const/4 v5, 0x0

    const-string v6, "msg.bad.for.in.lhs"

    const/16 v7, 0x9d

    const/16 v8, 0x42

    const/16 v9, 0x43

    const/16 v10, 0x7e

    if-eq v4, v10, :cond_3

    if-ne v4, v7, :cond_0

    goto :goto_1

    .line 1695
    :cond_0
    if-eq v4, v8, :cond_2

    if-ne v4, v9, :cond_1

    goto :goto_0

    .line 1702
    :cond_1
    invoke-static/range {p3 .. p3}, Lorg/mozilla/javascript/IRFactory;->makeReference(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 1703
    .local v8, "lvalue":Lorg/mozilla/javascript/Node;
    if-nez v8, :cond_8

    .line 1704
    iget-object v7, v0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1705
    return-object v5

    .line 1696
    .end local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    :cond_2
    :goto_0
    move v2, v4

    .line 1697
    move-object/from16 v8, p3

    .line 1698
    .restart local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x0

    .line 1699
    instance-of v5, v1, Lorg/mozilla/javascript/ast/ArrayLiteral;

    if-eqz v5, :cond_8

    .line 1700
    move-object v5, v1

    check-cast v5, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getDestructuringLength()I

    move-result v3

    goto :goto_4

    .line 1681
    .end local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    :cond_3
    :goto_1
    invoke-virtual/range {p3 .. p3}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 1682
    .local v11, "kid":Lorg/mozilla/javascript/Node;
    invoke-virtual {v11}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v12

    .line 1683
    .local v12, "kidType":I
    if-eq v12, v8, :cond_6

    if-ne v12, v9, :cond_4

    goto :goto_2

    .line 1689
    :cond_4
    const/16 v8, 0x27

    if-ne v12, v8, :cond_5

    .line 1690
    invoke-virtual {v11}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    move-object v8, v5

    .local v5, "lvalue":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .line 1692
    .end local v5    # "lvalue":Lorg/mozilla/javascript/Node;
    :cond_5
    iget-object v7, v0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1693
    return-object v5

    .line 1684
    :cond_6
    :goto_2
    move v2, v12

    move v4, v12

    .line 1685
    move-object v5, v11

    .line 1686
    .restart local v5    # "lvalue":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x0

    .line 1687
    instance-of v6, v11, Lorg/mozilla/javascript/ast/ArrayLiteral;

    if-eqz v6, :cond_7

    .line 1688
    move-object v6, v11

    check-cast v6, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getDestructuringLength()I

    move-result v3

    move-object v8, v5

    goto :goto_3

    .line 1687
    :cond_7
    move-object v8, v5

    .line 1695
    .end local v5    # "lvalue":Lorg/mozilla/javascript/Node;
    .end local v11    # "kid":Lorg/mozilla/javascript/Node;
    .end local v12    # "kidType":I
    .restart local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    :goto_3
    nop

    .line 1709
    :cond_8
    :goto_4
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v6, 0x91

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1710
    .local v5, "localBlock":Lorg/mozilla/javascript/Node;
    const/4 v6, -0x1

    if-eqz p6, :cond_9

    const/16 v11, 0x3b

    goto :goto_5

    :cond_9
    if-eqz p7, :cond_a

    const/16 v11, 0x3d

    goto :goto_5

    :cond_a
    if-eq v2, v6, :cond_b

    const/16 v11, 0x3c

    goto :goto_5

    :cond_b
    const/16 v11, 0x3a

    .line 1718
    .local v11, "initType":I
    :goto_5
    new-instance v12, Lorg/mozilla/javascript/Node;

    move-object/from16 v13, p4

    invoke-direct {v12, v11, v13}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1719
    .local v12, "init":Lorg/mozilla/javascript/Node;
    const/4 v14, 0x3

    invoke-virtual {v12, v14, v5}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1720
    new-instance v15, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x3e

    invoke-direct {v15, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v7, v15

    .line 1721
    .local v7, "cond":Lorg/mozilla/javascript/Node;
    invoke-virtual {v7, v14, v5}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1722
    new-instance v15, Lorg/mozilla/javascript/Node;

    const/16 v10, 0x3f

    invoke-direct {v15, v10}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v10, v15

    .line 1723
    .local v10, "id":Lorg/mozilla/javascript/Node;
    invoke-virtual {v10, v14, v5}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1725
    new-instance v14, Lorg/mozilla/javascript/Node;

    const/16 v15, 0x85

    invoke-direct {v14, v15}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1727
    .local v14, "newBody":Lorg/mozilla/javascript/Node;
    if-eq v2, v6, :cond_f

    .line 1728
    iget-object v6, v0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    move/from16 v15, p1

    invoke-virtual {v6, v15, v8, v10}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 1729
    .local v6, "assign":Lorg/mozilla/javascript/Node;
    if-nez p6, :cond_e

    if-nez p7, :cond_e

    if-eq v2, v9, :cond_d

    const/4 v9, 0x2

    if-eq v3, v9, :cond_c

    goto :goto_6

    :cond_c
    move/from16 v22, v2

    goto :goto_7

    .line 1734
    :cond_d
    :goto_6
    iget-object v9, v0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    move/from16 v22, v2

    .end local v2    # "destructuring":I
    .local v22, "destructuring":I
    const-string v2, "msg.bad.for.in.destruct"

    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_7

    .line 1729
    .end local v22    # "destructuring":I
    .restart local v2    # "destructuring":I
    :cond_e
    move/from16 v22, v2

    .end local v2    # "destructuring":I
    .restart local v22    # "destructuring":I
    goto :goto_7

    .line 1737
    .end local v6    # "assign":Lorg/mozilla/javascript/Node;
    .end local v22    # "destructuring":I
    .restart local v2    # "destructuring":I
    :cond_f
    move/from16 v15, p1

    move/from16 v22, v2

    .end local v2    # "destructuring":I
    .restart local v22    # "destructuring":I
    iget-object v2, v0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v8, v10}, Lorg/mozilla/javascript/Parser;->simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 1739
    .restart local v6    # "assign":Lorg/mozilla/javascript/Node;
    :goto_7
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v9, 0x89

    invoke-direct {v2, v9, v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v14, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1740
    move-object/from16 v2, p5

    invoke-virtual {v14, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1742
    move-object/from16 v16, p2

    check-cast v16, Lorg/mozilla/javascript/ast/Jump;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v17, 0x1

    move-object/from16 v18, v14

    move-object/from16 v19, v7

    invoke-static/range {v16 .. v21}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v9

    .line 1743
    .end local p2    # "loop":Lorg/mozilla/javascript/Node;
    .local v9, "loop":Lorg/mozilla/javascript/Node;
    invoke-virtual {v9, v12}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 1744
    const/16 v0, 0x7e

    if-eq v4, v0, :cond_10

    const/16 v0, 0x9d

    if-ne v4, v0, :cond_11

    :cond_10
    invoke-virtual {v9, v1}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 1745
    :cond_11
    invoke-virtual {v5, v9}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1747
    return-object v5
.end method

.method private static createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p0, "cond"    # Lorg/mozilla/javascript/Node;
    .param p1, "ifTrue"    # Lorg/mozilla/javascript/Node;
    .param p2, "ifFalse"    # Lorg/mozilla/javascript/Node;
    .param p3, "lineno"    # I

    .line 1937
    invoke-static {p0}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 1938
    .local v0, "condStatus":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1939
    return-object p1

    .line 1940
    :cond_0
    const/4 v1, -0x1

    const/16 v2, 0x85

    if-ne v0, v1, :cond_2

    .line 1941
    if-eqz p2, :cond_1

    .line 1942
    return-object p2

    .line 1945
    :cond_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v2, p3}, Lorg/mozilla/javascript/Node;-><init>(II)V

    return-object v1

    .line 1948
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v2, p3}, Lorg/mozilla/javascript/Node;-><init>(II)V

    .line 1949
    .local v1, "result":Lorg/mozilla/javascript/Node;
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1950
    .local v2, "ifNotTarget":Lorg/mozilla/javascript/Node;
    new-instance v3, Lorg/mozilla/javascript/ast/Jump;

    const/4 v4, 0x7

    invoke-direct {v3, v4, p0}, Lorg/mozilla/javascript/ast/Jump;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1951
    .local v3, "IFNE":Lorg/mozilla/javascript/ast/Jump;
    iput-object v2, v3, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1953
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1954
    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/Node;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1956
    if-eqz p2, :cond_3

    .line 1957
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1958
    .local v4, "endTarget":Lorg/mozilla/javascript/Node;
    const/4 v5, 0x5

    invoke-static {v5, v4}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1959
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1960
    invoke-virtual {v1, p2}, Lorg/mozilla/javascript/Node;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1961
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1962
    .end local v4    # "endTarget":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 1963
    :cond_3
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1966
    :goto_0
    return-object v1
.end method

.method private static createIncDec(IZLorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p0, "nodeType"    # I
    .param p1, "post"    # Z
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 2073
    invoke-static {p2}, Lorg/mozilla/javascript/IRFactory;->makeReference(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object p2

    .line 2074
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 2076
    .local v0, "childType":I
    sparse-switch v0, :sswitch_data_0

    .line 2094
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 2082
    :sswitch_0
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, p0, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 2083
    .local v1, "n":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x0

    .line 2084
    .local v2, "incrDecrMask":I
    const/16 v3, 0x6f

    if-ne p0, v3, :cond_0

    .line 2085
    or-int/lit8 v2, v2, 0x1

    .line 2087
    :cond_0
    if-eqz p1, :cond_1

    .line 2088
    or-int/lit8 v2, v2, 0x2

    .line 2090
    :cond_1
    const/16 v3, 0xd

    invoke-virtual {v1, v3, v2}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2091
    return-object v1

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_0
        0x24 -> :sswitch_0
        0x27 -> :sswitch_0
        0x44 -> :sswitch_0
    .end sparse-switch
.end method

.method private static createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 10
    .param p0, "loop"    # Lorg/mozilla/javascript/ast/Jump;
    .param p1, "loopType"    # I
    .param p2, "body"    # Lorg/mozilla/javascript/Node;
    .param p3, "cond"    # Lorg/mozilla/javascript/Node;
    .param p4, "init"    # Lorg/mozilla/javascript/Node;
    .param p5, "incr"    # Lorg/mozilla/javascript/Node;

    .line 1619
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1620
    .local v0, "bodyTarget":Lorg/mozilla/javascript/Node;
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1621
    .local v1, "condTarget":Lorg/mozilla/javascript/Node;
    const/16 v2, 0x84

    const/4 v3, 0x2

    if-ne p1, v3, :cond_0

    invoke-virtual {p3}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-ne v4, v2, :cond_0

    .line 1622
    new-instance v4, Lorg/mozilla/javascript/Node;

    const/16 v5, 0x2d

    invoke-direct {v4, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object p3, v4

    .line 1624
    :cond_0
    new-instance v4, Lorg/mozilla/javascript/ast/Jump;

    const/4 v5, 0x6

    invoke-direct {v4, v5, p3}, Lorg/mozilla/javascript/ast/Jump;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1625
    .local v4, "IFEQ":Lorg/mozilla/javascript/ast/Jump;
    iput-object v0, v4, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1626
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 1628
    .local v5, "breakTarget":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1629
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/ast/Jump;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1630
    const/4 v6, 0x1

    if-eq p1, v6, :cond_1

    if-ne p1, v3, :cond_2

    .line 1632
    :cond_1
    new-instance v7, Lorg/mozilla/javascript/Node;

    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/Jump;->getLineno()I

    move-result v8

    invoke-direct {v7, v2, v8}, Lorg/mozilla/javascript/Node;-><init>(II)V

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/ast/Jump;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1634
    :cond_2
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1635
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1636
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1638
    iput-object v5, p0, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1639
    move-object v7, v1

    .line 1641
    .local v7, "continueTarget":Lorg/mozilla/javascript/Node;
    if-eq p1, v6, :cond_3

    if-ne p1, v3, :cond_7

    .line 1643
    :cond_3
    const/4 v6, 0x5

    invoke-static {v6, v1}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v6

    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/ast/Jump;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 1645
    if-ne p1, v3, :cond_7

    .line 1646
    invoke-virtual {p4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    .line 1647
    .local v3, "initType":I
    const/16 v6, 0x89

    if-eq v3, v2, :cond_5

    .line 1648
    const/16 v8, 0x7e

    if-eq v3, v8, :cond_4

    const/16 v8, 0x9d

    if-eq v3, v8, :cond_4

    .line 1649
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v6, p4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object p4, v8

    .line 1651
    :cond_4
    invoke-virtual {p0, p4}, Lorg/mozilla/javascript/ast/Jump;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 1653
    :cond_5
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 1654
    .local v8, "incrTarget":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v8, p2}, Lorg/mozilla/javascript/ast/Jump;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1655
    invoke-virtual {p5}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v9

    if-eq v9, v2, :cond_6

    .line 1656
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, v6, p5}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object p5, v2

    .line 1657
    invoke-virtual {p0, p5, v8}, Lorg/mozilla/javascript/ast/Jump;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1659
    :cond_6
    move-object v7, v8

    .line 1663
    .end local v3    # "initType":I
    .end local v8    # "incrTarget":Lorg/mozilla/javascript/Node;
    :cond_7
    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/ast/Jump;->setContinue(Lorg/mozilla/javascript/Node;)V

    .line 1664
    return-object p0
.end method

.method private createLoopNode(Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/ast/Scope;
    .locals 2
    .param p1, "loopLabel"    # Lorg/mozilla/javascript/Node;
    .param p2, "lineno"    # I

    .line 1596
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v1, 0x88

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/javascript/Parser;->createScopeNode(II)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 1597
    .local v0, "result":Lorg/mozilla/javascript/ast/Scope;
    if-eqz p1, :cond_0

    .line 1598
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/Jump;->setLoop(Lorg/mozilla/javascript/ast/Jump;)V

    .line 1600
    :cond_0
    return-object v0
.end method

.method private createMemberRefGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "target"    # Lorg/mozilla/javascript/Node;
    .param p2, "namespace"    # Ljava/lang/String;
    .param p3, "elem"    # Lorg/mozilla/javascript/Node;
    .param p4, "memberTypeFlags"    # I

    .line 2135
    const/4 v0, 0x0

    .line 2136
    .local v0, "nsNode":Lorg/mozilla/javascript/Node;
    if-eqz p2, :cond_1

    .line 2138
    const-string v1, "*"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2139
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x2a

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v0, v1

    goto :goto_0

    .line 2141
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, p2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 2145
    :cond_1
    :goto_0
    if-nez p1, :cond_3

    .line 2146
    if-nez p2, :cond_2

    .line 2147
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x51

    invoke-direct {v1, v2, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .local v1, "ref":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 2149
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x52

    invoke-direct {v1, v2, v0, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .restart local v1    # "ref":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 2152
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    :cond_3
    if-nez p2, :cond_4

    .line 2153
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x4f

    invoke-direct {v1, v2, p1, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .restart local v1    # "ref":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 2155
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    :cond_4
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x50

    invoke-direct {v1, v2, p1, v0, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2158
    .restart local v1    # "ref":Lorg/mozilla/javascript/Node;
    :goto_1
    if-eqz p4, :cond_5

    .line 2159
    const/16 v2, 0x10

    invoke-virtual {v1, v2, p4}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2161
    :cond_5
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x44

    invoke-direct {v2, v3, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v2
.end method

.method private createPropertyGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "target"    # Lorg/mozilla/javascript/Node;
    .param p2, "namespace"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "memberTypeFlags"    # I

    .line 2099
    if-nez p2, :cond_2

    if-nez p4, :cond_2

    .line 2100
    if-nez p1, :cond_0

    .line 2101
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p3}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 2103
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v1, 0x21

    invoke-virtual {v0, p3, v1}, Lorg/mozilla/javascript/Parser;->checkActivationName(Ljava/lang/String;I)V

    .line 2104
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptRuntime;->isSpecialProperty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2105
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x48

    invoke-direct {v0, v1, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 2106
    .local v0, "ref":Lorg/mozilla/javascript/Node;
    const/16 v1, 0x11

    invoke-virtual {v0, v1, p3}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 2107
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x44

    invoke-direct {v1, v2, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v1

    .line 2109
    .end local v0    # "ref":Lorg/mozilla/javascript/Node;
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-static {p3}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-direct {v0, v1, p1, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2111
    :cond_2
    invoke-static {p3}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 2112
    .local v0, "elem":Lorg/mozilla/javascript/Node;
    or-int/lit8 p4, p4, 0x1

    .line 2113
    invoke-direct {p0, p1, p2, v0, p4}, Lorg/mozilla/javascript/IRFactory;->createMemberRefGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1
.end method

.method private static createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "string"    # Ljava/lang/String;

    .line 1523
    invoke-static {p0}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private createTryCatchFinally(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 19
    .param p1, "tryBlock"    # Lorg/mozilla/javascript/Node;
    .param p2, "catchBlocks"    # Lorg/mozilla/javascript/Node;
    .param p3, "finallyBlock"    # Lorg/mozilla/javascript/Node;
    .param p4, "lineno"    # I

    .line 1766
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    const/16 v2, 0x85

    if-eqz v1, :cond_1

    .line 1768
    invoke-virtual/range {p3 .. p3}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    if-ne v3, v2, :cond_0

    invoke-virtual/range {p3 .. p3}, Lorg/mozilla/javascript/Node;->hasChildren()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 1771
    .local v3, "hasFinally":Z
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-ne v4, v2, :cond_2

    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/Node;->hasChildren()Z

    move-result v2

    if-nez v2, :cond_2

    if-nez v3, :cond_2

    .line 1772
    return-object v0

    .line 1775
    :cond_2
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Node;->hasChildren()Z

    move-result v2

    .line 1778
    .local v2, "hasCatch":Z
    if-nez v3, :cond_3

    if-nez v2, :cond_3

    .line 1780
    return-object v0

    .line 1783
    :cond_3
    new-instance v4, Lorg/mozilla/javascript/Node;

    const/16 v5, 0x91

    invoke-direct {v4, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1784
    .local v4, "handlerBlock":Lorg/mozilla/javascript/Node;
    new-instance v6, Lorg/mozilla/javascript/ast/Jump;

    const/16 v7, 0x54

    move/from16 v8, p4

    invoke-direct {v6, v7, v0, v8}, Lorg/mozilla/javascript/ast/Jump;-><init>(ILorg/mozilla/javascript/Node;I)V

    .line 1785
    .local v6, "pn":Lorg/mozilla/javascript/ast/Jump;
    const/4 v7, 0x3

    invoke-virtual {v6, v7, v4}, Lorg/mozilla/javascript/ast/Jump;->putProp(ILjava/lang/Object;)V

    .line 1787
    const/4 v9, 0x5

    if-eqz v2, :cond_7

    .line 1789
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1790
    .local v10, "endCatch":Lorg/mozilla/javascript/Node;
    invoke-static {v9, v10}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v11

    invoke-virtual {v6, v11}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1793
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 1794
    .local v11, "catchTarget":Lorg/mozilla/javascript/Node;
    iput-object v11, v6, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1796
    invoke-virtual {v6, v11}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1846
    new-instance v12, Lorg/mozilla/javascript/Node;

    invoke-direct {v12, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v5, v12

    .line 1849
    .local v5, "catchScopeBlock":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 1850
    .local v12, "cb":Lorg/mozilla/javascript/Node;
    const/4 v13, 0x0

    .line 1851
    .local v13, "hasDefault":Z
    const/4 v14, 0x0

    .line 1852
    .local v14, "scopeIndex":I
    :goto_1
    if-eqz v12, :cond_5

    .line 1853
    invoke-virtual {v12}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v15

    .line 1855
    .local v15, "catchLineNo":I
    invoke-virtual {v12}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v9

    .line 1856
    .local v9, "name":Lorg/mozilla/javascript/Node;
    invoke-virtual {v9}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 1857
    .local v7, "cond":Lorg/mozilla/javascript/Node;
    invoke-virtual {v7}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1858
    .local v0, "catchStatement":Lorg/mozilla/javascript/Node;
    invoke-virtual {v12, v9}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1859
    invoke-virtual {v12, v7}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1860
    invoke-virtual {v12, v0}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1866
    move/from16 v16, v2

    .end local v2    # "hasCatch":Z
    .local v16, "hasCatch":Z
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/4 v8, 0x3

    invoke-direct {v2, v8}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1867
    const/4 v2, 0x5

    invoke-static {v2, v10}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v8

    invoke-virtual {v0, v8}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1871
    invoke-virtual {v7}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v8, 0x84

    if-ne v2, v8, :cond_4

    .line 1872
    move-object v2, v0

    .line 1873
    .local v2, "condStmt":Lorg/mozilla/javascript/Node;
    const/4 v8, 0x1

    move v13, v8

    .end local v13    # "hasDefault":Z
    .local v8, "hasDefault":Z
    goto :goto_2

    .line 1875
    .end local v2    # "condStmt":Lorg/mozilla/javascript/Node;
    .end local v8    # "hasDefault":Z
    .restart local v13    # "hasDefault":Z
    :cond_4
    const/4 v2, 0x0

    invoke-static {v7, v0, v2, v15}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1880
    .restart local v2    # "condStmt":Lorg/mozilla/javascript/Node;
    :goto_2
    new-instance v8, Lorg/mozilla/javascript/Node;

    move-object/from16 v17, v0

    .end local v0    # "catchStatement":Lorg/mozilla/javascript/Node;
    .local v17, "catchStatement":Lorg/mozilla/javascript/Node;
    const/16 v0, 0x39

    move-object/from16 v18, v7

    .end local v7    # "cond":Lorg/mozilla/javascript/Node;
    .local v18, "cond":Lorg/mozilla/javascript/Node;
    invoke-static {v4}, Lorg/mozilla/javascript/IRFactory;->createUseLocal(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-direct {v8, v0, v9, v7}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v0, v8

    .line 1881
    .local v0, "catchScope":Lorg/mozilla/javascript/Node;
    const/4 v7, 0x3

    invoke-virtual {v0, v7, v5}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1882
    const/16 v7, 0xe

    invoke-virtual {v0, v7, v14}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 1883
    invoke-virtual {v5, v0}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1886
    nop

    .line 1887
    invoke-static {v5}, Lorg/mozilla/javascript/IRFactory;->createUseLocal(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    move-object/from16 v8, p0

    invoke-direct {v8, v7, v2, v15}, Lorg/mozilla/javascript/IRFactory;->createWith(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 1886
    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1890
    invoke-virtual {v12}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 1891
    nop

    .end local v0    # "catchScope":Lorg/mozilla/javascript/Node;
    .end local v2    # "condStmt":Lorg/mozilla/javascript/Node;
    .end local v9    # "name":Lorg/mozilla/javascript/Node;
    .end local v15    # "catchLineNo":I
    .end local v17    # "catchStatement":Lorg/mozilla/javascript/Node;
    .end local v18    # "cond":Lorg/mozilla/javascript/Node;
    add-int/lit8 v14, v14, 0x1

    .line 1892
    move-object/from16 v0, p1

    move/from16 v8, p4

    move/from16 v2, v16

    const/4 v7, 0x3

    const/4 v9, 0x5

    goto :goto_1

    .line 1893
    .end local v16    # "hasCatch":Z
    .local v2, "hasCatch":Z
    :cond_5
    move-object/from16 v8, p0

    move/from16 v16, v2

    .end local v2    # "hasCatch":Z
    .restart local v16    # "hasCatch":Z
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1894
    if-nez v13, :cond_6

    .line 1896
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x33

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1897
    .local v0, "rethrow":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x3

    invoke-virtual {v0, v2, v4}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1898
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1901
    .end local v0    # "rethrow":Lorg/mozilla/javascript/Node;
    :cond_6
    invoke-virtual {v6, v10}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    goto :goto_3

    .line 1787
    .end local v5    # "catchScopeBlock":Lorg/mozilla/javascript/Node;
    .end local v10    # "endCatch":Lorg/mozilla/javascript/Node;
    .end local v11    # "catchTarget":Lorg/mozilla/javascript/Node;
    .end local v12    # "cb":Lorg/mozilla/javascript/Node;
    .end local v13    # "hasDefault":Z
    .end local v14    # "scopeIndex":I
    .end local v16    # "hasCatch":Z
    .restart local v2    # "hasCatch":Z
    :cond_7
    move-object/from16 v8, p0

    move/from16 v16, v2

    .line 1904
    .end local v2    # "hasCatch":Z
    .restart local v16    # "hasCatch":Z
    :goto_3
    if-eqz v3, :cond_8

    .line 1905
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1906
    .local v0, "finallyTarget":Lorg/mozilla/javascript/Node;
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/Jump;->setFinally(Lorg/mozilla/javascript/Node;)V

    .line 1909
    const/16 v2, 0x8b

    invoke-static {v2, v0}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1912
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1913
    .local v2, "finallyEnd":Lorg/mozilla/javascript/Node;
    const/4 v5, 0x5

    invoke-static {v5, v2}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v5

    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1915
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1916
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x81

    invoke-direct {v5, v7, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1917
    .local v5, "fBlock":Lorg/mozilla/javascript/Node;
    const/4 v7, 0x3

    invoke-virtual {v5, v7, v4}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1918
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1920
    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1922
    .end local v0    # "finallyTarget":Lorg/mozilla/javascript/Node;
    .end local v2    # "finallyEnd":Lorg/mozilla/javascript/Node;
    .end local v5    # "fBlock":Lorg/mozilla/javascript/Node;
    :cond_8
    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1923
    return-object v4
.end method

.method private static createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p0, "nodeType"    # I
    .param p1, "child"    # Lorg/mozilla/javascript/Node;

    .line 1980
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 1981
    .local v0, "childType":I
    const/16 v1, 0x2d

    const/16 v2, 0x27

    const/16 v3, 0x28

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_4

    .line 2008
    :pswitch_1
    if-ne v0, v2, :cond_7

    .line 2009
    const/16 v1, 0x8d

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2010
    return-object p1

    .line 1985
    :pswitch_2
    if-ne v0, v2, :cond_0

    .line 1988
    const/16 v1, 0x31

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 1989
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1990
    .local v1, "right":Lorg/mozilla/javascript/Node;
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, p0, p1, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v1, v2

    .line 1991
    .local v1, "n":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    :cond_0
    const/16 v2, 0x21

    if-eq v0, v2, :cond_3

    const/16 v2, 0x24

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 1997
    :cond_1
    const/16 v2, 0x44

    if-ne v0, v2, :cond_2

    .line 1998
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1999
    .local v1, "ref":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 2000
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x46

    invoke-direct {v2, v3, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object v1, v2

    .line 2001
    .local v1, "n":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 2003
    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    :cond_2
    new-instance v2, Lorg/mozilla/javascript/Node;

    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-direct {v3, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-direct {v2, p0, v3, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v1, v2

    .restart local v1    # "n":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 1992
    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    :cond_3
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1993
    .local v1, "left":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1994
    .local v2, "right":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1995
    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1996
    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-direct {v3, p0, v1, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v1, v3

    .line 1997
    .end local v2    # "right":Lorg/mozilla/javascript/Node;
    .local v1, "n":Lorg/mozilla/javascript/Node;
    nop

    .line 2005
    :goto_1
    return-object v1

    .line 2021
    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    :pswitch_3
    if-ne v0, v3, :cond_7

    .line 2022
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v1

    neg-double v1, v1

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2023
    return-object p1

    .line 2014
    :pswitch_4
    if-ne v0, v3, :cond_7

    .line 2015
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v1

    .line 2016
    .local v1, "value":I
    not-int v2, v1

    int-to-double v2, v2

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2017
    return-object p1

    .line 2028
    .end local v1    # "value":I
    :pswitch_5
    invoke-static {p1}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 2029
    .local v2, "status":I
    if-eqz v2, :cond_7

    .line 2031
    const/4 v3, 0x1

    if-ne v2, v3, :cond_4

    .line 2032
    const/16 v3, 0x2c

    .local v3, "type":I
    goto :goto_2

    .line 2034
    .end local v3    # "type":I
    :cond_4
    const/16 v3, 0x2d

    .line 2036
    .restart local v3    # "type":I
    :goto_2
    if-eq v0, v1, :cond_6

    const/16 v1, 0x2c

    if-ne v0, v1, :cond_5

    goto :goto_3

    .line 2040
    :cond_5
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    return-object v1

    .line 2037
    :cond_6
    :goto_3
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2038
    return-object p1

    .line 2045
    .end local v2    # "status":I
    .end local v3    # "type":I
    :cond_7
    :goto_4
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v1

    :pswitch_data_0
    .packed-switch 0x1a
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static createUseLocal(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p0, "localBlock"    # Lorg/mozilla/javascript/Node;

    .line 2387
    const/16 v0, 0x91

    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 2388
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x36

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 2389
    .local v0, "result":Lorg/mozilla/javascript/Node;
    const/4 v1, 0x3

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 2390
    return-object v0

    .line 2387
    .end local v0    # "result":Lorg/mozilla/javascript/Node;
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private createWith(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "obj"    # Lorg/mozilla/javascript/Node;
    .param p2, "body"    # Lorg/mozilla/javascript/Node;
    .param p3, "lineno"    # I

    .line 1927
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 1928
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x85

    invoke-direct {v0, v1, p3}, Lorg/mozilla/javascript/Node;-><init>(II)V

    .line 1929
    .local v0, "result":Lorg/mozilla/javascript/Node;
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1930
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x7f

    invoke-direct {v1, v2, p2, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    .line 1931
    .local v1, "bodyNode":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1932
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1933
    return-object v0
.end method

.method private genExprTransformHelper(Lorg/mozilla/javascript/ast/GeneratorExpression;)Lorg/mozilla/javascript/Node;
    .locals 24
    .param p1, "node"    # Lorg/mozilla/javascript/ast/GeneratorExpression;

    .line 741
    move-object/from16 v9, p0

    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 742
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLineno()I

    move-result v10

    .line 743
    .local v10, "lineno":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getResult()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {v9, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 745
    .local v0, "expr":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLoops()Ljava/util/List;

    move-result-object v11

    .line 746
    .local v11, "loops":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    .line 749
    .local v12, "numLoops":I
    new-array v13, v12, [Lorg/mozilla/javascript/Node;

    .line 750
    .local v13, "iterators":[Lorg/mozilla/javascript/Node;
    new-array v14, v12, [Lorg/mozilla/javascript/Node;

    .line 752
    .local v14, "iteratedObjs":[Lorg/mozilla/javascript/Node;
    const/4 v2, 0x0

    move-object v15, v0

    .end local v0    # "expr":Lorg/mozilla/javascript/Node;
    .local v2, "i":I
    .local v15, "expr":Lorg/mozilla/javascript/Node;
    :goto_0
    const-string v0, " "

    const/16 v8, 0x5b

    if-ge v2, v12, :cond_2

    .line 753
    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;

    .line 754
    .local v3, "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    iget-object v4, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 755
    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v4, 0x7b

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 756
    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 758
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->getIterator()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 759
    .local v0, "iter":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v4, 0x0

    .line 760
    .local v4, "name":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v5

    const/16 v6, 0x27

    const/4 v7, 0x0

    if-ne v5, v6, :cond_0

    .line 761
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getString()Ljava/lang/String;

    move-result-object v4

    .line 762
    iget-object v5, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v5, v4}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    goto :goto_1

    .line 765
    :cond_0
    invoke-virtual {v9, v0}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 766
    iget-object v5, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v4

    .line 767
    iget-object v5, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v1, v4, v7}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 768
    iget-object v5, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 771
    invoke-virtual {v5, v4}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    const/16 v6, 0x5d

    invoke-direct {v9, v6, v0, v5}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 769
    const/16 v6, 0x5c

    invoke-static {v6, v5, v15}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    move-object v15, v5

    .line 774
    :goto_1
    iget-object v5, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5, v4}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 777
    .local v5, "init":Lorg/mozilla/javascript/Node;
    iget-object v6, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v1, 0x9d

    invoke-virtual {v6, v1, v4, v7}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 778
    aput-object v5, v13, v2

    .line 780
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->isForOf()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 781
    iget-object v1, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v6, "of "

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    goto :goto_2

    .line 783
    :cond_1
    iget-object v1, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x34

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 785
    :goto_2
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->getIteratedObject()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {v9, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    aput-object v1, v14, v2

    .line 786
    iget-object v1, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 752
    .end local v0    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "init":Lorg/mozilla/javascript/Node;
    add-int/lit8 v2, v2, 0x1

    const/16 v1, 0x5a

    goto/16 :goto_0

    .line 790
    .end local v2    # "i":I
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x49

    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLineno()I

    move-result v3

    invoke-direct {v1, v2, v15, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    move-object v7, v1

    .line 792
    .local v7, "yield":Lorg/mozilla/javascript/Node;
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x89

    invoke-direct {v1, v2, v7, v10}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    .line 794
    .local v1, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getFilter()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    .line 795
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 796
    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x74

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 797
    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x5a

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 798
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getFilter()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {v9, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    invoke-static {v0, v1, v6, v10}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 799
    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v0, v8}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 803
    :cond_3
    const/4 v0, 0x0

    .line 805
    .local v0, "pushed":I
    add-int/lit8 v2, v12, -0x1

    move-object/from16 v16, v1

    move v1, v0

    move v0, v2

    .local v0, "i":I
    .local v1, "pushed":I
    .local v16, "body":Lorg/mozilla/javascript/Node;
    :goto_3
    if-ltz v0, :cond_5

    .line 806
    :try_start_0
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;

    move-object/from16 v17, v2

    .line 807
    .local v17, "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    nop

    .line 810
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->getLineno()I

    move-result v2

    .line 808
    invoke-direct {v9, v6, v2}, Lorg/mozilla/javascript/IRFactory;->createLoopNode(Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v2

    move-object v5, v2

    .line 811
    .local v5, "loop":Lorg/mozilla/javascript/ast/Scope;
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 812
    add-int/lit8 v18, v1, 0x1

    .line 813
    .end local v1    # "pushed":I
    .local v18, "pushed":I
    :try_start_1
    aget-object v4, v13, v0

    aget-object v19, v14, v0

    .line 820
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->isForEach()Z

    move-result v20

    .line 821
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->isForOf()Z

    move-result v21
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 814
    const/16 v2, 0x9d

    move-object/from16 v1, p0

    move-object v3, v5

    move-object/from16 v22, v5

    .end local v5    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .local v22, "loop":Lorg/mozilla/javascript/ast/Scope;
    move-object/from16 v5, v19

    move-object/from16 v19, v6

    move-object/from16 v6, v16

    move-object/from16 v23, v7

    .end local v7    # "yield":Lorg/mozilla/javascript/Node;
    .local v23, "yield":Lorg/mozilla/javascript/Node;
    move/from16 v7, v20

    move/from16 v20, v10

    move v10, v8

    .end local v10    # "lineno":I
    .local v20, "lineno":I
    move/from16 v8, v21

    :try_start_2
    invoke-direct/range {v1 .. v8}, Lorg/mozilla/javascript/IRFactory;->createForIn(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;ZZ)Lorg/mozilla/javascript/Node;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v16, v1

    .line 805
    .end local v17    # "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    .end local v22    # "loop":Lorg/mozilla/javascript/ast/Scope;
    add-int/lit8 v0, v0, -0x1

    move v8, v10

    move/from16 v1, v18

    move-object/from16 v6, v19

    move/from16 v10, v20

    move-object/from16 v7, v23

    goto :goto_3

    .line 824
    .end local v0    # "i":I
    :catchall_0
    move-exception v0

    move/from16 v1, v18

    goto :goto_4

    .end local v20    # "lineno":I
    .end local v23    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v7    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v10    # "lineno":I
    :catchall_1
    move-exception v0

    move-object/from16 v23, v7

    move/from16 v20, v10

    move/from16 v1, v18

    .end local v7    # "yield":Lorg/mozilla/javascript/Node;
    .end local v10    # "lineno":I
    .restart local v20    # "lineno":I
    .restart local v23    # "yield":Lorg/mozilla/javascript/Node;
    goto :goto_4

    .end local v18    # "pushed":I
    .end local v20    # "lineno":I
    .end local v23    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v1    # "pushed":I
    .restart local v7    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v10    # "lineno":I
    :catchall_2
    move-exception v0

    move-object/from16 v23, v7

    move/from16 v20, v10

    .end local v7    # "yield":Lorg/mozilla/javascript/Node;
    .end local v10    # "lineno":I
    .restart local v20    # "lineno":I
    .restart local v23    # "yield":Lorg/mozilla/javascript/Node;
    :goto_4
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_5
    if-ge v2, v1, :cond_4

    .line 825
    iget-object v3, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 824
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 827
    .end local v2    # "i":I
    :cond_4
    throw v0

    .line 805
    .end local v20    # "lineno":I
    .end local v23    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v0    # "i":I
    .restart local v7    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v10    # "lineno":I
    :cond_5
    move-object/from16 v23, v7

    move/from16 v20, v10

    move v10, v8

    .line 824
    .end local v0    # "i":I
    .end local v7    # "yield":Lorg/mozilla/javascript/Node;
    .end local v10    # "lineno":I
    .restart local v20    # "lineno":I
    .restart local v23    # "yield":Lorg/mozilla/javascript/Node;
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_6
    if-ge v0, v1, :cond_6

    .line 825
    iget-object v2, v9, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 824
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 827
    .end local v0    # "i":I
    :cond_6
    nop

    .line 829
    iget-object v0, v9, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v0, v10}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 831
    return-object v16
.end method

.method private getPropKey(Lorg/mozilla/javascript/Node;)Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # Lorg/mozilla/javascript/Node;

    .line 1010
    instance-of v0, p1, Lorg/mozilla/javascript/ast/Name;

    if-eqz v0, :cond_0

    .line 1011
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 1012
    .local v0, "s":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1013
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->getIndexObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1014
    .local v0, "key":Ljava/lang/Object;
    goto :goto_0

    .end local v0    # "key":Ljava/lang/Object;
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/ast/StringLiteral;

    if-eqz v0, :cond_1

    .line 1015
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 1016
    .local v0, "s":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Decompiler;->addString(Ljava/lang/String;)V

    .line 1017
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->getIndexObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1018
    .local v0, "key":Ljava/lang/Object;
    goto :goto_0

    .end local v0    # "key":Ljava/lang/Object;
    :cond_1
    instance-of v0, p1, Lorg/mozilla/javascript/ast/NumberLiteral;

    if-eqz v0, :cond_2

    .line 1019
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/NumberLiteral;->getNumber()D

    move-result-wide v0

    .line 1020
    .local v0, "n":D
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/Decompiler;->addNumber(D)V

    .line 1021
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->getIndexObject(D)Ljava/lang/Object;

    move-result-object v0

    .line 1022
    .local v0, "key":Ljava/lang/Object;
    nop

    .line 1025
    :goto_0
    return-object v0

    .line 1023
    .end local v0    # "key":Ljava/lang/Object;
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static initFunction(Lorg/mozilla/javascript/ast/FunctionNode;ILorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p0, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .param p1, "functionIndex"    # I
    .param p2, "statements"    # Lorg/mozilla/javascript/Node;
    .param p3, "functionType"    # I

    .line 1547
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionType(I)V

    .line 1548
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/ast/FunctionNode;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1550
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionCount()I

    move-result v0

    .line 1551
    .local v0, "functionCount":I
    if-eqz v0, :cond_0

    .line 1553
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRequiresActivation()V

    .line 1556
    :cond_0
    const/4 v1, 0x2

    const/16 v2, 0x71

    if-ne p3, v1, :cond_1

    .line 1557
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 1558
    .local v1, "name":Lorg/mozilla/javascript/ast/Name;
    if-eqz v1, :cond_1

    .line 1559
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v3

    if-eqz v3, :cond_1

    .line 1560
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->getSymbol(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Symbol;

    move-result-object v3

    if-nez v3, :cond_1

    .line 1568
    new-instance v3, Lorg/mozilla/javascript/ast/Symbol;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lorg/mozilla/javascript/ast/Symbol;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->putSymbol(Lorg/mozilla/javascript/ast/Symbol;)V

    .line 1569
    new-instance v3, Lorg/mozilla/javascript/Node;

    new-instance v4, Lorg/mozilla/javascript/Node;

    .line 1574
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x31

    invoke-static {v6, v5}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    new-instance v6, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x40

    invoke-direct {v6, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    const/16 v7, 0x8

    invoke-direct {v4, v7, v5, v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    const/16 v5, 0x89

    invoke-direct {v3, v5, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1576
    .local v3, "setFn":Lorg/mozilla/javascript/Node;
    invoke-virtual {p2, v3}, Lorg/mozilla/javascript/Node;->addChildrenToFront(Lorg/mozilla/javascript/Node;)V

    .line 1581
    .end local v1    # "name":Lorg/mozilla/javascript/ast/Name;
    .end local v3    # "setFn":Lorg/mozilla/javascript/Node;
    :cond_1
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1582
    .local v1, "lastStmt":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x4

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-eq v4, v3, :cond_3

    .line 1583
    :cond_2
    new-instance v4, Lorg/mozilla/javascript/Node;

    invoke-direct {v4, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-virtual {p2, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1586
    :cond_3
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1587
    .local v2, "result":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x1

    invoke-virtual {v2, v3, p1}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 1588
    return-object v2
.end method

.method private static isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I
    .locals 7
    .param p0, "node"    # Lorg/mozilla/javascript/Node;

    .line 2417
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    packed-switch v0, :pswitch_data_0

    .line 2432
    :pswitch_0
    const/4 v0, 0x0

    return v0

    .line 2422
    :pswitch_1
    return v1

    .line 2420
    :pswitch_2
    return v2

    .line 2425
    :pswitch_3
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v3

    .line 2426
    .local v3, "num":D
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v5, 0x0

    cmpl-double v0, v3, v5

    if-eqz v0, :cond_0

    .line 2427
    return v1

    .line 2429
    :cond_0
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;
    .locals 1
    .param p0, "type"    # I
    .param p1, "target"    # Lorg/mozilla/javascript/Node;

    .line 2394
    new-instance v0, Lorg/mozilla/javascript/ast/Jump;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/ast/Jump;-><init>(I)V

    .line 2395
    .local v0, "n":Lorg/mozilla/javascript/ast/Jump;
    iput-object p1, v0, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 2396
    return-object v0
.end method

.method private static makeReference(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p0, "node"    # Lorg/mozilla/javascript/Node;

    .line 2400
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 2401
    .local v0, "type":I
    sparse-switch v0, :sswitch_data_0

    .line 2412
    const/4 v1, 0x0

    return-object v1

    .line 2408
    :sswitch_0
    const/16 v1, 0x47

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2409
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x44

    invoke-direct {v1, v2, p0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v1

    .line 2406
    :sswitch_1
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_1
        0x24 -> :sswitch_1
        0x26 -> :sswitch_0
        0x27 -> :sswitch_1
        0x44 -> :sswitch_1
    .end sparse-switch
.end method

.method private transformArrayComp(Lorg/mozilla/javascript/ast/ArrayComprehension;)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ArrayComprehension;

    .line 276
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getLineno()I

    move-result v0

    .line 277
    .local v0, "lineno":I
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v2, 0xa1

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/javascript/Parser;->createScopeNode(II)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v1

    .line 278
    .local v1, "scopeNode":Lorg/mozilla/javascript/ast/Scope;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v2, v2, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v2

    .line 279
    .local v2, "arrayName":Ljava/lang/String;
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 281
    :try_start_0
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v4, 0x9d

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v2, v5}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 282
    new-instance v3, Lorg/mozilla/javascript/Node;

    const/16 v4, 0x85

    invoke-direct {v3, v4, v0}, Lorg/mozilla/javascript/Node;-><init>(II)V

    .line 283
    .local v3, "block":Lorg/mozilla/javascript/Node;
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const-string v5, "Array"

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    const/16 v5, 0x1e

    invoke-direct {p0, v5, v4}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 284
    .local v4, "newArray":Lorg/mozilla/javascript/Node;
    new-instance v5, Lorg/mozilla/javascript/Node;

    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 287
    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    const/16 v7, 0x5d

    invoke-direct {p0, v7, v6, v4}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    const/16 v7, 0x89

    invoke-direct {v5, v7, v6, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    .line 289
    .local v5, "init":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 290
    invoke-direct {p0, p1, v2}, Lorg/mozilla/javascript/IRFactory;->arrayCompTransformHelper(Lorg/mozilla/javascript/ast/ArrayComprehension;Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 291
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/Scope;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 292
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/ast/Scope;->addChildToBack(Lorg/mozilla/javascript/Node;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 293
    nop

    .line 295
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 293
    return-object v1

    .line 295
    .end local v3    # "block":Lorg/mozilla/javascript/Node;
    .end local v4    # "newArray":Lorg/mozilla/javascript/Node;
    .end local v5    # "init":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v3

    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 296
    throw v3
.end method

.method private transformArrayLiteral(Lorg/mozilla/javascript/ast/ArrayLiteral;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ArrayLiteral;

    .line 403
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->isDestructuring()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 404
    return-object p1

    .line 406
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x56

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 407
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getElements()Ljava/util/List;

    move-result-object v0

    .line 408
    .local v0, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x42

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 409
    .local v1, "array":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x0

    .line 410
    .local v2, "skipIndexes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 411
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/AstNode;

    .line 412
    .local v4, "elem":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v5

    const/16 v6, 0x84

    if-eq v5, v6, :cond_1

    .line 413
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    goto :goto_1

    .line 415
    :cond_1
    if-nez v2, :cond_2

    .line 416
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v5

    .line 418
    :cond_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v3, v5, :cond_3

    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x5c

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 410
    .end local v4    # "elem":Lorg/mozilla/javascript/ast/AstNode;
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 422
    .end local v3    # "i":I
    :cond_4
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v4, 0x57

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 423
    const/16 v3, 0x15

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getDestructuringLength()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 424
    if-eqz v2, :cond_6

    .line 425
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [I

    .line 426
    .local v3, "skips":[I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_5

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 427
    .end local v4    # "i":I
    :cond_5
    const/16 v4, 0xb

    invoke-virtual {v1, v4, v3}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 429
    .end local v3    # "skips":[I
    :cond_6
    return-object v1
.end method

.method private transformAssignment(Lorg/mozilla/javascript/ast/Assignment;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/ast/Assignment;

    .line 433
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 434
    .local v0, "right":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->removeParens(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 435
    .local v1, "left":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/javascript/IRFactory;->transformAssignmentLeft(Lorg/mozilla/javascript/ast/Assignment;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 437
    const/4 v2, 0x0

    .line 438
    .local v2, "target":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->isDestructuring(Lorg/mozilla/javascript/Node;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 439
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 440
    move-object v2, v1

    goto :goto_0

    .line 442
    :cond_0
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 445
    :goto_0
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getType()I

    move-result v4

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 446
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getType()I

    move-result v3

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-direct {p0, v3, v2, v4}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    return-object v3
.end method

.method private transformAssignmentLeft(Lorg/mozilla/javascript/ast/Assignment;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/Assignment;
    .param p2, "left"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p3, "right"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 450
    invoke-virtual {p3}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x2a

    if-ne v0, v1, :cond_1

    .line 451
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getType()I

    move-result v0

    const/16 v1, 0x5d

    if-ne v0, v1, :cond_1

    instance-of v0, p2, Lorg/mozilla/javascript/ast/Name;

    if-eqz v0, :cond_1

    instance-of v0, p3, Lorg/mozilla/javascript/ast/KeywordLiteral;

    if-eqz v0, :cond_1

    .line 455
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 456
    .local v0, "identifier":Ljava/lang/String;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .local v1, "p":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    if-eqz v1, :cond_1

    .line 457
    instance-of v2, v1, Lorg/mozilla/javascript/ast/FunctionNode;

    if-eqz v2, :cond_0

    .line 458
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v2

    .line 459
    .local v2, "functionName":Lorg/mozilla/javascript/ast/Name;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 460
    new-instance v3, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {v3}, Lorg/mozilla/javascript/ast/PropertyGet;-><init>()V

    .line 461
    .local v3, "propertyGet":Lorg/mozilla/javascript/ast/PropertyGet;
    new-instance v4, Lorg/mozilla/javascript/ast/KeywordLiteral;

    invoke-direct {v4}, Lorg/mozilla/javascript/ast/KeywordLiteral;-><init>()V

    .line 462
    .local v4, "thisKeyword":Lorg/mozilla/javascript/ast/KeywordLiteral;
    const/16 v5, 0x2b

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/KeywordLiteral;->setType(I)Lorg/mozilla/javascript/ast/KeywordLiteral;

    .line 463
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/PropertyGet;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 464
    invoke-virtual {v3, p2}, Lorg/mozilla/javascript/ast/PropertyGet;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 465
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/ast/Assignment;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 466
    return-object v3

    .line 456
    .end local v2    # "functionName":Lorg/mozilla/javascript/ast/Name;
    .end local v3    # "propertyGet":Lorg/mozilla/javascript/ast/PropertyGet;
    .end local v4    # "thisKeyword":Lorg/mozilla/javascript/ast/KeywordLiteral;
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    goto :goto_0

    .line 471
    .end local v0    # "identifier":Ljava/lang/String;
    .end local v1    # "p":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    return-object p2
.end method

.method private transformBigInt(Lorg/mozilla/javascript/ast/BigIntLiteral;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/BigIntLiteral;

    .line 475
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/BigIntLiteral;->getBigInt()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addBigInt(Ljava/math/BigInteger;)V

    .line 476
    return-object p1
.end method

.method private transformBlock(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 480
    instance-of v0, p1, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v0, :cond_0

    .line 481
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 484
    :cond_0
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 485
    .local v0, "kids":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/Node;>;"
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Node;

    .line 486
    .local v2, "kid":Lorg/mozilla/javascript/Node;
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 487
    nop

    .end local v2    # "kid":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 488
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->removeChildren()V

    .line 489
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Node;

    .line 490
    .restart local v2    # "kid":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/ast/AstNode;->addChildToBack(Lorg/mozilla/javascript/Node;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    .end local v2    # "kid":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 492
    :cond_2
    nop

    .line 494
    instance-of v1, p1, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v1, :cond_3

    .line 495
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 492
    :cond_3
    return-object p1

    .line 494
    .end local v0    # "kids":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/Node;>;"
    :catchall_0
    move-exception v0

    instance-of v1, p1, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v1, :cond_4

    .line 495
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 497
    :cond_4
    throw v0
.end method

.method private transformBreak(Lorg/mozilla/javascript/ast/BreakStatement;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/BreakStatement;

    .line 501
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 502
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/BreakStatement;->getBreakLabel()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 503
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/BreakStatement;->getBreakLabel()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 505
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x55

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 506
    return-object p1
.end method

.method private transformCondExpr(Lorg/mozilla/javascript/ast/ConditionalExpression;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ConditionalExpression;

    .line 510
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ConditionalExpression;->getTestExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 511
    .local v0, "test":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x6a

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 512
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ConditionalExpression;->getTrueExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 513
    .local v1, "ifTrue":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x6b

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 514
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ConditionalExpression;->getFalseExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 515
    .local v2, "ifFalse":Lorg/mozilla/javascript/Node;
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/IRFactory;->createCondExpr(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    return-object v3
.end method

.method private transformContinue(Lorg/mozilla/javascript/ast/ContinueStatement;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ContinueStatement;

    .line 519
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 520
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ContinueStatement;->getLabel()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 521
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ContinueStatement;->getLabel()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 523
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x55

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 524
    return-object p1
.end method

.method private transformDefaultXmlNamepace(Lorg/mozilla/javascript/ast/UnaryExpression;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/UnaryExpression;

    .line 1473
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x78

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1474
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v1, " xml"

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1475
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v1, " namespace"

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1476
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1477
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UnaryExpression;->getOperand()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1478
    .local v0, "child":Lorg/mozilla/javascript/Node;
    const/16 v1, 0x4c

    invoke-static {v1, v0}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1
.end method

.method private transformDoLoop(Lorg/mozilla/javascript/ast/DoLoop;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/DoLoop;

    .line 528
    const/16 v0, 0x88

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/DoLoop;->setType(I)Lorg/mozilla/javascript/Node;

    .line 529
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 531
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x7a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 532
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x58

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 533
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/DoLoop;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 534
    .local v3, "body":Lorg/mozilla/javascript/Node;
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x59

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 535
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x79

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 536
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 537
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/DoLoop;->getCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 538
    .local v4, "cond":Lorg/mozilla/javascript/Node;
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 539
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x55

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 540
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 542
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 540
    return-object v0

    .line 542
    .end local v3    # "body":Lorg/mozilla/javascript/Node;
    .end local v4    # "cond":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 543
    throw v0
.end method

.method private transformElementGet(Lorg/mozilla/javascript/ast/ElementGet;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ElementGet;

    .line 549
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ElementGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 550
    .local v0, "target":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x56

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 551
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ElementGet;->getElement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 552
    .local v1, "element":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x57

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 553
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x24

    invoke-direct {v2, v3, v0, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v2
.end method

.method private transformExprStmt(Lorg/mozilla/javascript/ast/ExpressionStatement;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ExpressionStatement;

    .line 557
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 558
    .local v0, "expr":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x55

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 559
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getType()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getLineno()I

    move-result v3

    invoke-direct {v1, v2, v0, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    return-object v1
.end method

.method private transformForInLoop(Lorg/mozilla/javascript/ast/ForInLoop;)Lorg/mozilla/javascript/Node;
    .locals 10
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/ForInLoop;

    .line 563
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 564
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->isForEach()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v1, "each "

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 565
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 567
    const/16 v0, 0x88

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/ForInLoop;->setType(I)Lorg/mozilla/javascript/Node;

    .line 568
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 570
    const/4 v0, -0x1

    .line 571
    .local v0, "declType":I
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->getIterator()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 572
    .local v1, "iter":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v2, v1, Lorg/mozilla/javascript/ast/VariableDeclaration;

    if-eqz v2, :cond_1

    .line 573
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v2

    move v0, v2

    .line 575
    :cond_1
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 576
    .local v5, "lhs":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->isForOf()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 577
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v3, "of "

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    goto :goto_0

    .line 579
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x34

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 581
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->getIteratedObject()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 582
    .local v6, "obj":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x5b

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 583
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x58

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 584
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 585
    .local v7, "body":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x59

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 586
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->isForEach()Z

    move-result v8

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->isForOf()Z

    move-result v9

    move-object v2, p0

    move v3, v0

    move-object v4, p1

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/javascript/IRFactory;->createForIn(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;ZZ)Lorg/mozilla/javascript/Node;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 588
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 586
    return-object v2

    .line 588
    .end local v0    # "declType":I
    .end local v1    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "lhs":Lorg/mozilla/javascript/Node;
    .end local v6    # "obj":Lorg/mozilla/javascript/Node;
    .end local v7    # "body":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 589
    throw v0
.end method

.method private transformForLoop(Lorg/mozilla/javascript/ast/ForLoop;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/ForLoop;

    .line 593
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 594
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 595
    const/16 v0, 0x88

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/ForLoop;->setType(I)Lorg/mozilla/javascript/Node;

    .line 598
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 599
    .local v0, "savedScope":Lorg/mozilla/javascript/ast/Scope;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object p1, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 601
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForLoop;->getInitializer()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 602
    .local v1, "init":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x55

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 603
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForLoop;->getCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 604
    .local v2, "test":Lorg/mozilla/javascript/Node;
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 605
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForLoop;->getIncrement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 606
    .local v3, "incr":Lorg/mozilla/javascript/Node;
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v5, 0x5b

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 607
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v5, 0x58

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 608
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForLoop;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 609
    .local v4, "body":Lorg/mozilla/javascript/Node;
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x59

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 610
    invoke-static {p1, v1, v2, v3, v4}, Lorg/mozilla/javascript/IRFactory;->createFor(Lorg/mozilla/javascript/ast/Scope;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 612
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object v0, v6, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 610
    return-object v5

    .line 612
    .end local v1    # "init":Lorg/mozilla/javascript/Node;
    .end local v2    # "test":Lorg/mozilla/javascript/Node;
    .end local v3    # "incr":Lorg/mozilla/javascript/Node;
    .end local v4    # "body":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v1

    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object v0, v2, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 613
    throw v1
.end method

.method private transformFunction(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;
    .locals 13
    .param p1, "fn"    # Lorg/mozilla/javascript/ast/FunctionNode;

    .line 617
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v0

    .line 618
    .local v0, "functionType":I
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->isES6Generator()Z

    move-result v2

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/Decompiler;->markFunctionStart(IZ)I

    move-result v1

    .line 619
    .local v1, "start":I
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/IRFactory;->decompileFunctionHeader(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 620
    .local v2, "mexpr":Lorg/mozilla/javascript/Node;
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v3, v3, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/ast/ScriptNode;->addFunction(Lorg/mozilla/javascript/ast/FunctionNode;)I

    move-result v3

    .line 622
    .local v3, "index":I
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, p1}, Lorg/mozilla/javascript/Parser;->createPerFunctionVariables(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    move-result-object v4

    .line 626
    .local v4, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    const/16 v5, 0x17

    const/4 v6, 0x1

    :try_start_0
    invoke-virtual {p1, v5}, Lorg/mozilla/javascript/ast/FunctionNode;->getProp(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/Node;

    .line 627
    .local v7, "destructuring":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v5}, Lorg/mozilla/javascript/ast/FunctionNode;->removeProp(I)V

    .line 629
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v5

    .line 630
    .local v5, "lineno":I
    iget-object v8, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v9, v8, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/2addr v9, v6

    iput v9, v8, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 631
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 633
    .local v8, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->isExpressionClosure()Z

    move-result v9

    if-nez v9, :cond_0

    .line 634
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v10, 0x59

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 636
    :cond_0
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v9, v1}, Lorg/mozilla/javascript/Decompiler;->markFunctionEnd(I)I

    move-result v9

    invoke-virtual {p1, v1, v9}, Lorg/mozilla/javascript/ast/FunctionNode;->setEncodedSourceBounds(II)V

    .line 638
    const/4 v9, 0x2

    if-eq v0, v9, :cond_1

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->isExpressionClosure()Z

    move-result v10

    if-nez v10, :cond_1

    .line 641
    iget-object v10, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v10, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 644
    :cond_1
    if-eqz v7, :cond_2

    .line 645
    new-instance v10, Lorg/mozilla/javascript/Node;

    const/16 v11, 0x89

    invoke-direct {v10, v11, v7, v5}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    invoke-virtual {v8, v10}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 648
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v10

    .line 649
    .local v10, "syntheticType":I
    invoke-static {p1, v3, v8, v10}, Lorg/mozilla/javascript/IRFactory;->initFunction(Lorg/mozilla/javascript/ast/FunctionNode;ILorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 650
    .local v11, "pn":Lorg/mozilla/javascript/Node;
    if-eqz v2, :cond_3

    .line 651
    const/16 v12, 0x5d

    invoke-direct {p0, v12, v2, v11}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v12

    move-object v11, v12

    .line 652
    if-eq v10, v9, :cond_3

    .line 653
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getLineno()I

    move-result v9

    invoke-static {v11, v9}, Lorg/mozilla/javascript/IRFactory;->createExprStatementNoReturn(Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v11, v9

    .line 656
    :cond_3
    nop

    .line 659
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v12, v9, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    sub-int/2addr v12, v6

    iput v12, v9, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 660
    invoke-virtual {v4}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 656
    return-object v11

    .line 659
    .end local v5    # "lineno":I
    .end local v7    # "destructuring":Lorg/mozilla/javascript/Node;
    .end local v8    # "body":Lorg/mozilla/javascript/Node;
    .end local v10    # "syntheticType":I
    .end local v11    # "pn":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v5

    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v8, v7, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    sub-int/2addr v8, v6

    iput v8, v7, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 660
    invoke-virtual {v4}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 661
    throw v5
.end method

.method private transformFunctionCall(Lorg/mozilla/javascript/ast/FunctionCall;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/FunctionCall;

    .line 665
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionCall;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    const/16 v1, 0x26

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 666
    .local v0, "call":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionCall;->getLineno()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->setLineno(I)V

    .line 667
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x5a

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 668
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionCall;->getArguments()Ljava/util/List;

    move-result-object v1

    .line 669
    .local v1, "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 670
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    .line 671
    .local v3, "arg":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 672
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v2, v4, :cond_0

    .line 673
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v5, 0x5c

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 669
    .end local v3    # "arg":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 676
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x5b

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 677
    return-object v0
.end method

.method private transformGenExpr(Lorg/mozilla/javascript/ast/GeneratorExpression;)Lorg/mozilla/javascript/Node;
    .locals 14
    .param p1, "node"    # Lorg/mozilla/javascript/ast/GeneratorExpression;

    .line 683
    new-instance v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-direct {v0}, Lorg/mozilla/javascript/ast/FunctionNode;-><init>()V

    .line 684
    .local v0, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v1, v1, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/FunctionNode;->setSourceName(Ljava/lang/String;)V

    .line 685
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setIsGenerator()V

    .line 686
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionType(I)V

    .line 687
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRequiresActivation()V

    .line 689
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v2

    .line 690
    .local v2, "functionType":I
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Lorg/mozilla/javascript/Decompiler;->markFunctionStart(IZ)I

    move-result v3

    .line 691
    .local v3, "start":I
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompileFunctionHeader(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 692
    .local v4, "mexpr":Lorg/mozilla/javascript/Node;
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->addFunction(Lorg/mozilla/javascript/ast/FunctionNode;)I

    move-result v5

    .line 694
    .local v5, "index":I
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/Parser;->createPerFunctionVariables(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    move-result-object v6

    .line 698
    .local v6, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    const/16 v7, 0x17

    const/4 v8, 0x1

    :try_start_0
    invoke-virtual {v0, v7}, Lorg/mozilla/javascript/ast/FunctionNode;->getProp(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/mozilla/javascript/Node;

    .line 699
    .local v9, "destructuring":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v7}, Lorg/mozilla/javascript/ast/FunctionNode;->removeProp(I)V

    .line 701
    iget v7, p1, Lorg/mozilla/javascript/ast/GeneratorExpression;->lineno:I

    .line 702
    .local v7, "lineno":I
    iget-object v10, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v11, v10, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/2addr v11, v8

    iput v11, v10, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 703
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->genExprTransformHelper(Lorg/mozilla/javascript/ast/GeneratorExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 705
    .local v10, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->isExpressionClosure()Z

    move-result v11

    if-nez v11, :cond_0

    .line 706
    iget-object v11, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v12, 0x59

    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 708
    :cond_0
    iget-object v11, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v11, v3}, Lorg/mozilla/javascript/Decompiler;->markFunctionEnd(I)I

    move-result v11

    invoke-virtual {v0, v3, v11}, Lorg/mozilla/javascript/ast/FunctionNode;->setEncodedSourceBounds(II)V

    .line 710
    if-eq v2, v1, :cond_1

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->isExpressionClosure()Z

    move-result v11

    if-nez v11, :cond_1

    .line 713
    iget-object v11, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v11, v8}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 716
    :cond_1
    if-eqz v9, :cond_2

    .line 717
    new-instance v11, Lorg/mozilla/javascript/Node;

    const/16 v12, 0x89

    invoke-direct {v11, v12, v9, v7}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 720
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v11

    .line 721
    .local v11, "syntheticType":I
    invoke-static {v0, v5, v10, v11}, Lorg/mozilla/javascript/IRFactory;->initFunction(Lorg/mozilla/javascript/ast/FunctionNode;ILorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 722
    .local v12, "pn":Lorg/mozilla/javascript/Node;
    if-eqz v4, :cond_3

    .line 723
    const/16 v13, 0x5d

    invoke-direct {p0, v13, v4, v12}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v13

    move-object v12, v13

    .line 724
    if-eq v11, v1, :cond_3

    .line 725
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getLineno()I

    move-result v1

    invoke-static {v12, v1}, Lorg/mozilla/javascript/IRFactory;->createExprStatementNoReturn(Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v12, v1

    .line 729
    .end local v7    # "lineno":I
    .end local v9    # "destructuring":Lorg/mozilla/javascript/Node;
    .end local v10    # "body":Lorg/mozilla/javascript/Node;
    .end local v11    # "syntheticType":I
    :cond_3
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v7, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    sub-int/2addr v7, v8

    iput v7, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 730
    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 731
    nop

    .line 733
    const/16 v1, 0x26

    invoke-direct {p0, v1, v12}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 734
    .local v1, "call":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLineno()I

    move-result v7

    invoke-virtual {v1, v7}, Lorg/mozilla/javascript/Node;->setLineno(I)V

    .line 735
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v8, 0x5a

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 736
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v8, 0x5b

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 737
    return-object v1

    .line 729
    .end local v1    # "call":Lorg/mozilla/javascript/Node;
    .end local v12    # "pn":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v1

    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v9, v7, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    sub-int/2addr v9, v8

    iput v9, v7, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 730
    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 731
    throw v1
.end method

.method private transformIf(Lorg/mozilla/javascript/ast/IfStatement;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "n"    # Lorg/mozilla/javascript/ast/IfStatement;

    .line 835
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x74

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 836
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 837
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 838
    .local v0, "cond":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 839
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x58

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 840
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getThenPart()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 841
    .local v1, "ifTrue":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x0

    .line 842
    .local v3, "ifFalse":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getElsePart()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    const/16 v5, 0x59

    if-eqz v4, :cond_0

    .line 843
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 844
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x75

    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 845
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 846
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getElsePart()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 848
    :cond_0
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 849
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getLineno()I

    move-result v2

    invoke-static {v0, v1, v3, v2}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformInfix(Lorg/mozilla/javascript/ast/InfixExpression;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/InfixExpression;

    .line 853
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 854
    .local v0, "left":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getType()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 855
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 856
    .local v1, "right":Lorg/mozilla/javascript/Node;
    instance-of v2, p1, Lorg/mozilla/javascript/ast/XmlDotQuery;

    if-eqz v2, :cond_0

    .line 857
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x5b

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 859
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getType()I

    move-result v2

    invoke-static {v2, v0, v1}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformLabeledStatement(Lorg/mozilla/javascript/ast/LabeledStatement;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "ls"    # Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 863
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->getFirstLabel()Lorg/mozilla/javascript/ast/Label;

    move-result-object v0

    .line 864
    .local v0, "label":Lorg/mozilla/javascript/ast/Label;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->getLabels()Ljava/util/List;

    move-result-object v1

    .line 865
    .local v1, "labels":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/Label;>;"
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Label;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 866
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x6b

    const/4 v4, 0x1

    if-le v2, v4, :cond_0

    .line 868
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v1, v4, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/Label;

    .line 869
    .local v4, "lb":Lorg/mozilla/javascript/ast/Label;
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 870
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/Label;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 871
    .end local v4    # "lb":Lorg/mozilla/javascript/ast/Label;
    goto :goto_0

    .line 873
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v2

    const/16 v4, 0x85

    if-ne v2, v4, :cond_1

    .line 875
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x43

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 876
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x58

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    goto :goto_1

    .line 878
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 880
    :goto_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 881
    .local v2, "statement":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v3

    if-ne v3, v4, :cond_2

    .line 882
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v5, 0x59

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 887
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 888
    .local v3, "breakTarget":Lorg/mozilla/javascript/Node;
    new-instance v5, Lorg/mozilla/javascript/Node;

    invoke-direct {v5, v4, v0, v2, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v4, v5

    .line 889
    .local v4, "block":Lorg/mozilla/javascript/Node;
    iput-object v3, v0, Lorg/mozilla/javascript/ast/Label;->target:Lorg/mozilla/javascript/Node;

    .line 891
    return-object v4
.end method

.method private transformLetNode(Lorg/mozilla/javascript/ast/LetNode;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/LetNode;

    .line 895
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 897
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x9d

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 898
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 899
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LetNode;->getVariables()Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformVariableInitializers(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 900
    .local v0, "vars":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 901
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/LetNode;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 902
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LetNode;->getType()I

    move-result v1

    const/16 v2, 0xa2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 903
    .local v1, "letExpr":Z
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LetNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 904
    if-eqz v1, :cond_1

    .line 905
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v3, " "

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    goto :goto_1

    .line 907
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x58

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 909
    :goto_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LetNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/ast/LetNode;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 910
    if-nez v1, :cond_2

    .line 911
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x59

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 914
    :cond_2
    nop

    .line 916
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 914
    return-object p1

    .line 916
    .end local v0    # "vars":Lorg/mozilla/javascript/Node;
    .end local v1    # "letExpr":Z
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 917
    throw v0
.end method

.method private transformLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 921
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 922
    return-object p1
.end method

.method private transformName(Lorg/mozilla/javascript/ast/Name;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/Name;

    .line 926
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 927
    return-object p1
.end method

.method private transformNewExpr(Lorg/mozilla/javascript/ast/NewExpression;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/NewExpression;

    .line 931
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 932
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 933
    .local v0, "nx":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getLineno()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->setLineno(I)V

    .line 934
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getArguments()Ljava/util/List;

    move-result-object v1

    .line 935
    .local v1, "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x5a

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 936
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 937
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    .line 938
    .local v3, "arg":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 939
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v2, v4, :cond_0

    .line 940
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v5, 0x5c

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 936
    .end local v3    # "arg":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 943
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x5b

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 944
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getInitializer()Lorg/mozilla/javascript/ast/ObjectLiteral;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 945
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getInitializer()Lorg/mozilla/javascript/ast/ObjectLiteral;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transformObjectLiteral(Lorg/mozilla/javascript/ast/ObjectLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 947
    :cond_2
    return-object v0
.end method

.method private transformNumber(Lorg/mozilla/javascript/ast/NumberLiteral;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/NumberLiteral;

    .line 951
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NumberLiteral;->getNumber()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/Decompiler;->addNumber(D)V

    .line 952
    return-object p1
.end method

.method private transformObjectLiteral(Lorg/mozilla/javascript/ast/ObjectLiteral;)Lorg/mozilla/javascript/Node;
    .locals 13
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ObjectLiteral;

    .line 956
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->isDestructuring()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 957
    return-object p1

    .line 962
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x58

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 963
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->getElements()Ljava/util/List;

    move-result-object v0

    .line 964
    .local v0, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ObjectProperty;>;"
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x43

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 966
    .local v1, "object":Lorg/mozilla/javascript/Node;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 967
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .local v2, "properties":[Ljava/lang/Object;
    goto/16 :goto_3

    .line 969
    .end local v2    # "properties":[Ljava/lang/Object;
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .local v3, "size":I
    const/4 v4, 0x0

    .line 970
    .local v4, "i":I
    new-array v5, v3, [Ljava/lang/Object;

    .line 971
    .local v5, "properties":[Ljava/lang/Object;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ast/ObjectProperty;

    .line 972
    .local v7, "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->isGetterMethod()Z

    move-result v8

    const/16 v9, 0xa7

    const/16 v10, 0x9c

    const/16 v11, 0x9b

    if-eqz v8, :cond_2

    .line 973
    iget-object v8, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v8, v11}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    goto :goto_1

    .line 974
    :cond_2
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->isSetterMethod()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 975
    iget-object v8, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v8, v10}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    goto :goto_1

    .line 976
    :cond_3
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->isNormalMethod()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 977
    iget-object v8, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v8, v9}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 980
    :cond_4
    :goto_1
    add-int/lit8 v8, v4, 0x1

    .end local v4    # "i":I
    .local v8, "i":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v12

    invoke-direct {p0, v12}, Lorg/mozilla/javascript/IRFactory;->getPropKey(Lorg/mozilla/javascript/Node;)Ljava/lang/Object;

    move-result-object v12

    aput-object v12, v5, v4

    .line 984
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->isMethod()Z

    move-result v4

    if-nez v4, :cond_5

    .line 985
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 988
    :cond_5
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 989
    .local v4, "right":Lorg/mozilla/javascript/Node;
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->isGetterMethod()Z

    move-result v12

    if-eqz v12, :cond_6

    .line 990
    invoke-static {v11, v4}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    goto :goto_2

    .line 991
    :cond_6
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->isSetterMethod()Z

    move-result v11

    if-eqz v11, :cond_7

    .line 992
    invoke-static {v10, v4}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    goto :goto_2

    .line 993
    :cond_7
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->isNormalMethod()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 994
    invoke-static {v9, v4}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 996
    :cond_8
    :goto_2
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 998
    if-ge v8, v3, :cond_9

    .line 999
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v10, 0x5c

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1001
    .end local v4    # "right":Lorg/mozilla/javascript/Node;
    .end local v7    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    :cond_9
    move v4, v8

    goto/16 :goto_0

    .line 971
    .end local v8    # "i":I
    .local v4, "i":I
    :cond_a
    move-object v2, v5

    .line 1003
    .end local v3    # "size":I
    .end local v4    # "i":I
    .end local v5    # "properties":[Ljava/lang/Object;
    .restart local v2    # "properties":[Ljava/lang/Object;
    :goto_3
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v4, 0x59

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1004
    const/16 v3, 0xc

    invoke-virtual {v1, v3, v2}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1005
    return-object v1
.end method

.method private transformParenExpr(Lorg/mozilla/javascript/ast/ParenthesizedExpression;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    .line 1029
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1030
    .local v0, "expr":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x5a

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1031
    const/4 v1, 0x1

    .line 1032
    .local v1, "count":I
    :goto_0
    instance-of v3, v0, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v3, :cond_0

    .line 1033
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1034
    add-int/lit8 v1, v1, 0x1

    .line 1035
    move-object v3, v0

    check-cast v3, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    goto :goto_0

    .line 1037
    :cond_0
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1038
    .local v2, "result":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v1, :cond_1

    .line 1039
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v5, 0x5b

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1038
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1041
    .end local v3    # "i":I
    :cond_1
    const/16 v3, 0x13

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1042
    return-object v2
.end method

.method private transformPropertyGet(Lorg/mozilla/javascript/ast/PropertyGet;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/PropertyGet;

    .line 1046
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/PropertyGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1047
    .local v0, "target":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/PropertyGet;->getProperty()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    .line 1048
    .local v1, "name":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x70

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1049
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1050
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v1, v3}, Lorg/mozilla/javascript/IRFactory;->createPropertyGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformRegExp(Lorg/mozilla/javascript/ast/RegExpLiteral;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/RegExpLiteral;

    .line 1100
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/RegExpLiteral;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/RegExpLiteral;->getFlags()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/Decompiler;->addRegexp(Ljava/lang/String;Ljava/lang/String;)V

    .line 1101
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/ScriptNode;->addRegExp(Lorg/mozilla/javascript/ast/RegExpLiteral;)V

    .line 1102
    return-object p1
.end method

.method private transformReturn(Lorg/mozilla/javascript/ast/ReturnStatement;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ReturnStatement;

    .line 1106
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v1, 0x19

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getProp(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1107
    .local v0, "expClosure":Z
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v2, 0x1b

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/ast/ReturnStatement;->getProp(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1108
    .local v1, "isArrow":Z
    const/4 v2, 0x4

    if-eqz v0, :cond_0

    .line 1109
    if-nez v1, :cond_1

    .line 1110
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v4, " "

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    goto :goto_0

    .line 1113
    :cond_0
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1115
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getReturnValue()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1116
    .local v3, "rv":Lorg/mozilla/javascript/ast/AstNode;
    if-nez v3, :cond_2

    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1117
    .local v4, "value":Lorg/mozilla/javascript/Node;
    :goto_1
    if-nez v0, :cond_3

    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x55

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1118
    :cond_3
    if-nez v3, :cond_4

    new-instance v5, Lorg/mozilla/javascript/Node;

    .line 1119
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getLineno()I

    move-result v6

    invoke-direct {v5, v2, v6}, Lorg/mozilla/javascript/Node;-><init>(II)V

    goto :goto_2

    :cond_4
    new-instance v5, Lorg/mozilla/javascript/Node;

    .line 1120
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getLineno()I

    move-result v6

    invoke-direct {v5, v2, v4, v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    .line 1118
    :goto_2
    return-object v5
.end method

.method private transformScript(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1124
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x8c

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1125
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1126
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object p1, v0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 1127
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x85

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1128
    .local v0, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Node;

    .line 1129
    .local v2, "kid":Lorg/mozilla/javascript/Node;
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1130
    .end local v2    # "kid":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 1131
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->removeChildren()V

    .line 1132
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1133
    .local v1, "children":Lorg/mozilla/javascript/Node;
    if-eqz v1, :cond_2

    .line 1134
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1136
    :cond_2
    return-object p1
.end method

.method private transformString(Lorg/mozilla/javascript/ast/StringLiteral;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/StringLiteral;

    .line 1140
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addString(Ljava/lang/String;)V

    .line 1141
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private transformSwitch(Lorg/mozilla/javascript/ast/SwitchStatement;)Lorg/mozilla/javascript/Node;
    .locals 11
    .param p1, "node"    # Lorg/mozilla/javascript/ast/SwitchStatement;

    .line 1184
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x76

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1185
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1186
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/SwitchStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1187
    .local v0, "switchExpr":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1188
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/SwitchStatement;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1190
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x85

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/SwitchStatement;->getLineno()I

    move-result v3

    invoke-direct {v1, v2, p1, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    .line 1191
    .local v1, "block":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x58

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1193
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/SwitchStatement;->getCases()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/SwitchCase;

    .line 1194
    .local v3, "sc":Lorg/mozilla/javascript/ast/SwitchCase;
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/SwitchCase;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 1195
    .local v4, "expr":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v5, 0x0

    .line 1197
    .local v5, "caseExpr":Lorg/mozilla/javascript/Node;
    if-eqz v4, :cond_0

    .line 1198
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0x77

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1199
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    goto :goto_1

    .line 1201
    :cond_0
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0x78

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1203
    :goto_1
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0x6b

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1205
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/SwitchCase;->getStatements()Ljava/util/List;

    move-result-object v6

    .line 1206
    .local v6, "stmts":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v7, Lorg/mozilla/javascript/ast/Block;

    invoke-direct {v7}, Lorg/mozilla/javascript/ast/Block;-><init>()V

    .line 1207
    .local v7, "body":Lorg/mozilla/javascript/Node;
    if-eqz v6, :cond_1

    .line 1208
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/mozilla/javascript/ast/AstNode;

    .line 1209
    .local v9, "kid":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    invoke-virtual {v7, v10}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1210
    .end local v9    # "kid":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 1212
    :cond_1
    invoke-static {v1, v5, v7}, Lorg/mozilla/javascript/IRFactory;->addSwitchCase(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1213
    .end local v3    # "sc":Lorg/mozilla/javascript/ast/SwitchCase;
    .end local v4    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "caseExpr":Lorg/mozilla/javascript/Node;
    .end local v6    # "stmts":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local v7    # "body":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 1214
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x59

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1215
    invoke-static {v1}, Lorg/mozilla/javascript/IRFactory;->closeSwitch(Lorg/mozilla/javascript/Node;)V

    .line 1216
    return-object v1
.end method

.method private transformTemplateLiteral(Lorg/mozilla/javascript/ast/TemplateLiteral;)Lorg/mozilla/javascript/Node;
    .locals 9
    .param p1, "node"    # Lorg/mozilla/javascript/ast/TemplateLiteral;

    .line 1054
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0xaa

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1055
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TemplateLiteral;->getElements()Ljava/util/List;

    move-result-object v0

    .line 1057
    .local v0, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    const-string v2, ""

    invoke-static {v2}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1058
    .local v2, "pn":Lorg/mozilla/javascript/Node;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/AstNode;

    .line 1059
    .local v4, "elem":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v5

    const/16 v6, 0xab

    const/16 v7, 0x15

    if-eq v5, v6, :cond_0

    .line 1060
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0xac

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1061
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-static {v7, v2, v5}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1062
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x59

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    goto :goto_1

    .line 1064
    :cond_0
    move-object v5, v4

    check-cast v5, Lorg/mozilla/javascript/ast/TemplateCharacters;

    .line 1065
    .local v5, "chars":Lorg/mozilla/javascript/ast/TemplateCharacters;
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getRawValue()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/mozilla/javascript/Decompiler;->addTemplateLiteral(Ljava/lang/String;)V

    .line 1067
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getValue()Ljava/lang/String;

    move-result-object v6

    .line 1068
    .local v6, "value":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_1

    .line 1069
    invoke-static {v6}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    invoke-static {v7, v2, v8}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1072
    .end local v4    # "elem":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "chars":Lorg/mozilla/javascript/ast/TemplateCharacters;
    .end local v6    # "value":Ljava/lang/String;
    :cond_1
    :goto_1
    goto :goto_0

    .line 1073
    :cond_2
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1074
    return-object v2
.end method

.method private transformTemplateLiteralCall(Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;)Lorg/mozilla/javascript/Node;
    .locals 9
    .param p1, "node"    # Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;

    .line 1078
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    const/16 v1, 0x26

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1079
    .local v0, "call":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->getLineno()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->setLineno(I)V

    .line 1080
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0xaa

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1081
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->getTemplateLiteral()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ast/TemplateLiteral;

    .line 1082
    .local v1, "templateLiteral":Lorg/mozilla/javascript/ast/TemplateLiteral;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/TemplateLiteral;->getElements()Ljava/util/List;

    move-result-object v3

    .line 1083
    .local v3, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1084
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/ast/AstNode;

    .line 1085
    .local v5, "elem":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v6

    const/16 v7, 0xab

    if-eq v6, v7, :cond_0

    .line 1086
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0xac

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1087
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    invoke-virtual {v0, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1088
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0x59

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    goto :goto_1

    .line 1090
    :cond_0
    move-object v6, v5

    check-cast v6, Lorg/mozilla/javascript/ast/TemplateCharacters;

    .line 1091
    .local v6, "chars":Lorg/mozilla/javascript/ast/TemplateCharacters;
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getRawValue()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/Decompiler;->addTemplateLiteral(Ljava/lang/String;)V

    .line 1093
    .end local v5    # "elem":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "chars":Lorg/mozilla/javascript/ast/TemplateCharacters;
    :goto_1
    goto :goto_0

    .line 1094
    :cond_1
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v4, v4, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v4, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->addTemplateLiteral(Lorg/mozilla/javascript/ast/TemplateLiteral;)V

    .line 1095
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1096
    return-object v0
.end method

.method private transformThrow(Lorg/mozilla/javascript/ast/ThrowStatement;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ThrowStatement;

    .line 1220
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1221
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ThrowStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1222
    .local v0, "value":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x55

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1223
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ThrowStatement;->getLineno()I

    move-result v3

    invoke-direct {v2, v1, v0, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    return-object v2
.end method

.method private transformTry(Lorg/mozilla/javascript/ast/TryStatement;)Lorg/mozilla/javascript/Node;
    .locals 12
    .param p1, "node"    # Lorg/mozilla/javascript/ast/TryStatement;

    .line 1227
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x54

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1228
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x58

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1229
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getTryBlock()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1230
    .local v0, "tryBlock":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x59

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1232
    new-instance v2, Lorg/mozilla/javascript/ast/Block;

    invoke-direct {v2}, Lorg/mozilla/javascript/ast/Block;-><init>()V

    .line 1233
    .local v2, "catchBlocks":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getCatchClauses()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/ast/CatchClause;

    .line 1234
    .local v5, "cc":Lorg/mozilla/javascript/ast/CatchClause;
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0x80

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1236
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/CatchClause;->getVarName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v6

    .line 1237
    .local v6, "varName":Lorg/mozilla/javascript/ast/Name;
    const/4 v7, 0x0

    .line 1238
    .local v7, "catchCond":Lorg/mozilla/javascript/Node;
    const/4 v8, 0x0

    .line 1240
    .local v8, "varNameNode":Lorg/mozilla/javascript/Node;
    if-eqz v6, :cond_1

    .line 1241
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v10, 0x5a

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1242
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1244
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 1246
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/CatchClause;->getCatchCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v9

    .line 1247
    .local v9, "ccc":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz v9, :cond_0

    .line 1248
    iget-object v10, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const-string v11, " "

    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1249
    iget-object v10, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v11, 0x74

    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1250
    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    goto :goto_1

    .line 1252
    :cond_0
    new-instance v10, Lorg/mozilla/javascript/ast/EmptyExpression;

    invoke-direct {v10}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>()V

    move-object v7, v10

    .line 1255
    :goto_1
    iget-object v10, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v11, 0x5b

    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1257
    .end local v9    # "ccc":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v9, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1259
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/CatchClause;->getBody()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v9

    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v9

    .line 1260
    .local v9, "body":Lorg/mozilla/javascript/Node;
    iget-object v10, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v10, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1262
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/CatchClause;->getLineno()I

    move-result v10

    invoke-direct {p0, v8, v7, v9, v10}, Lorg/mozilla/javascript/IRFactory;->createCatch(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v10

    invoke-virtual {v2, v10}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1263
    .end local v5    # "cc":Lorg/mozilla/javascript/ast/CatchClause;
    .end local v6    # "varName":Lorg/mozilla/javascript/ast/Name;
    .end local v7    # "catchCond":Lorg/mozilla/javascript/Node;
    .end local v8    # "varNameNode":Lorg/mozilla/javascript/Node;
    .end local v9    # "body":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 1264
    :cond_2
    const/4 v4, 0x0

    .line 1265
    .local v4, "finallyBlock":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getFinallyBlock()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 1266
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x81

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1267
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v5, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1268
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getFinallyBlock()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1269
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1271
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getLineno()I

    move-result v1

    invoke-direct {p0, v0, v2, v4, v1}, Lorg/mozilla/javascript/IRFactory;->createTryCatchFinally(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1
.end method

.method private transformUnary(Lorg/mozilla/javascript/ast/UnaryExpression;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/UnaryExpression;

    .line 1275
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UnaryExpression;->getType()I

    move-result v0

    .line 1276
    .local v0, "type":I
    const/16 v1, 0x4c

    if-ne v0, v1, :cond_0

    .line 1277
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformDefaultXmlNamepace(Lorg/mozilla/javascript/ast/UnaryExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1

    .line 1279
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1281
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UnaryExpression;->getOperand()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1282
    .local v1, "child":Lorg/mozilla/javascript/Node;
    invoke-static {v0, v1}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformUpdate(Lorg/mozilla/javascript/ast/UpdateExpression;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/UpdateExpression;

    .line 1286
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->getType()I

    move-result v0

    .line 1287
    .local v0, "type":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->isPrefix()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1288
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1290
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->getOperand()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1291
    .local v1, "child":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1292
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1294
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix()Z

    move-result v2

    invoke-static {v0, v2, v1}, Lorg/mozilla/javascript/IRFactory;->createIncDec(IZLorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformVariableInitializers(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;
    .locals 11
    .param p1, "node"    # Lorg/mozilla/javascript/ast/VariableDeclaration;

    .line 1311
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->getVariables()Ljava/util/List;

    move-result-object v0

    .line 1312
    .local v0, "vars":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/VariableInitializer;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .local v1, "size":I
    const/4 v2, 0x0

    .line 1313
    .local v2, "i":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/VariableInitializer;

    .line 1314
    .local v4, "var":Lorg/mozilla/javascript/ast/VariableInitializer;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/VariableInitializer;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 1315
    .local v5, "target":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/VariableInitializer;->getInitializer()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 1317
    .local v6, "init":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v7, 0x0

    .line 1318
    .local v7, "left":Lorg/mozilla/javascript/Node;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/VariableInitializer;->isDestructuring()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1319
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1320
    move-object v7, v5

    goto :goto_1

    .line 1322
    :cond_0
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 1325
    :goto_1
    const/4 v8, 0x0

    .line 1326
    .local v8, "right":Lorg/mozilla/javascript/Node;
    if-eqz v6, :cond_1

    .line 1327
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v10, 0x5d

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1328
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 1331
    :cond_1
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/VariableInitializer;->isDestructuring()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 1332
    if-nez v8, :cond_2

    .line 1333
    invoke-virtual {p1, v7}, Lorg/mozilla/javascript/ast/VariableDeclaration;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    goto :goto_2

    .line 1335
    :cond_2
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->getType()I

    move-result v10

    invoke-virtual {v9, v10, v7, v8}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v9

    .line 1336
    .local v9, "d":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v9}, Lorg/mozilla/javascript/ast/VariableDeclaration;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1337
    .end local v9    # "d":Lorg/mozilla/javascript/Node;
    goto :goto_2

    .line 1339
    :cond_3
    if-eqz v8, :cond_4

    .line 1340
    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1342
    :cond_4
    invoke-virtual {p1, v7}, Lorg/mozilla/javascript/ast/VariableDeclaration;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1344
    :goto_2
    add-int/lit8 v9, v2, 0x1

    .end local v2    # "i":I
    .local v9, "i":I
    add-int/lit8 v10, v1, -0x1

    if-ge v2, v10, :cond_5

    .line 1345
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v10, 0x5c

    invoke-virtual {v2, v10}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1347
    .end local v4    # "var":Lorg/mozilla/javascript/ast/VariableInitializer;
    .end local v5    # "target":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "left":Lorg/mozilla/javascript/Node;
    .end local v8    # "right":Lorg/mozilla/javascript/Node;
    :cond_5
    move v2, v9

    goto :goto_0

    .line 1348
    .end local v9    # "i":I
    .restart local v2    # "i":I
    :cond_6
    return-object p1
.end method

.method private transformVariables(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/VariableDeclaration;

    .line 1298
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1299
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformVariableInitializers(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;

    .line 1303
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1304
    .local v0, "parent":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v1, v0, Lorg/mozilla/javascript/ast/Loop;

    if-nez v1, :cond_0

    instance-of v1, v0, Lorg/mozilla/javascript/ast/LetNode;

    if-nez v1, :cond_0

    .line 1305
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x55

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1307
    :cond_0
    return-object p1
.end method

.method private transformWhileLoop(Lorg/mozilla/javascript/ast/WhileLoop;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/WhileLoop;

    .line 1352
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x79

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1353
    const/16 v0, 0x88

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/WhileLoop;->setType(I)Lorg/mozilla/javascript/Node;

    .line 1354
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1356
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1357
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WhileLoop;->getCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1358
    .local v4, "cond":Lorg/mozilla/javascript/Node;
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1359
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x58

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1360
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WhileLoop;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1361
    .local v3, "body":Lorg/mozilla/javascript/Node;
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x59

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1362
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x1

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1364
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1362
    return-object v0

    .line 1364
    .end local v3    # "body":Lorg/mozilla/javascript/Node;
    .end local v4    # "cond":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1365
    throw v0
.end method

.method private transformWith(Lorg/mozilla/javascript/ast/WithStatement;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/WithStatement;

    .line 1369
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x7f

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1370
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x5a

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1371
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WithStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1372
    .local v0, "expr":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1373
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v2, 0x58

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1374
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WithStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1375
    .local v1, "stmt":Lorg/mozilla/javascript/Node;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x59

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 1376
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WithStatement;->getLineno()I

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/javascript/IRFactory;->createWith(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformXmlLiteral(Lorg/mozilla/javascript/ast/XmlLiteral;)Lorg/mozilla/javascript/Node;
    .locals 13
    .param p1, "node"    # Lorg/mozilla/javascript/ast/XmlLiteral;

    .line 1390
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x1e

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlLiteral;->getLineno()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/Node;-><init>(II)V

    .line 1391
    .local v0, "pnXML":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlLiteral;->getFragments()Ljava/util/List;

    move-result-object v1

    .line 1393
    .local v1, "frags":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/XmlFragment;>;"
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/XmlString;

    .line 1394
    .local v2, "first":Lorg/mozilla/javascript/ast/XmlString;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/XmlString;->getXml()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "<>"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    .line 1395
    .local v3, "anon":Z
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    if-eqz v3, :cond_0

    const-string v5, "XMLList"

    goto :goto_0

    :cond_0
    const-string v5, "XML"

    :goto_0
    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1397
    const/4 v4, 0x0

    .line 1398
    .local v4, "pn":Lorg/mozilla/javascript/Node;
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/ast/XmlFragment;

    .line 1399
    .local v6, "frag":Lorg/mozilla/javascript/ast/XmlFragment;
    instance-of v7, v6, Lorg/mozilla/javascript/ast/XmlString;

    const/16 v8, 0x15

    if-eqz v7, :cond_2

    .line 1400
    move-object v7, v6

    check-cast v7, Lorg/mozilla/javascript/ast/XmlString;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/XmlString;->getXml()Ljava/lang/String;

    move-result-object v7

    .line 1401
    .local v7, "xml":Ljava/lang/String;
    iget-object v9, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v9, v7}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1402
    if-nez v4, :cond_1

    .line 1403
    invoke-static {v7}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    goto :goto_2

    .line 1405
    :cond_1
    invoke-static {v7}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v9

    invoke-static {v8, v4, v9}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1407
    .end local v7    # "xml":Ljava/lang/String;
    :goto_2
    goto :goto_5

    .line 1408
    :cond_2
    move-object v7, v6

    check-cast v7, Lorg/mozilla/javascript/ast/XmlExpression;

    .line 1409
    .local v7, "xexpr":Lorg/mozilla/javascript/ast/XmlExpression;
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/XmlExpression;->isXmlAttribute()Z

    move-result v9

    .line 1411
    .local v9, "isXmlAttr":Z
    iget-object v10, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v11, 0x58

    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1412
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/XmlExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    instance-of v10, v10, Lorg/mozilla/javascript/ast/EmptyExpression;

    if-eqz v10, :cond_3

    .line 1413
    const-string v10, ""

    invoke-static {v10}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .local v10, "expr":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .line 1415
    .end local v10    # "expr":Lorg/mozilla/javascript/Node;
    :cond_3
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/XmlExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1417
    .restart local v10    # "expr":Lorg/mozilla/javascript/Node;
    :goto_3
    iget-object v11, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v12, 0x59

    invoke-virtual {v11, v12}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1418
    if-eqz v9, :cond_4

    .line 1420
    const/16 v11, 0x4d

    invoke-static {v11, v10}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1421
    const-string v11, "\""

    invoke-static {v11}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v12

    invoke-static {v8, v12, v10}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 1422
    .local v12, "prepend":Lorg/mozilla/javascript/Node;
    invoke-static {v11}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v11

    invoke-static {v8, v12, v11}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1423
    .end local v12    # "prepend":Lorg/mozilla/javascript/Node;
    goto :goto_4

    .line 1424
    :cond_4
    const/16 v11, 0x4e

    invoke-static {v11, v10}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1426
    :goto_4
    invoke-static {v8, v4, v10}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1428
    .end local v6    # "frag":Lorg/mozilla/javascript/ast/XmlFragment;
    .end local v7    # "xexpr":Lorg/mozilla/javascript/ast/XmlExpression;
    .end local v9    # "isXmlAttr":Z
    .end local v10    # "expr":Lorg/mozilla/javascript/Node;
    :goto_5
    goto :goto_1

    .line 1430
    :cond_5
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1431
    return-object v0
.end method

.method private transformXmlMemberGet(Lorg/mozilla/javascript/ast/XmlMemberGet;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/ast/XmlMemberGet;

    .line 1435
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getMemberRef()Lorg/mozilla/javascript/ast/XmlRef;

    move-result-object v0

    .line 1436
    .local v0, "ref":Lorg/mozilla/javascript/ast/XmlRef;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1437
    .local v1, "pn":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/XmlRef;->isAttributeAccess()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1438
    .local v2, "flags":I
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getType()I

    move-result v3

    const/16 v4, 0x93

    if-ne v3, v4, :cond_1

    .line 1439
    or-int/lit8 v2, v2, 0x4

    .line 1440
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    goto :goto_1

    .line 1442
    :cond_1
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v4, 0x70

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1444
    :goto_1
    invoke-direct {p0, v1, v0, v2}, Lorg/mozilla/javascript/IRFactory;->transformXmlRef(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/XmlRef;I)Lorg/mozilla/javascript/Node;

    move-result-object v3

    return-object v3
.end method

.method private transformXmlRef(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/XmlRef;I)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "pn"    # Lorg/mozilla/javascript/Node;
    .param p2, "node"    # Lorg/mozilla/javascript/ast/XmlRef;
    .param p3, "memberTypeFlags"    # I

    .line 1454
    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x97

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1455
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/XmlRef;->getNamespace()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    .line 1456
    .local v0, "namespace":Lorg/mozilla/javascript/ast/Name;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 1457
    .local v1, "ns":Ljava/lang/String;
    :goto_0
    if-eqz v1, :cond_2

    .line 1458
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1459
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x94

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1461
    :cond_2
    instance-of v2, p2, Lorg/mozilla/javascript/ast/XmlPropRef;

    if-eqz v2, :cond_3

    .line 1462
    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/ast/XmlPropRef;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/XmlPropRef;->getPropName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v2

    .line 1463
    .local v2, "name":Ljava/lang/String;
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 1464
    invoke-direct {p0, p1, v1, v2, p3}, Lorg/mozilla/javascript/IRFactory;->createPropertyGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/Node;

    move-result-object v3

    return-object v3

    .line 1466
    .end local v2    # "name":Ljava/lang/String;
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x56

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1467
    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/ast/XmlElemRef;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/XmlElemRef;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1468
    .local v2, "expr":Lorg/mozilla/javascript/Node;
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v4, 0x57

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1469
    invoke-direct {p0, p1, v1, v2, p3}, Lorg/mozilla/javascript/IRFactory;->createElementGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v3

    return-object v3
.end method

.method private transformXmlRef(Lorg/mozilla/javascript/ast/XmlRef;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/XmlRef;

    .line 1449
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlRef;->isAttributeAccess()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1450
    .local v0, "memberTypeFlags":I
    :goto_0
    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/javascript/IRFactory;->transformXmlRef(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/XmlRef;I)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1
.end method

.method private transformYield(Lorg/mozilla/javascript/ast/Yield;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/Yield;

    .line 1380
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 1381
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getValue()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getValue()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1382
    .local v0, "kid":Lorg/mozilla/javascript/Node;
    :goto_0
    if-eqz v0, :cond_1

    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getType()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getLineno()I

    move-result v3

    invoke-direct {v1, v2, v0, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;I)V

    return-object v1

    .line 1383
    :cond_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getType()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getLineno()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lorg/mozilla/javascript/Node;-><init>(II)V

    return-object v1
.end method


# virtual methods
.method decompile(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 2476
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 2507
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unexpected token: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v1

    invoke-static {v1}, Lorg/mozilla/javascript/Token;->typeToName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/Kit;->codeBug(Ljava/lang/String;)Ljava/lang/RuntimeException;

    goto :goto_0

    .line 2499
    :sswitch_0
    goto :goto_0

    .line 2493
    :sswitch_1
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getBigInt()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addBigInt(Ljava/math/BigInteger;)V

    .line 2494
    goto :goto_0

    .line 2481
    :sswitch_2
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ObjectLiteral;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompileObjectLiteral(Lorg/mozilla/javascript/ast/ObjectLiteral;)V

    .line 2482
    goto :goto_0

    .line 2478
    :sswitch_3
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompileArrayLiteral(Lorg/mozilla/javascript/ast/ArrayLiteral;)V

    .line 2479
    goto :goto_0

    .line 2504
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2505
    goto :goto_0

    .line 2484
    :sswitch_5
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addString(Ljava/lang/String;)V

    .line 2485
    goto :goto_0

    .line 2490
    :sswitch_6
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/NumberLiteral;->getNumber()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/Decompiler;->addNumber(D)V

    .line 2491
    goto :goto_0

    .line 2487
    :sswitch_7
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    .line 2488
    goto :goto_0

    .line 2501
    :sswitch_8
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ElementGet;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompileElementGet(Lorg/mozilla/javascript/ast/ElementGet;)V

    .line 2502
    goto :goto_0

    .line 2496
    :sswitch_9
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompilePropertyGet(Lorg/mozilla/javascript/ast/PropertyGet;)V

    .line 2497
    nop

    .line 2509
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_9
        0x24 -> :sswitch_8
        0x27 -> :sswitch_7
        0x28 -> :sswitch_6
        0x29 -> :sswitch_5
        0x2b -> :sswitch_4
        0x42 -> :sswitch_3
        0x43 -> :sswitch_2
        0x53 -> :sswitch_1
        0x84 -> :sswitch_0
    .end sparse-switch
.end method

.method decompileArrayLiteral(Lorg/mozilla/javascript/ast/ArrayLiteral;)V
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ArrayLiteral;

    .line 2513
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x56

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2514
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getElements()Ljava/util/List;

    move-result-object v0

    .line 2515
    .local v0, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 2516
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 2517
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    .line 2518
    .local v3, "elem":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2519
    add-int/lit8 v4, v1, -0x1

    if-ge v2, v4, :cond_0

    .line 2520
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v5, 0x5c

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2516
    .end local v3    # "elem":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2523
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x57

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2524
    return-void
.end method

.method decompileElementGet(Lorg/mozilla/javascript/ast/ElementGet;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ElementGet;

    .line 2556
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ElementGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2557
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x56

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2558
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ElementGet;->getElement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2559
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x57

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2560
    return-void
.end method

.method decompileFunctionHeader(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p1, "fn"    # Lorg/mozilla/javascript/ast/FunctionNode;

    .line 2441
    const/4 v0, 0x0

    .line 2442
    .local v0, "mexpr":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2443
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Decompiler;->addName(Ljava/lang/String;)V

    goto :goto_0

    .line 2444
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getMemberExprNode()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2445
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getMemberExprNode()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 2447
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_2

    move v1, v4

    goto :goto_1

    :cond_2
    move v1, v3

    .line 2448
    .local v1, "isArrow":Z
    :goto_1
    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getLp()I

    move-result v2

    const/4 v5, -0x1

    if-ne v2, v5, :cond_3

    move v3, v4

    :cond_3
    move v2, v3

    .line 2449
    .local v2, "noParen":Z
    if-nez v2, :cond_4

    .line 2450
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v5, 0x5a

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2452
    :cond_4
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getParams()Ljava/util/List;

    move-result-object v3

    .line 2453
    .local v3, "params":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v4

    .line 2454
    .local v5, "last":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    if-gt v4, v5, :cond_7

    .line 2455
    if-lez v4, :cond_5

    .line 2456
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0x5c

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2458
    :cond_5
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v6

    if-eqz v6, :cond_6

    if-ne v4, v5, :cond_6

    .line 2459
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v7, 0xae

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2461
    :cond_6
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2454
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 2463
    .end local v4    # "i":I
    :cond_7
    if-nez v2, :cond_8

    .line 2464
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x5b

    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2466
    :cond_8
    if-eqz v1, :cond_9

    .line 2467
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0xa8

    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2469
    :cond_9
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->isExpressionClosure()Z

    move-result v4

    if-nez v4, :cond_a

    .line 2470
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x58

    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/Decompiler;->addEOL(I)V

    .line 2472
    :cond_a
    return-object v0
.end method

.method decompileObjectLiteral(Lorg/mozilla/javascript/ast/ObjectLiteral;)V
    .locals 7
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ObjectLiteral;

    .line 2528
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x58

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2529
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->getElements()Ljava/util/List;

    move-result-object v0

    .line 2530
    .local v0, "props":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ObjectProperty;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 2531
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_2

    .line 2532
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/ObjectProperty;

    .line 2533
    .local v3, "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2534
    const/16 v5, 0x1a

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/ast/ObjectProperty;->getProp(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 2535
    .local v4, "shorthandPropertyName":Z
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ObjectProperty;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2536
    if-nez v4, :cond_0

    .line 2537
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x6b

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2538
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ObjectProperty;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2540
    :cond_0
    add-int/lit8 v5, v1, -0x1

    if-ge v2, v5, :cond_1

    .line 2541
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v6, 0x5c

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2531
    .end local v3    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    .end local v4    # "shorthandPropertyName":Z
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2544
    .end local v2    # "i":I
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v3, 0x59

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2545
    return-void
.end method

.method decompilePropertyGet(Lorg/mozilla/javascript/ast/PropertyGet;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/PropertyGet;

    .line 2549
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/PropertyGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2550
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    const/16 v1, 0x70

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Decompiler;->addToken(I)V

    .line 2551
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/PropertyGet;->getProperty()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompile(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2552
    return-void
.end method

.method isDestructuring(Lorg/mozilla/javascript/Node;)Z
    .locals 1
    .param p1, "n"    # Lorg/mozilla/javascript/Node;

    .line 2437
    instance-of v0, p1, Lorg/mozilla/javascript/ast/DestructuringForm;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/DestructuringForm;

    invoke-interface {v0}, Lorg/mozilla/javascript/ast/DestructuringForm;->isDestructuring()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 136
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 215
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ExpressionStatement;

    if-eqz v0, :cond_1

    .line 216
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformExprStmt(Lorg/mozilla/javascript/ast/ExpressionStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 192
    :sswitch_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformTemplateLiteralCall(Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 190
    :sswitch_1
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/TemplateLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformTemplateLiteral(Lorg/mozilla/javascript/ast/TemplateLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 164
    :sswitch_2
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/GeneratorExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformGenExpr(Lorg/mozilla/javascript/ast/GeneratorExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 138
    :sswitch_3
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ArrayComprehension;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformArrayComp(Lorg/mozilla/javascript/ast/ArrayComprehension;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 198
    :sswitch_4
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformScript(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 144
    :sswitch_5
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformBlock(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 155
    :sswitch_6
    return-object p1

    .line 210
    :sswitch_7
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/WithStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformWith(Lorg/mozilla/javascript/ast/WithStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 150
    :sswitch_8
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ContinueStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformContinue(Lorg/mozilla/javascript/ast/ContinueStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 146
    :sswitch_9
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/BreakStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformBreak(Lorg/mozilla/javascript/ast/BreakStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 157
    :sswitch_a
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ForInLoop;

    if-eqz v0, :cond_0

    .line 158
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ForInLoop;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformForInLoop(Lorg/mozilla/javascript/ast/ForInLoop;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 160
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ForLoop;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformForLoop(Lorg/mozilla/javascript/ast/ForLoop;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 152
    :sswitch_b
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/DoLoop;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformDoLoop(Lorg/mozilla/javascript/ast/DoLoop;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 208
    :sswitch_c
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/WhileLoop;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformWhileLoop(Lorg/mozilla/javascript/ast/WhileLoop;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 202
    :sswitch_d
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/SwitchStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformSwitch(Lorg/mozilla/javascript/ast/SwitchStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 172
    :sswitch_e
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/IfStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformIf(Lorg/mozilla/javascript/ast/IfStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 162
    :sswitch_f
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformFunction(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 170
    :sswitch_10
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ConditionalExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformCondExpr(Lorg/mozilla/javascript/ast/ConditionalExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 206
    :sswitch_11
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/TryStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformTry(Lorg/mozilla/javascript/ast/TryStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 142
    :sswitch_12
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/BigIntLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformBigInt(Lorg/mozilla/javascript/ast/BigIntLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 213
    :sswitch_13
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Yield;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformYield(Lorg/mozilla/javascript/ast/Yield;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 188
    :sswitch_14
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ObjectLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformObjectLiteral(Lorg/mozilla/javascript/ast/ObjectLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 140
    :sswitch_15
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformArrayLiteral(Lorg/mozilla/javascript/ast/ArrayLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 204
    :sswitch_16
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ThrowStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformThrow(Lorg/mozilla/javascript/ast/ThrowStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 194
    :sswitch_17
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/RegExpLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformRegExp(Lorg/mozilla/javascript/ast/RegExpLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 179
    :sswitch_18
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 200
    :sswitch_19
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformString(Lorg/mozilla/javascript/ast/StringLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 184
    :sswitch_1a
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformNumber(Lorg/mozilla/javascript/ast/NumberLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 182
    :sswitch_1b
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformName(Lorg/mozilla/javascript/ast/Name;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 148
    :sswitch_1c
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionCall;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformFunctionCall(Lorg/mozilla/javascript/ast/FunctionCall;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 166
    :sswitch_1d
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ElementGet;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformElementGet(Lorg/mozilla/javascript/ast/ElementGet;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 168
    :sswitch_1e
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformPropertyGet(Lorg/mozilla/javascript/ast/PropertyGet;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 186
    :sswitch_1f
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/NewExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformNewExpr(Lorg/mozilla/javascript/ast/NewExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 196
    :sswitch_20
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ReturnStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformReturn(Lorg/mozilla/javascript/ast/ReturnStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 218
    :cond_1
    instance-of v0, p1, Lorg/mozilla/javascript/ast/Assignment;

    if-eqz v0, :cond_2

    .line 219
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Assignment;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformAssignment(Lorg/mozilla/javascript/ast/Assignment;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 221
    :cond_2
    instance-of v0, p1, Lorg/mozilla/javascript/ast/UnaryExpression;

    if-eqz v0, :cond_3

    .line 222
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/UnaryExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformUnary(Lorg/mozilla/javascript/ast/UnaryExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 224
    :cond_3
    instance-of v0, p1, Lorg/mozilla/javascript/ast/UpdateExpression;

    if-eqz v0, :cond_4

    .line 225
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/UpdateExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformUpdate(Lorg/mozilla/javascript/ast/UpdateExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 227
    :cond_4
    instance-of v0, p1, Lorg/mozilla/javascript/ast/XmlMemberGet;

    if-eqz v0, :cond_5

    .line 228
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/XmlMemberGet;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformXmlMemberGet(Lorg/mozilla/javascript/ast/XmlMemberGet;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 230
    :cond_5
    instance-of v0, p1, Lorg/mozilla/javascript/ast/InfixExpression;

    if-eqz v0, :cond_6

    .line 231
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformInfix(Lorg/mozilla/javascript/ast/InfixExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 233
    :cond_6
    instance-of v0, p1, Lorg/mozilla/javascript/ast/VariableDeclaration;

    if-eqz v0, :cond_7

    .line 234
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/VariableDeclaration;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformVariables(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 236
    :cond_7
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v0, :cond_8

    .line 237
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformParenExpr(Lorg/mozilla/javascript/ast/ParenthesizedExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 239
    :cond_8
    instance-of v0, p1, Lorg/mozilla/javascript/ast/LabeledStatement;

    if-eqz v0, :cond_9

    .line 240
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformLabeledStatement(Lorg/mozilla/javascript/ast/LabeledStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 242
    :cond_9
    instance-of v0, p1, Lorg/mozilla/javascript/ast/LetNode;

    if-eqz v0, :cond_a

    .line 243
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/LetNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformLetNode(Lorg/mozilla/javascript/ast/LetNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 245
    :cond_a
    instance-of v0, p1, Lorg/mozilla/javascript/ast/XmlRef;

    if-eqz v0, :cond_b

    .line 246
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/XmlRef;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformXmlRef(Lorg/mozilla/javascript/ast/XmlRef;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 248
    :cond_b
    instance-of v0, p1, Lorg/mozilla/javascript/ast/XmlLiteral;

    if-eqz v0, :cond_c

    .line 249
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/XmlLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformXmlLiteral(Lorg/mozilla/javascript/ast/XmlLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 251
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t transform: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_20
        0x1e -> :sswitch_1f
        0x21 -> :sswitch_1e
        0x24 -> :sswitch_1d
        0x26 -> :sswitch_1c
        0x27 -> :sswitch_1b
        0x28 -> :sswitch_1a
        0x29 -> :sswitch_19
        0x2a -> :sswitch_18
        0x2b -> :sswitch_18
        0x2c -> :sswitch_18
        0x2d -> :sswitch_18
        0x30 -> :sswitch_17
        0x32 -> :sswitch_16
        0x42 -> :sswitch_15
        0x43 -> :sswitch_14
        0x49 -> :sswitch_13
        0x53 -> :sswitch_12
        0x54 -> :sswitch_11
        0x6a -> :sswitch_10
        0x71 -> :sswitch_f
        0x74 -> :sswitch_e
        0x76 -> :sswitch_d
        0x79 -> :sswitch_c
        0x7a -> :sswitch_b
        0x7b -> :sswitch_a
        0x7c -> :sswitch_9
        0x7d -> :sswitch_8
        0x7f -> :sswitch_7
        0x84 -> :sswitch_6
        0x85 -> :sswitch_5
        0x8c -> :sswitch_4
        0xa1 -> :sswitch_3
        0xa4 -> :sswitch_18
        0xa5 -> :sswitch_6
        0xa6 -> :sswitch_2
        0xa9 -> :sswitch_13
        0xaa -> :sswitch_1
        0xad -> :sswitch_0
    .end sparse-switch
.end method

.method public transformTree(Lorg/mozilla/javascript/ast/AstRoot;)Lorg/mozilla/javascript/ast/ScriptNode;
    .locals 4
    .param p1, "root"    # Lorg/mozilla/javascript/ast/AstRoot;

    .line 110
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object p1, v0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 111
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstRoot;->isInStrictMode()Z

    move-result v1

    iput-boolean v1, v0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 112
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Decompiler;->getCurrentOffset()I

    move-result v0

    .line 118
    .local v0, "sourceStartOffset":I
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ast/ScriptNode;

    .line 120
    .local v1, "script":Lorg/mozilla/javascript/ast/ScriptNode;
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Decompiler;->getCurrentOffset()I

    move-result v2

    .line 121
    .local v2, "sourceEndOffset":I
    invoke-virtual {v1, v0, v2}, Lorg/mozilla/javascript/ast/ScriptNode;->setEncodedSourceBounds(II)V

    .line 123
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v3, v3, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->isGeneratingSource()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 124
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    invoke-virtual {v3}, Lorg/mozilla/javascript/Decompiler;->getEncodedSource()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/ScriptNode;->setEncodedSource(Ljava/lang/String;)V

    .line 127
    :cond_0
    const/4 v3, 0x0

    iput-object v3, p0, Lorg/mozilla/javascript/IRFactory;->decompiler:Lorg/mozilla/javascript/Decompiler;

    .line 128
    return-object v1
.end method
