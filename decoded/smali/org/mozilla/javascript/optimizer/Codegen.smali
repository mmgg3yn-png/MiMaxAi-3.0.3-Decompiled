.class public Lorg/mozilla/javascript/optimizer/Codegen;
.super Ljava/lang/Object;
.source "Codegen.java"

# interfaces
.implements Lorg/mozilla/javascript/Evaluator;


# static fields
.field static final DEFAULT_MAIN_METHOD_CLASS:Ljava/lang/String; = "org.mozilla.javascript.optimizer.OptRuntime"

.field static final FUNCTION_CONSTRUCTOR_SIGNATURE:Ljava/lang/String; = "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;I)V"

.field static final FUNCTION_INIT_SIGNATURE:Ljava/lang/String; = "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V"

.field static final ID_FIELD_NAME:Ljava/lang/String; = "_id"

.field static final REGEXP_INIT_METHOD_NAME:Ljava/lang/String; = "_reInit"

.field static final REGEXP_INIT_METHOD_SIGNATURE:Ljava/lang/String; = "(Lorg/mozilla/javascript/Context;)V"

.field private static final SUPER_CLASS_NAME:Ljava/lang/String; = "org.mozilla.javascript.NativeFunction"

.field static final TEMPLATE_LITERAL_INIT_METHOD_NAME:Ljava/lang/String; = "_qInit"

.field static final TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE:Ljava/lang/String; = "()V"

.field private static final globalLock:Ljava/lang/Object;

.field private static globalSerialClassCounter:I


# instance fields
.field private compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private directCallTargets:Lorg/mozilla/javascript/ObjArray;

.field private itsConstantList:[D

.field private itsConstantListSize:I

.field mainClassName:Ljava/lang/String;

.field mainClassSignature:Ljava/lang/String;

.field private mainMethodClass:Ljava/lang/String;

.field private scriptOrFnIndexes:Lorg/mozilla/javascript/ObjToIntMap;

.field scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1320
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/optimizer/Codegen;->globalLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1329
    const-string v0, "org.mozilla.javascript.optimizer.OptRuntime"

    iput-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainMethodClass:Ljava/lang/String;

    return-void
.end method

.method private static addDoubleWrap(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 4
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 1210
    const-string v0, "wrapDouble"

    const-string v1, "(D)Ljava/lang/Double;"

    const/16 v2, 0xb8

    const-string v3, "org/mozilla/javascript/optimizer/OptRuntime"

    invoke-virtual {p0, v2, v3, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1215
    return-void
.end method

.method static badTree()Ljava/lang/RuntimeException;
    .locals 2

    .line 1295
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Bad tree in codegen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static collectScriptNodes_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/ObjArray;)V
    .locals 3
    .param p0, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p1, "x"    # Lorg/mozilla/javascript/ObjArray;

    .line 242
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/ObjArray;->add(Ljava/lang/Object;)V

    .line 243
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v0

    .line 244
    .local v0, "nestedCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_0

    .line 245
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v2

    invoke-static {v2, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->collectScriptNodes_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/ObjArray;)V

    .line 244
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 247
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method private defineClass(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Class;
    .locals 9
    .param p1, "bytecode"    # Ljava/lang/Object;
    .param p2, "staticSecurityDomain"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 130
    move-object v0, p1

    check-cast v0, [Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 131
    .local v0, "nameBytesPair":[Ljava/lang/Object;
    const/4 v1, 0x0

    aget-object v1, v0, v1

    check-cast v1, Ljava/lang/String;

    .line 132
    .local v1, "className":Ljava/lang/String;
    const/4 v2, 0x1

    aget-object v2, v0, v2

    check-cast v2, [B

    check-cast v2, [B

    .line 136
    .local v2, "classBytes":[B
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 138
    .local v3, "rhinoLoader":Ljava/lang/ClassLoader;
    invoke-static {v3, p2}, Lorg/mozilla/javascript/SecurityController;->createLoader(Ljava/lang/ClassLoader;Ljava/lang/Object;)Lorg/mozilla/javascript/GeneratedClassLoader;

    move-result-object v4

    .line 141
    .local v4, "loader":Lorg/mozilla/javascript/GeneratedClassLoader;
    :try_start_0
    invoke-interface {v4, v1, v2}, Lorg/mozilla/javascript/GeneratedClassLoader;->defineClass(Ljava/lang/String;[B)Ljava/lang/Class;

    move-result-object v5

    .line 142
    .local v5, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-interface {v4, v5}, Lorg/mozilla/javascript/GeneratedClassLoader;->linkClass(Ljava/lang/Class;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    return-object v5

    .line 146
    .end local v5    # "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_0
    move-exception v5

    .line 147
    .local v5, "x":Ljava/lang/IllegalArgumentException;
    move-object v6, v5

    .local v6, "e":Ljava/lang/Exception;
    goto :goto_0

    .line 144
    .end local v5    # "x":Ljava/lang/IllegalArgumentException;
    .end local v6    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v5

    .line 145
    .local v5, "x":Ljava/lang/SecurityException;
    move-object v6, v5

    .line 148
    .end local v5    # "x":Ljava/lang/SecurityException;
    .restart local v6    # "e":Ljava/lang/Exception;
    nop

    .line 149
    :goto_0
    new-instance v5, Ljava/lang/RuntimeException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Malformed optimizer package "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method private emitConstantDudeInitializers(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 12
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 1109
    iget v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantListSize:I

    .line 1110
    .local v0, "N":I
    if-nez v0, :cond_0

    return-void

    .line 1112
    :cond_0
    const-string v1, "()V"

    const/16 v2, 0x18

    const-string v3, "<clinit>"

    invoke-virtual {p1, v3, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1114
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    .line 1115
    .local v1, "array":[D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v0, :cond_2

    .line 1116
    aget-wide v3, v1, v2

    .line 1117
    .local v3, "num":D
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "_k"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1118
    .local v5, "constantName":Ljava/lang/String;
    invoke-static {v3, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->getStaticConstantWrapperType(D)Ljava/lang/String;

    move-result-object v6

    .line 1119
    .local v6, "constantType":Ljava/lang/String;
    const/16 v7, 0xa

    invoke-virtual {p1, v5, v6, v7}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1120
    double-to-int v7, v3

    .line 1121
    .local v7, "inum":I
    int-to-double v8, v7

    cmpl-double v8, v8, v3

    if-nez v8, :cond_1

    .line 1122
    invoke-virtual {p1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1123
    const-string v8, "valueOf"

    const-string v9, "(I)Ljava/lang/Integer;"

    const/16 v10, 0xb8

    const-string v11, "java/lang/Integer"

    invoke-virtual {p1, v10, v11, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1129
    :cond_1
    invoke-virtual {p1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(D)V

    .line 1130
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->addDoubleWrap(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 1132
    :goto_1
    const/16 v8, 0xb3

    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {p1, v8, v9, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1115
    .end local v3    # "num":D
    .end local v5    # "constantName":Ljava/lang/String;
    .end local v6    # "constantType":Ljava/lang/String;
    .end local v7    # "inum":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1135
    .end local v2    # "i":I
    :cond_2
    const/16 v2, 0xb1

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1136
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 1137
    return-void
.end method

.method private emitDirectConstructor(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V
    .locals 9
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "ofn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 319
    iget-object v0, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    .line 320
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/optimizer/Codegen;->getDirectCtorName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    .line 321
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodSignature(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v1

    .line 319
    const/16 v2, 0xa

    invoke-virtual {p1, v0, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 324
    iget-object v0, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v0

    .line 325
    .local v0, "argCount":I
    mul-int/lit8 v1, v0, 0x3

    add-int/lit8 v1, v1, 0x4

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 327
    .local v1, "firstLocal":I
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 328
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 329
    const/4 v4, 0x2

    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 330
    const-string v5, "createObject"

    const-string v6, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;"

    const/16 v7, 0xb6

    const-string v8, "org/mozilla/javascript/BaseFunction"

    invoke-virtual {p1, v7, v8, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addAStore(I)V

    .line 339
    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 340
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 341
    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 342
    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 343
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 344
    mul-int/lit8 v3, v2, 0x3

    add-int/lit8 v3, v3, 0x4

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 345
    mul-int/lit8 v3, v2, 0x3

    add-int/lit8 v3, v3, 0x5

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addDLoad(I)V

    .line 343
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 347
    .end local v2    # "i":I
    :cond_0
    mul-int/lit8 v2, v0, 0x3

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 348
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    iget-object v3, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    .line 351
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    .line 352
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodSignature(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v4

    .line 348
    const/16 v5, 0xb8

    invoke-virtual {p1, v5, v2, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v2

    .line 354
    .local v2, "exitLabel":I
    const/16 v3, 0x59

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 355
    const/16 v3, 0xc1

    const-string v4, "org/mozilla/javascript/Scriptable"

    invoke-virtual {p1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 356
    const/16 v3, 0x99

    invoke-virtual {p1, v3, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 358
    const/16 v3, 0xc0

    invoke-virtual {p1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 359
    const/16 v3, 0xb0

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 360
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 362
    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 363
    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 365
    add-int/lit8 v3, v1, 0x1

    int-to-short v3, v3

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 366
    return-void
.end method

.method private emitRegExpInit(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 18
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 963
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 964
    .local v2, "totalRegCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v4, v4

    if-eq v3, v4, :cond_0

    .line 965
    iget-object v4, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpCount()I

    move-result v4

    add-int/2addr v2, v4

    .line 964
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 967
    .end local v3    # "i":I
    :cond_0
    if-nez v2, :cond_1

    .line 968
    return-void

    .line 971
    :cond_1
    const-string v3, "_reInit"

    const-string v4, "(Lorg/mozilla/javascript/Context;)V"

    const/16 v5, 0xa

    invoke-virtual {v1, v3, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 975
    const/16 v3, 0x4a

    const-string v4, "_reInitDone"

    const-string v6, "Z"

    invoke-virtual {v1, v4, v6, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 976
    const/16 v3, 0xb2

    iget-object v7, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {v1, v3, v7, v4, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 977
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v3

    .line 978
    .local v3, "doInit":I
    const/16 v7, 0x99

    invoke-virtual {v1, v7, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 979
    const/16 v7, 0xb1

    invoke-virtual {v1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 980
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 983
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 984
    const-string v9, "checkRegExpProxy"

    const-string v10, "(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;"

    const/16 v11, 0xb8

    const-string v12, "org/mozilla/javascript/ScriptRuntime"

    invoke-virtual {v1, v11, v12, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 989
    const/4 v9, 0x1

    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addAStore(I)V

    .line 993
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_1
    iget-object v11, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v11, v11

    if-eq v10, v11, :cond_4

    .line 994
    iget-object v11, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v11, v11, v10

    .line 995
    .local v11, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpCount()I

    move-result v13

    .line 996
    .local v13, "regCount":I
    const/4 v14, 0x0

    .local v14, "j":I
    :goto_2
    if-eq v14, v13, :cond_3

    .line 997
    invoke-virtual {v0, v11, v14}, Lorg/mozilla/javascript/optimizer/Codegen;->getCompiledRegexpName(Lorg/mozilla/javascript/ast/ScriptNode;I)Ljava/lang/String;

    move-result-object v15

    .line 998
    .local v15, "reFieldName":Ljava/lang/String;
    const-string v7, "Ljava/lang/Object;"

    .line 999
    .local v7, "reFieldType":Ljava/lang/String;
    invoke-virtual {v11, v14}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpString(I)Ljava/lang/String;

    move-result-object v12

    .line 1000
    .local v12, "reString":Ljava/lang/String;
    invoke-virtual {v11, v14}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpFlags(I)Ljava/lang/String;

    move-result-object v8

    .line 1001
    .local v8, "reFlags":Ljava/lang/String;
    invoke-virtual {v1, v15, v7, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1002
    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 1003
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 1004
    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 1005
    if-nez v8, :cond_2

    .line 1006
    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto :goto_3

    .line 1008
    :cond_2
    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 1010
    :goto_3
    const-string v5, "compileRegExp"

    const-string v9, "(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;"

    move/from16 v16, v2

    .end local v2    # "totalRegCount":I
    .local v16, "totalRegCount":I
    const/16 v2, 0xb9

    move/from16 v17, v3

    .end local v3    # "doInit":I
    .local v17, "doInit":I
    const-string v3, "org/mozilla/javascript/RegExpProxy"

    invoke-virtual {v1, v2, v3, v5, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1017
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const/16 v3, 0xb3

    invoke-virtual {v1, v3, v2, v15, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 996
    .end local v7    # "reFieldType":Ljava/lang/String;
    .end local v8    # "reFlags":Ljava/lang/String;
    .end local v12    # "reString":Ljava/lang/String;
    .end local v15    # "reFieldName":Ljava/lang/String;
    add-int/lit8 v14, v14, 0x1

    move/from16 v2, v16

    move/from16 v3, v17

    const/16 v5, 0xa

    const/16 v7, 0xb1

    const/4 v8, 0x0

    const/4 v9, 0x1

    goto :goto_2

    .end local v16    # "totalRegCount":I
    .end local v17    # "doInit":I
    .restart local v2    # "totalRegCount":I
    .restart local v3    # "doInit":I
    :cond_3
    move/from16 v16, v2

    move/from16 v17, v3

    .line 993
    .end local v2    # "totalRegCount":I
    .end local v3    # "doInit":I
    .end local v11    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local v13    # "regCount":I
    .end local v14    # "j":I
    .restart local v16    # "totalRegCount":I
    .restart local v17    # "doInit":I
    add-int/lit8 v10, v10, 0x1

    const/16 v5, 0xa

    const/16 v7, 0xb1

    const/4 v8, 0x0

    const/4 v9, 0x1

    goto :goto_1

    .end local v16    # "totalRegCount":I
    .end local v17    # "doInit":I
    .restart local v2    # "totalRegCount":I
    .restart local v3    # "doInit":I
    :cond_4
    move/from16 v16, v2

    move/from16 v17, v3

    .line 1021
    .end local v2    # "totalRegCount":I
    .end local v3    # "doInit":I
    .end local v10    # "i":I
    .restart local v16    # "totalRegCount":I
    .restart local v17    # "doInit":I
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1022
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const/16 v3, 0xb3

    invoke-virtual {v1, v3, v2, v4, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1023
    const/16 v2, 0xb1

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1024
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 1025
    return-void
.end method

.method private emitTemplateLiteralInit(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 20
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 1044
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 1045
    .local v2, "totalTemplateLiteralCount":I
    iget-object v3, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v4, v3

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_0

    aget-object v7, v3, v6

    .line 1046
    .local v7, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralCount()I

    move-result v8

    add-int/2addr v2, v8

    .line 1045
    .end local v7    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1048
    :cond_0
    if-nez v2, :cond_1

    .line 1049
    return-void

    .line 1052
    :cond_1
    const-string v3, "_qInit"

    const-string v4, "()V"

    const/16 v6, 0xa

    invoke-virtual {v1, v3, v4, v6}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1056
    const/16 v3, 0x4a

    const-string v4, "_qInitDone"

    const-string v7, "Z"

    invoke-virtual {v1, v4, v7, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1058
    const/16 v3, 0xb2

    iget-object v8, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {v1, v3, v8, v4, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1059
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v3

    .line 1060
    .local v3, "doInit":I
    const/16 v8, 0x99

    invoke-virtual {v1, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 1061
    const/16 v8, 0xb1

    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1062
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 1066
    iget-object v9, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v10, :cond_6

    aget-object v14, v9, v11

    .line 1067
    .local v14, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-virtual {v14}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralCount()I

    move-result v15

    .line 1068
    .local v15, "qCount":I
    if-nez v15, :cond_2

    goto/16 :goto_5

    .line 1069
    :cond_2
    invoke-virtual {v0, v14}, Lorg/mozilla/javascript/optimizer/Codegen;->getTemplateLiteralName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v5

    .line 1070
    .local v5, "qFieldName":Ljava/lang/String;
    const-string v8, "[Ljava/lang/Object;"

    .line 1071
    .local v8, "qFieldType":Ljava/lang/String;
    invoke-virtual {v1, v5, v8, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1072
    invoke-virtual {v1, v15}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1073
    const-string v6, "java/lang/Object"

    const/16 v12, 0xbd

    invoke-virtual {v1, v12, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 1074
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_2
    if-ge v6, v15, :cond_5

    .line 1075
    invoke-virtual {v14, v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralStrings(I)Ljava/util/List;

    move-result-object v16

    .line 1076
    .local v16, "strings":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/TemplateCharacters;>;"
    const/16 v13, 0x59

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1077
    invoke-virtual {v1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1078
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v17

    mul-int/lit8 v13, v17, 0x2

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1079
    const-string v13, "java/lang/String"

    invoke-virtual {v1, v12, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 1080
    const/4 v13, 0x0

    .line 1081
    .local v13, "k":I
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_3
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_4

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lorg/mozilla/javascript/ast/TemplateCharacters;

    .line 1083
    .local v19, "s":Lorg/mozilla/javascript/ast/TemplateCharacters;
    const/16 v12, 0x59

    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1084
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "k":I
    .local v12, "k":I
    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1085
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getValue()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 1086
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getValue()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    goto :goto_4

    .line 1088
    :cond_3
    const/4 v13, 0x1

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1090
    :goto_4
    const/16 v13, 0x53

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1092
    const/16 v13, 0x59

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1093
    add-int/lit8 v18, v12, 0x1

    .end local v12    # "k":I
    .local v18, "k":I
    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1094
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getRawValue()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 1095
    const/16 v12, 0x53

    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1096
    .end local v19    # "s":Lorg/mozilla/javascript/ast/TemplateCharacters;
    move/from16 v13, v18

    const/16 v12, 0xbd

    goto :goto_3

    .line 1097
    .end local v18    # "k":I
    .restart local v13    # "k":I
    :cond_4
    move/from16 v18, v13

    const/16 v12, 0x53

    .end local v13    # "k":I
    .restart local v18    # "k":I
    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1074
    .end local v16    # "strings":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/TemplateCharacters;>;"
    .end local v18    # "k":I
    add-int/lit8 v6, v6, 0x1

    const/16 v12, 0xbd

    goto :goto_2

    .line 1099
    .end local v6    # "j":I
    :cond_5
    iget-object v6, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const/16 v12, 0xb3

    invoke-virtual {v1, v12, v6, v5, v8}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1066
    .end local v5    # "qFieldName":Ljava/lang/String;
    .end local v8    # "qFieldType":Ljava/lang/String;
    .end local v14    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local v15    # "qCount":I
    :goto_5
    add-int/lit8 v11, v11, 0x1

    const/16 v6, 0xa

    const/16 v8, 0xb1

    goto/16 :goto_1

    .line 1102
    :cond_6
    const/16 v12, 0xb3

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 1103
    iget-object v5, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {v1, v12, v5, v4, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1104
    const/16 v4, 0xb1

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1105
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 1106
    return-void
.end method

.method private generateCallMethod(Lorg/mozilla/classfile/ClassFileWriter;Z)V
    .locals 17
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "isStrictMode"    # Z

    .line 445
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;"

    const/16 v3, 0x11

    const-string v4, "call"

    invoke-virtual {v1, v4, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 458
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v2

    .line 459
    .local v2, "nonTopCallLabel":I
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 460
    const-string v4, "hasTopCall"

    const-string v5, "(Lorg/mozilla/javascript/Context;)Z"

    const/16 v6, 0xb8

    const-string v7, "org/mozilla/javascript/ScriptRuntime"

    invoke-virtual {v1, v6, v7, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    const/16 v4, 0x9a

    invoke-virtual {v1, v4, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 466
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 467
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 468
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 469
    const/4 v8, 0x3

    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 470
    const/4 v9, 0x4

    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 471
    invoke-virtual/range {p1 .. p2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 472
    const-string v10, "doTopCall"

    const-string v11, "(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;"

    invoke-virtual {v1, v6, v7, v10, v11}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    const/16 v7, 0xb0

    invoke-virtual {v1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 484
    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 487
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 488
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 489
    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 490
    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 491
    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 493
    iget-object v8, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v8, v8

    .line 494
    .local v8, "end":I
    if-gt v5, v8, :cond_0

    move v4, v3

    .line 496
    .local v4, "generateSwitch":Z
    :cond_0
    const/4 v5, 0x0

    .line 497
    .local v5, "switchStart":I
    const/4 v10, 0x0

    .line 498
    .local v10, "switchStackTop":I
    if-eqz v4, :cond_1

    .line 499
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 500
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "_id"

    const-string v13, "I"

    const/16 v14, 0xb4

    invoke-virtual {v1, v14, v11, v12, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 503
    add-int/lit8 v11, v8, -0x1

    invoke-virtual {v1, v3, v11}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v5

    .line 506
    :cond_1
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eq v3, v8, :cond_8

    .line 507
    iget-object v11, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v11, v11, v3

    .line 508
    .local v11, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    if-eqz v4, :cond_3

    .line 509
    if-nez v3, :cond_2

    .line 510
    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    .line 511
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()S

    move-result v10

    goto :goto_1

    .line 513
    :cond_2
    add-int/lit8 v12, v3, -0x1

    invoke-virtual {v1, v5, v12, v10}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 516
    :cond_3
    :goto_1
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v12

    const/16 v13, 0x71

    if-ne v12, v13, :cond_7

    .line 517
    invoke-static {v11}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v12

    .line 518
    .local v12, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    invoke-virtual {v12}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isTargetOfDirectCall()Z

    move-result v13

    if-eqz v13, :cond_6

    .line 519
    iget-object v13, v12, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v13}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v13

    .line 520
    .local v13, "pcount":I
    if-eqz v13, :cond_5

    .line 523
    const/4 v14, 0x0

    .local v14, "p":I
    :goto_2
    if-eq v14, v13, :cond_4

    .line 524
    const/16 v15, 0xbe

    invoke-virtual {v1, v15}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 525
    invoke-virtual {v1, v14}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 526
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v15

    .line 527
    .local v15, "undefArg":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v7

    .line 528
    .local v7, "beyond":I
    const/16 v6, 0xa4

    invoke-virtual {v1, v6, v15}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 530
    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 531
    invoke-virtual {v1, v14}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 532
    const/16 v6, 0x32

    invoke-virtual {v1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 533
    const/16 v6, 0xa7

    invoke-virtual {v1, v6, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 534
    invoke-virtual {v1, v15}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 535
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/optimizer/Codegen;->pushUndefined(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 536
    invoke-virtual {v1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 538
    const/4 v6, -0x1

    invoke-virtual {v1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->adjustStackTop(I)V

    .line 539
    move/from16 v16, v10

    .end local v10    # "switchStackTop":I
    .local v16, "switchStackTop":I
    const-wide/16 v9, 0x0

    invoke-virtual {v1, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(D)V

    .line 541
    const/4 v6, 0x4

    invoke-virtual {v1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 523
    .end local v7    # "beyond":I
    .end local v15    # "undefArg":I
    add-int/lit8 v14, v14, 0x1

    move v9, v6

    move/from16 v10, v16

    const/16 v6, 0xb8

    const/16 v7, 0xb0

    goto :goto_2

    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_4
    move v6, v9

    move/from16 v16, v10

    .end local v10    # "switchStackTop":I
    .restart local v16    # "switchStackTop":I
    goto :goto_3

    .line 520
    .end local v14    # "p":I
    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_5
    move v6, v9

    move/from16 v16, v10

    .end local v10    # "switchStackTop":I
    .restart local v16    # "switchStackTop":I
    goto :goto_3

    .line 518
    .end local v13    # "pcount":I
    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_6
    move v6, v9

    move/from16 v16, v10

    .end local v10    # "switchStackTop":I
    .restart local v16    # "switchStackTop":I
    goto :goto_3

    .line 516
    .end local v12    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_7
    move v6, v9

    move/from16 v16, v10

    .line 546
    .end local v10    # "switchStackTop":I
    .restart local v16    # "switchStackTop":I
    :goto_3
    iget-object v7, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    .line 549
    invoke-virtual {v0, v11}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v9

    .line 550
    invoke-virtual {v0, v11}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodSignature(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v10

    .line 546
    const/16 v12, 0xb8

    invoke-virtual {v1, v12, v7, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    const/16 v7, 0xb0

    invoke-virtual {v1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 506
    .end local v11    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    add-int/lit8 v3, v3, 0x1

    move v9, v6

    move v6, v12

    move/from16 v10, v16

    goto/16 :goto_0

    .line 553
    .end local v3    # "i":I
    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_8
    const/4 v3, 0x5

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 555
    return-void
.end method

.method private generateCode(Ljava/lang/String;)[B
    .locals 11
    .param p1, "encodedSource"    # Ljava/lang/String;

    .line 250
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v0

    const/16 v2, 0x8c

    const/4 v3, 0x1

    if-ne v0, v2, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v1

    .line 251
    .local v0, "hasScript":Z
    :goto_0
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v2, v2

    if-gt v2, v3, :cond_2

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v3, v1

    :cond_2
    :goto_1
    move v2, v3

    .line 252
    .local v2, "hasFunctions":Z
    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ScriptNode;->isInStrictMode()Z

    move-result v3

    .line 254
    .local v3, "isStrictMode":Z
    const/4 v4, 0x0

    .line 255
    .local v4, "sourceFile":Ljava/lang/String;
    iget-object v5, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->isGenerateDebugInfo()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 256
    iget-object v5, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v1, v5, v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getSourceName()Ljava/lang/String;

    move-result-object v4

    .line 259
    :cond_3
    new-instance v1, Lorg/mozilla/classfile/ClassFileWriter;

    iget-object v5, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const-string v6, "org.mozilla.javascript.NativeFunction"

    invoke-direct {v1, v5, v6, v4}, Lorg/mozilla/classfile/ClassFileWriter;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    .local v1, "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    const-string v5, "I"

    const/4 v6, 0x2

    const-string v7, "_id"

    invoke-virtual {v1, v7, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 262
    if-eqz v2, :cond_4

    .line 263
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->generateFunctionConstructor(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 266
    :cond_4
    if-eqz v0, :cond_5

    .line 267
    const-string v5, "org/mozilla/javascript/Script"

    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInterface(Ljava/lang/String;)V

    .line 268
    invoke-static {v1}, Lorg/mozilla/javascript/optimizer/Codegen;->generateScriptCtor(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 269
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->generateMain(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 270
    invoke-static {v1}, Lorg/mozilla/javascript/optimizer/Codegen;->generateExecute(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 273
    :cond_5
    invoke-direct {p0, v1, v3}, Lorg/mozilla/javascript/optimizer/Codegen;->generateCallMethod(Lorg/mozilla/classfile/ClassFileWriter;Z)V

    .line 274
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->generateResumeGenerator(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 276
    invoke-direct {p0, v1, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->generateNativeFunctionOverrides(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;)V

    .line 278
    iget-object v5, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v5, v5

    .line 279
    .local v5, "count":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2
    if-eq v6, v5, :cond_7

    .line 280
    iget-object v7, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v7, v7, v6

    .line 282
    .local v7, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    new-instance v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;

    invoke-direct {v8}, Lorg/mozilla/javascript/optimizer/BodyCodegen;-><init>()V

    .line 283
    .local v8, "bodygen":Lorg/mozilla/javascript/optimizer/BodyCodegen;
    iput-object v1, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->cfw:Lorg/mozilla/classfile/ClassFileWriter;

    .line 284
    iput-object p0, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->codegen:Lorg/mozilla/javascript/optimizer/Codegen;

    .line 285
    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    iput-object v9, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 286
    iput-object v7, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 287
    iput v6, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->scriptOrFnIndex:I

    .line 289
    invoke-virtual {v8}, Lorg/mozilla/javascript/optimizer/BodyCodegen;->generateBodyCode()V

    .line 291
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v9

    const/16 v10, 0x71

    if-ne v9, v10, :cond_6

    .line 292
    invoke-static {v7}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v9

    .line 293
    .local v9, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    invoke-direct {p0, v1, v9}, Lorg/mozilla/javascript/optimizer/Codegen;->generateFunctionInit(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V

    .line 294
    invoke-virtual {v9}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isTargetOfDirectCall()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 295
    invoke-direct {p0, v1, v9}, Lorg/mozilla/javascript/optimizer/Codegen;->emitDirectConstructor(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V

    .line 279
    .end local v7    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local v8    # "bodygen":Lorg/mozilla/javascript/optimizer/BodyCodegen;
    .end local v9    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 300
    .end local v6    # "i":I
    :cond_7
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->emitRegExpInit(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 301
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->emitTemplateLiteralInit(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 302
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->emitConstantDudeInitializers(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 304
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->toByteArray()[B

    move-result-object v6

    return-object v6
.end method

.method private static generateExecute(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 7
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 578
    const-string v0, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;"

    const/16 v1, 0x11

    const-string v2, "exec"

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 585
    const/4 v0, 0x1

    .line 586
    .local v0, "CONTEXT_ARG":I
    const/4 v1, 0x2

    .line 588
    .local v1, "SCOPE_ARG":I
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 589
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 590
    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 591
    const/16 v3, 0x59

    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 592
    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 593
    nop

    .line 595
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 593
    const/16 v4, 0xb6

    const-string v5, "call"

    const-string v6, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;"

    invoke-virtual {p0, v4, v3, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 604
    const-string v2, "processMicrotasks"

    const-string v3, "()V"

    const-string v5, "org.mozilla.javascript.Context"

    invoke-virtual {p0, v4, v5, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    const/16 v2, 0xb0

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 612
    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 613
    return-void
.end method

.method private generateFunctionConstructor(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 14
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 631
    const/4 v0, 0x1

    .line 632
    .local v0, "SCOPE_ARG":I
    const/4 v1, 0x2

    .line 633
    .local v1, "CONTEXT_ARG":I
    const/4 v2, 0x3

    .line 635
    .local v2, "ID_ARG":I
    const-string v3, "<init>"

    const-string v4, "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;I)V"

    const/4 v5, 0x1

    invoke-virtual {p1, v3, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 636
    const/4 v4, 0x0

    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 637
    const-string v6, "org.mozilla.javascript.NativeFunction"

    const-string v7, "()V"

    const/16 v8, 0xb7

    invoke-virtual {p1, v8, v6, v3, v7}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 640
    const/4 v3, 0x3

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 641
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "_id"

    const-string v9, "I"

    const/16 v10, 0xb5

    invoke-virtual {p1, v10, v6, v7, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 643
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 644
    const/4 v6, 0x2

    invoke-virtual {p1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 645
    invoke-virtual {p1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 647
    iget-object v7, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v7, v7, v4

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v7

    const/16 v9, 0x8c

    if-ne v7, v9, :cond_0

    move v7, v5

    goto :goto_0

    :cond_0
    move v7, v4

    .line 648
    .local v7, "start":I
    :goto_0
    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v9, v9

    .line 649
    .local v9, "end":I
    if-eq v7, v9, :cond_6

    .line 650
    sub-int v10, v9, v7

    if-gt v6, v10, :cond_1

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    move v4, v5

    .line 652
    .local v4, "generateSwitch":Z
    const/4 v5, 0x0

    .line 653
    .local v5, "switchStart":I
    const/4 v6, 0x0

    .line 654
    .local v6, "switchStackTop":I
    if-eqz v4, :cond_2

    .line 655
    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 658
    add-int/lit8 v3, v7, 0x1

    add-int/lit8 v10, v9, -0x1

    invoke-virtual {p1, v3, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v5

    .line 661
    :cond_2
    move v3, v7

    .local v3, "i":I
    :goto_2
    if-eq v3, v9, :cond_5

    .line 662
    if-eqz v4, :cond_4

    .line 663
    if-ne v3, v7, :cond_3

    .line 664
    invoke-virtual {p1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    .line 665
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()S

    move-result v6

    goto :goto_3

    .line 667
    :cond_3
    add-int/lit8 v10, v3, -0x1

    sub-int/2addr v10, v7

    invoke-virtual {p1, v5, v10, v6}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 670
    :cond_4
    :goto_3
    iget-object v10, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v10, v10, v3

    invoke-static {v10}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v10

    .line 671
    .local v10, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    iget-object v11, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    .line 674
    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/optimizer/Codegen;->getFunctionInitMethodName(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)Ljava/lang/String;

    move-result-object v12

    .line 671
    const-string v13, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V"

    invoke-virtual {p1, v8, v11, v12, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 676
    const/16 v11, 0xb1

    invoke-virtual {p1, v11}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 661
    .end local v10    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 680
    .end local v3    # "i":I
    :cond_5
    const/4 v3, 0x4

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 681
    return-void

    .line 649
    .end local v4    # "generateSwitch":Z
    .end local v5    # "switchStart":I
    .end local v6    # "switchStackTop":I
    :cond_6
    invoke-static {}, Lorg/mozilla/javascript/optimizer/Codegen;->badTree()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method private generateFunctionInit(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V
    .locals 7
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "ofn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 684
    const/4 v0, 0x1

    .line 685
    .local v0, "CONTEXT_ARG":I
    const/4 v1, 0x2

    .line 686
    .local v1, "SCOPE_ARG":I
    nop

    .line 687
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/optimizer/Codegen;->getFunctionInitMethodName(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)Ljava/lang/String;

    move-result-object v2

    .line 686
    const-string v3, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V"

    const/16 v4, 0x12

    invoke-virtual {p1, v2, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 692
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 693
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 694
    const/4 v4, 0x2

    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 695
    const-string v4, "org/mozilla/javascript/NativeFunction"

    const-string v5, "initScriptFunction"

    const/16 v6, 0xb6

    invoke-virtual {p1, v6, v4, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 702
    iget-object v3, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/FunctionNode;->getRegexpCount()I

    move-result v3

    const/16 v4, 0xb8

    if-eqz v3, :cond_0

    .line 703
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 704
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const-string v3, "_reInit"

    const-string v5, "(Lorg/mozilla/javascript/Context;)V"

    invoke-virtual {p1, v4, v2, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 711
    :cond_0
    iget-object v2, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getTemplateLiteralCount()I

    move-result v2

    if-eqz v2, :cond_1

    .line 712
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const-string v3, "_qInit"

    const-string v5, "()V"

    invoke-virtual {p1, v4, v2, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 719
    :cond_1
    const/16 v2, 0xb1

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 721
    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 722
    return-void
.end method

.method private generateMain(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 5
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 558
    const-string v0, "([Ljava/lang/String;)V"

    const/16 v1, 0x9

    const-string v2, "main"

    invoke-virtual {p1, v2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 561
    const/16 v0, 0xbb

    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 562
    const/16 v0, 0x59

    invoke-virtual {p1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 563
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "<init>"

    const-string v3, "()V"

    const/16 v4, 0xb7

    invoke-virtual {p1, v4, v0, v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    const/16 v0, 0x2a

    invoke-virtual {p1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 567
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainMethodClass:Ljava/lang/String;

    const-string v1, "(Lorg/mozilla/javascript/Script;[Ljava/lang/String;)V"

    const/16 v3, 0xb8

    invoke-virtual {p1, v3, v0, v2, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    const/16 v0, 0xb1

    invoke-virtual {p1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 574
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 575
    return-void
.end method

.method private generateNativeFunctionOverrides(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;)V
    .locals 26
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "encodedSource"    # Ljava/lang/String;

    .line 728
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "getLanguageVersion"

    const-string v3, "()I"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 730
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 731
    const/16 v2, 0xac

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 734
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 739
    const/4 v5, 0x0

    .line 740
    .local v5, "Do_getFunctionName":I
    const/4 v6, 0x1

    .line 741
    .local v6, "Do_getParamCount":I
    const/4 v7, 0x2

    .line 742
    .local v7, "Do_getParamAndVarCount":I
    const/4 v8, 0x3

    .line 743
    .local v8, "Do_getParamOrVarName":I
    const/4 v9, 0x4

    .line 744
    .local v9, "Do_getEncodedSource":I
    const/4 v10, 0x5

    .line 745
    .local v10, "Do_getParamOrVarConst":I
    const/4 v11, 0x6

    .line 746
    .local v11, "Do_isGeneratorFunction":I
    const/4 v12, 0x7

    .line 747
    .local v12, "Do_hasRestParameter":I
    const/16 v13, 0x8

    .line 749
    .local v13, "SWITCH_COUNT":I
    const/4 v14, 0x0

    .local v14, "methodIndex":I
    :goto_0
    const/16 v15, 0x8

    if-eq v14, v15, :cond_12

    .line 750
    const/4 v15, 0x4

    if-ne v14, v15, :cond_0

    if-nez p2, :cond_0

    .line 751
    move v0, v2

    move-object/from16 v18, v3

    move v2, v4

    move/from16 v17, v5

    move/from16 v20, v6

    move/from16 v25, v7

    goto/16 :goto_d

    .line 760
    :cond_0
    const-string v2, "()Z"

    const-string v15, "()Ljava/lang/String;"

    packed-switch v14, :pswitch_data_0

    .line 795
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 791
    :pswitch_0
    const/4 v15, 0x1

    .line 792
    .local v15, "methodLocals":S
    move/from16 v17, v5

    .end local v5    # "Do_getFunctionName":I
    .local v17, "Do_getFunctionName":I
    const-string v5, "hasRestParameter"

    invoke-virtual {v1, v5, v2, v4}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 793
    move v5, v4

    goto :goto_1

    .line 787
    .end local v15    # "methodLocals":S
    .end local v17    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_1
    move/from16 v17, v5

    .end local v5    # "Do_getFunctionName":I
    .restart local v17    # "Do_getFunctionName":I
    const/4 v15, 0x1

    .line 788
    .restart local v15    # "methodLocals":S
    const-string v5, "isGeneratorFunction"

    const/4 v4, 0x4

    invoke-virtual {v1, v5, v2, v4}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 789
    const/4 v5, 0x1

    goto :goto_1

    .line 778
    .end local v15    # "methodLocals":S
    .end local v17    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_2
    move/from16 v17, v5

    .end local v5    # "Do_getFunctionName":I
    .restart local v17    # "Do_getFunctionName":I
    const/4 v15, 0x3

    .line 779
    .restart local v15    # "methodLocals":S
    const-string v2, "getParamOrVarConst"

    const-string v4, "(I)Z"

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 780
    goto :goto_1

    .line 782
    .end local v15    # "methodLocals":S
    .end local v17    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_3
    move/from16 v17, v5

    move v5, v4

    .end local v5    # "Do_getFunctionName":I
    .restart local v17    # "Do_getFunctionName":I
    const/4 v2, 0x1

    .line 783
    .local v2, "methodLocals":S
    const-string v4, "getEncodedSource"

    invoke-virtual {v1, v4, v15, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 784
    invoke-virtual/range {p1 .. p2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 785
    move v15, v2

    goto :goto_1

    .line 774
    .end local v2    # "methodLocals":S
    .end local v17    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_4
    move/from16 v17, v5

    move v5, v4

    .end local v5    # "Do_getFunctionName":I
    .restart local v17    # "Do_getFunctionName":I
    const/4 v15, 0x2

    .line 775
    .restart local v15    # "methodLocals":S
    const-string v2, "getParamOrVarName"

    const-string v4, "(I)Ljava/lang/String;"

    invoke-virtual {v1, v2, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 776
    goto :goto_1

    .line 770
    .end local v15    # "methodLocals":S
    .end local v17    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_5
    move/from16 v17, v5

    move v5, v4

    .end local v5    # "Do_getFunctionName":I
    .restart local v17    # "Do_getFunctionName":I
    const/4 v15, 0x1

    .line 771
    .restart local v15    # "methodLocals":S
    const-string v2, "getParamAndVarCount"

    invoke-virtual {v1, v2, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 772
    goto :goto_1

    .line 766
    .end local v15    # "methodLocals":S
    .end local v17    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_6
    move/from16 v17, v5

    move v5, v4

    .end local v5    # "Do_getFunctionName":I
    .restart local v17    # "Do_getFunctionName":I
    const/4 v15, 0x1

    .line 767
    .restart local v15    # "methodLocals":S
    const-string v2, "getParamCount"

    invoke-virtual {v1, v2, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 768
    goto :goto_1

    .line 762
    .end local v15    # "methodLocals":S
    .end local v17    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_7
    move/from16 v17, v5

    move v5, v4

    .end local v5    # "Do_getFunctionName":I
    .restart local v17    # "Do_getFunctionName":I
    const/4 v2, 0x1

    .line 763
    .restart local v2    # "methodLocals":S
    const-string v4, "getFunctionName"

    invoke-virtual {v1, v4, v15, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 764
    move v15, v2

    .line 798
    .end local v2    # "methodLocals":S
    .restart local v15    # "methodLocals":S
    :goto_1
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v2, v2

    .line 800
    .local v2, "count":I
    const/4 v4, 0x0

    .line 801
    .local v4, "switchStart":I
    const/16 v16, 0x0

    .line 802
    .local v16, "switchStackTop":I
    if-le v2, v5, :cond_1

    .line 805
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 806
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v18, v3

    const-string v3, "_id"

    move/from16 v19, v4

    .end local v4    # "switchStart":I
    .local v19, "switchStart":I
    const-string v4, "I"

    move/from16 v20, v6

    .end local v6    # "Do_getParamCount":I
    .local v20, "Do_getParamCount":I
    const/16 v6, 0xb4

    invoke-virtual {v1, v6, v5, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 809
    add-int/lit8 v3, v2, -0x1

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v3

    move v4, v3

    .end local v19    # "switchStart":I
    .local v3, "switchStart":I
    goto :goto_2

    .line 802
    .end local v3    # "switchStart":I
    .end local v20    # "Do_getParamCount":I
    .restart local v4    # "switchStart":I
    .restart local v6    # "Do_getParamCount":I
    :cond_1
    move-object/from16 v18, v3

    move/from16 v19, v4

    move/from16 v20, v6

    .line 812
    .end local v6    # "Do_getParamCount":I
    .restart local v20    # "Do_getParamCount":I
    :goto_2
    const/4 v3, 0x0

    move/from16 v5, v16

    .end local v16    # "switchStackTop":I
    .local v3, "i":I
    .local v5, "switchStackTop":I
    :goto_3
    if-eq v3, v2, :cond_11

    .line 813
    iget-object v6, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v6, v6, v3

    .line 814
    .local v6, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    if-nez v3, :cond_2

    .line 815
    const/4 v0, 0x1

    if-le v2, v0, :cond_3

    .line 816
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    .line 817
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()S

    move-result v0

    move v5, v0

    .end local v5    # "switchStackTop":I
    .local v0, "switchStackTop":I
    goto :goto_4

    .line 820
    .end local v0    # "switchStackTop":I
    .restart local v5    # "switchStackTop":I
    :cond_2
    add-int/lit8 v0, v3, -0x1

    invoke-virtual {v1, v4, v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 824
    :cond_3
    :goto_4
    packed-switch v14, :pswitch_data_1

    .line 952
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 934
    :pswitch_8
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->hasRestParameter()Z

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 935
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 936
    move/from16 v21, v2

    move/from16 v22, v4

    move/from16 v24, v5

    move/from16 v25, v7

    const/16 v0, 0xac

    const/4 v2, 0x1

    goto/16 :goto_c

    .line 924
    :pswitch_9
    instance-of v0, v6, Lorg/mozilla/javascript/ast/FunctionNode;

    if-eqz v0, :cond_4

    .line 925
    move-object v0, v6

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->isES6Generator()Z

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    goto :goto_5

    .line 927
    :cond_4
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 929
    :goto_5
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 930
    move/from16 v21, v2

    move/from16 v22, v4

    move/from16 v24, v5

    move/from16 v25, v7

    const/16 v0, 0xac

    const/4 v2, 0x1

    goto/16 :goto_c

    .line 890
    :pswitch_a
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarCount()I

    move-result v0

    .line 891
    .local v0, "paramAndVarCount":I
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarConst()[Z

    move-result-object v19

    .line 892
    .local v19, "constness":[Z
    if-nez v0, :cond_5

    .line 896
    move/from16 v21, v2

    .end local v2    # "count":I
    .local v21, "count":I
    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 897
    const/16 v2, 0xac

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    move v0, v2

    move/from16 v22, v4

    move/from16 v24, v5

    move/from16 v25, v7

    const/4 v2, 0x1

    goto/16 :goto_c

    .line 898
    .end local v21    # "count":I
    .restart local v2    # "count":I
    :cond_5
    move/from16 v21, v2

    const/16 v2, 0xac

    .end local v2    # "count":I
    .restart local v21    # "count":I
    const/4 v2, 0x1

    if-ne v0, v2, :cond_6

    .line 901
    const/16 v16, 0x0

    aget-boolean v2, v19, v16

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 902
    const/16 v2, 0xac

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    move v0, v2

    move/from16 v22, v4

    move/from16 v24, v5

    move/from16 v25, v7

    const/4 v2, 0x1

    goto/16 :goto_c

    .line 905
    :cond_6
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 908
    move/from16 v22, v4

    .end local v4    # "switchStart":I
    .local v22, "switchStart":I
    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v1, v2, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v4

    .line 909
    .local v4, "paramSwitchStart":I
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_6
    if-eq v2, v0, :cond_9

    .line 910
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()S

    move-result v23

    if-eqz v23, :cond_7

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 911
    :cond_7
    if-nez v2, :cond_8

    .line 912
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    move/from16 v23, v0

    move/from16 v24, v5

    goto :goto_7

    .line 914
    :cond_8
    move/from16 v23, v0

    .end local v0    # "paramAndVarCount":I
    .local v23, "paramAndVarCount":I
    add-int/lit8 v0, v2, -0x1

    move/from16 v24, v5

    const/4 v5, 0x0

    .end local v5    # "switchStackTop":I
    .local v24, "switchStackTop":I
    invoke-virtual {v1, v4, v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 916
    :goto_7
    aget-boolean v0, v19, v2

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 917
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 909
    add-int/lit8 v2, v2, 0x1

    move/from16 v0, v23

    move/from16 v5, v24

    goto :goto_6

    .end local v23    # "paramAndVarCount":I
    .end local v24    # "switchStackTop":I
    .restart local v0    # "paramAndVarCount":I
    .restart local v5    # "switchStackTop":I
    :cond_9
    move/from16 v23, v0

    move/from16 v24, v5

    .line 920
    .end local v0    # "paramAndVarCount":I
    .end local v2    # "j":I
    .end local v4    # "paramSwitchStart":I
    .end local v5    # "switchStackTop":I
    .restart local v23    # "paramAndVarCount":I
    .restart local v24    # "switchStackTop":I
    move/from16 v25, v7

    const/16 v0, 0xac

    const/4 v2, 0x1

    goto/16 :goto_c

    .line 941
    .end local v19    # "constness":[Z
    .end local v21    # "count":I
    .end local v22    # "switchStart":I
    .end local v23    # "paramAndVarCount":I
    .end local v24    # "switchStackTop":I
    .local v2, "count":I
    .local v4, "switchStart":I
    .restart local v5    # "switchStackTop":I
    :pswitch_b
    move/from16 v21, v2

    move/from16 v22, v4

    move/from16 v24, v5

    .end local v2    # "count":I
    .end local v4    # "switchStart":I
    .end local v5    # "switchStackTop":I
    .restart local v21    # "count":I
    .restart local v22    # "switchStart":I
    .restart local v24    # "switchStackTop":I
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getEncodedSourceStart()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 942
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getEncodedSourceEnd()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 943
    const-string v2, "substring"

    const-string v4, "(II)Ljava/lang/String;"

    const/16 v5, 0xb6

    const-string v0, "java/lang/String"

    invoke-virtual {v1, v5, v0, v2, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 948
    const/16 v0, 0xb0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 949
    move/from16 v25, v7

    const/16 v0, 0xac

    const/4 v2, 0x1

    goto/16 :goto_c

    .line 855
    .end local v21    # "count":I
    .end local v22    # "switchStart":I
    .end local v24    # "switchStackTop":I
    .restart local v2    # "count":I
    .restart local v4    # "switchStart":I
    .restart local v5    # "switchStackTop":I
    :pswitch_c
    move/from16 v21, v2

    move/from16 v22, v4

    move/from16 v24, v5

    const/16 v0, 0xb0

    .end local v2    # "count":I
    .end local v4    # "switchStart":I
    .end local v5    # "switchStackTop":I
    .restart local v21    # "count":I
    .restart local v22    # "switchStart":I
    .restart local v24    # "switchStackTop":I
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarCount()I

    move-result v2

    .line 856
    .local v2, "paramAndVarCount":I
    if-nez v2, :cond_a

    .line 860
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 861
    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    move v2, v4

    move/from16 v25, v7

    const/16 v0, 0xac

    goto/16 :goto_c

    .line 862
    :cond_a
    const/4 v4, 0x1

    if-ne v2, v4, :cond_b

    .line 865
    const/4 v5, 0x0

    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamOrVarName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 866
    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    move v2, v4

    move/from16 v25, v7

    const/16 v0, 0xac

    goto/16 :goto_c

    .line 869
    :cond_b
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 872
    add-int/lit8 v0, v2, -0x1

    invoke-virtual {v1, v4, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v0

    .line 873
    .local v0, "paramSwitchStart":I
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_8
    if-eq v4, v2, :cond_e

    .line 874
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()S

    move-result v5

    if-eqz v5, :cond_c

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 875
    :cond_c
    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamOrVarName(I)Ljava/lang/String;

    move-result-object v5

    .line 876
    .local v5, "s":Ljava/lang/String;
    if-nez v4, :cond_d

    .line 877
    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    move/from16 v23, v2

    move/from16 v25, v7

    const/4 v7, 0x0

    goto :goto_9

    .line 879
    :cond_d
    move/from16 v23, v2

    .end local v2    # "paramAndVarCount":I
    .restart local v23    # "paramAndVarCount":I
    add-int/lit8 v2, v4, -0x1

    move/from16 v25, v7

    const/4 v7, 0x0

    .end local v7    # "Do_getParamAndVarCount":I
    .local v25, "Do_getParamAndVarCount":I
    invoke-virtual {v1, v0, v2, v7}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 881
    :goto_9
    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 882
    const/16 v2, 0xb0

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 873
    .end local v5    # "s":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    move/from16 v2, v23

    move/from16 v7, v25

    goto :goto_8

    .end local v23    # "paramAndVarCount":I
    .end local v25    # "Do_getParamAndVarCount":I
    .restart local v2    # "paramAndVarCount":I
    .restart local v7    # "Do_getParamAndVarCount":I
    :cond_e
    move/from16 v23, v2

    move/from16 v25, v7

    .line 885
    .end local v0    # "paramSwitchStart":I
    .end local v2    # "paramAndVarCount":I
    .end local v4    # "j":I
    .end local v7    # "Do_getParamAndVarCount":I
    .restart local v23    # "paramAndVarCount":I
    .restart local v25    # "Do_getParamAndVarCount":I
    const/16 v0, 0xac

    const/4 v2, 0x1

    goto/16 :goto_c

    .line 848
    .end local v21    # "count":I
    .end local v22    # "switchStart":I
    .end local v23    # "paramAndVarCount":I
    .end local v24    # "switchStackTop":I
    .end local v25    # "Do_getParamAndVarCount":I
    .local v2, "count":I
    .local v4, "switchStart":I
    .local v5, "switchStackTop":I
    .restart local v7    # "Do_getParamAndVarCount":I
    :pswitch_d
    move/from16 v21, v2

    move/from16 v22, v4

    move/from16 v24, v5

    move/from16 v25, v7

    .end local v2    # "count":I
    .end local v4    # "switchStart":I
    .end local v5    # "switchStackTop":I
    .end local v7    # "Do_getParamAndVarCount":I
    .restart local v21    # "count":I
    .restart local v22    # "switchStart":I
    .restart local v24    # "switchStackTop":I
    .restart local v25    # "Do_getParamAndVarCount":I
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarCount()I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 849
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 850
    const/16 v0, 0xac

    const/4 v2, 0x1

    goto :goto_c

    .line 838
    .end local v21    # "count":I
    .end local v22    # "switchStart":I
    .end local v24    # "switchStackTop":I
    .end local v25    # "Do_getParamAndVarCount":I
    .restart local v2    # "count":I
    .restart local v4    # "switchStart":I
    .restart local v5    # "switchStackTop":I
    .restart local v7    # "Do_getParamAndVarCount":I
    :pswitch_e
    move/from16 v21, v2

    move/from16 v22, v4

    move/from16 v24, v5

    move/from16 v25, v7

    .end local v2    # "count":I
    .end local v4    # "switchStart":I
    .end local v5    # "switchStackTop":I
    .end local v7    # "Do_getParamAndVarCount":I
    .restart local v21    # "count":I
    .restart local v22    # "switchStart":I
    .restart local v24    # "switchStackTop":I
    .restart local v25    # "Do_getParamAndVarCount":I
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->hasRestParameter()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 839
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamCount()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    goto :goto_a

    .line 841
    :cond_f
    const/4 v2, 0x1

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamCount()I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 843
    :goto_a
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 844
    goto :goto_c

    .line 827
    .end local v21    # "count":I
    .end local v22    # "switchStart":I
    .end local v24    # "switchStackTop":I
    .end local v25    # "Do_getParamAndVarCount":I
    .restart local v2    # "count":I
    .restart local v4    # "switchStart":I
    .restart local v5    # "switchStackTop":I
    .restart local v7    # "Do_getParamAndVarCount":I
    :pswitch_f
    move/from16 v21, v2

    move/from16 v22, v4

    move/from16 v24, v5

    move/from16 v25, v7

    const/16 v0, 0xac

    const/4 v2, 0x1

    .end local v2    # "count":I
    .end local v4    # "switchStart":I
    .end local v5    # "switchStackTop":I
    .end local v7    # "Do_getParamAndVarCount":I
    .restart local v21    # "count":I
    .restart local v22    # "switchStart":I
    .restart local v24    # "switchStackTop":I
    .restart local v25    # "Do_getParamAndVarCount":I
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v4

    const/16 v5, 0x8c

    if-ne v4, v5, :cond_10

    .line 828
    const-string v4, ""

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    goto :goto_b

    .line 830
    :cond_10
    move-object v4, v6

    check-cast v4, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v4

    .line 831
    .local v4, "name":Ljava/lang/String;
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 833
    .end local v4    # "name":Ljava/lang/String;
    :goto_b
    const/16 v4, 0xb0

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 834
    nop

    .line 812
    .end local v6    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    :goto_c
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v21

    move/from16 v4, v22

    move/from16 v5, v24

    move/from16 v7, v25

    goto/16 :goto_3

    .end local v21    # "count":I
    .end local v22    # "switchStart":I
    .end local v24    # "switchStackTop":I
    .end local v25    # "Do_getParamAndVarCount":I
    .restart local v2    # "count":I
    .local v4, "switchStart":I
    .restart local v5    # "switchStackTop":I
    .restart local v7    # "Do_getParamAndVarCount":I
    :cond_11
    move/from16 v21, v2

    move/from16 v22, v4

    move/from16 v25, v7

    const/16 v0, 0xac

    const/4 v2, 0x1

    .line 956
    .end local v2    # "count":I
    .end local v3    # "i":I
    .end local v4    # "switchStart":I
    .end local v7    # "Do_getParamAndVarCount":I
    .restart local v21    # "count":I
    .restart local v22    # "switchStart":I
    .restart local v25    # "Do_getParamAndVarCount":I
    invoke-virtual {v1, v15}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 749
    .end local v5    # "switchStackTop":I
    .end local v15    # "methodLocals":S
    .end local v21    # "count":I
    .end local v22    # "switchStart":I
    :goto_d
    add-int/lit8 v14, v14, 0x1

    move v4, v2

    move/from16 v5, v17

    move-object/from16 v3, v18

    move/from16 v6, v20

    move/from16 v7, v25

    move v2, v0

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 958
    .end local v14    # "methodIndex":I
    .end local v17    # "Do_getFunctionName":I
    .end local v20    # "Do_getParamCount":I
    .end local v25    # "Do_getParamAndVarCount":I
    .local v5, "Do_getFunctionName":I
    .local v6, "Do_getParamCount":I
    .restart local v7    # "Do_getParamAndVarCount":I
    :cond_12
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method

.method private generateResumeGenerator(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 10
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 385
    const/4 v0, 0x0

    .line 386
    .local v0, "hasGenerators":Z
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 387
    .local v5, "scriptOrFnNode":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-static {v5}, Lorg/mozilla/javascript/optimizer/Codegen;->isGenerator(Lorg/mozilla/javascript/ast/ScriptNode;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v0, 0x1

    .line 386
    .end local v5    # "scriptOrFnNode":Lorg/mozilla/javascript/ast/ScriptNode;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 392
    :cond_1
    if-nez v0, :cond_2

    return-void

    .line 394
    :cond_2
    const-string v1, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"

    const/16 v2, 0x11

    const-string v4, "resumeGenerator"

    invoke-virtual {p1, v4, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 403
    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 404
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 405
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 406
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 407
    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 408
    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 410
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 411
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "_id"

    const-string v5, "I"

    const/16 v6, 0xb4

    invoke-virtual {p1, v6, v2, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v2, v2

    sub-int/2addr v2, v1

    invoke-virtual {p1, v3, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v1

    .line 414
    .local v1, "startSwitch":I
    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    .line 415
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v2

    .line 417
    .local v2, "endlabel":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v4, v4

    const/4 v5, 0x6

    const/16 v6, 0xb0

    if-ge v3, v4, :cond_4

    .line 418
    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v4, v4, v3

    .line 419
    .local v4, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-virtual {p1, v1, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 420
    invoke-static {v4}, Lorg/mozilla/javascript/optimizer/Codegen;->isGenerator(Lorg/mozilla/javascript/ast/ScriptNode;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 421
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "("

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassSignature:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;I)Ljava/lang/Object;"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 428
    .local v5, "type":Ljava/lang/String;
    iget-object v7, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 429
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "_gen"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 428
    const/16 v9, 0xb8

    invoke-virtual {p1, v9, v7, v8, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    invoke-virtual {p1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 431
    .end local v5    # "type":Ljava/lang/String;
    goto :goto_2

    .line 432
    :cond_3
    const/16 v5, 0xa7

    invoke-virtual {p1, v5, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 417
    .end local v4    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 436
    .end local v3    # "i":I
    :cond_4
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 437
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->pushUndefined(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 438
    invoke-virtual {p1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 441
    invoke-virtual {p1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 442
    return-void
.end method

.method private static generateScriptCtor(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 5
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 616
    const-string v0, "<init>"

    const-string v1, "()V"

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 618
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 619
    const/16 v3, 0xb7

    const-string v4, "org.mozilla.javascript.NativeFunction"

    invoke-virtual {p0, v3, v4, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 621
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 622
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 623
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "_id"

    const-string v3, "I"

    const/16 v4, 0xb5

    invoke-virtual {p0, v4, v0, v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 625
    const/16 v0, 0xb1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 627
    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(S)V

    .line 628
    return-void
.end method

.method private static getStaticConstantWrapperType(D)Ljava/lang/String;
    .locals 3
    .param p0, "num"    # D

    .line 1218
    double-to-int v0, p0

    .line 1219
    .local v0, "inum":I
    int-to-double v1, v0

    cmpl-double v1, v1, p0

    if-nez v1, :cond_0

    .line 1220
    const-string v1, "Ljava/lang/Integer;"

    return-object v1

    .line 1222
    :cond_0
    const-string v1, "Ljava/lang/Double;"

    return-object v1
.end method

.method private static initOptFunctions_r(Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 4
    .param p0, "scriptOrFn"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 220
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v1

    .local v1, "N":I
    :goto_0
    if-eq v0, v1, :cond_0

    .line 221
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v2

    .line 222
    .local v2, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    new-instance v3, Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-direct {v3, v2}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;-><init>(Lorg/mozilla/javascript/ast/FunctionNode;)V

    .line 223
    invoke-static {v2}, Lorg/mozilla/javascript/optimizer/Codegen;->initOptFunctions_r(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 220
    .end local v2    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 225
    .end local v0    # "i":I
    .end local v1    # "N":I
    :cond_0
    return-void
.end method

.method private initScriptNodesData(Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 5
    .param p1, "scriptOrFn"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 228
    new-instance v0, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v0}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    .line 229
    .local v0, "x":Lorg/mozilla/javascript/ObjArray;
    invoke-static {p1, v0}, Lorg/mozilla/javascript/optimizer/Codegen;->collectScriptNodes_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/ObjArray;)V

    .line 231
    invoke-virtual {v0}, Lorg/mozilla/javascript/ObjArray;->size()I

    move-result v1

    .line 232
    .local v1, "count":I
    new-array v2, v1, [Lorg/mozilla/javascript/ast/ScriptNode;

    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    .line 233
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ObjArray;->toArray([Ljava/lang/Object;)V

    .line 235
    new-instance v2, Lorg/mozilla/javascript/ObjToIntMap;

    invoke-direct {v2, v1}, Lorg/mozilla/javascript/ObjToIntMap;-><init>(I)V

    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnIndexes:Lorg/mozilla/javascript/ObjToIntMap;

    .line 236
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v1, :cond_0

    .line 237
    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnIndexes:Lorg/mozilla/javascript/ObjToIntMap;

    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4, v2}, Lorg/mozilla/javascript/ObjToIntMap;->put(Ljava/lang/Object;I)V

    .line 236
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 239
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method static isGenerator(Lorg/mozilla/javascript/ast/ScriptNode;)Z
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 369
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v0

    const/16 v1, 0x71

    if-ne v0, v1, :cond_0

    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->isGenerator()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static pushUndefined(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 4
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 1226
    const-string v0, "instance"

    const-string v1, "Ljava/lang/Object;"

    const/16 v2, 0xb2

    const-string v3, "org/mozilla/javascript/Undefined"

    invoke-virtual {p0, v2, v3, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1231
    return-void
.end method

.method private transform(Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 7
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 179
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->initOptFunctions_r(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 181
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->getOptimizationLevel()I

    move-result v0

    .line 183
    .local v0, "optLevel":I
    const/4 v1, 0x0

    .line 184
    .local v1, "possibleDirectCalls":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/optimizer/OptFunctionNode;>;"
    if-lez v0, :cond_2

    .line 190
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v2

    const/16 v3, 0x8c

    if-ne v2, v3, :cond_2

    .line 191
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v2

    .line 192
    .local v2, "functionCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eq v3, v2, :cond_2

    .line 193
    invoke-static {p1, v3}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;I)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v4

    .line 194
    .local v4, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    iget-object v5, v4, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1

    .line 195
    iget-object v5, v4, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v5

    .line 196
    .local v5, "name":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_1

    .line 197
    if-nez v1, :cond_0

    .line 198
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    move-object v1, v6

    .line 200
    :cond_0
    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    .end local v4    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .end local v5    # "name":Ljava/lang/String;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 207
    .end local v2    # "functionCount":I
    .end local v3    # "i":I
    :cond_2
    if-eqz v1, :cond_3

    .line 208
    new-instance v2, Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v2}, Lorg/mozilla/javascript/ObjArray;-><init>()V

    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->directCallTargets:Lorg/mozilla/javascript/ObjArray;

    .line 211
    :cond_3
    new-instance v2, Lorg/mozilla/javascript/optimizer/OptTransformer;

    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->directCallTargets:Lorg/mozilla/javascript/ObjArray;

    invoke-direct {v2, v1, v3}, Lorg/mozilla/javascript/optimizer/OptTransformer;-><init>(Ljava/util/Map;Lorg/mozilla/javascript/ObjArray;)V

    .line 212
    .local v2, "ot":Lorg/mozilla/javascript/optimizer/OptTransformer;
    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2, p1, v3}, Lorg/mozilla/javascript/optimizer/OptTransformer;->transform(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 214
    if-lez v0, :cond_4

    .line 215
    new-instance v3, Lorg/mozilla/javascript/optimizer/Optimizer;

    invoke-direct {v3}, Lorg/mozilla/javascript/optimizer/Optimizer;-><init>()V

    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/optimizer/Optimizer;->optimize(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 217
    :cond_4
    return-void
.end method


# virtual methods
.method public captureStackInfo(Lorg/mozilla/javascript/RhinoException;)V
    .locals 1
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;

    .line 50
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method cleanName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1247
    const-string v0, ""

    .line 1248
    .local v0, "result":Ljava/lang/String;
    instance-of v1, p1, Lorg/mozilla/javascript/ast/FunctionNode;

    if-eqz v1, :cond_1

    .line 1249
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 1250
    .local v1, "name":Lorg/mozilla/javascript/ast/Name;
    if-nez v1, :cond_0

    .line 1251
    const-string v0, "anonymous"

    goto :goto_0

    .line 1253
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 1255
    .end local v1    # "name":Lorg/mozilla/javascript/ast/Name;
    :goto_0
    goto :goto_1

    .line 1256
    :cond_1
    const-string v0, "script"

    .line 1258
    :goto_1
    return-object v0
.end method

.method public compile(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)Ljava/lang/Object;
    .locals 9
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p3, "encodedSource"    # Ljava/lang/String;
    .param p4, "returnFunction"    # Z

    .line 80
    sget-object v0, Lorg/mozilla/javascript/optimizer/Codegen;->globalLock:Ljava/lang/Object;

    monitor-enter v0

    .line 81
    :try_start_0
    sget v1, Lorg/mozilla/javascript/optimizer/Codegen;->globalSerialClassCounter:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lorg/mozilla/javascript/optimizer/Codegen;->globalSerialClassCounter:I

    .line 82
    .local v1, "serial":I
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    const-string v0, "c"

    .line 85
    .local v0, "baseName":Ljava/lang/String;
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/ScriptNode;->getSourceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 86
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/ScriptNode;->getSourceName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\W"

    const-string v4, "_"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 87
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result v2

    if-nez v2, :cond_0

    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "org.mozilla.javascript.gen."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 94
    .local v2, "mainClassName":Ljava/lang/String;
    nop

    .line 95
    move-object v3, p0

    move-object v4, p1

    move-object v5, v2

    move-object v6, p2

    move-object v7, p3

    move v8, p4

    invoke-virtual/range {v3 .. v8}, Lorg/mozilla/javascript/optimizer/Codegen;->compileToClassFile(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)[B

    move-result-object v3

    .line 97
    .local v3, "mainClassBytes":[B
    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v4

    return-object v4

    .line 82
    .end local v0    # "baseName":Ljava/lang/String;
    .end local v1    # "serial":I
    .end local v2    # "mainClassName":Ljava/lang/String;
    .end local v3    # "mainClassBytes":[B
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public compileToClassFile(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)[B
    .locals 1
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "mainClassName"    # Ljava/lang/String;
    .param p3, "scriptOrFn"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p4, "encodedSource"    # Ljava/lang/String;
    .param p5, "returnFunction"    # Z

    .line 158
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 160
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/optimizer/Codegen;->transform(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 166
    if-eqz p5, :cond_0

    .line 167
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object p3

    .line 170
    :cond_0
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/optimizer/Codegen;->initScriptNodesData(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 172
    iput-object p2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    .line 173
    invoke-static {p2}, Lorg/mozilla/classfile/ClassFileWriter;->classNameToSignature(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassSignature:Ljava/lang/String;

    .line 175
    invoke-direct {p0, p4}, Lorg/mozilla/javascript/optimizer/Codegen;->generateCode(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method public createFunctionObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "bytecode"    # Ljava/lang/Object;
    .param p4, "staticSecurityDomain"    # Ljava/lang/Object;

    .line 116
    invoke-direct {p0, p3, p4}, Lorg/mozilla/javascript/optimizer/Codegen;->defineClass(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v0

    .line 120
    .local v0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 121
    .local v1, "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p2, p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 122
    .local v2, "initArgs":[Ljava/lang/Object;
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/NativeFunction;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v3

    .line 125
    .end local v2    # "initArgs":[Ljava/lang/Object;
    .local v1, "f":Lorg/mozilla/javascript/NativeFunction;
    nop

    .line 126
    return-object v1

    .line 123
    .end local v1    # "f":Lorg/mozilla/javascript/NativeFunction;
    :catch_0
    move-exception v1

    .line 124
    .local v1, "ex":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to instantiate compiled class:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public createScriptObject(Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/javascript/Script;
    .locals 5
    .param p1, "bytecode"    # Ljava/lang/Object;
    .param p2, "staticSecurityDomain"    # Ljava/lang/Object;

    .line 102
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/optimizer/Codegen;->defineClass(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v0

    .line 106
    .local v0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    :try_start_0
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Script;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    .local v1, "script":Lorg/mozilla/javascript/Script;
    nop

    .line 110
    return-object v1

    .line 107
    .end local v1    # "script":Lorg/mozilla/javascript/Script;
    :catch_0
    move-exception v1

    .line 108
    .local v1, "ex":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to instantiate compiled class:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method getBodyMethodName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_c_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->cleanName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getBodyMethodSignature(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 5
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1263
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1264
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassSignature:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1265
    const-string v1, "Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1269
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v1

    const/16 v2, 0x71

    if-ne v1, v2, :cond_0

    .line 1270
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v1

    .line 1271
    .local v1, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    invoke-virtual {v1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isTargetOfDirectCall()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1272
    iget-object v2, v1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v2

    .line 1273
    .local v2, "pCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eq v3, v2, :cond_0

    .line 1274
    const-string v4, "Ljava/lang/Object;D"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1273
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1278
    .end local v1    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .end local v2    # "pCount":I
    .end local v3    # "i":I
    :cond_0
    const-string v1, "[Ljava/lang/Object;)Ljava/lang/Object;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1279
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method getCompiledRegexpName(Lorg/mozilla/javascript/ast/ScriptNode;I)Ljava/lang/String;
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "regexpIndex"    # I

    .line 1287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_re"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getDirectCtorName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getFunctionInitMethodName(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)Ljava/lang/String;
    .locals 2
    .param p1, "ofn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 1283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_i"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I
    .locals 1
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1234
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnIndexes:Lorg/mozilla/javascript/ObjToIntMap;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ObjToIntMap;->getExisting(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getPatchedStack(Lorg/mozilla/javascript/RhinoException;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;
    .param p2, "nativeStackTrace"    # Ljava/lang/String;

    .line 60
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getScriptStack(Lorg/mozilla/javascript/RhinoException;)Ljava/util/List;
    .locals 1
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/RhinoException;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getSourcePositionFromStack(Lorg/mozilla/javascript/Context;[I)Ljava/lang/String;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "linep"    # [I

    .line 55
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method getTemplateLiteralName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_q"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method pushNumberAsObject(Lorg/mozilla/classfile/ClassFileWriter;D)V
    .locals 8
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "num"    # D

    .line 1140
    const-wide/16 v0, 0x0

    cmpl-double v2, p2, v0

    const-string v3, "org/mozilla/javascript/ScriptRuntime"

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-string v6, "Ljava/lang/Double;"

    const/16 v7, 0xb2

    if-nez v2, :cond_1

    .line 1141
    div-double/2addr v4, p2

    cmpl-double v0, v4, v0

    if-lez v0, :cond_0

    .line 1143
    const-string v0, "zeroObj"

    invoke-virtual {p1, v7, v3, v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1149
    :cond_0
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(D)V

    .line 1150
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->addDoubleWrap(Lorg/mozilla/classfile/ClassFileWriter;)V

    goto/16 :goto_2

    .line 1153
    :cond_1
    cmpl-double v0, p2, v4

    const-string v1, "org/mozilla/javascript/optimizer/OptRuntime"

    if-nez v0, :cond_2

    .line 1154
    const-string v0, "oneObj"

    invoke-virtual {p1, v7, v1, v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1159
    return-void

    .line 1161
    :cond_2
    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    cmpl-double v0, p2, v4

    if-nez v0, :cond_3

    .line 1162
    const-string v0, "minusOneObj"

    invoke-virtual {p1, v7, v1, v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1168
    :cond_3
    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1169
    const-string v0, "NaNobj"

    invoke-virtual {p1, v7, v3, v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1175
    :cond_4
    iget v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantListSize:I

    const/16 v1, 0x7d0

    if-lt v0, v1, :cond_5

    .line 1180
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(D)V

    .line 1181
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->addDoubleWrap(Lorg/mozilla/classfile/ClassFileWriter;)V

    goto :goto_2

    .line 1184
    :cond_5
    iget v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantListSize:I

    .line 1185
    .local v0, "N":I
    const/4 v1, 0x0

    .line 1186
    .local v1, "index":I
    if-nez v0, :cond_6

    .line 1187
    const/16 v2, 0x40

    new-array v2, v2, [D

    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    goto :goto_1

    .line 1189
    :cond_6
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    .line 1190
    .local v2, "array":[D
    :goto_0
    if-eq v1, v0, :cond_7

    aget-wide v3, v2, v1

    cmpl-double v3, v3, p2

    if-eqz v3, :cond_7

    .line 1191
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1193
    :cond_7
    array-length v3, v2

    if-ne v0, v3, :cond_8

    .line 1194
    mul-int/lit8 v3, v0, 0x2

    new-array v2, v3, [D

    .line 1195
    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1196
    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    .line 1199
    .end local v2    # "array":[D
    :cond_8
    :goto_1
    if-ne v1, v0, :cond_9

    .line 1200
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    aput-wide p2, v2, v0

    .line 1201
    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantListSize:I

    .line 1203
    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_k"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1204
    .local v2, "constantName":Ljava/lang/String;
    invoke-static {p2, p3}, Lorg/mozilla/javascript/optimizer/Codegen;->getStaticConstantWrapperType(D)Ljava/lang/String;

    move-result-object v3

    .line 1205
    .local v3, "constantType":Ljava/lang/String;
    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {p1, v7, v4, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1207
    .end local v0    # "N":I
    .end local v1    # "index":I
    .end local v2    # "constantName":Ljava/lang/String;
    .end local v3    # "constantType":Ljava/lang/String;
    :goto_2
    return-void
.end method

.method public setEvalScriptFlag(Lorg/mozilla/javascript/Script;)V
    .locals 1
    .param p1, "script"    # Lorg/mozilla/javascript/Script;

    .line 70
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public setMainMethodClass(Ljava/lang/String;)V
    .locals 0
    .param p1, "className"    # Ljava/lang/String;

    .line 1299
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainMethodClass:Ljava/lang/String;

    .line 1300
    return-void
.end method
