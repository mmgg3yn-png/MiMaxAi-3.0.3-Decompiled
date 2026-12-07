.class public Lorg/mozilla/javascript/optimizer/ClassCompiler;
.super Ljava/lang/Object;
.source "ClassCompiler.java"


# instance fields
.field private compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private mainMethodClassName:Ljava/lang/String;

.field private targetExtends:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private targetImplements:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 1
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    if-eqz p1, :cond_0

    .line 32
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 33
    const-string v0, "org.mozilla.javascript.optimizer.OptRuntime"

    iput-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->mainMethodClassName:Ljava/lang/String;

    .line 34
    return-void

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method


# virtual methods
.method public compileToClassFiles(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)[Ljava/lang/Object;
    .locals 20
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "sourceLocation"    # Ljava/lang/String;
    .param p3, "lineno"    # I
    .param p4, "mainClassName"    # Ljava/lang/String;

    .line 112
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    new-instance v2, Lorg/mozilla/javascript/Parser;

    iget-object v3, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-direct {v2, v3}, Lorg/mozilla/javascript/Parser;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 113
    .local v2, "p":Lorg/mozilla/javascript/Parser;
    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    invoke-virtual {v2, v3, v4, v5}, Lorg/mozilla/javascript/Parser;->parse(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/ast/AstRoot;

    move-result-object v6

    .line 114
    .local v6, "ast":Lorg/mozilla/javascript/ast/AstRoot;
    new-instance v7, Lorg/mozilla/javascript/IRFactory;

    iget-object v8, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/IRFactory;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 115
    .local v7, "irf":Lorg/mozilla/javascript/IRFactory;
    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/IRFactory;->transformTree(Lorg/mozilla/javascript/ast/AstRoot;)Lorg/mozilla/javascript/ast/ScriptNode;

    move-result-object v14

    .line 118
    .local v14, "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    const/4 v7, 0x0

    .line 119
    const/4 v6, 0x0

    .line 120
    const/4 v2, 0x0

    .line 122
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->getTargetExtends()Ljava/lang/Class;

    move-result-object v15

    .line 123
    .local v15, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->getTargetImplements()[Ljava/lang/Class;

    move-result-object v13

    .line 125
    .local v13, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    if-nez v13, :cond_0

    if-nez v15, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    move/from16 v16, v8

    .line 126
    .local v16, "isPrimary":Z
    if-eqz v16, :cond_1

    .line 127
    move-object/from16 v8, p4

    move-object v12, v8

    .local v8, "scriptClassName":Ljava/lang/String;
    goto :goto_1

    .line 129
    .end local v8    # "scriptClassName":Ljava/lang/String;
    :cond_1
    const-string v8, "1"

    invoke-virtual {v0, v1, v8}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->makeAuxiliaryClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v12, v8

    .line 132
    .local v12, "scriptClassName":Ljava/lang/String;
    :goto_1
    new-instance v8, Lorg/mozilla/javascript/optimizer/Codegen;

    invoke-direct {v8}, Lorg/mozilla/javascript/optimizer/Codegen;-><init>()V

    move-object v11, v8

    .line 133
    .local v11, "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    iget-object v8, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->mainMethodClassName:Ljava/lang/String;

    invoke-virtual {v11, v8}, Lorg/mozilla/javascript/optimizer/Codegen;->setMainMethodClass(Ljava/lang/String;)V

    .line 134
    iget-object v9, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 136
    invoke-virtual {v14}, Lorg/mozilla/javascript/ast/ScriptNode;->getEncodedSource()Ljava/lang/String;

    move-result-object v17

    .line 135
    const/16 v18, 0x0

    move-object v8, v11

    move-object v10, v12

    move-object/from16 v19, v11

    .end local v11    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    .local v19, "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    move-object v11, v14

    move-object v0, v12

    .end local v12    # "scriptClassName":Ljava/lang/String;
    .local v0, "scriptClassName":Ljava/lang/String;
    move-object/from16 v12, v17

    move-object/from16 v17, v2

    move-object v2, v13

    .end local v13    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v2, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v17, "p":Lorg/mozilla/javascript/Parser;
    move/from16 v13, v18

    invoke-virtual/range {v8 .. v13}, Lorg/mozilla/javascript/optimizer/Codegen;->compileToClassFile(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)[B

    move-result-object v8

    .line 138
    .local v8, "scriptClassBytes":[B
    if-eqz v16, :cond_2

    .line 139
    filled-new-array {v0, v8}, [Ljava/lang/Object;

    move-result-object v9

    return-object v9

    .line 141
    :cond_2
    invoke-virtual {v14}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v9

    .line 142
    .local v9, "functionCount":I
    new-instance v10, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v10, v9}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    .line 143
    .local v10, "functionNames":Lorg/mozilla/javascript/ObjToIntMap;
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_2
    if-eq v11, v9, :cond_4

    .line 144
    invoke-virtual {v14, v11}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v12

    .line 145
    .local v12, "ofn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v13

    .line 146
    .local v13, "name":Ljava/lang/String;
    if-eqz v13, :cond_3

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v18

    if-eqz v18, :cond_3

    .line 147
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v3

    invoke-virtual {v10, v13, v3}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 143
    .end local v12    # "ofn":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v13    # "name":Ljava/lang/String;
    :cond_3
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v3, p1

    goto :goto_2

    .line 150
    .end local v11    # "i":I
    :cond_4
    if-nez v15, :cond_5

    .line 151
    sget-object v15, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    .line 153
    :cond_5
    nop

    .line 154
    invoke-static {v10, v1, v15, v2, v0}, Lorg/mozilla/javascript/JavaAdapter;->createAdapterCode(Lorg/mozilla/javascript/ObjToIntMap;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;Ljava/lang/String;)[B

    move-result-object v3

    .line 157
    .local v3, "mainClassBytes":[B
    filled-new-array {v1, v3, v0, v8}, [Ljava/lang/Object;

    move-result-object v11

    return-object v11
.end method

.method public getCompilerEnv()Lorg/mozilla/javascript/CompilerEnvirons;
    .locals 1

    .line 58
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    return-object v0
.end method

.method public getMainMethodClass()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->mainMethodClassName:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetExtends()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetExtends:Ljava/lang/Class;

    return-object v0
.end method

.method public getTargetImplements()[Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetImplements:[Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetImplements:[Ljava/lang/Class;

    invoke-virtual {v0}, [Ljava/lang/Class;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Class;

    :goto_0
    return-object v0
.end method

.method protected makeAuxiliaryClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "mainClassName"    # Ljava/lang/String;
    .param p2, "auxMarker"    # Ljava/lang/String;

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setMainMethodClass(Ljava/lang/String;)V
    .locals 0
    .param p1, "className"    # Ljava/lang/String;

    .line 44
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->mainMethodClassName:Ljava/lang/String;

    .line 45
    return-void
.end method

.method public setTargetExtends(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 72
    .local p1, "extendsClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetExtends:Ljava/lang/Class;

    .line 73
    return-void
.end method

.method public setTargetImplements([Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 87
    .local p1, "implementsClasses":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, [Ljava/lang/Class;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Class;

    :goto_0
    iput-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetImplements:[Ljava/lang/Class;

    .line 88
    return-void
.end method
