.class public Lorg/mozilla/javascript/Parser;
.super Ljava/lang/Object;
.source "Parser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/Parser$PerFunctionVariables;,
        Lorg/mozilla/javascript/Parser$ConditionData;,
        Lorg/mozilla/javascript/Parser$ParserException;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final ARGC_LIMIT:I = 0x10000

.field static final CLEAR_TI_MASK:I = 0xffff

.field private static final GET_ENTRY:I = 0x2

.field private static final METHOD_ENTRY:I = 0x8

.field private static final PROP_ENTRY:I = 0x1

.field private static final SET_ENTRY:I = 0x4

.field static final TI_AFTER_EOL:I = 0x10000

.field static final TI_CHECK_LABEL:I = 0x20000


# instance fields
.field calledByCompileFunction:Z

.field compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private currentFlaggedToken:I

.field private currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

.field private currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

.field currentScope:Lorg/mozilla/javascript/ast/Scope;

.field currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

.field private currentToken:I

.field private defaultUseStrictDirective:Z

.field private endFlags:I

.field private errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

.field private errorReporter:Lorg/mozilla/javascript/ErrorReporter;

.field private inDestructuringAssignment:Z

.field private inForInit:Z

.field protected inUseStrictDirective:Z

.field private labelSet:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/ast/LabeledStatement;",
            ">;"
        }
    .end annotation
.end field

.field private loopAndSwitchSet:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/Jump;",
            ">;"
        }
    .end annotation
.end field

.field private loopSet:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/Loop;",
            ">;"
        }
    .end annotation
.end field

.field protected nestingOfFunction:I

.field private parseFinished:Z

.field private prevNameTokenLineno:I

.field private prevNameTokenStart:I

.field private prevNameTokenString:Ljava/lang/String;

.field private scannedComments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/Comment;",
            ">;"
        }
    .end annotation
.end field

.field private sourceChars:[C

.field private sourceURI:Ljava/lang/String;

.field private syntaxErrorCount:I

.field private ts:Lorg/mozilla/javascript/TokenStream;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 106
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 164
    new-instance v0, Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-direct {v0}, Lorg/mozilla/javascript/CompilerEnvirons;-><init>()V

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 165
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 1
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 168
    invoke-virtual {p1}, Lorg/mozilla/javascript/CompilerEnvirons;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/Parser;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ErrorReporter;)V

    .line 169
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ErrorReporter;)V
    .locals 1
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "errorReporter"    # Lorg/mozilla/javascript/ErrorReporter;

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 153
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    .line 172
    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 173
    iput-object p2, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    .line 174
    instance-of v0, p2, Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v0, :cond_0

    .line 175
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    .line 177
    :cond_0
    return-void
.end method

.method static synthetic access$200(Lorg/mozilla/javascript/Parser;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;

    .line 106
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$202(Lorg/mozilla/javascript/Parser;Ljava/util/Map;)Ljava/util/Map;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;
    .param p1, "x1"    # Ljava/util/Map;

    .line 106
    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$300(Lorg/mozilla/javascript/Parser;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;

    .line 106
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$302(Lorg/mozilla/javascript/Parser;Ljava/util/List;)Ljava/util/List;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;
    .param p1, "x1"    # Ljava/util/List;

    .line 106
    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$400(Lorg/mozilla/javascript/Parser;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;

    .line 106
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$402(Lorg/mozilla/javascript/Parser;Ljava/util/List;)Ljava/util/List;
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;
    .param p1, "x1"    # Ljava/util/List;

    .line 106
    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$500(Lorg/mozilla/javascript/Parser;)I
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;

    .line 106
    iget v0, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    return v0
.end method

.method static synthetic access$502(Lorg/mozilla/javascript/Parser;I)I
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;
    .param p1, "x1"    # I

    .line 106
    iput p1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    return p1
.end method

.method static synthetic access$600(Lorg/mozilla/javascript/Parser;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;

    .line 106
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    return v0
.end method

.method static synthetic access$602(Lorg/mozilla/javascript/Parser;Z)Z
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/javascript/Parser;
    .param p1, "x1"    # Z

    .line 106
    iput-boolean p1, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    return p1
.end method

.method private addError(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V
    .locals 7
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I
    .param p5, "line"    # I
    .param p6, "lineSource"    # Ljava/lang/String;
    .param p7, "lineOffset"    # I

    .line 300
    iget v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    .line 301
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 302
    .local v0, "message":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v1, :cond_0

    .line 303
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface {v1, v0, v2, p3, p4}, Lorg/mozilla/javascript/ast/IdeErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 305
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    move-object v2, v0

    move v4, p5

    move-object v5, p6

    move v6, p7

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/ErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 307
    :goto_0
    return-void
.end method

.method private addExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2529
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mulExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2531
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2532
    .local v2, "opPos":I
    const/16 v3, 0x15

    if-eq v1, v3, :cond_1

    const/16 v3, 0x16

    if-ne v1, v3, :cond_0

    goto :goto_1

    .line 2539
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    :cond_0
    return-object v0

    .line 2533
    .restart local v1    # "tt":I
    .restart local v2    # "opPos":I
    :cond_1
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2534
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mulExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2535
    goto :goto_0
.end method

.method private addStrictWarning(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I
    .param p5, "line"    # I
    .param p6, "lineSource"    # Ljava/lang/String;
    .param p7, "lineOffset"    # I

    .line 269
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 270
    invoke-direct/range {p0 .. p7}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V

    .line 272
    :cond_0
    return-void
.end method

.method private addWarning(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V
    .locals 7
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I
    .param p5, "line"    # I
    .param p6, "lineSource"    # Ljava/lang/String;
    .param p7, "lineOffset"    # I

    .line 282
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 283
    .local v6, "message":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->reportWarningAsError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 284
    invoke-direct/range {p0 .. p7}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V

    goto :goto_0

    .line 285
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v0, :cond_1

    .line 286
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface {v0, v6, v1, p3, p4}, Lorg/mozilla/javascript/ast/IdeErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 288
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    move-object v1, v6

    move v3, p5

    move-object v4, p6

    move v5, p7

    invoke-interface/range {v0 .. v5}, Lorg/mozilla/javascript/ErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 290
    :goto_0
    return-void
.end method

.method private andExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2430
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitOrExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2431
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v1, 0x1

    const/16 v2, 0x6d

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2432
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2433
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->andExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2435
    .end local v1    # "opPos":I
    :cond_0
    return-object v0
.end method

.method private argumentList()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/AstNode;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2694
    const/16 v0, 0x5b

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 2696
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2697
    .local v2, "result":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    iget-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2698
    .local v3, "wasInForInit":Z
    const/4 v4, 0x0

    iput-boolean v4, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2701
    :cond_1
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    if-ne v5, v0, :cond_2

    .line 2703
    goto :goto_2

    .line 2705
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    const/16 v6, 0x49

    if-ne v5, v6, :cond_3

    .line 2706
    const-string v5, "msg.yield.parenthesized"

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2708
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 2709
    .local v5, "en":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v7, 0x7b

    if-ne v6, v7, :cond_4

    .line 2711
    :try_start_1
    invoke-direct {p0, v5, v4, v1}, Lorg/mozilla/javascript/Parser;->generatorExpression(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2712
    :catch_0
    move-exception v6

    .line 2714
    :goto_0
    goto :goto_1

    .line 2716
    :cond_4
    :try_start_2
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2718
    .end local v5    # "en":Lorg/mozilla/javascript/ast/AstNode;
    :goto_1
    const/16 v5, 0x5c

    invoke-direct {p0, v5, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v5, :cond_1

    .line 2720
    :goto_2
    iput-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2721
    nop

    .line 2723
    const-string v4, "msg.no.paren.arg"

    invoke-direct {p0, v0, v4, v1}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2724
    return-object v2

    .line 2720
    :catchall_0
    move-exception v0

    iput-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2721
    throw v0
.end method

.method private arrayComprehension(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .param p1, "result"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3317
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3318
    .local v0, "loops":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;>;"
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    const/16 v2, 0x7b

    if-ne v1, v2, :cond_0

    .line 3319
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->arrayComprehensionLoop()Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3321
    :cond_0
    const/4 v1, -0x1

    .line 3322
    .local v1, "ifPos":I
    const/4 v2, 0x0

    .line 3323
    .local v2, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v3

    const/16 v4, 0x74

    if-ne v3, v4, :cond_1

    .line 3324
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3325
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v3, p2

    .line 3326
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v2

    .line 3328
    :cond_1
    const-string v3, "msg.no.bracket.arg"

    const/4 v4, 0x1

    const/16 v5, 0x57

    invoke-direct {p0, v5, v3, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3329
    new-instance v3, Lorg/mozilla/javascript/ast/ArrayComprehension;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v4, p2

    invoke-direct {v3, p2, v4}, Lorg/mozilla/javascript/ast/ArrayComprehension;-><init>(II)V

    .line 3330
    .local v3, "pn":Lorg/mozilla/javascript/ast/ArrayComprehension;
    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setResult(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3331
    invoke-virtual {v3, v0}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setLoops(Ljava/util/List;)V

    .line 3332
    if-eqz v2, :cond_2

    .line 3333
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setIfPosition(I)V

    .line 3334
    iget-object v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setFilter(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3335
    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setFilterLp(I)V

    .line 3336
    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ArrayComprehension;->setFilterRp(I)V

    .line 3338
    :cond_2
    return-object v3
.end method

.method private arrayComprehensionLoop()Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3342
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v0

    const/16 v1, 0x7b

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3343
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3344
    .local v0, "pos":I
    const/4 v1, -0x1

    .local v1, "eachPos":I
    const/4 v2, -0x1

    .local v2, "lp":I
    const/4 v3, -0x1

    .local v3, "rp":I
    const/4 v4, -0x1

    .line 3345
    .local v4, "inPos":I
    const/4 v5, 0x0

    .line 3346
    .local v5, "isForOf":Z
    new-instance v6, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;

    invoke-direct {v6, v0}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;-><init>(I)V

    .line 3348
    .local v6, "pn":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 3350
    const/16 v7, 0x27

    const/4 v8, 0x1

    :try_start_0
    invoke-direct {p0, v7, v8}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v10, "msg.no.paren.for"

    if-eqz v9, :cond_2

    .line 3351
    :try_start_1
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v9}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v9

    const-string v11, "each"

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 3352
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v9, v0

    goto :goto_0

    .line 3354
    :cond_1
    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3357
    :cond_2
    :goto_0
    const/16 v9, 0x5a

    invoke-direct {p0, v9, v10, v8}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 3358
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v2, v9, v0

    .line 3361
    :cond_3
    const/4 v9, 0x0

    .line 3362
    .local v9, "iter":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v10

    sparse-switch v10, :sswitch_data_0

    .line 3374
    const-string v10, "msg.bad.var"

    goto :goto_1

    .line 3366
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    move-object v9, v10

    .line 3367
    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3368
    goto :goto_2

    .line 3370
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3371
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v10

    move-object v9, v10

    .line 3372
    goto :goto_2

    .line 3374
    :goto_1
    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3379
    :goto_2
    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v10

    if-ne v10, v7, :cond_4

    .line 3380
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v7

    const/16 v10, 0x9d

    invoke-virtual {p0, v10, v7, v8}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 3383
    :cond_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v7

    const/4 v10, -0x1

    sparse-switch v7, :sswitch_data_1

    goto :goto_3

    .line 3385
    :sswitch_2
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v4, v7, v0

    .line 3386
    goto :goto_4

    .line 3388
    :sswitch_3
    const-string v7, "of"

    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v11}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 3389
    if-eq v1, v10, :cond_5

    .line 3390
    const-string v7, "msg.invalid.for.each"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3392
    :cond_5
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v4, v7, v0

    .line 3393
    const/4 v5, 0x1

    .line 3394
    goto :goto_4

    .line 3398
    :cond_6
    :goto_3
    const-string v7, "msg.in.after.for.name"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3400
    :goto_4
    const/4 v7, 0x0

    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v11

    .line 3401
    .local v11, "obj":Lorg/mozilla/javascript/ast/AstNode;
    const-string v12, "msg.no.paren.for.ctrl"

    const/16 v13, 0x5b

    invoke-direct {p0, v13, v12, v8}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_7

    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v12, v12, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v3, v12, v0

    .line 3403
    :cond_7
    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v12, v12, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v12, v0

    invoke-virtual {v6, v12}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setLength(I)V

    .line 3404
    invoke-virtual {v6, v9}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setIterator(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3405
    invoke-virtual {v6, v11}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setIteratedObject(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3406
    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setInPosition(I)V

    .line 3407
    invoke-virtual {v6, v1}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setEachPosition(I)V

    .line 3408
    if-eq v1, v10, :cond_8

    goto :goto_5

    :cond_8
    move v8, v7

    :goto_5
    invoke-virtual {v6, v8}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setIsForEach(Z)V

    .line 3409
    invoke-virtual {v6, v2, v3}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setParens(II)V

    .line 3410
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->setIsForOf(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3411
    nop

    .line 3413
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 3411
    return-object v6

    .line 3413
    .end local v9    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v11    # "obj":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v7

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 3414
    throw v7

    :sswitch_data_0
    .sparse-switch
        0x27 -> :sswitch_1
        0x56 -> :sswitch_0
        0x58 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x27 -> :sswitch_3
        0x34 -> :sswitch_2
    .end sparse-switch
.end method

.method private arrayLiteral()Lorg/mozilla/javascript/ast/AstNode;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3256
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x56

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3257
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3258
    .local v1, "end":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3259
    .local v2, "elements":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v3, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-direct {v3, v0}, Lorg/mozilla/javascript/ast/ArrayLiteral;-><init>(I)V

    .line 3260
    .local v3, "pn":Lorg/mozilla/javascript/ast/ArrayLiteral;
    const/4 v4, 0x1

    .line 3261
    .local v4, "after_lb_or_comma":Z
    const/4 v5, -0x1

    .line 3262
    .local v5, "afterComma":I
    const/4 v6, 0x0

    .line 3264
    .local v6, "skipCount":I
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7

    .line 3265
    .local v7, "tt":I
    const/16 v8, 0x5c

    const/4 v9, 0x1

    if-ne v7, v8, :cond_2

    .line 3266
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3267
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3268
    if-nez v4, :cond_1

    .line 3269
    const/4 v4, 0x1

    goto/16 :goto_3

    .line 3271
    :cond_1
    new-instance v8, Lorg/mozilla/javascript/ast/EmptyExpression;

    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {v8, v10, v9}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3272
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 3274
    :cond_2
    const/16 v8, 0xa5

    if-ne v7, v8, :cond_3

    .line 3275
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    goto :goto_3

    .line 3276
    :cond_3
    const/16 v8, 0x57

    if-ne v7, v8, :cond_4

    .line 3277
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3283
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3284
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    add-int/2addr v8, v4

    invoke-virtual {v3, v8}, Lorg/mozilla/javascript/ast/ArrayLiteral;->setDestructuringLength(I)V

    .line 3285
    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/ast/ArrayLiteral;->setSkipCount(I)V

    .line 3286
    const/4 v8, -0x1

    if-eq v5, v8, :cond_6

    invoke-direct {p0, v0, v2, v5}, Lorg/mozilla/javascript/Parser;->warnTrailingComma(ILjava/util/List;I)V

    goto :goto_1

    .line 3288
    :cond_4
    const/16 v8, 0x7b

    if-ne v7, v8, :cond_5

    if-nez v4, :cond_5

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ne v8, v9, :cond_5

    .line 3289
    const/4 v8, 0x0

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/ast/AstNode;

    invoke-direct {p0, v8, v0}, Lorg/mozilla/javascript/Parser;->arrayComprehension(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    return-object v8

    .line 3290
    :cond_5
    const-string v8, "msg.no.bracket.arg"

    if-nez v7, :cond_8

    .line 3291
    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3292
    nop

    .line 3302
    .end local v7    # "tt":I
    :cond_6
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/ast/AstNode;

    .line 3303
    .local v8, "e":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v3, v8}, Lorg/mozilla/javascript/ast/ArrayLiteral;->addElement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3304
    .end local v8    # "e":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 3305
    :cond_7
    sub-int v7, v1, v0

    invoke-virtual {v3, v7}, Lorg/mozilla/javascript/ast/ArrayLiteral;->setLength(I)V

    .line 3306
    return-object v3

    .line 3294
    .restart local v7    # "tt":I
    :cond_8
    if-nez v4, :cond_9

    .line 3295
    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3297
    :cond_9
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3298
    const/4 v4, 0x0

    .line 3299
    const/4 v5, -0x1

    .line 3301
    .end local v7    # "tt":I
    :goto_3
    goto/16 :goto_0
.end method

.method private arrowFunction(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 13
    .param p1, "params"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 986
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 987
    .local v0, "baseLineno":I
    if-eqz p1, :cond_0

    .line 988
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    .line 990
    .local v1, "functionSourceStart":I
    :goto_0
    new-instance v2, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-direct {v2, v1}, Lorg/mozilla/javascript/ast/FunctionNode;-><init>(I)V

    .line 991
    .local v2, "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionType(I)V

    .line 992
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/FunctionNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 996
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 997
    .local v4, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 999
    .local v5, "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v6, Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    invoke-direct {v6, p0, v2}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;-><init>(Lorg/mozilla/javascript/Parser;Lorg/mozilla/javascript/ast/FunctionNode;)V

    .line 1001
    .local v6, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    :try_start_0
    instance-of v7, p1, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v7, :cond_3

    .line 1002
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v2, v8, v7}, Lorg/mozilla/javascript/ast/FunctionNode;->setParens(II)V

    .line 1003
    const/16 v7, 0x1d

    invoke-virtual {p1, v7, v8}, Lorg/mozilla/javascript/ast/AstNode;->getIntProp(II)I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_1

    .line 1004
    invoke-virtual {v2, v7, v9}, Lorg/mozilla/javascript/ast/FunctionNode;->putIntProp(II)V

    .line 1006
    :cond_1
    move-object v7, p1

    check-cast v7, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .line 1007
    .local v7, "p":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v8, v7, Lorg/mozilla/javascript/ast/EmptyExpression;

    if-nez v8, :cond_2

    .line 1008
    invoke-direct {p0, v2, v7, v4, v5}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Set;)V

    .line 1010
    .end local v7    # "p":Lorg/mozilla/javascript/ast/AstNode;
    :cond_2
    goto :goto_1

    .line 1011
    :cond_3
    invoke-direct {p0, v2, p1, v4, v5}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Set;)V

    .line 1014
    :goto_1
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    .line 1015
    new-instance v7, Lorg/mozilla/javascript/Node;

    const/16 v8, 0x5c

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1017
    .local v7, "destructuringNode":Lorg/mozilla/javascript/Node;
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 1018
    .local v9, "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    nop

    .line 1020
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/mozilla/javascript/Node;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {p0, v11}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 1019
    const/16 v12, 0x7e

    invoke-virtual {p0, v12, v10, v11}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1021
    .local v10, "assign":Lorg/mozilla/javascript/Node;
    invoke-virtual {v7, v10}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1022
    .end local v9    # "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v10    # "assign":Lorg/mozilla/javascript/Node;
    goto :goto_2

    .line 1023
    :cond_4
    const/16 v8, 0x17

    invoke-virtual {v2, v8, v7}, Lorg/mozilla/javascript/ast/FunctionNode;->putProp(ILjava/lang/Object;)V

    .line 1026
    .end local v7    # "destructuringNode":Lorg/mozilla/javascript/Node;
    :cond_5
    invoke-direct {p0, v3, v2}, Lorg/mozilla/javascript/Parser;->parseFunctionBody(ILorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1027
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    invoke-virtual {v2, v1, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setEncodedSourceBounds(II)V

    .line 1028
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v3, v1

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setLength(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1030
    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 1031
    nop

    .line 1033
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->isGenerator()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1034
    const-string v3, "msg.arrowfunction.generator"

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1035
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v3

    return-object v3

    .line 1038
    :cond_6
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setSourceName(Ljava/lang/String;)V

    .line 1039
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setBaseLineno(I)V

    .line 1040
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->setEndLineno(I)V

    .line 1042
    return-object v2

    .line 1030
    :catchall_0
    move-exception v3

    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 1031
    throw v3
.end method

.method private arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Set;)V
    .locals 3
    .param p1, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .param p2, "params"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ast/FunctionNode;",
            "Lorg/mozilla/javascript/ast/AstNode;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/Node;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1050
    .local p3, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .local p4, "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    instance-of v0, p2, Lorg/mozilla/javascript/ast/ArrayLiteral;

    const/16 v1, 0x5a

    if-nez v0, :cond_7

    instance-of v0, p2, Lorg/mozilla/javascript/ast/ObjectLiteral;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1056
    :cond_0
    instance-of v0, p2, Lorg/mozilla/javascript/ast/InfixExpression;

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v2, 0x5c

    if-ne v0, v2, :cond_1

    .line 1057
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ast/InfixExpression;

    .line 1058
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/InfixExpression;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1057
    invoke-direct {p0, p1, v0, p3, p4}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Set;)V

    .line 1059
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ast/InfixExpression;

    .line 1060
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/InfixExpression;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1059
    invoke-direct {p0, p1, v0, p3, p4}, Lorg/mozilla/javascript/Parser;->arrowFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;Lorg/mozilla/javascript/ast/AstNode;Ljava/util/Map;Ljava/util/Set;)V

    goto :goto_1

    .line 1061
    :cond_1
    instance-of v0, p2, Lorg/mozilla/javascript/ast/Name;

    if-eqz v0, :cond_6

    .line 1062
    invoke-virtual {p1, p2}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1063
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 1064
    .local v0, "paramName":Ljava/lang/String;
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;)V

    .line 1066
    iget-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v1, :cond_5

    .line 1067
    const-string v1, "eval"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "arguments"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1068
    :cond_2
    const-string v1, "msg.bad.id.strict"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1070
    :cond_3
    invoke-interface {p4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "msg.dup.param.strict"

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1071
    :cond_4
    invoke-interface {p4, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1073
    .end local v0    # "paramName":Ljava/lang/String;
    :cond_5
    goto :goto_1

    .line 1074
    :cond_6
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v1

    const-string v2, "msg.no.parm"

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 1075
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_1

    .line 1051
    :cond_7
    :goto_0
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1052
    invoke-virtual {p1, p2}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1053
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v0

    .line 1054
    .local v0, "pname":Ljava/lang/String;
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 1055
    invoke-interface {p3, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1056
    .end local v0    # "pname":Ljava/lang/String;
    nop

    .line 1077
    :goto_1
    return-void
.end method

.method private assignExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2342
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 2343
    .local v0, "tt":I
    const/16 v1, 0x49

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 2344
    invoke-direct {p0, v0, v2}, Lorg/mozilla/javascript/Parser;->returnOrYield(IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    return-object v1

    .line 2346
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 2347
    .local v1, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v3, 0x0

    .line 2348
    .local v3, "hasEOL":Z
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v0

    .line 2349
    if-ne v0, v2, :cond_1

    .line 2350
    const/4 v3, 0x1

    .line 2351
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 2353
    :cond_1
    const/16 v2, 0x5d

    if-gt v2, v0, :cond_4

    const/16 v2, 0x69

    if-gt v0, v2, :cond_4

    .line 2354
    iget-boolean v2, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    if-eqz v2, :cond_2

    .line 2358
    const-string v2, "msg.destruct.default.vals"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2361
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2364
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v2

    .line 2366
    .local v2, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2367
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2369
    .local v4, "opPos":I
    new-instance v5, Lorg/mozilla/javascript/ast/Assignment;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    invoke-direct {v5, v0, v1, v6, v4}, Lorg/mozilla/javascript/ast/Assignment;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v1, v5

    .line 2371
    if-eqz v2, :cond_3

    .line 2372
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 2374
    .end local v2    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v4    # "opPos":I
    :cond_3
    goto :goto_0

    :cond_4
    const/16 v2, 0x55

    if-ne v0, v2, :cond_5

    .line 2377
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    if-eqz v2, :cond_6

    .line 2378
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    goto :goto_0

    .line 2380
    :cond_5
    if-nez v3, :cond_6

    const/16 v2, 0xa8

    if-ne v0, v2, :cond_6

    .line 2381
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2382
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->arrowFunction(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 2384
    :cond_6
    :goto_0
    return-object v1
.end method

.method private attributeAccess()Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2993
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v0

    .local v0, "tt":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2995
    .local v1, "atPos":I
    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_0

    .line 3010
    const-string v2, "msg.no.name.after.xmlAttr"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3011
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v2

    return-object v2

    .line 3007
    :sswitch_0
    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/javascript/Parser;->xmlElemRef(ILorg/mozilla/javascript/ast/Name;I)Lorg/mozilla/javascript/ast/XmlElemRef;

    move-result-object v2

    return-object v2

    .line 2998
    :sswitch_1
    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3002
    :sswitch_2
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->lineno:I

    const-string v5, "*"

    invoke-direct {p0, v3, v5, v4}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;I)V

    .line 3003
    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    :sswitch_data_0
    .sparse-switch
        0x17 -> :sswitch_2
        0x27 -> :sswitch_1
        0x56 -> :sswitch_0
    .end sparse-switch
.end method

.method private autoInsertSemicolon(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 4
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1292
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekFlaggedToken()I

    move-result v0

    .line 1293
    .local v0, "ttFlagged":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v1

    .line 1294
    .local v1, "pos":I
    const v2, 0xffff

    and-int/2addr v2, v0

    sparse-switch v2, :sswitch_data_0

    .line 1310
    const/high16 v2, 0x10000

    and-int/2addr v2, v0

    if-nez v2, :cond_0

    .line 1312
    const-string v2, "msg.no.semi.stmt"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_0

    .line 1297
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1299
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v2, v1

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLength(I)V

    .line 1300
    goto :goto_0

    .line 1307
    :sswitch_1
    add-int/lit8 v2, v1, 0x1

    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->warnMissingSemi(II)V

    .line 1308
    goto :goto_0

    .line 1314
    :cond_0
    invoke-static {p1}, Lorg/mozilla/javascript/Parser;->nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->warnMissingSemi(II)V

    .line 1318
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_1
        0x0 -> :sswitch_1
        0x55 -> :sswitch_0
        0x59 -> :sswitch_1
    .end sparse-switch
.end method

.method private bitAndExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2457
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->eqExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2458
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0xb

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2459
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2460
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->eqExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2461
    .end local v1    # "opPos":I
    goto :goto_0

    .line 2462
    :cond_0
    return-object v0
.end method

.method private bitOrExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2439
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitXorExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2440
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0x9

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2441
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2442
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitXorExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2443
    .end local v1    # "opPos":I
    goto :goto_0

    .line 2444
    :cond_0
    return-object v0
.end method

.method private bitXorExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2448
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitAndExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2449
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0xa

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2450
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2451
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->bitAndExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2452
    .end local v1    # "opPos":I
    goto :goto_0

    .line 2453
    :cond_0
    return-object v0
.end method

.method private block()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2008
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x58

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2009
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2010
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2011
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/Scope;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/Scope;-><init>(I)V

    .line 2012
    .local v1, "block":Lorg/mozilla/javascript/ast/Scope;
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/Scope;->setLineno(I)V

    .line 2013
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 2015
    :try_start_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->statements(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    .line 2016
    const-string v2, "msg.no.brace.block"

    const/4 v3, 0x1

    const/16 v4, 0x59

    invoke-direct {p0, v4, v2, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2017
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/Scope;->setLength(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2018
    nop

    .line 2020
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2018
    return-object v1

    .line 2020
    :catchall_0
    move-exception v2

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2021
    throw v2
.end method

.method private breakStatement()Lorg/mozilla/javascript/ast/BreakStatement;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1817
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x7c

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1818
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1819
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v0, "lineno":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1820
    .local v2, "end":I
    const/4 v3, 0x0

    .line 1821
    .local v3, "breakLabel":Lorg/mozilla/javascript/ast/Name;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v4

    const/16 v5, 0x27

    if-ne v4, v5, :cond_1

    .line 1822
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v3

    .line 1823
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v2

    .line 1827
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->matchJumpLabelName()Lorg/mozilla/javascript/ast/LabeledStatement;

    move-result-object v4

    .line 1829
    .local v4, "labels":Lorg/mozilla/javascript/ast/LabeledStatement;
    if-nez v4, :cond_2

    const/4 v5, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/LabeledStatement;->getFirstLabel()Lorg/mozilla/javascript/ast/Label;

    move-result-object v5

    .line 1831
    .local v5, "breakTarget":Lorg/mozilla/javascript/ast/Jump;
    :goto_0
    if-nez v5, :cond_5

    if-nez v3, :cond_5

    .line 1832
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    if-eqz v6, :cond_4

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_3

    goto :goto_1

    .line 1835
    :cond_3
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v5, v6

    check-cast v5, Lorg/mozilla/javascript/ast/Jump;

    goto :goto_2

    .line 1833
    :cond_4
    :goto_1
    const-string v6, "msg.bad.break"

    sub-int v7, v2, v1

    invoke-virtual {p0, v6, v1, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 1839
    :cond_5
    :goto_2
    new-instance v6, Lorg/mozilla/javascript/ast/BreakStatement;

    sub-int v7, v2, v1

    invoke-direct {v6, v1, v7}, Lorg/mozilla/javascript/ast/BreakStatement;-><init>(II)V

    .line 1840
    .local v6, "pn":Lorg/mozilla/javascript/ast/BreakStatement;
    invoke-virtual {v6, v3}, Lorg/mozilla/javascript/ast/BreakStatement;->setBreakLabel(Lorg/mozilla/javascript/ast/Name;)V

    .line 1842
    if-eqz v5, :cond_6

    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/BreakStatement;->setBreakTarget(Lorg/mozilla/javascript/ast/Jump;)V

    .line 1843
    :cond_6
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/BreakStatement;->setLineno(I)V

    .line 1844
    return-object v6
.end method

.method private checkBadIncDec(Lorg/mozilla/javascript/ast/UpdateExpression;)V
    .locals 4
    .param p1, "expr"    # Lorg/mozilla/javascript/ast/UpdateExpression;

    .line 3865
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->getOperand()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->removeParens(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 3866
    .local v0, "op":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v1

    .line 3867
    .local v1, "tt":I
    const/16 v2, 0x27

    if-eq v1, v2, :cond_1

    const/16 v2, 0x21

    if-eq v1, v2, :cond_1

    const/16 v2, 0x24

    if-eq v1, v2, :cond_1

    const/16 v2, 0x44

    if-eq v1, v2, :cond_1

    const/16 v2, 0x26

    if-eq v1, v2, :cond_1

    .line 3872
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->getType()I

    move-result v2

    const/16 v3, 0x6e

    if-ne v2, v3, :cond_0

    const-string v2, "msg.bad.incr"

    goto :goto_0

    :cond_0
    const-string v2, "msg.bad.decr"

    :goto_0
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3873
    :cond_1
    return-void
.end method

.method private checkCallRequiresActivation(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 3
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 3852
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x27

    const-string v2, "eval"

    if-ne v0, v1, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3853
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x21

    if-ne v0, v1, :cond_2

    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/PropertyGet;

    .line 3854
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/PropertyGet;->getProperty()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3855
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 3856
    :cond_2
    return-void
.end method

.method private codeBug()Ljava/lang/RuntimeException;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 4295
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ts.cursor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->cursor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ts.tokenBeg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currentToken="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/Kit;->codeBug(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private condExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2388
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->orExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2389
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v1, 0x6a

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2390
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2391
    .local v1, "line":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v3, "qmarkPos":I
    const/4 v4, -0x1

    .line 2397
    .local v4, "colonPos":I
    iget-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2398
    .local v5, "wasInForInit":Z
    const/4 v6, 0x0

    iput-boolean v6, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2401
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2403
    .local v6, "ifTrue":Lorg/mozilla/javascript/ast/AstNode;
    iput-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2404
    nop

    .line 2405
    const/16 v7, 0x6b

    const-string v8, "msg.no.colon.cond"

    invoke-direct {p0, v7, v8, v2}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2406
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 2407
    .local v2, "ifFalse":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v7

    .local v7, "beg":I
    invoke-static {v2}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v8

    sub-int/2addr v8, v7

    .line 2408
    .local v8, "len":I
    new-instance v9, Lorg/mozilla/javascript/ast/ConditionalExpression;

    invoke-direct {v9, v7, v8}, Lorg/mozilla/javascript/ast/ConditionalExpression;-><init>(II)V

    .line 2409
    .local v9, "ce":Lorg/mozilla/javascript/ast/ConditionalExpression;
    invoke-virtual {v9, v1}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setLineno(I)V

    .line 2410
    invoke-virtual {v9, v0}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setTestExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2411
    invoke-virtual {v9, v6}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setTrueExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2412
    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setFalseExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2413
    sub-int v10, v3, v7

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setQuestionMarkPosition(I)V

    .line 2414
    sub-int v10, v4, v7

    invoke-virtual {v9, v10}, Lorg/mozilla/javascript/ast/ConditionalExpression;->setColonPosition(I)V

    .line 2415
    move-object v0, v9

    goto :goto_0

    .line 2403
    .end local v2    # "ifFalse":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "ifTrue":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "beg":I
    .end local v8    # "len":I
    .end local v9    # "ce":Lorg/mozilla/javascript/ast/ConditionalExpression;
    :catchall_0
    move-exception v2

    iput-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 2404
    throw v2

    .line 2417
    .end local v1    # "line":I
    .end local v3    # "qmarkPos":I
    .end local v4    # "colonPos":I
    .end local v5    # "wasInForInit":Z
    :cond_1
    :goto_0
    return-object v0
.end method

.method private condition()Lorg/mozilla/javascript/Parser$ConditionData;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1114
    new-instance v0, Lorg/mozilla/javascript/Parser$ConditionData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Parser$ConditionData;-><init>(Lorg/mozilla/javascript/Parser$1;)V

    .line 1116
    .local v0, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    const/16 v1, 0x5a

    const-string v2, "msg.no.paren.cond"

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iput v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    .line 1118
    :cond_0
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    .line 1120
    const/16 v1, 0x5b

    const-string v2, "msg.no.paren.after.cond"

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iput v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    .line 1124
    :cond_1
    iget-object v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    instance-of v1, v1, Lorg/mozilla/javascript/ast/Assignment;

    if-eqz v1, :cond_2

    .line 1125
    iget-object v1, v0, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    .line 1128
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v1

    iget-object v2, v0, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    .line 1129
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v2

    .line 1125
    const-string v3, "msg.equal.as.assign"

    const-string v4, ""

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 1131
    :cond_2
    return-object v0
.end method

.method private consumeToken()V
    .locals 1

    .line 425
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 426
    return-void
.end method

.method private continueStatement()Lorg/mozilla/javascript/ast/ContinueStatement;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1848
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x7d

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1849
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1850
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v0, "lineno":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1851
    .local v2, "end":I
    const/4 v3, 0x0

    .line 1852
    .local v3, "label":Lorg/mozilla/javascript/ast/Name;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v4

    const/16 v5, 0x27

    if-ne v4, v5, :cond_1

    .line 1853
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v3

    .line 1854
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v2

    .line 1858
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->matchJumpLabelName()Lorg/mozilla/javascript/ast/LabeledStatement;

    move-result-object v4

    .line 1859
    .local v4, "labels":Lorg/mozilla/javascript/ast/LabeledStatement;
    const/4 v5, 0x0

    .line 1860
    .local v5, "target":Lorg/mozilla/javascript/ast/Loop;
    if-nez v4, :cond_4

    if-nez v3, :cond_4

    .line 1861
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    if-eqz v6, :cond_3

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 1864
    :cond_2
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v5, v6

    check-cast v5, Lorg/mozilla/javascript/ast/Loop;

    goto :goto_2

    .line 1862
    :cond_3
    :goto_0
    const-string v6, "msg.continue.outside"

    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_2

    .line 1867
    :cond_4
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    instance-of v6, v6, Lorg/mozilla/javascript/ast/Loop;

    if-nez v6, :cond_6

    .line 1868
    :cond_5
    const-string v6, "msg.continue.nonloop"

    sub-int v7, v2, v1

    invoke-virtual {p0, v6, v1, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 1870
    :cond_6
    if-nez v4, :cond_7

    const/4 v6, 0x0

    goto :goto_1

    :cond_7
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/ast/Loop;

    :goto_1
    move-object v5, v6

    .line 1873
    :goto_2
    new-instance v6, Lorg/mozilla/javascript/ast/ContinueStatement;

    sub-int v7, v2, v1

    invoke-direct {v6, v1, v7}, Lorg/mozilla/javascript/ast/ContinueStatement;-><init>(II)V

    .line 1874
    .local v6, "pn":Lorg/mozilla/javascript/ast/ContinueStatement;
    if-eqz v5, :cond_8

    .line 1875
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/ContinueStatement;->setTarget(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1876
    :cond_8
    invoke-virtual {v6, v3}, Lorg/mozilla/javascript/ast/ContinueStatement;->setLabel(Lorg/mozilla/javascript/ast/Name;)V

    .line 1877
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/ContinueStatement;->setLineno(I)V

    .line 1878
    return-object v6
.end method

.method private createNameNode()Lorg/mozilla/javascript/ast/Name;
    .locals 2

    .line 3712
    const/4 v0, 0x0

    const/16 v1, 0x27

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    return-object v0
.end method

.method private createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;
    .locals 5
    .param p1, "checkActivation"    # Z
    .param p2, "token"    # I

    .line 3722
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3723
    .local v0, "beg":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v1

    .line 3724
    .local v1, "s":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 3725
    .local v2, "lineno":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 3726
    iget v0, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenStart:I

    .line 3727
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    .line 3728
    iget v2, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenLineno:I

    .line 3729
    const/4 v3, 0x0

    iput v3, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenStart:I

    .line 3730
    iput-object v4, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    .line 3731
    iput v3, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenLineno:I

    .line 3733
    :cond_0
    if-nez v1, :cond_2

    .line 3734
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 3735
    const-string v1, ""

    goto :goto_0

    .line 3737
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3740
    :cond_2
    :goto_0
    new-instance v3, Lorg/mozilla/javascript/ast/Name;

    invoke-direct {v3, v0, v1}, Lorg/mozilla/javascript/ast/Name;-><init>(ILjava/lang/String;)V

    .line 3741
    .local v3, "name":Lorg/mozilla/javascript/ast/Name;
    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/Name;->setLineno(I)V

    .line 3742
    if-eqz p1, :cond_3

    .line 3743
    invoke-virtual {p0, v1, p2}, Lorg/mozilla/javascript/Parser;->checkActivationName(Ljava/lang/String;I)V

    .line 3745
    :cond_3
    return-object v3
.end method

.method private createNumericLiteral(IZ)Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .param p1, "tt"    # I
    .param p2, "isProperty"    # Z

    .line 3792
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v0

    .line 3793
    .local v0, "s":Ljava/lang/String;
    iget-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    const/16 v2, 0x53

    const/16 v3, 0xc8

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericOldOctal()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3794
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    if-ge v1, v3, :cond_0

    if-nez p2, :cond_2

    .line 3795
    :cond_0
    if-ne p1, v2, :cond_1

    .line 3796
    const-string v1, "msg.no.old.octal.bigint"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_0

    .line 3798
    :cond_1
    const-string v1, "msg.no.old.octal.strict"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3802
    :cond_2
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    if-ge v1, v3, :cond_3

    if-nez p2, :cond_7

    .line 3803
    :cond_3
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericBinary()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 3804
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0b"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 3805
    :cond_4
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericOldOctal()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 3806
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 3807
    :cond_5
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericOctal()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 3808
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0o"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 3809
    :cond_6
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->isNumericHex()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 3810
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3813
    :cond_7
    :goto_1
    if-ne p1, v2, :cond_8

    .line 3814
    new-instance v1, Lorg/mozilla/javascript/ast/BigIntLiteral;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getBigInt()Ljava/math/BigInteger;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lorg/mozilla/javascript/ast/BigIntLiteral;-><init>(ILjava/lang/String;Ljava/math/BigInteger;)V

    return-object v1

    .line 3816
    :cond_8
    new-instance v1, Lorg/mozilla/javascript/ast/NumberLiteral;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getNumber()D

    move-result-wide v3

    invoke-direct {v1, v2, v0, v3, v4}, Lorg/mozilla/javascript/ast/NumberLiteral;-><init>(ILjava/lang/String;D)V

    return-object v1
.end method

.method private createStringLiteral()Lorg/mozilla/javascript/ast/StringLiteral;
    .locals 4

    .line 3749
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3750
    .local v1, "end":I
    new-instance v2, Lorg/mozilla/javascript/ast/StringLiteral;

    sub-int v3, v1, v0

    invoke-direct {v2, v0, v3}, Lorg/mozilla/javascript/ast/StringLiteral;-><init>(II)V

    .line 3751
    .local v2, "s":Lorg/mozilla/javascript/ast/StringLiteral;
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/StringLiteral;->setLineno(I)V

    .line 3752
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/StringLiteral;->setValue(Ljava/lang/String;)V

    .line 3753
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getQuoteChar()C

    move-result v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/StringLiteral;->setQuoteCharacter(C)V

    .line 3754
    return-object v2
.end method

.method private createTemplateLiteralCharacters(I)Lorg/mozilla/javascript/ast/TemplateCharacters;
    .locals 2
    .param p1, "pos"    # I

    .line 3785
    new-instance v0, Lorg/mozilla/javascript/ast/TemplateCharacters;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    invoke-direct {v0, p1, v1}, Lorg/mozilla/javascript/ast/TemplateCharacters;-><init>(II)V

    .line 3786
    .local v0, "chars":Lorg/mozilla/javascript/ast/TemplateCharacters;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/TemplateCharacters;->setValue(Ljava/lang/String;)V

    .line 3787
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getRawString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/TemplateCharacters;->setRawValue(Ljava/lang/String;)V

    .line 3788
    return-object v0
.end method

.method private defaultXmlNamespace()Lorg/mozilla/javascript/ast/AstNode;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2025
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x78

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2026
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2027
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mustHaveXML()V

    .line 2028
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 2029
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v0, "lineno":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2031
    .local v1, "pos":I
    const/16 v2, 0x27

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v4

    const-string v5, "msg.bad.namespace"

    if-eqz v4, :cond_1

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "xml"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 2032
    :cond_1
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2034
    :cond_2
    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "namespace"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 2035
    :cond_3
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2037
    :cond_4
    const/16 v2, 0x5d

    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v2

    if-nez v2, :cond_5

    .line 2038
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2041
    :cond_5
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 2042
    .local v2, "e":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v4, Lorg/mozilla/javascript/ast/UnaryExpression;

    invoke-static {v2}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, v1

    invoke-direct {v4, v1, v5}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(II)V

    .line 2043
    .local v4, "dxmln":Lorg/mozilla/javascript/ast/UnaryExpression;
    const/16 v5, 0x4c

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/UnaryExpression;->setOperator(I)V

    .line 2044
    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ast/UnaryExpression;->setOperand(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2045
    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/ast/UnaryExpression;->setLineno(I)V

    .line 2047
    new-instance v5, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-direct {v5, v4, v3}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    move-object v3, v5

    .line 2048
    .local v3, "es":Lorg/mozilla/javascript/ast/ExpressionStatement;
    return-object v3
.end method

.method private destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/mozilla/javascript/Parser$ParserException;
        }
    .end annotation

    .line 3093
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3094
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->primaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3096
    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3094
    return-object v0

    .line 3096
    :catchall_0
    move-exception v0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    .line 3097
    throw v0
.end method

.method private doLoop()Lorg/mozilla/javascript/ast/DoLoop;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1453
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x7a

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1454
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1455
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1456
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/DoLoop;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/DoLoop;-><init>(I)V

    .line 1457
    .local v1, "pn":Lorg/mozilla/javascript/ast/DoLoop;
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/DoLoop;->setLineno(I)V

    .line 1458
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->enterLoop(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1460
    :try_start_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 1461
    .local v2, "body":Lorg/mozilla/javascript/ast/AstNode;
    const-string v3, "msg.no.while.do"

    const/4 v4, 0x1

    const/16 v5, 0x79

    invoke-direct {p0, v5, v3, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1462
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v3, v0

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/DoLoop;->setWhilePosition(I)V

    .line 1463
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v3

    .line 1464
    .local v3, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    iget-object v5, v3, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/ast/DoLoop;->setCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1465
    iget v5, v3, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v5, v0

    iget v6, v3, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v6, v0

    invoke-virtual {v1, v5, v6}, Lorg/mozilla/javascript/ast/DoLoop;->setParens(II)V

    .line 1466
    invoke-static {v2}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    .line 1467
    .local v5, "end":I
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->restoreRelativeLoopPosition(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1468
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/DoLoop;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1470
    .end local v2    # "body":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "data":Lorg/mozilla/javascript/Parser$ConditionData;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1471
    nop

    .line 1475
    const/16 v2, 0x55

    invoke-direct {p0, v2, v4}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1476
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1478
    :cond_1
    sub-int v2, v5, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/DoLoop;->setLength(I)V

    .line 1479
    return-object v1

    .line 1470
    .end local v5    # "end":I
    :catchall_0
    move-exception v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1471
    throw v2
.end method

.method private enterLoop(Lorg/mozilla/javascript/ast/Loop;)V
    .locals 1
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/Loop;

    .line 507
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    .line 508
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 509
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    .line 510
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 511
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 512
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    if-eqz v0, :cond_2

    .line 513
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->setStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 514
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LabeledStatement;->getFirstLabel()Lorg/mozilla/javascript/ast/Label;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Label;->setLoop(Lorg/mozilla/javascript/ast/Jump;)V

    .line 521
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LabeledStatement;->getPosition()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/Loop;->setRelative(I)V

    .line 523
    :cond_2
    return-void
.end method

.method private enterSwitch(Lorg/mozilla/javascript/ast/SwitchStatement;)V
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/ast/SwitchStatement;

    .line 538
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    .line 539
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 540
    return-void
.end method

.method private eqExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2466
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->relExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2468
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2469
    .local v2, "opPos":I
    sparse-switch v1, :sswitch_data_0

    .line 2484
    goto :goto_2

    .line 2474
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2475
    move v3, v1

    .line 2476
    .local v3, "parseToken":I
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v4}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v4

    const/16 v5, 0x78

    if-ne v4, v5, :cond_1

    .line 2478
    const/16 v4, 0xc

    if-ne v1, v4, :cond_0

    const/16 v3, 0x2e

    goto :goto_1

    .line 2479
    :cond_0
    const/16 v4, 0xd

    if-ne v1, v4, :cond_1

    const/16 v3, 0x2f

    .line 2481
    :cond_1
    :goto_1
    new-instance v4, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->relExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-direct {v4, v3, v0, v5, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v4

    .line 2482
    goto :goto_0

    .line 2486
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    .end local v3    # "parseToken":I
    :goto_2
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0xc -> :sswitch_0
        0xd -> :sswitch_0
        0x2e -> :sswitch_0
        0x2f -> :sswitch_0
    .end sparse-switch
.end method

.method private exitLoop()V
    .locals 2

    .line 526
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->loopSet:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 527
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 528
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 529
    return-void
.end method

.method private exitSwitch()V
    .locals 2

    .line 543
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->loopAndSwitchSet:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 544
    return-void
.end method

.method private expExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2560
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2562
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2563
    .local v2, "opPos":I
    packed-switch v1, :pswitch_data_0

    .line 2575
    goto :goto_1

    .line 2565
    :pswitch_0
    instance-of v3, v0, Lorg/mozilla/javascript/ast/UnaryExpression;

    if-eqz v3, :cond_0

    .line 2566
    nop

    .line 2568
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v3

    invoke-static {v3}, Lorg/mozilla/javascript/ast/AstNode;->operatorToString(I)Ljava/lang/String;

    move-result-object v3

    .line 2566
    const-string v4, "msg.no.unary.expr.on.left.exp"

    invoke-virtual {p0, v4, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 2569
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v3

    return-object v3

    .line 2571
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2572
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->expExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2573
    goto :goto_0

    .line 2577
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    :goto_1
    return-object v0

    :pswitch_data_0
    .packed-switch 0x4b
        :pswitch_0
    .end packed-switch
.end method

.method private expr(Z)Lorg/mozilla/javascript/ast/AstNode;
    .locals 8
    .param p1, "allowTrailingComma"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2325
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2326
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v1

    .line 2327
    .local v1, "pos":I
    :goto_0
    const/16 v2, 0x5c

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 2328
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2329
    .local v4, "opPos":I
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->hasSideEffects()Z

    move-result v5

    if-nez v5, :cond_0

    .line 2330
    invoke-static {v0}, Lorg/mozilla/javascript/Parser;->nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, v1

    const-string v6, "msg.no.side.effects"

    const-string v7, ""

    invoke-virtual {p0, v6, v7, v1, v5}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 2331
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    const/16 v6, 0x49

    if-ne v5, v6, :cond_1

    const-string v5, "msg.yield.parenthesized"

    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2332
    :cond_1
    if-eqz p1, :cond_2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    const/16 v6, 0x5b

    if-ne v5, v6, :cond_2

    .line 2333
    const/16 v2, 0x1d

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/javascript/ast/AstNode;->putIntProp(II)V

    .line 2334
    return-object v0

    .line 2336
    :cond_2
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    invoke-direct {v3, v2, v0, v5, v4}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2337
    .end local v4    # "opPos":I
    goto :goto_0

    .line 2338
    :cond_3
    return-object v0
.end method

.method private forLoop()Lorg/mozilla/javascript/ast/Loop;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1505
    move-object/from16 v1, p0

    iget v0, v1, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v2, 0x7b

    if-eq v0, v2, :cond_0

    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1506
    :cond_0
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1507
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v2, "forPos":I
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 1508
    .local v3, "lineno":I
    const/4 v4, 0x0

    .local v4, "isForEach":Z
    const/4 v5, 0x0

    .local v5, "isForIn":Z
    const/4 v6, 0x0

    .line 1509
    .local v6, "isForOf":Z
    const/4 v7, -0x1

    .local v7, "eachPos":I
    const/4 v8, -0x1

    .local v8, "inPos":I
    const/4 v9, -0x1

    .local v9, "lp":I
    const/4 v10, -0x1

    .line 1510
    .local v10, "rp":I
    const/4 v11, 0x0

    .line 1511
    .local v11, "init":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v12, 0x0

    .line 1512
    .local v12, "cond":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v13, 0x0

    .line 1513
    .local v13, "incr":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v14, 0x0

    .line 1515
    .local v14, "pn":Lorg/mozilla/javascript/ast/Loop;
    new-instance v0, Lorg/mozilla/javascript/ast/Scope;

    invoke-direct {v0}, Lorg/mozilla/javascript/ast/Scope;-><init>()V

    move-object v15, v0

    .line 1516
    .local v15, "tempScope":Lorg/mozilla/javascript/ast/Scope;
    invoke-virtual {v1, v15}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1519
    const/16 v0, 0x27

    move/from16 v16, v4

    .end local v4    # "isForEach":Z
    .local v16, "isForEach":Z
    const/4 v4, 0x1

    :try_start_0
    invoke-direct {v1, v0, v4}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v17
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_e

    const-string v0, "msg.no.paren.for"

    if-eqz v17, :cond_2

    .line 1520
    :try_start_1
    const-string v4, "each"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move/from16 v19, v5

    .end local v5    # "isForIn":Z
    .local v19, "isForIn":Z
    :try_start_2
    iget-object v5, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v4, :cond_1

    .line 1521
    const/4 v4, 0x1

    .line 1522
    .end local v16    # "isForEach":Z
    .restart local v4    # "isForEach":Z
    :try_start_3
    iget-object v5, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    sub-int v7, v5, v2

    goto :goto_1

    .line 1610
    :catchall_0
    move-exception v0

    move/from16 v5, v19

    goto/16 :goto_9

    .line 1524
    .end local v4    # "isForEach":Z
    .restart local v16    # "isForEach":Z
    :cond_1
    :try_start_4
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    .line 1610
    :catchall_1
    move-exception v0

    move/from16 v4, v16

    move/from16 v5, v19

    goto/16 :goto_9

    .end local v19    # "isForIn":Z
    .restart local v5    # "isForIn":Z
    :catchall_2
    move-exception v0

    move/from16 v19, v5

    move/from16 v4, v16

    .end local v5    # "isForIn":Z
    .restart local v19    # "isForIn":Z
    goto/16 :goto_9

    .line 1519
    .end local v19    # "isForIn":Z
    .restart local v5    # "isForIn":Z
    :cond_2
    move/from16 v19, v5

    .line 1528
    .end local v5    # "isForIn":Z
    .restart local v19    # "isForIn":Z
    :goto_0
    move/from16 v4, v16

    .end local v16    # "isForEach":Z
    .restart local v4    # "isForEach":Z
    :goto_1
    const/16 v5, 0x5a

    move/from16 v20, v6

    const/4 v6, 0x1

    .end local v6    # "isForOf":Z
    .local v20, "isForOf":Z
    :try_start_5
    invoke-direct {v1, v5, v0, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_d

    if-eqz v0, :cond_3

    :try_start_6
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    sub-int v9, v0, v2

    goto :goto_2

    .line 1610
    :catchall_3
    move-exception v0

    move/from16 v5, v19

    move/from16 v6, v20

    goto/16 :goto_9

    .line 1529
    :cond_3
    :goto_2
    :try_start_7
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    move v5, v0

    .line 1531
    .local v5, "tt":I
    invoke-direct {v1, v5}, Lorg/mozilla/javascript/Parser;->forLoopInit(I)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    move-object v11, v0

    .line 1532
    const/16 v0, 0x34

    const/4 v6, 0x1

    invoke-direct {v1, v0, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_d

    const/4 v6, 0x0

    if-eqz v0, :cond_4

    .line 1533
    const/16 v18, 0x1

    .line 1534
    .end local v19    # "isForIn":Z
    .local v18, "isForIn":Z
    :try_start_8
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v8, v0, v2

    .line 1535
    invoke-virtual {v1, v11}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1536
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    move-object v12, v0

    move/from16 v6, v20

    move/from16 v23, v18

    move/from16 v18, v5

    move/from16 v5, v23

    .end local v12    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .local v0, "cond":Lorg/mozilla/javascript/ast/AstNode;
    goto/16 :goto_4

    .line 1610
    .end local v0    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "tt":I
    .restart local v12    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_4
    move-exception v0

    move/from16 v5, v18

    move/from16 v6, v20

    goto/16 :goto_9

    .line 1537
    .end local v18    # "isForIn":Z
    .restart local v5    # "tt":I
    .restart local v19    # "isForIn":Z
    :cond_4
    :try_start_9
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_d

    const/16 v6, 0xc8

    if-lt v0, v6, :cond_5

    .line 1538
    const/16 v0, 0x27

    const/4 v6, 0x1

    :try_start_a
    invoke-direct {v1, v0, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "of"

    iget-object v6, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 1539
    invoke-virtual {v6}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    if-eqz v0, :cond_5

    .line 1540
    const/4 v6, 0x1

    .line 1541
    .end local v20    # "isForOf":Z
    .restart local v6    # "isForOf":Z
    :try_start_b
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v8, v0, v2

    .line 1542
    invoke-virtual {v1, v11}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1543
    const/4 v0, 0x0

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    move-object v12, v0

    move/from16 v18, v5

    move/from16 v5, v19

    .end local v12    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_4

    .line 1545
    .end local v0    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "isForOf":Z
    .restart local v12    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v20    # "isForOf":Z
    :cond_5
    :try_start_c
    const-string v0, "msg.no.semi.for"

    const/16 v6, 0x55

    move/from16 v18, v5

    const/4 v5, 0x1

    .end local v5    # "tt":I
    .local v18, "tt":I
    invoke-direct {v1, v6, v0, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1546
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_d

    if-ne v0, v6, :cond_6

    .line 1548
    :try_start_d
    new-instance v0, Lorg/mozilla/javascript/ast/EmptyExpression;

    iget-object v5, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    const/4 v6, 0x1

    invoke-direct {v0, v5, v6}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    move-object v12, v0

    .line 1549
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v12, v0}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_3

    .line 1551
    :cond_6
    const/4 v0, 0x0

    :try_start_e
    invoke-direct {v1, v0}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    move-object v0, v5

    .end local v12    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    move-object v12, v0

    .line 1554
    .end local v0    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v12    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    :goto_3
    const-string v0, "msg.no.semi.for.cond"

    const/16 v5, 0x55

    const/4 v6, 0x1

    invoke-direct {v1, v5, v0, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1555
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1556
    .local v0, "tmpPos":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_d

    const/16 v6, 0x5b

    if-ne v5, v6, :cond_7

    .line 1557
    :try_start_f
    new-instance v5, Lorg/mozilla/javascript/ast/EmptyExpression;

    const/4 v6, 0x1

    invoke-direct {v5, v0, v6}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    move-object v13, v5

    .line 1558
    iget-object v5, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v13, v5}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    move/from16 v5, v19

    move/from16 v6, v20

    goto :goto_4

    .line 1560
    :cond_7
    const/4 v5, 0x0

    :try_start_10
    invoke-direct {v1, v5}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_d

    move-object v13, v5

    move/from16 v5, v19

    move/from16 v6, v20

    .line 1564
    .end local v0    # "tmpPos":I
    .end local v19    # "isForIn":Z
    .end local v20    # "isForOf":Z
    .local v5, "isForIn":Z
    .restart local v6    # "isForOf":Z
    :goto_4
    :try_start_11
    const-string v0, "msg.no.paren.for.ctrl"
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_c

    move/from16 v21, v10

    move-object/from16 v22, v14

    const/16 v10, 0x5b

    const/4 v14, 0x1

    .end local v10    # "rp":I
    .end local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .local v21, "rp":I
    .local v22, "pn":Lorg/mozilla/javascript/ast/Loop;
    :try_start_12
    invoke-direct {v1, v10, v0, v14}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    if-eqz v0, :cond_8

    :try_start_13
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    sub-int v10, v0, v2

    .end local v21    # "rp":I
    .restart local v10    # "rp":I
    goto :goto_5

    .line 1610
    .end local v10    # "rp":I
    .end local v18    # "tt":I
    .restart local v21    # "rp":I
    :catchall_5
    move-exception v0

    move/from16 v10, v21

    move-object/from16 v14, v22

    goto/16 :goto_9

    .line 1564
    .restart local v18    # "tt":I
    :cond_8
    move/from16 v10, v21

    .line 1566
    .end local v21    # "rp":I
    .restart local v10    # "rp":I
    :goto_5
    if-nez v5, :cond_a

    if-eqz v6, :cond_9

    goto :goto_6

    .line 1585
    :cond_9
    :try_start_14
    new-instance v0, Lorg/mozilla/javascript/ast/ForLoop;

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/ast/ForLoop;-><init>(I)V

    .line 1586
    .local v0, "fl":Lorg/mozilla/javascript/ast/ForLoop;
    invoke-virtual {v0, v11}, Lorg/mozilla/javascript/ast/ForLoop;->setInitializer(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1587
    invoke-virtual {v0, v12}, Lorg/mozilla/javascript/ast/ForLoop;->setCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1588
    invoke-virtual {v0, v13}, Lorg/mozilla/javascript/ast/ForLoop;->setIncrement(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    .line 1589
    move-object v14, v0

    .end local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    move/from16 v16, v5

    goto :goto_8

    .line 1610
    .end local v0    # "fl":Lorg/mozilla/javascript/ast/ForLoop;
    .end local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .end local v18    # "tt":I
    .restart local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    :catchall_6
    move-exception v0

    move-object/from16 v14, v22

    goto/16 :goto_9

    .line 1567
    .restart local v18    # "tt":I
    :cond_a
    :goto_6
    :try_start_15
    new-instance v0, Lorg/mozilla/javascript/ast/ForInLoop;

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/ast/ForInLoop;-><init>(I)V

    .line 1568
    .local v0, "fis":Lorg/mozilla/javascript/ast/ForInLoop;
    instance-of v14, v11, Lorg/mozilla/javascript/ast/VariableDeclaration;

    if-eqz v14, :cond_b

    .line 1570
    move-object v14, v11

    check-cast v14, Lorg/mozilla/javascript/ast/VariableDeclaration;

    invoke-virtual {v14}, Lorg/mozilla/javascript/ast/VariableDeclaration;->getVariables()Ljava/util/List;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    move/from16 v16, v5

    const/4 v5, 0x1

    .end local v5    # "isForIn":Z
    .local v16, "isForIn":Z
    if-le v14, v5, :cond_c

    .line 1571
    :try_start_16
    const-string v5, "msg.mult.index"

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_7

    .line 1568
    .end local v16    # "isForIn":Z
    .restart local v5    # "isForIn":Z
    :cond_b
    move/from16 v16, v5

    .line 1574
    .end local v5    # "isForIn":Z
    .restart local v16    # "isForIn":Z
    :cond_c
    :goto_7
    if-eqz v6, :cond_d

    if-eqz v4, :cond_d

    .line 1575
    const-string v5, "msg.invalid.for.each"

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1577
    :cond_d
    invoke-virtual {v0, v11}, Lorg/mozilla/javascript/ast/ForInLoop;->setIterator(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1578
    invoke-virtual {v0, v12}, Lorg/mozilla/javascript/ast/ForInLoop;->setIteratedObject(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1579
    invoke-virtual {v0, v8}, Lorg/mozilla/javascript/ast/ForInLoop;->setInPosition(I)V

    .line 1580
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/ast/ForInLoop;->setIsForEach(Z)V

    .line 1581
    invoke-virtual {v0, v7}, Lorg/mozilla/javascript/ast/ForInLoop;->setEachPosition(I)V

    .line 1582
    invoke-virtual {v0, v6}, Lorg/mozilla/javascript/ast/ForInLoop;->setIsForOf(Z)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    .line 1583
    nop

    .line 1584
    .end local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .local v0, "pn":Lorg/mozilla/javascript/ast/Loop;
    move-object v14, v0

    .line 1593
    .end local v0    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    :goto_8
    :try_start_17
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v0, v14}, Lorg/mozilla/javascript/ast/Scope;->replaceWith(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1594
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1599
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/Parser;->enterLoop(Lorg/mozilla/javascript/ast/Loop;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_8

    .line 1601
    :try_start_18
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1602
    .local v0, "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v0}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, v2

    invoke-virtual {v14, v5}, Lorg/mozilla/javascript/ast/Loop;->setLength(I)V

    .line 1603
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/Parser;->restoreRelativeLoopPosition(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1604
    invoke-virtual {v14, v0}, Lorg/mozilla/javascript/ast/Loop;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_7

    .line 1606
    .end local v0    # "body":Lorg/mozilla/javascript/ast/AstNode;
    :try_start_19
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_8

    .line 1607
    nop

    .line 1610
    .end local v18    # "tt":I
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-ne v0, v15, :cond_e

    .line 1611
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1614
    :cond_e
    invoke-virtual {v14, v9, v10}, Lorg/mozilla/javascript/ast/Loop;->setParens(II)V

    .line 1615
    invoke-virtual {v14, v3}, Lorg/mozilla/javascript/ast/Loop;->setLineno(I)V

    .line 1616
    return-object v14

    .line 1606
    .restart local v18    # "tt":I
    :catchall_7
    move-exception v0

    :try_start_1a
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1607
    nop

    .end local v2    # "forPos":I
    .end local v3    # "lineno":I
    .end local v4    # "isForEach":Z
    .end local v6    # "isForOf":Z
    .end local v7    # "eachPos":I
    .end local v8    # "inPos":I
    .end local v9    # "lp":I
    .end local v10    # "rp":I
    .end local v11    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .end local v12    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v13    # "incr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .end local v15    # "tempScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v16    # "isForIn":Z
    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_8

    .line 1610
    .end local v18    # "tt":I
    .restart local v2    # "forPos":I
    .restart local v3    # "lineno":I
    .restart local v4    # "isForEach":Z
    .restart local v6    # "isForOf":Z
    .restart local v7    # "eachPos":I
    .restart local v8    # "inPos":I
    .restart local v9    # "lp":I
    .restart local v10    # "rp":I
    .restart local v11    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v12    # "cond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v13    # "incr":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v15    # "tempScope":Lorg/mozilla/javascript/ast/Scope;
    .restart local v16    # "isForIn":Z
    :catchall_8
    move-exception v0

    move/from16 v5, v16

    goto :goto_9

    .end local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    :catchall_9
    move-exception v0

    move/from16 v5, v16

    move-object/from16 v14, v22

    goto :goto_9

    .end local v16    # "isForIn":Z
    .restart local v5    # "isForIn":Z
    :catchall_a
    move-exception v0

    move/from16 v16, v5

    move-object/from16 v14, v22

    .end local v5    # "isForIn":Z
    .restart local v16    # "isForIn":Z
    goto :goto_9

    .end local v10    # "rp":I
    .end local v16    # "isForIn":Z
    .restart local v5    # "isForIn":Z
    .restart local v21    # "rp":I
    :catchall_b
    move-exception v0

    move/from16 v16, v5

    move/from16 v10, v21

    move-object/from16 v14, v22

    .end local v5    # "isForIn":Z
    .restart local v16    # "isForIn":Z
    goto :goto_9

    .end local v16    # "isForIn":Z
    .end local v21    # "rp":I
    .end local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v5    # "isForIn":Z
    .restart local v10    # "rp":I
    .restart local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    :catchall_c
    move-exception v0

    move/from16 v16, v5

    move/from16 v21, v10

    move-object/from16 v22, v14

    .end local v5    # "isForIn":Z
    .end local v10    # "rp":I
    .end local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v16    # "isForIn":Z
    .restart local v21    # "rp":I
    .restart local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    goto :goto_9

    .end local v6    # "isForOf":Z
    .end local v16    # "isForIn":Z
    .end local v21    # "rp":I
    .end local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v10    # "rp":I
    .restart local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v19    # "isForIn":Z
    .restart local v20    # "isForOf":Z
    :catchall_d
    move-exception v0

    move/from16 v21, v10

    move-object/from16 v22, v14

    move/from16 v5, v19

    move/from16 v6, v20

    .end local v10    # "rp":I
    .end local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v21    # "rp":I
    .restart local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    goto :goto_9

    .end local v4    # "isForEach":Z
    .end local v19    # "isForIn":Z
    .end local v20    # "isForOf":Z
    .end local v21    # "rp":I
    .end local v22    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .restart local v5    # "isForIn":Z
    .restart local v6    # "isForOf":Z
    .restart local v10    # "rp":I
    .restart local v14    # "pn":Lorg/mozilla/javascript/ast/Loop;
    .local v16, "isForEach":Z
    :catchall_e
    move-exception v0

    move/from16 v19, v5

    move/from16 v20, v6

    move/from16 v21, v10

    move-object/from16 v22, v14

    move/from16 v4, v16

    .end local v16    # "isForEach":Z
    .restart local v4    # "isForEach":Z
    :goto_9
    move/from16 v16, v2

    .end local v2    # "forPos":I
    .local v16, "forPos":I
    iget-object v2, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-ne v2, v15, :cond_f

    .line 1611
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1613
    :cond_f
    throw v0
.end method

.method private forLoopInit(I)Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .param p1, "tt"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1621
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 1622
    const/4 v2, 0x0

    .line 1623
    .local v2, "init":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v3, 0x55

    if-ne p1, v3, :cond_0

    .line 1624
    new-instance v3, Lorg/mozilla/javascript/ast/EmptyExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {v3, v4, v0}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    move-object v0, v3

    .line 1625
    .end local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .local v0, "init":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    goto :goto_1

    .line 1626
    .end local v0    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    const/16 v0, 0x7e

    if-eq p1, v0, :cond_2

    const/16 v0, 0x9d

    if-ne p1, v0, :cond_1

    goto :goto_0

    .line 1630
    :cond_1
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .end local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "init":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_1

    .line 1627
    .end local v0    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    :cond_2
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1628
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/javascript/Parser;->variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1632
    .end local v2    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v0    # "init":Lorg/mozilla/javascript/ast/AstNode;
    :goto_1
    nop

    .line 1634
    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 1632
    return-object v0

    .line 1634
    .end local v0    # "init":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 1635
    throw v0
.end method

.method private function(I)Lorg/mozilla/javascript/ast/FunctionNode;
    .locals 1
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 875
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->function(IZ)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v0

    return-object v0
.end method

.method private function(IZ)Lorg/mozilla/javascript/ast/FunctionNode;
    .locals 11
    .param p1, "type"    # I
    .param p2, "isGenerator"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 879
    move v0, p1

    .line 880
    .local v0, "syntheticType":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 881
    .local v1, "baseLineno":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 882
    .local v2, "functionSourceStart":I
    const/4 v3, 0x0

    .line 883
    .local v3, "name":Lorg/mozilla/javascript/ast/Name;
    const/4 v4, 0x0

    .line 885
    .local v4, "memberExprNode":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v5, 0x27

    const/4 v6, 0x1

    invoke-direct {p0, v5, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v7

    const/4 v8, 0x0

    const-string v9, "msg.no.paren.parms"

    const/16 v10, 0x5a

    if-eqz v7, :cond_3

    .line 886
    invoke-direct {p0, v6, v5}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v3

    .line 887
    iget-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v5, :cond_1

    .line 888
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v5

    .line 889
    .local v5, "id":Ljava/lang/String;
    const-string v7, "eval"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "arguments"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 890
    :cond_0
    const-string v7, "msg.bad.id.strict"

    invoke-virtual {p0, v7, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 893
    .end local v5    # "id":Ljava/lang/String;
    :cond_1
    invoke-direct {p0, v10, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v5

    if-nez v5, :cond_7

    .line 894
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->isAllowMemberExprAsFunctionName()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 895
    move-object v5, v3

    .line 896
    .local v5, "memberExprHead":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v3, 0x0

    .line 897
    invoke-direct {p0, v8, v5}, Lorg/mozilla/javascript/Parser;->memberExprTail(ZLorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 899
    .end local v5    # "memberExprHead":Lorg/mozilla/javascript/ast/AstNode;
    :cond_2
    invoke-direct {p0, v10, v9, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    goto :goto_0

    .line 901
    :cond_3
    invoke-direct {p0, v10, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_0

    .line 903
    :cond_4
    const/16 v5, 0x17

    invoke-direct {p0, v5, v6}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 904
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v5

    const/16 v7, 0xc8

    if-lt v5, v7, :cond_5

    .line 906
    invoke-direct {p0, p1, v6}, Lorg/mozilla/javascript/Parser;->function(IZ)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v5

    return-object v5

    .line 908
    :cond_5
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->isAllowMemberExprAsFunctionName()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 912
    invoke-direct {p0, v8}, Lorg/mozilla/javascript/Parser;->memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 914
    :cond_6
    invoke-direct {p0, v10, v9, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 916
    :cond_7
    :goto_0
    iget v5, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/4 v6, -0x1

    if-ne v5, v10, :cond_8

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    goto :goto_1

    :cond_8
    move v5, v6

    .line 918
    .local v5, "lpPos":I
    :goto_1
    if-eqz v4, :cond_9

    .line 919
    const/4 v0, 0x2

    .line 922
    :cond_9
    const/4 v7, 0x2

    if-eq v0, v7, :cond_a

    if-eqz v3, :cond_a

    .line 924
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v7

    if-lez v7, :cond_a

    .line 926
    const/16 v7, 0x71

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v7, v8}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;)V

    .line 929
    :cond_a
    new-instance v7, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-direct {v7, v2, v3}, Lorg/mozilla/javascript/ast/FunctionNode;-><init>(ILorg/mozilla/javascript/ast/Name;)V

    .line 930
    .local v7, "fnNode":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v7, p1}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionType(I)V

    .line 931
    if-eqz p2, :cond_b

    .line 932
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/FunctionNode;->setIsES6Generator()V

    .line 934
    :cond_b
    if-eq v5, v6, :cond_c

    sub-int v6, v5, v2

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/ast/FunctionNode;->setLp(I)V

    .line 936
    :cond_c
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v6

    invoke-virtual {v7, v6}, Lorg/mozilla/javascript/ast/FunctionNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 938
    new-instance v6, Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    invoke-direct {v6, p0, v7}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;-><init>(Lorg/mozilla/javascript/Parser;Lorg/mozilla/javascript/ast/FunctionNode;)V

    .line 940
    .local v6, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    :try_start_0
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->parseFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;)V

    .line 941
    invoke-direct {p0, p1, v7}, Lorg/mozilla/javascript/Parser;->parseFunctionBody(ILorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/ast/FunctionNode;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 942
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    invoke-virtual {v7, v2, v8}, Lorg/mozilla/javascript/ast/FunctionNode;->setEncodedSourceBounds(II)V

    .line 943
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v8, v2

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/ast/FunctionNode;->setLength(I)V

    .line 945
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v8}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/FunctionNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    invoke-virtual {v8}, Lorg/mozilla/javascript/ast/AstNode;->hasConsistentReturnUsage()Z

    move-result v8

    if-nez v8, :cond_f

    .line 946
    if-eqz v3, :cond_d

    .line 947
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v8

    if-lez v8, :cond_d

    const-string v8, "msg.no.return.value"

    goto :goto_2

    :cond_d
    const-string v8, "msg.anon.no.return.value"

    .line 950
    .local v8, "msg":Ljava/lang/String;
    :goto_2
    if-nez v3, :cond_e

    const-string v9, ""

    goto :goto_3

    :cond_e
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v9

    :goto_3
    invoke-virtual {p0, v8, v9}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 953
    .end local v8    # "msg":Ljava/lang/String;
    :cond_f
    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 954
    nop

    .line 956
    if-eqz v4, :cond_10

    .line 958
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 959
    invoke-virtual {v7, v4}, Lorg/mozilla/javascript/ast/FunctionNode;->setMemberExprNode(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 971
    :cond_10
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/ast/FunctionNode;->setSourceName(Ljava/lang/String;)V

    .line 972
    invoke-virtual {v7, v1}, Lorg/mozilla/javascript/ast/FunctionNode;->setBaseLineno(I)V

    .line 973
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/ast/FunctionNode;->setEndLineno(I)V

    .line 979
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v8}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v8

    if-eqz v8, :cond_11

    .line 980
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/ast/FunctionNode;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 982
    :cond_11
    return-object v7

    .line 953
    :catchall_0
    move-exception v8

    invoke-virtual {v6}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 954
    throw v8
.end method

.method private generatorExpression(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/AstNode;
    .locals 1
    .param p1, "result"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3418
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/javascript/Parser;->generatorExpression(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    return-object v0
.end method

.method private generatorExpression(Lorg/mozilla/javascript/ast/AstNode;IZ)Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .param p1, "result"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "pos"    # I
    .param p3, "inFunctionParams"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3424
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3425
    .local v0, "loops":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;>;"
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    const/16 v2, 0x7b

    if-ne v1, v2, :cond_0

    .line 3426
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->generatorExpressionLoop()Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3428
    :cond_0
    const/4 v1, -0x1

    .line 3429
    .local v1, "ifPos":I
    const/4 v2, 0x0

    .line 3430
    .local v2, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v3

    const/16 v4, 0x74

    if-ne v3, v4, :cond_1

    .line 3431
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3432
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v3, p2

    .line 3433
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v2

    .line 3435
    :cond_1
    if-nez p3, :cond_2

    .line 3436
    const-string v3, "msg.no.paren.let"

    const/4 v4, 0x1

    const/16 v5, 0x5b

    invoke-direct {p0, v5, v3, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3438
    :cond_2
    new-instance v3, Lorg/mozilla/javascript/ast/GeneratorExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v4, p2

    invoke-direct {v3, p2, v4}, Lorg/mozilla/javascript/ast/GeneratorExpression;-><init>(II)V

    .line 3439
    .local v3, "pn":Lorg/mozilla/javascript/ast/GeneratorExpression;
    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setResult(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3440
    invoke-virtual {v3, v0}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setLoops(Ljava/util/List;)V

    .line 3441
    if-eqz v2, :cond_3

    .line 3442
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setIfPosition(I)V

    .line 3443
    iget-object v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setFilter(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3444
    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setFilterLp(I)V

    .line 3445
    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v4, p2

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/GeneratorExpression;->setFilterRp(I)V

    .line 3447
    :cond_3
    return-object v3
.end method

.method private generatorExpressionLoop()Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3451
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v0

    const/16 v1, 0x7b

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3452
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3453
    .local v0, "pos":I
    const/4 v1, -0x1

    .local v1, "lp":I
    const/4 v2, -0x1

    .local v2, "rp":I
    const/4 v3, -0x1

    .line 3454
    .local v3, "inPos":I
    new-instance v4, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;

    invoke-direct {v4, v0}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;-><init>(I)V

    .line 3456
    .local v4, "pn":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 3458
    :try_start_0
    const-string v5, "msg.no.paren.for"

    const/4 v6, 0x1

    const/16 v7, 0x5a

    invoke-direct {p0, v7, v5, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 3459
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v5, v0

    .line 3462
    :cond_1
    const/4 v5, 0x0

    .line 3463
    .local v5, "iter":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7

    sparse-switch v7, :sswitch_data_0

    .line 3475
    const-string v7, "msg.bad.var"

    goto :goto_0

    .line 3467
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    move-object v5, v7

    .line 3468
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3469
    goto :goto_1

    .line 3471
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3472
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v7

    move-object v5, v7

    .line 3473
    goto :goto_1

    .line 3475
    :goto_0
    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3480
    :goto_1
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v7

    const/16 v8, 0x27

    if-ne v7, v8, :cond_2

    .line 3481
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x9d

    invoke-virtual {p0, v8, v7, v6}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 3484
    :cond_2
    const-string v7, "msg.in.after.for.name"

    const/16 v8, 0x34

    invoke-direct {p0, v8, v7, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v3, v7, v0

    .line 3485
    :cond_3
    const/4 v7, 0x0

    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .line 3486
    .local v7, "obj":Lorg/mozilla/javascript/ast/AstNode;
    const-string v8, "msg.no.paren.for.ctrl"

    const/16 v9, 0x5b

    invoke-direct {p0, v9, v8, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v2, v6, v0

    .line 3488
    :cond_4
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v6, v0

    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setLength(I)V

    .line 3489
    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setIterator(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3490
    invoke-virtual {v4, v7}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setIteratedObject(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3491
    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setInPosition(I)V

    .line 3492
    invoke-virtual {v4, v1, v2}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->setParens(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3493
    nop

    .line 3495
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 3493
    return-object v4

    .line 3495
    .end local v5    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "obj":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v5

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 3496
    throw v5

    nop

    :sswitch_data_0
    .sparse-switch
        0x27 -> :sswitch_1
        0x56 -> :sswitch_0
        0x58 -> :sswitch_0
    .end sparse-switch
.end method

.method private getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;
    .locals 2

    .line 367
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    .line 368
    .local v0, "saved":Lorg/mozilla/javascript/ast/Comment;
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    .line 369
    return-object v0
.end method

.method private static getDirective(Lorg/mozilla/javascript/ast/AstNode;)Ljava/lang/String;
    .locals 2
    .param p0, "n"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 769
    instance-of v0, p0, Lorg/mozilla/javascript/ast/ExpressionStatement;

    if-eqz v0, :cond_0

    .line 770
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 771
    .local v0, "e":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v1, v0, Lorg/mozilla/javascript/ast/StringLiteral;

    if-eqz v1, :cond_0

    .line 772
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 775
    .end local v0    # "e":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 3
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1491
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1492
    .local v0, "body":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v1, 0xa5

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 1493
    move-object v1, v0

    .line 1494
    .local v1, "commentNode":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1495
    if-eqz p1, :cond_0

    .line 1496
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/ast/AstNode;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_0

    .line 1498
    :cond_0
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/AstNode;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1501
    .end local v1    # "commentNode":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    :goto_0
    return-object v0
.end method

.method private static getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I
    .locals 2
    .param p0, "n"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 347
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private ifStatement()Lorg/mozilla/javascript/ast/IfStatement;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1321
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x74

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1322
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1323
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v1, "lineno":I
    const/4 v2, -0x1

    .line 1324
    .local v2, "elsePos":I
    new-instance v3, Lorg/mozilla/javascript/ast/IfStatement;

    invoke-direct {v3, v0}, Lorg/mozilla/javascript/ast/IfStatement;-><init>(I)V

    .line 1325
    .local v3, "pn":Lorg/mozilla/javascript/ast/IfStatement;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v4

    .line 1326
    .local v4, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .local v5, "ifTrue":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v6, 0x0

    .line 1327
    .local v6, "ifFalse":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v7, 0x75

    const/4 v8, 0x1

    invoke-direct {p0, v7, v8}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1328
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7

    .line 1329
    .local v7, "tt":I
    const/16 v9, 0xa5

    if-ne v7, v9, :cond_1

    .line 1330
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v8

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v3, v8}, Lorg/mozilla/javascript/ast/IfStatement;->setElseKeyWordInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1331
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1333
    :cond_1
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v2, v8, v0

    .line 1334
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 1336
    .end local v7    # "tt":I
    :cond_2
    if-eqz v6, :cond_3

    move-object v7, v6

    goto :goto_0

    :cond_3
    move-object v7, v5

    :goto_0
    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v7

    .line 1337
    .local v7, "end":I
    sub-int v8, v7, v0

    invoke-virtual {v3, v8}, Lorg/mozilla/javascript/ast/IfStatement;->setLength(I)V

    .line 1338
    iget-object v8, v4, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v3, v8}, Lorg/mozilla/javascript/ast/IfStatement;->setCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1339
    iget v8, v4, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v8, v0

    iget v9, v4, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v9, v0

    invoke-virtual {v3, v8, v9}, Lorg/mozilla/javascript/ast/IfStatement;->setParens(II)V

    .line 1340
    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/ast/IfStatement;->setThenPart(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1341
    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/ast/IfStatement;->setElsePart(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1342
    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/IfStatement;->setElsePosition(I)V

    .line 1343
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/IfStatement;->setLineno(I)V

    .line 1344
    return-object v3
.end method

.method private let(ZI)Lorg/mozilla/javascript/ast/AstNode;
    .locals 8
    .param p1, "isStatement"    # Z
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2218
    new-instance v0, Lorg/mozilla/javascript/ast/LetNode;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/ast/LetNode;-><init>(I)V

    .line 2219
    .local v0, "pn":Lorg/mozilla/javascript/ast/LetNode;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/LetNode;->setLineno(I)V

    .line 2220
    const/16 v1, 0x5a

    const-string v2, "msg.no.paren.after.let"

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v1, p2

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/LetNode;->setLp(I)V

    .line 2221
    :cond_0
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 2223
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    const/16 v2, 0x9d

    invoke-direct {p0, v2, v1, p1}, Lorg/mozilla/javascript/Parser;->variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v1

    .line 2224
    .local v1, "vars":Lorg/mozilla/javascript/ast/VariableDeclaration;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/LetNode;->setVariables(Lorg/mozilla/javascript/ast/VariableDeclaration;)V

    .line 2225
    const-string v4, "msg.no.paren.let"

    const/16 v5, 0x5b

    invoke-direct {p0, v5, v4, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2226
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v4, p2

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/ast/LetNode;->setRp(I)V

    .line 2228
    :cond_1
    if-eqz p1, :cond_2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v4

    const/16 v5, 0x58

    if-ne v4, v5, :cond_2

    .line 2230
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2231
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2232
    .local v4, "beg":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statements()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 2233
    .local v5, "stmt":Lorg/mozilla/javascript/ast/AstNode;
    const-string v6, "msg.no.curly.let"

    const/16 v7, 0x59

    invoke-direct {p0, v7, v6, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2234
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v3, v4

    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLength(I)V

    .line 2235
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v3, p2

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/ast/LetNode;->setLength(I)V

    .line 2236
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/LetNode;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2237
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/LetNode;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2238
    nop

    .end local v4    # "beg":I
    .end local v5    # "stmt":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_1

    .line 2240
    :cond_2
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2241
    .local v4, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, p2

    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/LetNode;->setLength(I)V

    .line 2242
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/ast/LetNode;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2243
    if-eqz p1, :cond_4

    .line 2245
    new-instance v5, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_0

    :cond_3
    move v3, v2

    :goto_0
    invoke-direct {v5, v0, v3}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    move-object v2, v5

    .line 2246
    .local v2, "es":Lorg/mozilla/javascript/ast/ExpressionStatement;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LetNode;->getLineno()I

    move-result v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/ExpressionStatement;->setLineno(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2247
    nop

    .line 2251
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2247
    return-object v2

    .line 2251
    .end local v1    # "vars":Lorg/mozilla/javascript/ast/VariableDeclaration;
    .end local v2    # "es":Lorg/mozilla/javascript/ast/ExpressionStatement;
    .end local v4    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2252
    nop

    .line 2253
    return-object v0

    .line 2251
    :catchall_0
    move-exception v1

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 2252
    throw v1
.end method

.method private letStatement()Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1906
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x9d

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1907
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1908
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v0, "lineno":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1910
    .local v2, "pos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v3

    const/16 v4, 0x5a

    const/4 v5, 0x1

    if-ne v3, v4, :cond_1

    .line 1911
    invoke-direct {p0, v5, v2}, Lorg/mozilla/javascript/Parser;->let(ZI)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .local v1, "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 1913
    .end local v1    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    invoke-direct {p0, v1, v2, v5}, Lorg/mozilla/javascript/Parser;->variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v1

    .line 1915
    .restart local v1    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 1916
    return-object v1
.end method

.method private lineBeginningFor(I)I
    .locals 5
    .param p1, "pos"    # I

    .line 3903
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->sourceChars:[C

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 3904
    return v1

    .line 3906
    :cond_0
    const/4 v0, 0x0

    if-gtz p1, :cond_1

    .line 3907
    return v0

    .line 3909
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceChars:[C

    .line 3910
    .local v2, "buf":[C
    array-length v3, v2

    if-lt p1, v3, :cond_2

    .line 3911
    array-length v3, v2

    add-int/lit8 p1, v3, -0x1

    .line 3913
    :cond_2
    :goto_0
    add-int/2addr p1, v1

    if-ltz p1, :cond_4

    .line 3914
    aget-char v3, v2, p1

    .line 3915
    .local v3, "c":C
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 3916
    add-int/lit8 v0, p1, 0x1

    return v0

    .line 3918
    .end local v3    # "c":C
    :cond_3
    goto :goto_0

    .line 3919
    :cond_4
    return v0
.end method

.method private makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;
    .locals 4

    .line 3876
    new-instance v0, Lorg/mozilla/javascript/ast/ErrorNode;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/ast/ErrorNode;-><init>(II)V

    .line 3877
    .local v0, "pn":Lorg/mozilla/javascript/ast/ErrorNode;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/ErrorNode;->setLineno(I)V

    .line 3878
    return-object v0
.end method

.method private matchJumpLabelName()Lorg/mozilla/javascript/ast/LabeledStatement;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1801
    const/4 v0, 0x0

    .line 1803
    .local v0, "label":Lorg/mozilla/javascript/ast/LabeledStatement;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v1

    const/16 v2, 0x27

    if-ne v1, v2, :cond_1

    .line 1804
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1805
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 1806
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 1808
    :cond_0
    if-nez v0, :cond_1

    .line 1809
    const-string v1, "msg.undef.label"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1813
    :cond_1
    return-object v0
.end method

.method private matchToken(IZ)Z
    .locals 2
    .param p1, "toMatch"    # I
    .param p2, "ignoreComment"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 435
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 436
    .local v0, "tt":I
    :goto_0
    const/16 v1, 0xa5

    if-ne v0, v1, :cond_0

    if-eqz p2, :cond_0

    .line 437
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 438
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    goto :goto_0

    .line 440
    :cond_0
    if-eq v0, p1, :cond_1

    .line 441
    const/4 v1, 0x0

    return v1

    .line 443
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 444
    const/4 v1, 0x1

    return v1
.end method

.method private memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;
    .locals 12
    .param p1, "allowCallSyntax"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2733
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .local v0, "tt":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2736
    .local v1, "lineno":I
    const/16 v2, 0x1e

    if-eq v0, v2, :cond_0

    .line 2737
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->primaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .local v2, "pn":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 2739
    .end local v2    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2740
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2741
    .local v2, "pos":I
    new-instance v3, Lorg/mozilla/javascript/ast/NewExpression;

    invoke-direct {v3, v2}, Lorg/mozilla/javascript/ast/NewExpression;-><init>(I)V

    .line 2743
    .local v3, "nx":Lorg/mozilla/javascript/ast/NewExpression;
    const/4 v4, 0x0

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/Parser;->memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2744
    .local v4, "target":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    .line 2745
    .local v5, "end":I
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/NewExpression;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2747
    const/4 v6, -0x1

    .line 2748
    .local v6, "lp":I
    const/16 v7, 0x5a

    const/4 v8, 0x1

    invoke-direct {p0, v7, v8}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2749
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2750
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->argumentList()Ljava/util/List;

    move-result-object v7

    .line 2751
    .local v7, "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    if-eqz v7, :cond_1

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    const/high16 v10, 0x10000

    if-le v9, v10, :cond_1

    .line 2752
    const-string v9, "msg.too.many.constructor.args"

    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2753
    :cond_1
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2754
    .local v9, "rp":I
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v10, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2755
    if-eqz v7, :cond_2

    invoke-virtual {v3, v7}, Lorg/mozilla/javascript/ast/NewExpression;->setArguments(Ljava/util/List;)V

    .line 2756
    :cond_2
    sub-int v10, v6, v2

    sub-int v11, v9, v2

    invoke-virtual {v3, v10, v11}, Lorg/mozilla/javascript/ast/NewExpression;->setParens(II)V

    .line 2763
    .end local v7    # "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local v9    # "rp":I
    :cond_3
    const/16 v7, 0x58

    invoke-direct {p0, v7, v8}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 2764
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->objectLiteral()Lorg/mozilla/javascript/ast/ObjectLiteral;

    move-result-object v7

    .line 2765
    .local v7, "initializer":Lorg/mozilla/javascript/ast/ObjectLiteral;
    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    .line 2766
    invoke-virtual {v3, v7}, Lorg/mozilla/javascript/ast/NewExpression;->setInitializer(Lorg/mozilla/javascript/ast/ObjectLiteral;)V

    .line 2768
    .end local v7    # "initializer":Lorg/mozilla/javascript/ast/ObjectLiteral;
    :cond_4
    sub-int v7, v5, v2

    invoke-virtual {v3, v7}, Lorg/mozilla/javascript/ast/NewExpression;->setLength(I)V

    .line 2769
    move-object v7, v3

    move-object v2, v7

    .line 2771
    .end local v3    # "nx":Lorg/mozilla/javascript/ast/NewExpression;
    .end local v4    # "target":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "end":I
    .end local v6    # "lp":I
    .local v2, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 2772
    invoke-direct {p0, p1, v2}, Lorg/mozilla/javascript/Parser;->memberExprTail(ZLorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2773
    .local v3, "tail":Lorg/mozilla/javascript/ast/AstNode;
    return-object v3
.end method

.method private memberExprTail(ZLorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 10
    .param p1, "allowCallSyntax"    # Z
    .param p2, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2786
    if-nez p2, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2787
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    .line 2791
    .local v0, "pos":I
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .line 2792
    .local v1, "tt":I
    const/high16 v2, 0x10000

    const/4 v3, 0x1

    const/4 v4, 0x0

    sparse-switch v1, :sswitch_data_0

    .line 2875
    goto/16 :goto_3

    .line 2871
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2872
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/Parser;->taggedTemplateLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object p2

    .line 2873
    goto/16 :goto_2

    .line 2863
    :sswitch_1
    iget v3, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 2864
    .local v3, "currentFlagTOken":I
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->peekUntilNonComment(I)I

    .line 2865
    iget v4, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    and-int/2addr v2, v4

    if-eqz v2, :cond_1

    iget v2, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    iput v2, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 2869
    goto/16 :goto_2

    .line 2801
    .end local v3    # "currentFlagTOken":I
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2802
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v2, "opPos":I
    const/4 v5, -0x1

    .line 2803
    .local v5, "rp":I
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2804
    .local v6, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mustHaveXML()V

    .line 2805
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 2806
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2807
    .local v4, "filter":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v7

    .line 2808
    .local v7, "end":I
    const/16 v8, 0x5b

    const-string v9, "msg.no.paren"

    invoke-direct {p0, v8, v9, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2809
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2810
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2812
    :cond_2
    new-instance v3, Lorg/mozilla/javascript/ast/XmlDotQuery;

    sub-int v8, v7, v0

    invoke-direct {v3, v0, v8}, Lorg/mozilla/javascript/ast/XmlDotQuery;-><init>(II)V

    .line 2813
    .local v3, "q":Lorg/mozilla/javascript/ast/XmlDotQuery;
    invoke-virtual {v3, p2}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2814
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2815
    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setOperatorPosition(I)V

    .line 2816
    sub-int v8, v5, v0

    invoke-virtual {v3, v8}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setRp(I)V

    .line 2817
    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/ast/XmlDotQuery;->setLineno(I)V

    .line 2818
    move-object p2, v3

    .line 2819
    goto/16 :goto_2

    .line 2795
    .end local v2    # "opPos":I
    .end local v3    # "q":Lorg/mozilla/javascript/ast/XmlDotQuery;
    .end local v4    # "filter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "rp":I
    .end local v6    # "lineno":I
    .end local v7    # "end":I
    :sswitch_3
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2796
    .local v2, "lineno":I
    invoke-direct {p0, v1, p2}, Lorg/mozilla/javascript/Parser;->propertyAccess(ILorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object p2

    .line 2797
    invoke-virtual {p2, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 2798
    goto/16 :goto_2

    .line 2840
    .end local v2    # "lineno":I
    :sswitch_4
    if-nez p1, :cond_3

    .line 2841
    goto/16 :goto_3

    .line 2843
    :cond_3
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2844
    .local v3, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2845
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/Parser;->checkCallRequiresActivation(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2846
    new-instance v4, Lorg/mozilla/javascript/ast/FunctionCall;

    invoke-direct {v4, v0}, Lorg/mozilla/javascript/ast/FunctionCall;-><init>(I)V

    .line 2847
    .local v4, "f":Lorg/mozilla/javascript/ast/FunctionCall;
    invoke-virtual {v4, p2}, Lorg/mozilla/javascript/ast/FunctionCall;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2850
    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/ast/FunctionCall;->setLineno(I)V

    .line 2851
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v5, v0

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/FunctionCall;->setLp(I)V

    .line 2852
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->argumentList()Ljava/util/List;

    move-result-object v5

    .line 2853
    .local v5, "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    if-eqz v5, :cond_4

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v2, :cond_4

    .line 2854
    const-string v2, "msg.too.many.function.args"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2855
    :cond_4
    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/FunctionCall;->setArguments(Ljava/util/List;)V

    .line 2856
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v0

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ast/FunctionCall;->setRp(I)V

    .line 2857
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v2, v0

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ast/FunctionCall;->setLength(I)V

    .line 2858
    move-object p2, v4

    .line 2859
    goto :goto_2

    .line 2822
    .end local v3    # "lineno":I
    .end local v4    # "f":Lorg/mozilla/javascript/ast/FunctionCall;
    .end local v5    # "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    :sswitch_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2823
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v2, "lb":I
    const/4 v5, -0x1

    .line 2824
    .local v5, "rb":I
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2825
    .restart local v6    # "lineno":I
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2826
    .local v4, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v7

    .line 2827
    .restart local v7    # "end":I
    const/16 v8, 0x57

    const-string v9, "msg.no.bracket.index"

    invoke-direct {p0, v8, v9, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 2828
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2829
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2831
    :cond_5
    new-instance v3, Lorg/mozilla/javascript/ast/ElementGet;

    sub-int v8, v7, v0

    invoke-direct {v3, v0, v8}, Lorg/mozilla/javascript/ast/ElementGet;-><init>(II)V

    .line 2832
    .local v3, "g":Lorg/mozilla/javascript/ast/ElementGet;
    invoke-virtual {v3, p2}, Lorg/mozilla/javascript/ast/ElementGet;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2833
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ElementGet;->setElement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2834
    invoke-virtual {v3, v2, v5}, Lorg/mozilla/javascript/ast/ElementGet;->setParens(II)V

    .line 2835
    invoke-virtual {v3, v6}, Lorg/mozilla/javascript/ast/ElementGet;->setLineno(I)V

    .line 2836
    move-object p2, v3

    .line 2837
    nop

    .line 2877
    .end local v1    # "tt":I
    .end local v2    # "lb":I
    .end local v3    # "g":Lorg/mozilla/javascript/ast/ElementGet;
    .end local v4    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "rb":I
    .end local v6    # "lineno":I
    .end local v7    # "end":I
    :goto_2
    goto/16 :goto_0

    .line 2878
    :goto_3
    return-object p2

    :sswitch_data_0
    .sparse-switch
        0x56 -> :sswitch_5
        0x5a -> :sswitch_4
        0x70 -> :sswitch_3
        0x93 -> :sswitch_3
        0x96 -> :sswitch_2
        0xa5 -> :sswitch_1
        0xaa -> :sswitch_0
    .end sparse-switch
.end method

.method private methodDefinition(ILorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ObjectProperty;
    .locals 5
    .param p1, "pos"    # I
    .param p2, "propName"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p3, "entryKind"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3683
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v0

    .line 3685
    .local v0, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 3686
    .local v1, "name":Lorg/mozilla/javascript/ast/Name;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v2

    if-eqz v2, :cond_0

    .line 3687
    const-string v2, "msg.bad.prop"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3689
    :cond_0
    new-instance v2, Lorg/mozilla/javascript/ast/ObjectProperty;

    invoke-direct {v2, p1}, Lorg/mozilla/javascript/ast/ObjectProperty;-><init>(I)V

    .line 3690
    .local v2, "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    sparse-switch p3, :sswitch_data_0

    goto :goto_0

    .line 3700
    :sswitch_0
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setIsNormalMethod()V

    .line 3701
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionIsNormalMethod()V

    goto :goto_0

    .line 3696
    :sswitch_1
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setIsSetterMethod()V

    .line 3697
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionIsSetterMethod()V

    .line 3698
    goto :goto_0

    .line 3692
    :sswitch_2
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setIsGetterMethod()V

    .line 3693
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionIsGetterMethod()V

    .line 3694
    nop

    .line 3704
    :goto_0
    invoke-static {v0}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v3

    .line 3705
    .local v3, "end":I
    invoke-virtual {v2, p2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3706
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/ObjectProperty;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3707
    sub-int v4, v3, p1

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLength(I)V

    .line 3708
    return-object v2

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_2
        0x4 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method private mulExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2543
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->expExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2545
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2546
    .local v2, "opPos":I
    packed-switch v1, :pswitch_data_0

    .line 2554
    goto :goto_1

    .line 2550
    :pswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2551
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->expExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2552
    goto :goto_0

    .line 2556
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    :goto_1
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private mustHaveXML()V
    .locals 1

    .line 477
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isXmlAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 478
    const-string v0, "msg.XML.not.available"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 480
    :cond_0
    return-void
.end method

.method private mustMatchToken(ILjava/lang/String;IIZ)Z
    .locals 1
    .param p1, "toMatch"    # I
    .param p2, "msgId"    # Ljava/lang/String;
    .param p3, "pos"    # I
    .param p4, "len"    # I
    .param p5, "ignoreComment"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 469
    invoke-direct {p0, p1, p5}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 470
    const/4 v0, 0x1

    return v0

    .line 472
    :cond_0
    invoke-virtual {p0, p2, p3, p4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 473
    const/4 v0, 0x0

    return v0
.end method

.method private mustMatchToken(ILjava/lang/String;Z)Z
    .locals 7
    .param p1, "toMatch"    # I
    .param p2, "messageId"    # Ljava/lang/String;
    .param p3, "ignoreComment"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 463
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v5, v0, v1

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;IIZ)Z

    move-result v0

    return v0
.end method

.method private name(II)Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .param p1, "ttFlagged"    # I
    .param p2, "tt"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3233
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v0

    .line 3234
    .local v0, "nameString":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "namePos":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 3235
    .local v2, "nameLineno":I
    const/high16 v3, 0x20000

    and-int/2addr v3, p1

    if-eqz v3, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v3

    const/16 v4, 0x6b

    if-ne v3, v4, :cond_0

    .line 3238
    new-instance v3, Lorg/mozilla/javascript/ast/Label;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v4, v1

    invoke-direct {v3, v1, v4}, Lorg/mozilla/javascript/ast/Label;-><init>(II)V

    .line 3239
    .local v3, "label":Lorg/mozilla/javascript/ast/Label;
    invoke-virtual {v3, v0}, Lorg/mozilla/javascript/ast/Label;->setName(Ljava/lang/String;)V

    .line 3240
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/Label;->setLineno(I)V

    .line 3241
    return-object v3

    .line 3246
    .end local v3    # "label":Lorg/mozilla/javascript/ast/Label;
    :cond_0
    invoke-direct {p0, v1, v0, v2}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;I)V

    .line 3248
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->isXmlAvailable()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 3249
    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    return-object v3

    .line 3251
    :cond_1
    const/4 v3, 0x1

    const/16 v4, 0x27

    invoke-direct {p0, v3, v4}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v3

    return-object v3
.end method

.method private nameOrLabel()Lorg/mozilla/javascript/ast/AstNode;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2078
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x27

    if-ne v0, v1, :cond_7

    .line 2079
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2082
    .local v0, "pos":I
    iget v2, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    const/high16 v3, 0x20000

    or-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 2083
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2085
    .local v4, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v5

    const/16 v6, 0x86

    if-eq v5, v6, :cond_0

    .line 2086
    new-instance v1, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v4, v2}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    .line 2087
    .local v1, "n":Lorg/mozilla/javascript/ast/AstNode;
    iget v2, v4, Lorg/mozilla/javascript/ast/AstNode;->lineno:I

    iput v2, v1, Lorg/mozilla/javascript/ast/AstNode;->lineno:I

    .line 2088
    return-object v1

    .line 2091
    .end local v1    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    new-instance v5, Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-direct {v5, v0}, Lorg/mozilla/javascript/ast/LabeledStatement;-><init>(I)V

    .line 2092
    .local v5, "bundle":Lorg/mozilla/javascript/ast/LabeledStatement;
    move-object v7, v4

    check-cast v7, Lorg/mozilla/javascript/ast/Label;

    invoke-direct {p0, v7, v5}, Lorg/mozilla/javascript/Parser;->recordLabel(Lorg/mozilla/javascript/ast/Label;Lorg/mozilla/javascript/ast/LabeledStatement;)V

    .line 2093
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/LabeledStatement;->setLineno(I)V

    .line 2095
    const/4 v7, 0x0

    .line 2096
    .local v7, "stmt":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v8

    if-ne v8, v1, :cond_2

    .line 2097
    iget v8, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    or-int/2addr v8, v3

    iput v8, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 2098
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 2099
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v8

    if-eq v8, v6, :cond_1

    .line 2100
    new-instance v1, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v4, v2}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    move-object v7, v1

    .line 2101
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->autoInsertSemicolon(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2102
    goto :goto_1

    .line 2104
    :cond_1
    move-object v8, v4

    check-cast v8, Lorg/mozilla/javascript/ast/Label;

    invoke-direct {p0, v8, v5}, Lorg/mozilla/javascript/Parser;->recordLabel(Lorg/mozilla/javascript/ast/Label;Lorg/mozilla/javascript/ast/LabeledStatement;)V

    goto :goto_0

    .line 2109
    :cond_2
    :goto_1
    const/4 v1, 0x0

    :try_start_0
    iput-object v5, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 2110
    if-nez v7, :cond_3

    .line 2111
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statementHelper()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    move-object v7, v2

    .line 2112
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v2

    .line 2113
    .local v2, "ntt":I
    const/16 v3, 0xa5

    if-ne v2, v3, :cond_3

    .line 2114
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v3

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    .line 2115
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/ast/Comment;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/Comment;->getLineno()I

    move-result v6

    if-ne v3, v6, :cond_3

    .line 2116
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v7, v3}, Lorg/mozilla/javascript/ast/AstNode;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2117
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2121
    .end local v2    # "ntt":I
    :cond_3
    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 2123
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/LabeledStatement;->getLabels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/Label;

    .line 2124
    .local v2, "lb":Lorg/mozilla/javascript/ast/Label;
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Label;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2125
    .end local v2    # "lb":Lorg/mozilla/javascript/ast/Label;
    goto :goto_2

    .line 2126
    :cond_4
    nop

    .line 2130
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/AstNode;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v1

    sub-int/2addr v1, v0

    goto :goto_3

    :cond_5
    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v1

    :goto_3
    invoke-virtual {v5, v1}, Lorg/mozilla/javascript/ast/LabeledStatement;->setLength(I)V

    .line 2131
    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/LabeledStatement;->setStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2132
    return-object v5

    .line 2121
    :catchall_0
    move-exception v2

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 2123
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/LabeledStatement;->getLabels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/Label;

    .line 2124
    .local v3, "lb":Lorg/mozilla/javascript/ast/Label;
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Label;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2125
    .end local v3    # "lb":Lorg/mozilla/javascript/ast/Label;
    goto :goto_4

    .line 2126
    :cond_6
    throw v2

    .line 2078
    .end local v0    # "pos":I
    .end local v4    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "bundle":Lorg/mozilla/javascript/ast/LabeledStatement;
    .end local v7    # "stmt":Lorg/mozilla/javascript/ast/AstNode;
    :cond_7
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private nextToken()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 429
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 430
    .local v0, "tt":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 431
    return v0
.end method

.method private static nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 3883
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private static final nowAllSet(III)Z
    .locals 1
    .param p0, "before"    # I
    .param p1, "after"    # I
    .param p2, "mask"    # I

    .line 1928
    and-int v0, p0, p2

    if-eq v0, p2, :cond_0

    and-int v0, p1, p2

    if-ne v0, p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private objectLiteral()Lorg/mozilla/javascript/ast/ObjectLiteral;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3505
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    iget-object v2, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 3506
    .local v2, "lineno":I
    const/4 v3, -0x1

    .line 3507
    .local v3, "afterComma":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 3508
    .local v4, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ObjectProperty;>;"
    const/4 v5, 0x0

    .line 3509
    .local v5, "getterNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v6, 0x0

    .line 3510
    .local v6, "setterNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-boolean v7, v0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v7, :cond_0

    .line 3511
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    move-object v5, v7

    .line 3512
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    move-object v6, v7

    .line 3514
    :cond_0
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v7

    .line 3518
    .local v7, "objJsdocNode":Lorg/mozilla/javascript/ast/Comment;
    :goto_0
    const/4 v8, 0x0

    .line 3519
    .local v8, "propertyName":Ljava/lang/String;
    const/4 v9, 0x1

    .line 3520
    .local v9, "entryKind":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v10

    .line 3521
    .local v10, "tt":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v11

    .line 3522
    .local v11, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    const/16 v12, 0xa5

    if-ne v10, v12, :cond_1

    .line 3523
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3524
    invoke-direct {v0, v10}, Lorg/mozilla/javascript/Parser;->peekUntilNonComment(I)I

    move-result v10

    .line 3526
    :cond_1
    const/16 v13, 0x59

    if-ne v10, v13, :cond_3

    .line 3527
    const/4 v14, -0x1

    if-eq v3, v14, :cond_2

    invoke-direct {v0, v1, v4, v3}, Lorg/mozilla/javascript/Parser;->warnTrailingComma(ILjava/util/List;I)V

    :cond_2
    move/from16 v16, v3

    const/4 v3, 0x1

    goto/16 :goto_4

    .line 3530
    :cond_3
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->objliteralProperty()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v14

    .line 3531
    .local v14, "pname":Lorg/mozilla/javascript/ast/AstNode;
    const-string v15, "msg.bad.prop"

    const/16 v12, 0x5c

    if-nez v14, :cond_4

    .line 3532
    invoke-virtual {v0, v15}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    move/from16 v16, v3

    goto/16 :goto_2

    .line 3534
    :cond_4
    iget-object v13, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v13}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v8

    .line 3535
    iget-object v13, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v13, v13, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3536
    .local v13, "ppos":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3546
    move/from16 v16, v3

    .end local v3    # "afterComma":I
    .local v16, "afterComma":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v3

    .line 3547
    .local v3, "peeked":I
    if-eq v3, v12, :cond_c

    const/16 v12, 0x6b

    if-eq v3, v12, :cond_c

    const/16 v12, 0x59

    if-eq v3, v12, :cond_c

    .line 3548
    const/16 v12, 0x5a

    if-ne v3, v12, :cond_5

    .line 3549
    const/16 v9, 0x8

    move/from16 v17, v3

    goto :goto_1

    .line 3550
    :cond_5
    invoke-virtual {v14}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v12

    move/from16 v17, v3

    .end local v3    # "peeked":I
    .local v17, "peeked":I
    const/16 v3, 0x27

    if-ne v12, v3, :cond_7

    .line 3551
    const-string v3, "get"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 3552
    const/4 v9, 0x2

    goto :goto_1

    .line 3553
    :cond_6
    const-string v3, "set"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 3554
    const/4 v9, 0x4

    .line 3557
    :cond_7
    :goto_1
    const/4 v3, 0x2

    if-eq v9, v3, :cond_8

    const/4 v3, 0x4

    if-ne v9, v3, :cond_a

    .line 3558
    :cond_8
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->objliteralProperty()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v14

    .line 3559
    if-nez v14, :cond_9

    .line 3560
    invoke-virtual {v0, v15}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3562
    :cond_9
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3564
    :cond_a
    if-nez v14, :cond_b

    .line 3565
    const/4 v8, 0x0

    goto :goto_2

    .line 3567
    :cond_b
    iget-object v3, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v8

    .line 3568
    invoke-direct {v0, v13, v14, v9}, Lorg/mozilla/javascript/Parser;->methodDefinition(ILorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ObjectProperty;

    move-result-object v3

    .line 3569
    .local v3, "objectProp":Lorg/mozilla/javascript/ast/ObjectProperty;
    invoke-virtual {v14, v11}, Lorg/mozilla/javascript/ast/AstNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 3570
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3571
    .end local v3    # "objectProp":Lorg/mozilla/javascript/ast/ObjectProperty;
    goto :goto_2

    .line 3547
    .end local v17    # "peeked":I
    .local v3, "peeked":I
    :cond_c
    move/from16 v17, v3

    .line 3573
    .end local v3    # "peeked":I
    .restart local v17    # "peeked":I
    invoke-virtual {v14, v11}, Lorg/mozilla/javascript/ast/AstNode;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 3574
    invoke-direct {v0, v14, v10}, Lorg/mozilla/javascript/Parser;->plainProperty(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ObjectProperty;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3578
    .end local v13    # "ppos":I
    .end local v17    # "peeked":I
    :goto_2
    iget-boolean v3, v0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v3, :cond_11

    if-eqz v8, :cond_11

    .line 3579
    const-string v3, "msg.dup.obj.lit.prop.strict"

    sparse-switch v9, :sswitch_data_0

    goto :goto_3

    .line 3596
    :sswitch_0
    invoke-interface {v6, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 3597
    invoke-virtual {v0, v3, v8}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 3599
    :cond_d
    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 3590
    :sswitch_1
    invoke-interface {v5, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_e

    .line 3591
    invoke-virtual {v0, v3, v8}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 3593
    :cond_e
    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3594
    goto :goto_3

    .line 3582
    :sswitch_2
    invoke-interface {v5, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_f

    .line 3583
    invoke-interface {v6, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_10

    .line 3584
    :cond_f
    invoke-virtual {v0, v3, v8}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 3586
    :cond_10
    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3587
    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3588
    nop

    .line 3605
    :cond_11
    :goto_3
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    .line 3607
    const/4 v3, 0x1

    const/16 v12, 0x5c

    invoke-direct {v0, v12, v3}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v12

    if-eqz v12, :cond_12

    .line 3608
    iget-object v3, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3612
    .end local v8    # "propertyName":Ljava/lang/String;
    .end local v9    # "entryKind":I
    .end local v10    # "tt":I
    .end local v11    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v14    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    .end local v16    # "afterComma":I
    .local v3, "afterComma":I
    goto/16 :goto_0

    .line 3614
    .end local v3    # "afterComma":I
    .restart local v16    # "afterComma":I
    :cond_12
    :goto_4
    const-string v8, "msg.no.brace.prop"

    const/16 v9, 0x59

    invoke-direct {v0, v9, v8, v3}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3615
    new-instance v3, Lorg/mozilla/javascript/ast/ObjectLiteral;

    iget-object v8, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v8, v1

    invoke-direct {v3, v1, v8}, Lorg/mozilla/javascript/ast/ObjectLiteral;-><init>(II)V

    .line 3616
    .local v3, "pn":Lorg/mozilla/javascript/ast/ObjectLiteral;
    if-eqz v7, :cond_13

    .line 3617
    invoke-virtual {v3, v7}, Lorg/mozilla/javascript/ast/ObjectLiteral;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 3619
    :cond_13
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ObjectLiteral;->setElements(Ljava/util/List;)V

    .line 3620
    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/ObjectLiteral;->setLineno(I)V

    .line 3621
    return-object v3

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x4 -> :sswitch_0
        0x8 -> :sswitch_2
    .end sparse-switch
.end method

.method private objliteralProperty()Lorg/mozilla/javascript/ast/AstNode;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3626
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 3627
    .local v0, "tt":I
    sparse-switch v0, :sswitch_data_0

    .line 3642
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->isReservedKeywordAsIdentifier()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 3644
    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3645
    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v2

    iget-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 3643
    invoke-static {v1, v2, v3}, Lorg/mozilla/javascript/TokenStream;->isKeyword(Ljava/lang/String;IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3648
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 3649
    .local v1, "pname":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 3633
    .end local v1    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createStringLiteral()Lorg/mozilla/javascript/ast/StringLiteral;

    move-result-object v1

    .line 3634
    .restart local v1    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 3638
    .end local v1    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_1
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->createNumericLiteral(IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 3639
    .restart local v1    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 3629
    .end local v1    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 3630
    .restart local v1    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    nop

    .line 3654
    :goto_0
    return-object v1

    .line 3651
    .end local v1    # "pname":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    const/4 v1, 0x0

    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x27 -> :sswitch_2
        0x28 -> :sswitch_1
        0x29 -> :sswitch_0
        0x53 -> :sswitch_1
    .end sparse-switch
.end method

.method private orExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2421
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->andExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2422
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v1, 0x1

    const/16 v2, 0x6c

    invoke-direct {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2423
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2424
    .local v1, "opPos":I
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->orExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4, v1}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2426
    .end local v1    # "opPos":I
    :cond_0
    return-object v0
.end method

.method private parenExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3195
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3196
    .local v0, "wasInForInit":Z
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3198
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v2

    .line 3199
    .local v2, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 3200
    .local v3, "lineno":I
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3201
    .local v4, "begin":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    const/16 v6, 0x5b

    const/4 v7, 0x1

    if-ne v5, v6, :cond_0

    new-instance v5, Lorg/mozilla/javascript/ast/EmptyExpression;

    invoke-direct {v5, v4}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(I)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 3202
    .local v5, "e":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v8

    const/16 v9, 0x7b

    if-ne v8, v9, :cond_1

    .line 3203
    invoke-direct {p0, v5, v4}, Lorg/mozilla/javascript/Parser;->generatorExpression(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3228
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3203
    return-object v1

    .line 3205
    :cond_1
    :try_start_1
    const-string v8, "msg.no.paren"

    invoke-direct {p0, v6, v8, v7}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3207
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v6, v4

    .line 3209
    .local v6, "length":I
    const/16 v8, 0x1d

    invoke-virtual {v5, v8, v1}, Lorg/mozilla/javascript/ast/AstNode;->getIntProp(II)I

    move-result v9

    if-ne v9, v7, :cond_2

    move v1, v7

    .line 3210
    .local v1, "hasTrailingComma":Z
    :cond_2
    if-nez v1, :cond_3

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v9

    const/16 v10, 0x84

    if-ne v9, v10, :cond_4

    :cond_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v9

    const/16 v10, 0xa8

    if-eq v9, v10, :cond_4

    .line 3211
    const-string v7, "msg.syntax"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3212
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3228
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3212
    return-object v7

    .line 3215
    :cond_4
    :try_start_2
    new-instance v9, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-direct {v9, v4, v6, v5}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 3216
    .local v9, "pn":Lorg/mozilla/javascript/ast/ParenthesizedExpression;
    invoke-virtual {v9, v3}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->setLineno(I)V

    .line 3217
    if-nez v2, :cond_5

    .line 3218
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v10

    move-object v2, v10

    .line 3220
    :cond_5
    if-eqz v2, :cond_6

    .line 3221
    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 3223
    :cond_6
    if-eqz v1, :cond_7

    .line 3224
    invoke-virtual {v9, v8, v7}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->putIntProp(II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 3226
    :cond_7
    nop

    .line 3228
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3226
    return-object v9

    .line 3228
    .end local v1    # "hasTrailingComma":Z
    .end local v2    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v3    # "lineno":I
    .end local v4    # "begin":I
    .end local v5    # "e":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "length":I
    .end local v9    # "pn":Lorg/mozilla/javascript/ast/ParenthesizedExpression;
    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    .line 3229
    throw v1
.end method

.method private parse()Lorg/mozilla/javascript/ast/AstRoot;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 593
    const/4 v0, 0x0

    .line 594
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/AstRoot;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/AstRoot;-><init>(I)V

    .line 595
    .local v1, "root":Lorg/mozilla/javascript/ast/AstRoot;
    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 597
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 598
    .local v2, "baseLineno":I
    move v3, v0

    .line 600
    .local v3, "end":I
    const/4 v4, 0x1

    .line 601
    .local v4, "inDirectivePrologue":Z
    iget-boolean v9, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 603
    .local v9, "savedStrictMode":Z
    iget-boolean v5, p0, Lorg/mozilla/javascript/Parser;->defaultUseStrictDirective:Z

    iput-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 604
    iget-boolean v5, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    .line 605
    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/ast/AstRoot;->setInStrictMode(Z)V

    .line 610
    :cond_0
    :goto_0
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v5

    .line 611
    .local v5, "tt":I
    if-gtz v5, :cond_1

    .line 612
    goto :goto_2

    .line 616
    :cond_1
    const/16 v7, 0x71

    if-ne v5, v7, :cond_3

    .line 617
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V
    :try_end_0
    .catch Ljava/lang/StackOverflowError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 619
    :try_start_1
    iget-boolean v7, p0, Lorg/mozilla/javascript/Parser;->calledByCompileFunction:Z

    if-eqz v7, :cond_2

    const/4 v7, 0x2

    goto :goto_1

    :cond_2
    move v7, v6

    .line 620
    :goto_1
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v7
    :try_end_1
    .catch Lorg/mozilla/javascript/Parser$ParserException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/StackOverflowError; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 626
    .local v7, "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_3

    .line 624
    .end local v7    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :catch_0
    move-exception v7

    .line 625
    .local v7, "e":Lorg/mozilla/javascript/Parser$ParserException;
    nop

    .line 651
    .end local v5    # "tt":I
    .end local v7    # "e":Lorg/mozilla/javascript/Parser$ParserException;
    :goto_2
    iput-boolean v9, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 652
    move v10, v3

    move v11, v4

    goto :goto_4

    .line 627
    .restart local v5    # "tt":I
    :cond_3
    const/16 v7, 0xa5

    if-ne v5, v7, :cond_4

    .line 628
    :try_start_2
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v6

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ast/AstNode;

    .line 629
    .local v7, "n":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    goto :goto_3

    .line 631
    .end local v7    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :cond_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .line 632
    .restart local v7    # "n":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz v4, :cond_6

    .line 633
    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getDirective(Lorg/mozilla/javascript/ast/AstNode;)Ljava/lang/String;

    move-result-object v8

    .line 634
    .local v8, "directive":Ljava/lang/String;
    if-nez v8, :cond_5

    .line 635
    const/4 v4, 0x0

    goto :goto_3

    .line 636
    :cond_5
    const-string v10, "use strict"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 637
    iput-boolean v6, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 638
    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/ast/AstRoot;->setInStrictMode(Z)V

    .line 642
    .end local v8    # "directive":Ljava/lang/String;
    :cond_6
    :goto_3
    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v8

    move v3, v8

    .line 643
    invoke-virtual {v1, v7}, Lorg/mozilla/javascript/ast/AstRoot;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 644
    invoke-virtual {v7, v1}, Lorg/mozilla/javascript/ast/AstNode;->setParent(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_2
    .catch Ljava/lang/StackOverflowError; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 645
    .end local v5    # "tt":I
    .end local v7    # "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_0

    .line 651
    :catchall_0
    move-exception v5

    goto/16 :goto_7

    .line 646
    :catch_1
    move-exception v5

    .line 647
    .local v5, "ex":Ljava/lang/StackOverflowError;
    :try_start_3
    const-string v7, "msg.too.deep.parser.recursion"

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 648
    .local v7, "msg":Ljava/lang/String;
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v8}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v8, :cond_a

    .end local v5    # "ex":Ljava/lang/StackOverflowError;
    .end local v7    # "msg":Ljava/lang/String;
    goto :goto_2

    .line 654
    .end local v3    # "end":I
    .end local v4    # "inDirectivePrologue":Z
    .local v10, "end":I
    .local v11, "inDirectivePrologue":Z
    :goto_4
    iget v3, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    if-eqz v3, :cond_8

    .line 655
    iget v3, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 656
    .local v3, "msg":Ljava/lang/String;
    const-string v4, "msg.got.syntax.errors"

    invoke-virtual {p0, v4, v3}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 657
    .end local v3    # "msg":Ljava/lang/String;
    .local v12, "msg":Ljava/lang/String;
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_5

    .line 658
    :cond_7
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, v12

    move v6, v2

    invoke-interface/range {v3 .. v8}, Lorg/mozilla/javascript/ErrorReporter;->runtimeError(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v3

    throw v3

    .line 662
    .end local v12    # "msg":Ljava/lang/String;
    :cond_8
    :goto_5
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    if-eqz v3, :cond_9

    .line 665
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v6

    .line 666
    .local v3, "last":I
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/AstNode;

    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v4

    invoke-static {v10, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 667
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/ast/Comment;

    .line 668
    .local v5, "c":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/ast/AstRoot;->addComment(Lorg/mozilla/javascript/ast/Comment;)V

    .line 669
    .end local v5    # "c":Lorg/mozilla/javascript/ast/Comment;
    goto :goto_6

    .line 672
    .end local v3    # "last":I
    :cond_9
    sub-int v3, v10, v0

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/AstRoot;->setLength(I)V

    .line 673
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/AstRoot;->setSourceName(Ljava/lang/String;)V

    .line 674
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstRoot;->setBaseLineno(I)V

    .line 675
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/AstRoot;->setEndLineno(I)V

    .line 676
    return-object v1

    .line 649
    .end local v10    # "end":I
    .end local v11    # "inDirectivePrologue":Z
    .local v3, "end":I
    .restart local v4    # "inDirectivePrologue":Z
    .local v5, "ex":Ljava/lang/StackOverflowError;
    .restart local v7    # "msg":Ljava/lang/String;
    :cond_a
    :try_start_4
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->lineno:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v7, v6, v8, v10, v11}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v6

    .end local v0    # "pos":I
    .end local v1    # "root":Lorg/mozilla/javascript/ast/AstRoot;
    .end local v2    # "baseLineno":I
    .end local v3    # "end":I
    .end local v4    # "inDirectivePrologue":Z
    .end local v9    # "savedStrictMode":Z
    throw v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 651
    .end local v5    # "ex":Ljava/lang/StackOverflowError;
    .end local v7    # "msg":Ljava/lang/String;
    .restart local v0    # "pos":I
    .restart local v1    # "root":Lorg/mozilla/javascript/ast/AstRoot;
    .restart local v2    # "baseLineno":I
    .restart local v3    # "end":I
    .restart local v4    # "inDirectivePrologue":Z
    .restart local v9    # "savedStrictMode":Z
    :goto_7
    iput-boolean v9, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 652
    throw v5
.end method

.method private parseFunctionBody(ILorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 11
    .param p1, "type"    # I
    .param p2, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 680
    const/4 v0, 0x0

    .line 681
    .local v0, "isExpressionClosure":Z
    const/16 v1, 0x58

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v1

    const/4 v3, 0x4

    if-nez v1, :cond_1

    .line 682
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v4, 0xb4

    if-ge v1, v4, :cond_0

    if-eq p1, v3, :cond_0

    .line 684
    const-string v1, "msg.no.brace.body"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_0

    .line 686
    :cond_0
    const/4 v0, 0x1

    .line 689
    :cond_1
    :goto_0
    const/4 v1, 0x0

    if-ne p1, v3, :cond_2

    move v3, v2

    goto :goto_1

    :cond_2
    move v3, v1

    .line 690
    .local v3, "isArrow":Z
    :goto_1
    iget v4, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/2addr v4, v2

    iput v4, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 691
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 692
    .local v4, "pos":I
    new-instance v5, Lorg/mozilla/javascript/ast/Block;

    invoke-direct {v5, v4}, Lorg/mozilla/javascript/ast/Block;-><init>(I)V

    .line 698
    .local v5, "pn":Lorg/mozilla/javascript/ast/Block;
    const/4 v6, 0x1

    .line 699
    .local v6, "inDirectivePrologue":Z
    iget-boolean v7, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 700
    .local v7, "savedStrictMode":Z
    iput-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 702
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v5, v1}, Lorg/mozilla/javascript/ast/Block;->setLineno(I)V

    .line 704
    if-eqz v0, :cond_4

    .line 705
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 706
    .local v1, "returnValue":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v8, Lorg/mozilla/javascript/ast/ReturnStatement;

    .line 708
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v9

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v10

    invoke-direct {v8, v9, v10, v1}, Lorg/mozilla/javascript/ast/ReturnStatement;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 710
    .local v8, "n":Lorg/mozilla/javascript/ast/ReturnStatement;
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v10, 0x19

    invoke-virtual {v8, v10, v9}, Lorg/mozilla/javascript/ast/ReturnStatement;->putProp(ILjava/lang/Object;)V

    .line 711
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v10, v9}, Lorg/mozilla/javascript/ast/Block;->putProp(ILjava/lang/Object;)V

    .line 712
    if-eqz v3, :cond_3

    .line 713
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/16 v10, 0x1b

    invoke-virtual {v8, v10, v9}, Lorg/mozilla/javascript/ast/ReturnStatement;->putProp(ILjava/lang/Object;)V

    .line 715
    :cond_3
    invoke-virtual {v5, v8}, Lorg/mozilla/javascript/ast/Block;->addStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 716
    .end local v1    # "returnValue":Lorg/mozilla/javascript/ast/AstNode;
    .end local v8    # "n":Lorg/mozilla/javascript/ast/ReturnStatement;
    goto :goto_5

    .line 720
    :cond_4
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .line 721
    .local v1, "tt":I
    sparse-switch v1, :sswitch_data_0

    .line 735
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    goto :goto_3

    .line 727
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 728
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v2

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/javascript/ast/AstNode;

    .line 729
    .local v8, "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_4

    .line 731
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 732
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v8

    .line 733
    .restart local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_4

    .line 725
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_2
    goto :goto_5

    .line 736
    .restart local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :goto_3
    if-eqz v6, :cond_6

    .line 737
    invoke-static {v8}, Lorg/mozilla/javascript/Parser;->getDirective(Lorg/mozilla/javascript/ast/AstNode;)Ljava/lang/String;

    move-result-object v9

    .line 738
    .local v9, "directive":Ljava/lang/String;
    if-nez v9, :cond_5

    .line 739
    const/4 v6, 0x0

    goto :goto_4

    .line 740
    :cond_5
    const-string v10, "use strict"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 741
    iput-boolean v2, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 742
    invoke-virtual {p2, v2}, Lorg/mozilla/javascript/ast/FunctionNode;->setInStrictMode(Z)V

    .line 743
    if-nez v7, :cond_6

    .line 744
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 750
    .end local v9    # "directive":Ljava/lang/String;
    :cond_6
    :goto_4
    invoke-virtual {v5, v8}, Lorg/mozilla/javascript/ast/Block;->addStatement(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_0
    .catch Lorg/mozilla/javascript/Parser$ParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 751
    .end local v1    # "tt":I
    .end local v8    # "n":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 756
    :catchall_0
    move-exception v1

    iget v8, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    sub-int/2addr v8, v2

    iput v8, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 757
    iput-boolean v7, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 758
    throw v1

    .line 753
    :catch_0
    move-exception v1

    .line 756
    :goto_5
    iget v1, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    sub-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 757
    iput-boolean v7, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 758
    nop

    .line 760
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 761
    .local v1, "end":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    .line 762
    if-nez v0, :cond_7

    const/16 v8, 0x59

    const-string v9, "msg.no.brace.after.body"

    invoke-direct {p0, v8, v9, v2}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 763
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 764
    :cond_7
    sub-int v2, v1, v4

    invoke-virtual {v5, v2}, Lorg/mozilla/javascript/ast/Block;->setLength(I)V

    .line 765
    return-object v5

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_2
        0x0 -> :sswitch_2
        0x59 -> :sswitch_2
        0x71 -> :sswitch_1
        0xa5 -> :sswitch_0
    .end sparse-switch
.end method

.method private parseFunctionParams(Lorg/mozilla/javascript/ast/FunctionNode;)V
    .locals 12
    .param p1, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 779
    const/16 v0, 0x5b

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 780
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getPosition()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRp(I)V

    .line 781
    return-void

    .line 785
    :cond_0
    const/4 v2, 0x0

    .line 786
    .local v2, "destructuring":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 788
    .local v3, "paramNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v4

    .line 789
    .local v4, "tt":I
    const/16 v5, 0x5c

    const-string v6, "msg.parm.after.rest"

    if-ne v4, v0, :cond_3

    .line 790
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 792
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v8, v9

    invoke-virtual {p0, v6, v7, v8}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 795
    :cond_2
    const/16 v6, 0x1d

    invoke-virtual {p1, v6, v1}, Lorg/mozilla/javascript/ast/FunctionNode;->putIntProp(II)V

    .line 796
    goto/16 :goto_2

    .line 798
    :cond_3
    const/16 v7, 0x56

    const/16 v8, 0x5a

    if-eq v4, v7, :cond_e

    const/16 v7, 0x58

    if-ne v4, v7, :cond_4

    goto/16 :goto_0

    .line 817
    :cond_4
    const/4 v7, 0x0

    .line 818
    .local v7, "wasRest":Z
    const/16 v9, 0xae

    if-ne v4, v9, :cond_6

    .line 819
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v9

    if-eqz v9, :cond_5

    .line 821
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v11, v11, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v10, v11

    invoke-virtual {p0, v6, v9, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 824
    :cond_5
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/ast/FunctionNode;->setHasRestParameter(Z)V

    .line 825
    const/4 v7, 0x1

    .line 826
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 829
    :cond_6
    const/16 v9, 0x27

    const-string v10, "msg.no.parm"

    invoke-direct {p0, v9, v10, v1}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_d

    .line 830
    if-nez v7, :cond_7

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 832
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v11, v11, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v10, v11

    invoke-virtual {p0, v6, v9, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 835
    :cond_7
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v6

    .line 836
    .local v6, "paramNameNode":Lorg/mozilla/javascript/ast/Name;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v9

    .line 837
    .local v9, "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    if-eqz v9, :cond_8

    .line 838
    invoke-virtual {v6, v9}, Lorg/mozilla/javascript/ast/Name;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 840
    :cond_8
    invoke-virtual {p1, v6}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 841
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v10}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v10

    .line 842
    .local v10, "paramName":Ljava/lang/String;
    invoke-virtual {p0, v8, v10}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;)V

    .line 843
    iget-boolean v8, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v8, :cond_c

    .line 844
    const-string v8, "eval"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    const-string v8, "arguments"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 845
    :cond_9
    const-string v8, "msg.bad.id.strict"

    invoke-virtual {p0, v8, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    :cond_a
    invoke-interface {v3, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 848
    const-string v8, "msg.dup.param.strict"

    invoke-virtual {p0, v8, v10}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 849
    :cond_b
    invoke-interface {v3, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 851
    .end local v6    # "paramNameNode":Lorg/mozilla/javascript/ast/Name;
    .end local v9    # "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    .end local v10    # "paramName":Ljava/lang/String;
    :cond_c
    goto :goto_1

    .line 852
    :cond_d
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v6

    invoke-virtual {p1, v6}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_1

    .line 799
    .end local v7    # "wasRest":Z
    :cond_e
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->hasRestParameter()Z

    move-result v7

    if-eqz v7, :cond_f

    .line 801
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v9, v10

    invoke-virtual {p0, v6, v7, v9}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 804
    :cond_f
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 805
    .local v6, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 806
    invoke-virtual {p1, v6}, Lorg/mozilla/javascript/ast/FunctionNode;->addParam(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 810
    if-nez v2, :cond_10

    .line 811
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    move-object v2, v7

    .line 813
    :cond_10
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v7

    .line 814
    .local v7, "pname":Ljava/lang/String;
    const/4 v9, 0x0

    invoke-virtual {p0, v8, v7, v9}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 815
    invoke-interface {v2, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 816
    .end local v6    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v7    # "pname":Ljava/lang/String;
    nop

    .line 855
    .end local v4    # "tt":I
    :goto_1
    invoke-direct {p0, v5, v1}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v4

    if-nez v4, :cond_1

    .line 857
    :goto_2
    if-eqz v2, :cond_12

    .line 858
    new-instance v4, Lorg/mozilla/javascript/Node;

    invoke-direct {v4, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 860
    .local v4, "destructuringNode":Lorg/mozilla/javascript/Node;
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 861
    .local v6, "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    nop

    .line 863
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/Node;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 862
    const/16 v9, 0x7e

    invoke-virtual {p0, v9, v7, v8}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 864
    .local v7, "assign":Lorg/mozilla/javascript/Node;
    invoke-virtual {v4, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 865
    .end local v6    # "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lorg/mozilla/javascript/Node;>;"
    .end local v7    # "assign":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .line 866
    :cond_11
    const/16 v5, 0x17

    invoke-virtual {p1, v5, v4}, Lorg/mozilla/javascript/ast/FunctionNode;->putProp(ILjava/lang/Object;)V

    .line 869
    .end local v4    # "destructuringNode":Lorg/mozilla/javascript/Node;
    :cond_12
    const-string v4, "msg.no.paren.after.parms"

    invoke-direct {p0, v0, v4, v1}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 870
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getPosition()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRp(I)V

    .line 872
    :cond_13
    return-void
.end method

.method private peekFlaggedToken()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 420
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    .line 421
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    return v0
.end method

.method private peekToken()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 390
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    if-eqz v0, :cond_0

    .line 391
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    return v0

    .line 394
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v0

    .line 395
    .local v0, "lineno":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getToken()I

    move-result v1

    .line 396
    .local v1, "tt":I
    const/4 v2, 0x0

    .line 399
    .local v2, "sawEOL":Z
    :goto_0
    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    const/16 v4, 0xa5

    if-ne v1, v4, :cond_3

    .line 400
    :cond_1
    if-ne v1, v3, :cond_2

    .line 401
    add-int/lit8 v0, v0, 0x1

    .line 402
    const/4 v2, 0x1

    .line 403
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getToken()I

    move-result v1

    goto :goto_0

    .line 405
    :cond_2
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->isRecordingComments()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 406
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getAndResetCurrentComment()Ljava/lang/String;

    move-result-object v3

    .line 407
    .local v3, "comment":Ljava/lang/String;
    invoke-direct {p0, v0, v3}, Lorg/mozilla/javascript/Parser;->recordComment(ILjava/lang/String;)V

    .line 408
    nop

    .line 414
    .end local v3    # "comment":Ljava/lang/String;
    :cond_3
    iput v1, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    .line 415
    if-eqz v2, :cond_4

    const/high16 v3, 0x10000

    goto :goto_1

    :cond_4
    const/4 v3, 0x0

    :goto_1
    or-int/2addr v3, v1

    iput v3, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    .line 416
    iget v3, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    return v3

    .line 410
    :cond_5
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getToken()I

    move-result v1

    goto :goto_0
.end method

.method private peekTokenOrEOL()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 453
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 455
    .local v0, "tt":I
    iget v1, p0, Lorg/mozilla/javascript/Parser;->currentFlaggedToken:I

    const/high16 v2, 0x10000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 456
    const/4 v0, 0x1

    .line 458
    :cond_0
    return v0
.end method

.method private peekUntilNonComment(I)I
    .locals 1
    .param p1, "tt"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1483
    nop

    :goto_0
    const/16 v0, 0xa5

    if-ne p1, v0, :cond_0

    .line 1484
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1485
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result p1

    goto :goto_0

    .line 1487
    :cond_0
    return p1
.end method

.method private plainProperty(Lorg/mozilla/javascript/ast/AstNode;I)Lorg/mozilla/javascript/ast/ObjectProperty;
    .locals 5
    .param p1, "property"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p2, "ptt"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3660
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 3661
    .local v0, "tt":I
    const/16 v1, 0x5c

    if-eq v0, v1, :cond_0

    const/16 v1, 0x59

    if-ne v0, v1, :cond_2

    :cond_0
    const/16 v1, 0x27

    if-ne p2, v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3663
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xb4

    if-lt v1, v2, :cond_2

    .line 3664
    iget-boolean v1, p0, Lorg/mozilla/javascript/Parser;->inDestructuringAssignment:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3665
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-ge v1, v2, :cond_1

    .line 3666
    const-string v1, "msg.bad.object.init"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3668
    :cond_1
    new-instance v1, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lorg/mozilla/javascript/ast/Name;-><init>(ILjava/lang/String;)V

    .line 3669
    .local v1, "nn":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v2, Lorg/mozilla/javascript/ast/ObjectProperty;

    invoke-direct {v2}, Lorg/mozilla/javascript/ast/ObjectProperty;-><init>()V

    .line 3670
    .local v2, "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    const/16 v3, 0x1a

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/javascript/ast/ObjectProperty;->putProp(ILjava/lang/Object;)V

    .line 3671
    invoke-virtual {v2, p1, v1}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLeftAndRight(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3672
    return-object v2

    .line 3674
    .end local v1    # "nn":Lorg/mozilla/javascript/ast/AstNode;
    .end local v2    # "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    :cond_2
    const-string v1, "msg.no.colon.prop"

    const/4 v2, 0x1

    const/16 v3, 0x6b

    invoke-direct {p0, v3, v1, v2}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3675
    new-instance v1, Lorg/mozilla/javascript/ast/ObjectProperty;

    invoke-direct {v1}, Lorg/mozilla/javascript/ast/ObjectProperty;-><init>()V

    .line 3676
    .local v1, "pn":Lorg/mozilla/javascript/ast/ObjectProperty;
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setOperatorPosition(I)V

    .line 3677
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lorg/mozilla/javascript/ast/ObjectProperty;->setLeftAndRight(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3678
    return-object v1
.end method

.method private primaryExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3101
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekFlaggedToken()I

    move-result v0

    .line 3102
    .local v0, "ttFlagged":I
    const v1, 0xffff

    and-int/2addr v1, v0

    .line 3104
    .local v1, "tt":I
    const/4 v2, 0x0

    sparse-switch v1, :sswitch_data_0

    .line 3185
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3186
    const-string v2, "msg.syntax"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 3166
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3167
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->templateLiteral(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3118
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3119
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->let(ZI)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3126
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3127
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mustHaveXML()V

    .line 3128
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->attributeAccess()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3170
    :sswitch_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3171
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "msg.reserved.id"

    invoke-virtual {p0, v3, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 3172
    goto/16 :goto_0

    .line 3106
    :sswitch_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3107
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v2

    return-object v2

    .line 3122
    :sswitch_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3123
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->parenExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3114
    :sswitch_6
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3115
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->objectLiteral()Lorg/mozilla/javascript/ast/ObjectLiteral;

    move-result-object v2

    return-object v2

    .line 3110
    :sswitch_7
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3111
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->arrayLiteral()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3160
    :sswitch_8
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3161
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3162
    .local v2, "pos":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3163
    .local v3, "end":I
    new-instance v4, Lorg/mozilla/javascript/ast/KeywordLiteral;

    sub-int v5, v3, v2

    invoke-direct {v4, v2, v5, v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;-><init>(III)V

    return-object v4

    .line 3142
    .end local v2    # "pos":I
    .end local v3    # "end":I
    :sswitch_9
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3143
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createStringLiteral()Lorg/mozilla/javascript/ast/StringLiteral;

    move-result-object v2

    return-object v2

    .line 3137
    :sswitch_a
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3138
    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/Parser;->createNumericLiteral(IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3131
    :sswitch_b
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3132
    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->name(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 3147
    :sswitch_c
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3149
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/TokenStream;->readRegExp(I)V

    .line 3150
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .restart local v2    # "pos":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3151
    .restart local v3    # "end":I
    new-instance v4, Lorg/mozilla/javascript/ast/RegExpLiteral;

    sub-int v5, v3, v2

    invoke-direct {v4, v2, v5}, Lorg/mozilla/javascript/ast/RegExpLiteral;-><init>(II)V

    .line 3152
    .local v4, "re":Lorg/mozilla/javascript/ast/RegExpLiteral;
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/RegExpLiteral;->setValue(Ljava/lang/String;)V

    .line 3153
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->readAndClearRegExpFlags()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/RegExpLiteral;->setFlags(Ljava/lang/String;)V

    .line 3154
    return-object v4

    .line 3180
    .end local v2    # "pos":I
    .end local v3    # "end":I
    .end local v4    # "re":Lorg/mozilla/javascript/ast/RegExpLiteral;
    :sswitch_d
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3181
    const-string v2, "msg.unexpected.eof"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3182
    goto :goto_0

    .line 3175
    :sswitch_e
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3177
    nop

    .line 3190
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 3191
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v2

    return-object v2

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_e
        0x0 -> :sswitch_d
        0x18 -> :sswitch_c
        0x27 -> :sswitch_b
        0x28 -> :sswitch_a
        0x29 -> :sswitch_9
        0x2a -> :sswitch_8
        0x2b -> :sswitch_8
        0x2c -> :sswitch_8
        0x2d -> :sswitch_8
        0x53 -> :sswitch_a
        0x56 -> :sswitch_7
        0x58 -> :sswitch_6
        0x5a -> :sswitch_5
        0x67 -> :sswitch_c
        0x71 -> :sswitch_4
        0x83 -> :sswitch_3
        0x97 -> :sswitch_2
        0x9d -> :sswitch_1
        0xaa -> :sswitch_0
    .end sparse-switch
.end method

.method private propertyAccess(ILorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 9
    .param p1, "tt"    # I
    .param p2, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2896
    if-nez p2, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2897
    :cond_0
    const/4 v0, 0x0

    .local v0, "memberTypeFlags":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v1, "lineno":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2898
    .local v2, "dotPos":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2900
    const/16 v3, 0x93

    if-ne p1, v3, :cond_1

    .line 2901
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->mustHaveXML()V

    .line 2902
    const/4 v0, 0x4

    .line 2905
    :cond_1
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->isXmlAvailable()Z

    move-result v3

    const-string v4, "msg.no.name.after.dot"

    if-nez v3, :cond_4

    .line 2906
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v3

    .line 2907
    .local v3, "maybeName":I
    const/16 v5, 0x27

    if-eq v3, v5, :cond_3

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 2908
    invoke-virtual {v5}, Lorg/mozilla/javascript/CompilerEnvirons;->isReservedKeywordAsIdentifier()Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 2910
    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 2911
    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v6

    iget-boolean v7, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 2909
    invoke-static {v5, v6, v7}, Lorg/mozilla/javascript/TokenStream;->isKeyword(Ljava/lang/String;IZ)Z

    move-result v5

    if-nez v5, :cond_3

    .line 2913
    :cond_2
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2916
    :cond_3
    const/4 v4, 0x1

    const/16 v5, 0x21

    invoke-direct {p0, v4, v5}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v4

    .line 2917
    .local v4, "name":Lorg/mozilla/javascript/ast/Name;
    new-instance v5, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {v5, p2, v4, v2}, Lorg/mozilla/javascript/ast/PropertyGet;-><init>(Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/Name;I)V

    .line 2918
    .local v5, "pg":Lorg/mozilla/javascript/ast/PropertyGet;
    invoke-virtual {v5, v1}, Lorg/mozilla/javascript/ast/PropertyGet;->setLineno(I)V

    .line 2919
    return-object v5

    .line 2922
    .end local v3    # "maybeName":I
    .end local v4    # "name":Lorg/mozilla/javascript/ast/Name;
    .end local v5    # "pg":Lorg/mozilla/javascript/ast/PropertyGet;
    :cond_4
    const/4 v3, 0x0

    .line 2924
    .local v3, "ref":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v5

    .line 2925
    .local v5, "token":I
    const/4 v6, -0x1

    sparse-switch v5, :sswitch_data_0

    .line 2958
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v7}, Lorg/mozilla/javascript/CompilerEnvirons;->isReservedKeywordAsIdentifier()Z

    move-result v7

    if-eqz v7, :cond_7

    .line 2960
    invoke-static {v5}, Lorg/mozilla/javascript/Token;->keywordToName(I)Ljava/lang/String;

    move-result-object v7

    .line 2961
    .local v7, "name":Ljava/lang/String;
    if-eqz v7, :cond_7

    .line 2962
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-direct {p0, v4, v7, v8}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;I)V

    .line 2963
    invoke-direct {p0, v6, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2964
    goto :goto_0

    .line 2946
    .end local v7    # "name":Ljava/lang/String;
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->attributeAccess()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2947
    goto :goto_0

    .line 2951
    :sswitch_1
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v4

    .line 2952
    .local v4, "name":Ljava/lang/String;
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-direct {p0, v7, v4, v8}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;I)V

    .line 2953
    invoke-direct {p0, v6, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2954
    goto :goto_0

    .line 2928
    .end local v4    # "name":Ljava/lang/String;
    :sswitch_2
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->lineno:I

    const-string v8, "throw"

    invoke-direct {p0, v4, v8, v7}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;I)V

    .line 2929
    invoke-direct {p0, v6, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2930
    goto :goto_0

    .line 2934
    :sswitch_3
    invoke-direct {p0, v6, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2935
    goto :goto_0

    .line 2939
    :sswitch_4
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->lineno:I

    const-string v8, "*"

    invoke-direct {p0, v4, v8, v7}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;I)V

    .line 2940
    invoke-direct {p0, v6, v0}, Lorg/mozilla/javascript/Parser;->propertyName(II)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2941
    nop

    .line 2971
    :goto_0
    instance-of v4, v3, Lorg/mozilla/javascript/ast/XmlRef;

    .line 2972
    .local v4, "xml":Z
    if-eqz v4, :cond_5

    new-instance v6, Lorg/mozilla/javascript/ast/XmlMemberGet;

    invoke-direct {v6}, Lorg/mozilla/javascript/ast/XmlMemberGet;-><init>()V

    goto :goto_1

    :cond_5
    new-instance v6, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {v6}, Lorg/mozilla/javascript/ast/PropertyGet;-><init>()V

    .line 2973
    .local v6, "result":Lorg/mozilla/javascript/ast/InfixExpression;
    :goto_1
    if-eqz v4, :cond_6

    const/16 v7, 0x70

    if-ne p1, v7, :cond_6

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/ast/InfixExpression;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2974
    :cond_6
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v7

    .line 2975
    .local v7, "pos":I
    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/ast/InfixExpression;->setPosition(I)V

    .line 2976
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v8

    sub-int/2addr v8, v7

    invoke-virtual {v6, v8}, Lorg/mozilla/javascript/ast/InfixExpression;->setLength(I)V

    .line 2977
    sub-int v8, v2, v7

    invoke-virtual {v6, v8}, Lorg/mozilla/javascript/ast/InfixExpression;->setOperatorPosition(I)V

    .line 2978
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v8

    invoke-virtual {v6, v8}, Lorg/mozilla/javascript/ast/InfixExpression;->setLineno(I)V

    .line 2979
    invoke-virtual {v6, p2}, Lorg/mozilla/javascript/ast/InfixExpression;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2980
    invoke-virtual {v6, v3}, Lorg/mozilla/javascript/ast/InfixExpression;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2981
    return-object v6

    .line 2967
    .end local v4    # "xml":Z
    .end local v6    # "result":Lorg/mozilla/javascript/ast/InfixExpression;
    .end local v7    # "pos":I
    :cond_7
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2968
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v4

    return-object v4

    nop

    :sswitch_data_0
    .sparse-switch
        0x17 -> :sswitch_4
        0x27 -> :sswitch_3
        0x32 -> :sswitch_2
        0x83 -> :sswitch_1
        0x97 -> :sswitch_0
    .end sparse-switch
.end method

.method private propertyName(II)Lorg/mozilla/javascript/ast/AstNode;
    .locals 9
    .param p1, "atPos"    # I
    .param p2, "memberTypeFlags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3026
    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    move v1, p1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v1, "pos":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 3027
    .local v2, "lineno":I
    const/4 v3, -0x1

    .line 3028
    .local v3, "colonPos":I
    iget v4, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/4 v5, 0x1

    invoke-direct {p0, v5, v4}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v4

    .line 3029
    .local v4, "name":Lorg/mozilla/javascript/ast/Name;
    const/4 v6, 0x0

    .line 3031
    .local v6, "ns":Lorg/mozilla/javascript/ast/Name;
    const/16 v7, 0x94

    invoke-direct {p0, v7, v5}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 3032
    move-object v6, v4

    .line 3033
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3035
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    .line 3052
    const-string v0, "msg.no.name.after.coloncolon"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 3053
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v0

    return-object v0

    .line 3049
    :sswitch_0
    invoke-direct {p0, p1, v6, v3}, Lorg/mozilla/javascript/Parser;->xmlElemRef(ILorg/mozilla/javascript/ast/Name;I)Lorg/mozilla/javascript/ast/XmlElemRef;

    move-result-object v0

    return-object v0

    .line 3038
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v4

    .line 3039
    goto :goto_1

    .line 3043
    :sswitch_2
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->lineno:I

    const-string v8, "*"

    invoke-direct {p0, v5, v8, v7}, Lorg/mozilla/javascript/Parser;->saveNameTokenData(ILjava/lang/String;I)V

    .line 3044
    const/4 v5, 0x0

    invoke-direct {p0, v5, v0}, Lorg/mozilla/javascript/Parser;->createNameNode(ZI)Lorg/mozilla/javascript/ast/Name;

    move-result-object v4

    .line 3045
    nop

    .line 3057
    :cond_1
    :goto_1
    if-nez v6, :cond_2

    if-nez p2, :cond_2

    if-ne p1, v0, :cond_2

    .line 3058
    return-object v4

    .line 3061
    :cond_2
    new-instance v0, Lorg/mozilla/javascript/ast/XmlPropRef;

    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, v1

    invoke-direct {v0, v1, v5}, Lorg/mozilla/javascript/ast/XmlPropRef;-><init>(II)V

    .line 3062
    .local v0, "ref":Lorg/mozilla/javascript/ast/XmlPropRef;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/XmlPropRef;->setAtPos(I)V

    .line 3063
    invoke-virtual {v0, v6}, Lorg/mozilla/javascript/ast/XmlPropRef;->setNamespace(Lorg/mozilla/javascript/ast/Name;)V

    .line 3064
    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/ast/XmlPropRef;->setColonPos(I)V

    .line 3065
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/ast/XmlPropRef;->setPropName(Lorg/mozilla/javascript/ast/Name;)V

    .line 3066
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/XmlPropRef;->setLineno(I)V

    .line 3067
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x17 -> :sswitch_2
        0x27 -> :sswitch_1
        0x56 -> :sswitch_0
    .end sparse-switch
.end method

.method private recordComment(ILjava/lang/String;)V
    .locals 5
    .param p1, "lineno"    # I
    .param p2, "comment"    # Ljava/lang/String;

    .line 351
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    if-nez v0, :cond_0

    .line 352
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    .line 354
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/ast/Comment;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 355
    invoke-virtual {v2}, Lorg/mozilla/javascript/TokenStream;->getTokenLength()I

    move-result v2

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget-object v3, v3, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    invoke-direct {v0, v1, v2, v3, p2}, Lorg/mozilla/javascript/ast/Comment;-><init>(IILorg/mozilla/javascript/Token$CommentType;Ljava/lang/String;)V

    .line 356
    .local v0, "commentNode":Lorg/mozilla/javascript/ast/Comment;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget-object v1, v1, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    sget-object v2, Lorg/mozilla/javascript/Token$CommentType;->JSDOC:Lorg/mozilla/javascript/Token$CommentType;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 357
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->isRecordingLocalJsDocComments()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 358
    new-instance v1, Lorg/mozilla/javascript/ast/Comment;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 359
    invoke-virtual {v3}, Lorg/mozilla/javascript/TokenStream;->getTokenLength()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget-object v4, v4, Lorg/mozilla/javascript/TokenStream;->commentType:Lorg/mozilla/javascript/Token$CommentType;

    invoke-direct {v1, v2, v3, v4, p2}, Lorg/mozilla/javascript/ast/Comment;-><init>(IILorg/mozilla/javascript/Token$CommentType;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    .line 360
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentJsDocComment:Lorg/mozilla/javascript/ast/Comment;

    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/ast/Comment;->setLineno(I)V

    .line 362
    :cond_1
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Comment;->setLineno(I)V

    .line 363
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 364
    return-void
.end method

.method private recordLabel(Lorg/mozilla/javascript/ast/Label;Lorg/mozilla/javascript/ast/LabeledStatement;)V
    .locals 6
    .param p1, "label"    # Lorg/mozilla/javascript/ast/Label;
    .param p2, "bundle"    # Lorg/mozilla/javascript/ast/LabeledStatement;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2053
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    const/16 v1, 0x6b

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2054
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2055
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Label;->getName()Ljava/lang/String;

    move-result-object v0

    .line 2056
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    if-nez v1, :cond_1

    .line 2057
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    goto :goto_0

    .line 2059
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 2060
    .local v1, "ls":Lorg/mozilla/javascript/ast/LabeledStatement;
    if-eqz v1, :cond_3

    .line 2061
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v2

    const-string v3, "msg.dup.label"

    if-eqz v2, :cond_2

    .line 2062
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/LabeledStatement;->getLabelByName(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Label;

    move-result-object v2

    .line 2063
    .local v2, "dup":Lorg/mozilla/javascript/ast/Label;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Label;->getAbsolutePosition()I

    move-result v4

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Label;->getLength()I

    move-result v5

    invoke-virtual {p0, v3, v4, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 2065
    .end local v2    # "dup":Lorg/mozilla/javascript/ast/Label;
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Label;->getPosition()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Label;->getLength()I

    move-result v4

    invoke-virtual {p0, v3, v2, v4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 2068
    .end local v1    # "ls":Lorg/mozilla/javascript/ast/LabeledStatement;
    :cond_3
    :goto_0
    invoke-virtual {p2, p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->addLabel(Lorg/mozilla/javascript/ast/Label;)V

    .line 2069
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->labelSet:Ljava/util/Map;

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2070
    return-void
.end method

.method private relExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2490
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->shiftExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2492
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2493
    .local v2, "opPos":I
    sparse-switch v1, :sswitch_data_0

    goto :goto_1

    .line 2495
    :sswitch_0
    iget-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    if-eqz v3, :cond_0

    goto :goto_1

    .line 2502
    :cond_0
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2503
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->shiftExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2504
    goto :goto_0

    .line 2506
    :goto_1
    nop

    .line 2508
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0xe -> :sswitch_1
        0xf -> :sswitch_1
        0x10 -> :sswitch_1
        0x11 -> :sswitch_1
        0x34 -> :sswitch_0
        0x35 -> :sswitch_1
    .end sparse-switch
.end method

.method private restoreRelativeLoopPosition(Lorg/mozilla/javascript/ast/Loop;)V
    .locals 1
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/Loop;

    .line 532
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Loop;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 533
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Loop;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/Loop;->setRelative(I)V

    .line 535
    :cond_0
    return-void
.end method

.method private returnOrYield(IZ)Lorg/mozilla/javascript/ast/AstNode;
    .locals 11
    .param p1, "tt"    # I
    .param p2, "exprContext"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1932
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v0

    const-string v1, "msg.bad.yield"

    const/4 v2, 0x4

    if-nez v0, :cond_1

    .line 1933
    if-ne p1, v2, :cond_0

    const-string v0, "msg.bad.return"

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1935
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1936
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v0, "lineno":I
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v3, "pos":I
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 1938
    .local v4, "end":I
    const/4 v5, 0x0

    .line 1939
    .local v5, "yieldStar":Z
    const/16 v6, 0x49

    const/16 v7, 0xc8

    if-ne p1, v6, :cond_2

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 1940
    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v6

    if-lt v6, v7, :cond_2

    .line 1941
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v6

    const/16 v8, 0x17

    if-ne v6, v8, :cond_2

    .line 1942
    const/4 v5, 0x1

    .line 1943
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1946
    :cond_2
    const/4 v6, 0x0

    .line 1948
    .local v6, "e":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v8

    sparse-switch v8, :sswitch_data_0

    goto :goto_1

    .line 1958
    :sswitch_0
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v8}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v8

    if-ge v8, v7, :cond_3

    .line 1960
    goto :goto_2

    .line 1956
    :sswitch_1
    goto :goto_2

    .line 1964
    :cond_3
    :goto_1
    const/4 v7, 0x0

    invoke-direct {p0, v7}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    .line 1965
    invoke-static {v6}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v4

    .line 1968
    :goto_2
    iget v7, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    .line 1971
    .local v7, "before":I
    const-string v8, ""

    if-ne p1, v2, :cond_5

    .line 1972
    iget v1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    if-nez v6, :cond_4

    const/4 v2, 0x2

    :cond_4
    or-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    .line 1973
    new-instance v1, Lorg/mozilla/javascript/ast/ReturnStatement;

    sub-int v2, v4, v3

    invoke-direct {v1, v3, v2, v6}, Lorg/mozilla/javascript/ast/ReturnStatement;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 1976
    .local v1, "ret":Lorg/mozilla/javascript/ast/AstNode;
    iget v2, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    const/4 v9, 0x6

    invoke-static {v7, v2, v9}, Lorg/mozilla/javascript/Parser;->nowAllSet(III)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 1977
    const-string v2, "msg.return.inconsistent"

    sub-int v9, v4, v3

    invoke-virtual {p0, v2, v8, v3, v9}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_3

    .line 1979
    .end local v1    # "ret":Lorg/mozilla/javascript/ast/AstNode;
    :cond_5
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1980
    :cond_6
    iget v1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    or-int/lit8 v1, v1, 0x8

    iput v1, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    .line 1981
    new-instance v1, Lorg/mozilla/javascript/ast/Yield;

    sub-int v2, v4, v3

    invoke-direct {v1, v3, v2, v6, v5}, Lorg/mozilla/javascript/ast/Yield;-><init>(IILorg/mozilla/javascript/ast/AstNode;Z)V

    .line 1982
    .restart local v1    # "ret":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 1983
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setIsGenerator()V

    .line 1984
    if-nez p2, :cond_7

    .line 1985
    new-instance v2, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-direct {v2, v1}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;)V

    move-object v1, v2

    .line 1990
    :cond_7
    :goto_3
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v2

    if-eqz v2, :cond_a

    iget v2, p0, Lorg/mozilla/javascript/Parser;->endFlags:I

    .line 1991
    const/16 v9, 0xc

    invoke-static {v7, v2, v9}, Lorg/mozilla/javascript/Parser;->nowAllSet(III)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1992
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v2, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 1993
    .local v2, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->isES6Generator()Z

    move-result v9

    if-nez v9, :cond_a

    .line 1994
    iget-object v9, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v9, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v9

    .line 1995
    .local v9, "name":Lorg/mozilla/javascript/ast/Name;
    if-eqz v9, :cond_9

    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v10

    if-nez v10, :cond_8

    goto :goto_4

    .line 1998
    :cond_8
    const-string v8, "msg.generator.returns"

    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p0, v8, v10}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 1996
    :cond_9
    :goto_4
    const-string v10, "msg.anon.generator.returns"

    invoke-virtual {p0, v10, v8}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 2003
    .end local v2    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v9    # "name":Lorg/mozilla/javascript/ast/Name;
    :cond_a
    :goto_5
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 2004
    return-object v1

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_1
        0x0 -> :sswitch_1
        0x1 -> :sswitch_1
        0x49 -> :sswitch_0
        0x55 -> :sswitch_1
        0x57 -> :sswitch_1
        0x59 -> :sswitch_1
        0x5b -> :sswitch_1
    .end sparse-switch
.end method

.method private saveNameTokenData(ILjava/lang/String;I)V
    .locals 0
    .param p1, "pos"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "lineno"    # I

    .line 3887
    iput p1, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenStart:I

    .line 3888
    iput-object p2, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenString:Ljava/lang/String;

    .line 3889
    iput p3, p0, Lorg/mozilla/javascript/Parser;->prevNameTokenLineno:I

    .line 3890
    return-void
.end method

.method private shiftExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2512
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->addExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2514
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2515
    .local v2, "opPos":I
    packed-switch v1, :pswitch_data_0

    .line 2523
    goto :goto_1

    .line 2519
    :pswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2520
    new-instance v3, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->addExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v3, v1, v0, v4, v2}, Lorg/mozilla/javascript/ast/InfixExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;I)V

    move-object v0, v3

    .line 2521
    goto :goto_0

    .line 2525
    .end local v1    # "tt":I
    .end local v2    # "opPos":I
    :goto_1
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x12
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private statement()Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1135
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1137
    .local v0, "pos":I
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statementHelper()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 1138
    .local v1, "pn":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz v1, :cond_3

    .line 1139
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->hasSideEffects()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1140
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result v2

    .line 1141
    .local v2, "beg":I
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->lineBeginningFor(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v2, v3

    .line 1142
    instance-of v3, v1, Lorg/mozilla/javascript/ast/EmptyStatement;

    if-eqz v3, :cond_0

    const-string v3, "msg.extra.trailing.semi"

    goto :goto_0

    :cond_0
    const-string v3, "msg.no.side.effects"

    :goto_0
    const-string v4, ""

    .line 1148
    invoke-static {v1}, Lorg/mozilla/javascript/Parser;->nodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v5

    sub-int/2addr v5, v2

    .line 1142
    invoke-virtual {p0, v3, v4, v2, v5}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 1150
    .end local v2    # "beg":I
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v2

    .line 1151
    .local v2, "ntt":I
    const/16 v3, 0xa5

    if-ne v2, v3, :cond_2

    .line 1152
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    .line 1153
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/Comment;

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/Comment;->getLineno()I

    move-result v4

    if-ne v3, v4, :cond_2

    .line 1154
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/AstNode;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1155
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V
    :try_end_0
    .catch Lorg/mozilla/javascript/Parser$ParserException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1157
    :cond_2
    return-object v1

    .line 1161
    .end local v1    # "pn":Lorg/mozilla/javascript/ast/AstNode;
    .end local v2    # "ntt":I
    :cond_3
    goto :goto_1

    .line 1159
    :catch_0
    move-exception v1

    .line 1166
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v1

    .line 1167
    .local v1, "tt":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1168
    sparse-switch v1, :sswitch_data_0

    .line 1175
    .end local v1    # "tt":I
    goto :goto_1

    .line 1173
    .restart local v1    # "tt":I
    :sswitch_0
    nop

    .line 1179
    .end local v1    # "tt":I
    new-instance v1, Lorg/mozilla/javascript/ast/EmptyStatement;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v0

    invoke-direct {v1, v0, v2}, Lorg/mozilla/javascript/ast/EmptyStatement;-><init>(II)V

    return-object v1

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_0
        0x0 -> :sswitch_0
        0x1 -> :sswitch_0
        0x55 -> :sswitch_0
    .end sparse-switch
.end method

.method private statementHelper()Lorg/mozilla/javascript/ast/AstNode;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1184
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->currentLabel:Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 1186
    :cond_0
    const/4 v0, 0x0

    .line 1187
    .local v0, "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v1

    .local v1, "tt":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1189
    .local v2, "pos":I
    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch v1, :sswitch_data_0

    .line 1281
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 1282
    .local v5, "lineno":I
    new-instance v6, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v7

    goto/16 :goto_0

    .line 1278
    .end local v5    # "lineno":I
    :sswitch_0
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Lorg/mozilla/javascript/ast/AstNode;

    .line 1279
    return-object v0

    .line 1245
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1246
    new-instance v3, Lorg/mozilla/javascript/ast/KeywordLiteral;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v5, v6

    invoke-direct {v3, v4, v5, v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;-><init>(III)V

    move-object v0, v3

    .line 1247
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 1248
    goto/16 :goto_1

    .line 1235
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->letStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1236
    instance-of v3, v0, Lorg/mozilla/javascript/ast/VariableDeclaration;

    if-eqz v3, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v3

    const/16 v4, 0x55

    if-ne v3, v4, :cond_1

    goto/16 :goto_1

    .line 1237
    :cond_1
    return-object v0

    .line 1221
    :sswitch_3
    iget-boolean v3, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v3, :cond_2

    .line 1222
    const-string v3, "msg.no.with.strict"

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1224
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->withStatement()Lorg/mozilla/javascript/ast/WithStatement;

    move-result-object v3

    return-object v3

    .line 1228
    :sswitch_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1229
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 1230
    .local v3, "lineno":I
    iget v5, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v6, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, v5, v6, v4}, Lorg/mozilla/javascript/Parser;->variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v0

    .line 1231
    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 1232
    goto/16 :goto_1

    .line 1217
    .end local v3    # "lineno":I
    :sswitch_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->continueStatement()Lorg/mozilla/javascript/ast/ContinueStatement;

    move-result-object v0

    .line 1218
    goto/16 :goto_1

    .line 1213
    :sswitch_6
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->breakStatement()Lorg/mozilla/javascript/ast/BreakStatement;

    move-result-object v0

    .line 1214
    goto :goto_1

    .line 1203
    :sswitch_7
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->forLoop()Lorg/mozilla/javascript/ast/Loop;

    move-result-object v3

    return-object v3

    .line 1200
    :sswitch_8
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->doLoop()Lorg/mozilla/javascript/ast/DoLoop;

    move-result-object v3

    return-object v3

    .line 1197
    :sswitch_9
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->whileLoop()Lorg/mozilla/javascript/ast/WhileLoop;

    move-result-object v3

    return-object v3

    .line 1269
    :sswitch_a
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->defaultXmlNamespace()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1270
    goto :goto_1

    .line 1194
    :sswitch_b
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->switchStatement()Lorg/mozilla/javascript/ast/SwitchStatement;

    move-result-object v3

    return-object v3

    .line 1191
    :sswitch_c
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->ifStatement()Lorg/mozilla/javascript/ast/IfStatement;

    move-result-object v3

    return-object v3

    .line 1265
    :sswitch_d
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1266
    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->function(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v3

    return-object v3

    .line 1251
    :sswitch_e
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->block()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    return-object v3

    .line 1258
    :sswitch_f
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1259
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1260
    new-instance v3, Lorg/mozilla/javascript/ast/EmptyStatement;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v4, v2

    invoke-direct {v3, v2, v4}, Lorg/mozilla/javascript/ast/EmptyStatement;-><init>(II)V

    move-object v0, v3

    .line 1261
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 1262
    return-object v0

    .line 1206
    :sswitch_10
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->tryStatement()Lorg/mozilla/javascript/ast/TryStatement;

    move-result-object v3

    return-object v3

    .line 1209
    :sswitch_11
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->throwStatement()Lorg/mozilla/javascript/ast/ThrowStatement;

    move-result-object v0

    .line 1210
    goto :goto_1

    .line 1273
    :sswitch_12
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nameOrLabel()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1274
    instance-of v3, v0, Lorg/mozilla/javascript/ast/ExpressionStatement;

    if-eqz v3, :cond_3

    goto :goto_1

    .line 1275
    :cond_3
    return-object v0

    .line 1241
    :sswitch_13
    invoke-direct {p0, v1, v3}, Lorg/mozilla/javascript/Parser;->returnOrYield(IZ)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1242
    goto :goto_1

    .line 1254
    :sswitch_14
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1255
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v3

    return-object v3

    .line 1282
    .restart local v5    # "lineno":I
    :goto_0
    xor-int/2addr v4, v7

    invoke-direct {v6, v3, v4}, Lorg/mozilla/javascript/ast/ExpressionStatement;-><init>(Lorg/mozilla/javascript/ast/AstNode;Z)V

    move-object v0, v6

    .line 1283
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 1287
    .end local v5    # "lineno":I
    :goto_1
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;->autoInsertSemicolon(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1288
    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_14
        0x4 -> :sswitch_13
        0x27 -> :sswitch_12
        0x32 -> :sswitch_11
        0x49 -> :sswitch_13
        0x54 -> :sswitch_10
        0x55 -> :sswitch_f
        0x58 -> :sswitch_e
        0x71 -> :sswitch_d
        0x74 -> :sswitch_c
        0x76 -> :sswitch_b
        0x78 -> :sswitch_a
        0x79 -> :sswitch_9
        0x7a -> :sswitch_8
        0x7b -> :sswitch_7
        0x7c -> :sswitch_6
        0x7d -> :sswitch_5
        0x7e -> :sswitch_4
        0x7f -> :sswitch_3
        0x9d -> :sswitch_2
        0x9e -> :sswitch_4
        0xa4 -> :sswitch_1
        0xa5 -> :sswitch_0
    .end sparse-switch
.end method

.method private statements()Lorg/mozilla/javascript/ast/AstNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1103
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;->statements(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    return-object v0
.end method

.method private statements(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 4
    .param p1, "parent"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1088
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x58

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 1089
    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1090
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1091
    .local v0, "pos":I
    if-eqz p1, :cond_1

    move-object v1, p1

    goto :goto_0

    :cond_1
    new-instance v1, Lorg/mozilla/javascript/ast/Block;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/Block;-><init>(I)V

    .line 1092
    .local v1, "block":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 1095
    :goto_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v2

    move v3, v2

    .local v3, "tt":I
    if-lez v2, :cond_2

    const/16 v2, 0x59

    if-eq v3, v2, :cond_2

    .line 1096
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->addChild(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_1

    .line 1098
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/AstNode;->setLength(I)V

    .line 1099
    return-object v1
.end method

.method private switchStatement()Lorg/mozilla/javascript/ast/SwitchStatement;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1348
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x76

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1349
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1350
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1352
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/SwitchStatement;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/SwitchStatement;-><init>(I)V

    .line 1353
    .local v1, "pn":Lorg/mozilla/javascript/ast/SwitchStatement;
    const/16 v2, 0x5a

    const-string v3, "msg.no.paren.switch"

    const/4 v4, 0x1

    invoke-direct {p0, v2, v3, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/SwitchStatement;->setLp(I)V

    .line 1354
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/SwitchStatement;->setLineno(I)V

    .line 1356
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1357
    .local v3, "discriminant":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/SwitchStatement;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1358
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->enterSwitch(Lorg/mozilla/javascript/ast/SwitchStatement;)V

    .line 1361
    :try_start_0
    const-string v5, "msg.no.paren.after.switch"

    const/16 v6, 0x5b

    invoke-direct {p0, v6, v5, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1362
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v5, v0

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/ast/SwitchStatement;->setRp(I)V

    .line 1364
    :cond_2
    const-string v5, "msg.no.brace.switch"

    const/16 v6, 0x58

    invoke-direct {p0, v6, v5, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1366
    const/4 v5, 0x0

    .line 1370
    .local v5, "hasDefault":Z
    :goto_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->nextToken()I

    move-result v6

    .line 1371
    .local v6, "tt":I
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1372
    .local v7, "casePos":I
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->lineno:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1373
    .local v8, "caseLineno":I
    const/4 v9, 0x0

    .line 1374
    .local v9, "caseExpression":Lorg/mozilla/javascript/ast/AstNode;
    const-string v10, "msg.no.colon.case"

    const/16 v11, 0x6b

    sparse-switch v6, :sswitch_data_0

    .line 1396
    :try_start_1
    const-string v2, "msg.bad.switch"

    goto/16 :goto_4

    .line 1392
    :sswitch_0
    iget-object v10, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    sub-int/2addr v11, v4

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/mozilla/javascript/ast/AstNode;

    .line 1393
    .local v10, "n":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v1, v10}, Lorg/mozilla/javascript/ast/SwitchStatement;->addChild(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1394
    goto :goto_0

    .line 1385
    .end local v10    # "n":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_1
    if-eqz v5, :cond_3

    .line 1386
    const-string v12, "msg.double.switch.default"

    invoke-virtual {p0, v12}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1388
    :cond_3
    const/4 v5, 0x1

    .line 1389
    invoke-direct {p0, v11, v10, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1390
    goto :goto_1

    .line 1380
    :sswitch_2
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v12

    move-object v9, v12

    .line 1381
    invoke-direct {p0, v11, v10, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1382
    nop

    .line 1400
    :goto_1
    new-instance v10, Lorg/mozilla/javascript/ast/SwitchCase;

    invoke-direct {v10, v7}, Lorg/mozilla/javascript/ast/SwitchCase;-><init>(I)V

    .line 1401
    .local v10, "caseNode":Lorg/mozilla/javascript/ast/SwitchCase;
    invoke-virtual {v10, v9}, Lorg/mozilla/javascript/ast/SwitchCase;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1402
    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v11, v11, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v11, v0

    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/ast/SwitchCase;->setLength(I)V

    .line 1403
    invoke-virtual {v10, v8}, Lorg/mozilla/javascript/ast/SwitchCase;->setLineno(I)V

    .line 1405
    :goto_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v11

    move v6, v11

    const/16 v12, 0x59

    if-eq v11, v12, :cond_6

    const/16 v11, 0x77

    if-eq v6, v11, :cond_6

    const/16 v11, 0x78

    if-eq v6, v11, :cond_6

    if-eqz v6, :cond_6

    .line 1409
    const/16 v11, 0xa5

    if-ne v6, v11, :cond_5

    .line 1410
    iget-object v11, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v12, p0, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    sub-int/2addr v12, v4

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/javascript/ast/Comment;

    .line 1411
    .local v11, "inlineComment":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v10}, Lorg/mozilla/javascript/ast/SwitchCase;->getInlineComment()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v12

    if-nez v12, :cond_4

    .line 1412
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/Comment;->getLineno()I

    move-result v12

    invoke-virtual {v10}, Lorg/mozilla/javascript/ast/SwitchCase;->getLineno()I

    move-result v13

    if-ne v12, v13, :cond_4

    .line 1413
    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/ast/SwitchCase;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_3

    .line 1415
    :cond_4
    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/ast/SwitchCase;->addStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1417
    :goto_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1418
    goto :goto_2

    .line 1420
    .end local v11    # "inlineComment":Lorg/mozilla/javascript/ast/Comment;
    :cond_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v11

    .line 1421
    .local v11, "nextStmt":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/ast/SwitchCase;->addStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1422
    .end local v11    # "nextStmt":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_2

    .line 1423
    :cond_6
    invoke-virtual {v1, v10}, Lorg/mozilla/javascript/ast/SwitchStatement;->addCase(Lorg/mozilla/javascript/ast/SwitchCase;)V

    .line 1424
    .end local v7    # "casePos":I
    .end local v8    # "caseLineno":I
    .end local v9    # "caseExpression":Lorg/mozilla/javascript/ast/AstNode;
    .end local v10    # "caseNode":Lorg/mozilla/javascript/ast/SwitchCase;
    goto/16 :goto_0

    .line 1376
    .restart local v7    # "casePos":I
    .restart local v8    # "caseLineno":I
    .restart local v9    # "caseExpression":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_3
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/SwitchStatement;->setLength(I)V

    .line 1377
    goto :goto_5

    .line 1396
    :goto_4
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1397
    nop

    .line 1426
    .end local v5    # "hasDefault":Z
    .end local v6    # "tt":I
    .end local v7    # "casePos":I
    .end local v8    # "caseLineno":I
    .end local v9    # "caseExpression":Lorg/mozilla/javascript/ast/AstNode;
    :goto_5
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitSwitch()V

    .line 1427
    nop

    .line 1428
    return-object v1

    .line 1426
    :catchall_0
    move-exception v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitSwitch()V

    .line 1427
    throw v2

    :sswitch_data_0
    .sparse-switch
        0x59 -> :sswitch_3
        0x77 -> :sswitch_2
        0x78 -> :sswitch_1
        0xa5 -> :sswitch_0
    .end sparse-switch
.end method

.method private taggedTemplateLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 2
    .param p1, "pn"    # Lorg/mozilla/javascript/ast/AstNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2882
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;->templateLiteral(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 2883
    .local v0, "templateLiteral":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v1, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;

    invoke-direct {v1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;-><init>()V

    .line 2884
    .local v1, "tagged":Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;
    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2885
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->setTemplateLiteral(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2886
    return-object v1
.end method

.method private templateLiteral(Z)Lorg/mozilla/javascript/ast/AstNode;
    .locals 10
    .param p1, "isTaggedLiteral"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3758
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0xaa

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 3759
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3760
    .local v2, "end":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3761
    .local v3, "elements":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v4, Lorg/mozilla/javascript/ast/TemplateLiteral;

    invoke-direct {v4, v0}, Lorg/mozilla/javascript/ast/TemplateLiteral;-><init>(I)V

    .line 3763
    .local v4, "pn":Lorg/mozilla/javascript/ast/TemplateLiteral;
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    .line 3764
    .local v5, "posChars":I
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7, p1}, Lorg/mozilla/javascript/TokenStream;->readTemplateLiteral(Z)I

    move-result v7

    .line 3765
    .local v7, "tt":I
    :goto_0
    const/16 v8, 0xac

    if-ne v7, v8, :cond_1

    .line 3766
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/Parser;->createTemplateLiteralCharacters(I)Lorg/mozilla/javascript/ast/TemplateCharacters;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3767
    const/4 v8, 0x0

    invoke-direct {p0, v8}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3768
    const/16 v8, 0x59

    const-string v9, "msg.syntax"

    invoke-direct {p0, v8, v9, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 3769
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    add-int/lit8 v5, v8, 0x1

    .line 3770
    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v8, p1}, Lorg/mozilla/javascript/TokenStream;->readTemplateLiteral(Z)I

    move-result v7

    goto :goto_0

    .line 3772
    :cond_1
    const/4 v6, -0x1

    if-ne v7, v6, :cond_2

    .line 3773
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v1

    return-object v1

    .line 3775
    :cond_2
    if-ne v7, v1, :cond_3

    .line 3776
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/Parser;->createTemplateLiteralCharacters(I)Lorg/mozilla/javascript/ast/TemplateCharacters;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3777
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3778
    .end local v2    # "end":I
    .local v1, "end":I
    invoke-virtual {v4, v3}, Lorg/mozilla/javascript/ast/TemplateLiteral;->setElements(Ljava/util/List;)V

    .line 3779
    sub-int v2, v1, v0

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ast/TemplateLiteral;->setLength(I)V

    .line 3781
    return-object v4

    .line 3775
    .end local v1    # "end":I
    .restart local v2    # "end":I
    :cond_3
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1
.end method

.method private throwStatement()Lorg/mozilla/javascript/ast/ThrowStatement;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1780
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x32

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1781
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1782
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 1783
    .local v1, "lineno":I
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 1786
    const-string v2, "msg.bad.throw.eol"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1788
    :cond_1
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 1789
    .local v2, "expr":Lorg/mozilla/javascript/ast/AstNode;
    new-instance v3, Lorg/mozilla/javascript/ast/ThrowStatement;

    invoke-direct {v3, v0, v2}, Lorg/mozilla/javascript/ast/ThrowStatement;-><init>(ILorg/mozilla/javascript/ast/AstNode;)V

    .line 1790
    .local v3, "pn":Lorg/mozilla/javascript/ast/ThrowStatement;
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/ThrowStatement;->setLineno(I)V

    .line 1791
    return-object v3
.end method

.method private tryStatement()Lorg/mozilla/javascript/ast/TryStatement;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1639
    move-object/from16 v1, p0

    iget v0, v1, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v2, 0x54

    if-eq v0, v2, :cond_0

    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1640
    :cond_0
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1643
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v2

    .line 1645
    .local v2, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v3, "tryPos":I
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v4, "lineno":I
    const/4 v5, -0x1

    .line 1647
    .local v5, "finallyPos":I
    new-instance v0, Lorg/mozilla/javascript/ast/TryStatement;

    invoke-direct {v0, v3}, Lorg/mozilla/javascript/ast/TryStatement;-><init>(I)V

    move-object v6, v0

    .line 1649
    .local v6, "pn":Lorg/mozilla/javascript/ast/TryStatement;
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    move v7, v0

    .line 1650
    .local v7, "lctt":I
    :goto_0
    const/16 v0, 0xa5

    const/4 v8, 0x1

    if-ne v7, v0, :cond_1

    .line 1651
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v9, v1, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v8

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Comment;

    .line 1652
    .local v0, "commentNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/TryStatement;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1653
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1654
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7

    .line 1655
    .end local v0    # "commentNode":Lorg/mozilla/javascript/ast/Comment;
    goto :goto_0

    .line 1656
    :cond_1
    const/16 v9, 0x58

    if-eq v7, v9, :cond_2

    .line 1657
    const-string v10, "msg.no.brace.try"

    invoke-virtual {v1, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1659
    :cond_2
    invoke-direct {v1, v6}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    .line 1660
    .local v10, "tryBlock":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v10}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v11

    .line 1662
    .local v11, "tryEnd":I
    const/4 v12, 0x0

    .line 1664
    .local v12, "clauses":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/CatchClause;>;"
    const/4 v13, 0x0

    .line 1665
    .local v13, "sawDefaultCatch":Z
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v14

    .line 1666
    .local v14, "peek":I
    :goto_1
    if-ne v14, v0, :cond_3

    .line 1667
    iget-object v15, v1, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->scannedComments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v8

    invoke-interface {v15, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Comment;

    .line 1668
    .restart local v0    # "commentNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/TryStatement;->setInlineComment(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1669
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1670
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v14

    .line 1671
    .end local v0    # "commentNode":Lorg/mozilla/javascript/ast/Comment;
    const/16 v0, 0xa5

    goto :goto_1

    .line 1672
    :cond_3
    const/16 v15, 0x80

    if-ne v14, v15, :cond_f

    .line 1673
    :goto_2
    invoke-direct {v1, v15, v8}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v16

    if-eqz v16, :cond_e

    .line 1674
    iget-object v15, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v15, v15, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 1675
    .local v15, "catchLineNum":I
    if-eqz v13, :cond_4

    .line 1676
    const-string v0, "msg.catch.unreachable"

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1678
    :cond_4
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v9, "catchPos":I
    const/4 v0, -0x1

    .local v0, "lp":I
    const/16 v17, -0x1

    .local v17, "rp":I
    const/16 v18, -0x1

    .line 1679
    .local v18, "guardPos":I
    const/16 v19, 0x0

    .line 1680
    .local v19, "varName":Lorg/mozilla/javascript/ast/Name;
    const/16 v20, 0x0

    .line 1682
    .local v20, "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v21

    const-string v8, "msg.no.paren.catch"

    packed-switch v21, :pswitch_data_0

    .line 1723
    :pswitch_0
    move/from16 v21, v0

    move/from16 v22, v5

    move/from16 v23, v7

    const/16 v7, 0x58

    .end local v0    # "lp":I
    .end local v5    # "finallyPos":I
    .end local v7    # "lctt":I
    .local v21, "lp":I
    .local v22, "finallyPos":I
    .local v23, "lctt":I
    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 1685
    .end local v21    # "lp":I
    .end local v22    # "finallyPos":I
    .end local v23    # "lctt":I
    .restart local v0    # "lp":I
    .restart local v5    # "finallyPos":I
    .restart local v7    # "lctt":I
    :pswitch_1
    const/16 v8, 0x5a

    move/from16 v21, v0

    const/4 v0, 0x1

    .end local v0    # "lp":I
    .restart local v21    # "lp":I
    invoke-direct {v1, v8, v0}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    .line 1686
    iget-object v8, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1687
    .end local v21    # "lp":I
    .local v8, "lp":I
    move/from16 v22, v5

    .end local v5    # "finallyPos":I
    .restart local v22    # "finallyPos":I
    const/16 v5, 0x27

    move/from16 v23, v7

    .end local v7    # "lctt":I
    .restart local v23    # "lctt":I
    const-string v7, "msg.bad.catchcond"

    invoke-direct {v1, v5, v7, v0}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1689
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    .line 1690
    .end local v19    # "varName":Lorg/mozilla/javascript/ast/Name;
    .local v0, "varName":Lorg/mozilla/javascript/ast/Name;
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v5

    .line 1691
    .local v5, "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    if-eqz v5, :cond_5

    .line 1692
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/Name;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 1694
    :cond_5
    move-object/from16 v19, v5

    .end local v5    # "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    .local v19, "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v5

    .line 1695
    .local v5, "varNameString":Ljava/lang/String;
    move-object/from16 v21, v0

    .end local v0    # "varName":Lorg/mozilla/javascript/ast/Name;
    .local v21, "varName":Lorg/mozilla/javascript/ast/Name;
    iget-boolean v0, v1, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v0, :cond_7

    .line 1696
    const-string v0, "eval"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1697
    const-string v0, "arguments"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1698
    :cond_6
    const-string v0, "msg.bad.id.strict"

    invoke-virtual {v1, v0, v5}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1702
    :cond_7
    const/16 v0, 0x74

    move-object/from16 v24, v5

    const/4 v5, 0x1

    .end local v5    # "varNameString":Ljava/lang/String;
    .local v24, "varNameString":Ljava/lang/String;
    invoke-direct {v1, v0, v5}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1703
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1704
    .end local v18    # "guardPos":I
    .local v0, "guardPos":I
    const/4 v5, 0x0

    invoke-direct {v1, v5}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    move/from16 v18, v0

    move-object/from16 v20, v5

    .end local v20    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .local v5, "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_3

    .line 1706
    .end local v0    # "guardPos":I
    .end local v5    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v18    # "guardPos":I
    .restart local v20    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    :cond_8
    const/4 v0, 0x1

    move v13, v0

    .line 1709
    :goto_3
    const/16 v0, 0x5b

    const/4 v5, 0x1

    invoke-direct {v1, v0, v7, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1710
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    move/from16 v17, v0

    .line 1712
    :cond_9
    const-string v0, "msg.no.brace.catchblock"

    const/16 v7, 0x58

    invoke-direct {v1, v7, v0, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 1714
    .end local v19    # "jsdocNodeForName":Lorg/mozilla/javascript/ast/Comment;
    .end local v24    # "varNameString":Ljava/lang/String;
    move/from16 v5, v17

    move/from16 v7, v18

    move/from16 v17, v11

    move/from16 v18, v13

    move-object/from16 v13, v20

    move-object/from16 v11, v21

    goto :goto_5

    .line 1716
    .end local v8    # "lp":I
    .end local v21    # "varName":Lorg/mozilla/javascript/ast/Name;
    .end local v22    # "finallyPos":I
    .end local v23    # "lctt":I
    .local v0, "lp":I
    .local v5, "finallyPos":I
    .restart local v7    # "lctt":I
    .local v19, "varName":Lorg/mozilla/javascript/ast/Name;
    :pswitch_2
    move/from16 v21, v0

    move/from16 v22, v5

    move/from16 v23, v7

    const/4 v5, 0x1

    const/16 v7, 0x58

    .end local v0    # "lp":I
    .end local v5    # "finallyPos":I
    .end local v7    # "lctt":I
    .local v21, "lp":I
    .restart local v22    # "finallyPos":I
    .restart local v23    # "lctt":I
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v0

    const/16 v5, 0xc8

    if-lt v0, v5, :cond_a

    .line 1717
    const/4 v0, 0x1

    invoke-direct {v1, v7, v0}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    goto :goto_4

    .line 1719
    :cond_a
    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 1721
    nop

    .line 1727
    :goto_4
    move/from16 v5, v17

    move/from16 v7, v18

    move/from16 v8, v21

    move/from16 v17, v11

    move/from16 v18, v13

    move-object/from16 v11, v19

    move-object/from16 v13, v20

    .end local v19    # "varName":Lorg/mozilla/javascript/ast/Name;
    .end local v20    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v21    # "lp":I
    .local v5, "rp":I
    .local v7, "guardPos":I
    .restart local v8    # "lp":I
    .local v11, "varName":Lorg/mozilla/javascript/ast/Name;
    .local v13, "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .local v17, "tryEnd":I
    .local v18, "sawDefaultCatch":Z
    :goto_5
    new-instance v0, Lorg/mozilla/javascript/ast/Scope;

    invoke-direct {v0, v9}, Lorg/mozilla/javascript/ast/Scope;-><init>(I)V

    move-object/from16 v19, v0

    .line 1728
    .local v19, "catchScope":Lorg/mozilla/javascript/ast/Scope;
    new-instance v0, Lorg/mozilla/javascript/ast/CatchClause;

    invoke-direct {v0, v9}, Lorg/mozilla/javascript/ast/CatchClause;-><init>(I)V

    move-object/from16 v20, v0

    .line 1729
    .local v20, "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->lineno:I

    move-object/from16 v21, v2

    move-object/from16 v2, v20

    .end local v20    # "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .local v2, "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .local v21, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/CatchClause;->setLineno(I)V

    .line 1730
    move/from16 v20, v4

    move-object/from16 v4, v19

    .end local v19    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .local v4, "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .local v20, "lineno":I
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1732
    :try_start_0
    invoke-direct {v1, v4}, Lorg/mozilla/javascript/Parser;->statements(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1734
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1735
    nop

    .line 1737
    invoke-static {v4}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v0

    .line 1738
    .end local v17    # "tryEnd":I
    .local v0, "tryEnd":I
    invoke-virtual {v2, v11}, Lorg/mozilla/javascript/ast/CatchClause;->setVarName(Lorg/mozilla/javascript/ast/Name;)V

    .line 1739
    invoke-virtual {v2, v13}, Lorg/mozilla/javascript/ast/CatchClause;->setCatchCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1740
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/CatchClause;->setBody(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1741
    move/from16 v17, v0

    const/4 v0, -0x1

    .end local v0    # "tryEnd":I
    .restart local v17    # "tryEnd":I
    if-eq v7, v0, :cond_b

    .line 1742
    sub-int v0, v7, v9

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/CatchClause;->setIfPosition(I)V

    .line 1744
    :cond_b
    invoke-virtual {v2, v8, v5}, Lorg/mozilla/javascript/ast/CatchClause;->setParens(II)V

    .line 1745
    invoke-virtual {v2, v15}, Lorg/mozilla/javascript/ast/CatchClause;->setLineno(I)V

    .line 1747
    const/16 v0, 0x59

    move-object/from16 v19, v4

    .end local v4    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .restart local v19    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    const-string v4, "msg.no.brace.after.body"

    move/from16 v24, v5

    const/4 v5, 0x1

    .end local v5    # "rp":I
    .local v24, "rp":I
    invoke-direct {v1, v0, v4, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .end local v17    # "tryEnd":I
    .restart local v0    # "tryEnd":I
    goto :goto_6

    .end local v0    # "tryEnd":I
    .restart local v17    # "tryEnd":I
    :cond_c
    move/from16 v0, v17

    .line 1748
    .end local v17    # "tryEnd":I
    .restart local v0    # "tryEnd":I
    :goto_6
    sub-int v4, v0, v9

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/CatchClause;->setLength(I)V

    .line 1749
    if-nez v12, :cond_d

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v12, v4

    .line 1750
    :cond_d
    invoke-interface {v12, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1751
    .end local v2    # "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .end local v7    # "guardPos":I
    .end local v8    # "lp":I
    .end local v9    # "catchPos":I
    .end local v11    # "varName":Lorg/mozilla/javascript/ast/Name;
    .end local v13    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .end local v15    # "catchLineNum":I
    .end local v19    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v24    # "rp":I
    move v11, v0

    move/from16 v13, v18

    move/from16 v4, v20

    move-object/from16 v2, v21

    move/from16 v5, v22

    move/from16 v7, v23

    const/4 v8, 0x1

    const/16 v9, 0x58

    const/16 v15, 0x80

    goto/16 :goto_2

    .line 1734
    .end local v0    # "tryEnd":I
    .restart local v2    # "catchNode":Lorg/mozilla/javascript/ast/CatchClause;
    .restart local v4    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .restart local v5    # "rp":I
    .restart local v7    # "guardPos":I
    .restart local v8    # "lp":I
    .restart local v9    # "catchPos":I
    .restart local v11    # "varName":Lorg/mozilla/javascript/ast/Name;
    .restart local v13    # "catchCond":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v15    # "catchLineNum":I
    .restart local v17    # "tryEnd":I
    :catchall_0
    move-exception v0

    move-object/from16 v19, v4

    move/from16 v24, v5

    move-object v4, v0

    .end local v4    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v5    # "rp":I
    .restart local v19    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .restart local v24    # "rp":I
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1735
    throw v4

    .line 1673
    .end local v8    # "lp":I
    .end local v9    # "catchPos":I
    .end local v15    # "catchLineNum":I
    .end local v17    # "tryEnd":I
    .end local v18    # "sawDefaultCatch":Z
    .end local v19    # "catchScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v20    # "lineno":I
    .end local v21    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v22    # "finallyPos":I
    .end local v23    # "lctt":I
    .end local v24    # "rp":I
    .local v2, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .local v4, "lineno":I
    .local v5, "finallyPos":I
    .local v7, "lctt":I
    .local v11, "tryEnd":I
    .local v13, "sawDefaultCatch":Z
    :cond_e
    move-object/from16 v21, v2

    move/from16 v20, v4

    move/from16 v22, v5

    move/from16 v23, v7

    move/from16 v17, v11

    .end local v2    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v4    # "lineno":I
    .end local v5    # "finallyPos":I
    .end local v7    # "lctt":I
    .end local v11    # "tryEnd":I
    .restart local v17    # "tryEnd":I
    .restart local v20    # "lineno":I
    .restart local v21    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .restart local v22    # "finallyPos":I
    .restart local v23    # "lctt":I
    const/16 v0, 0x81

    const/4 v4, 0x1

    goto :goto_7

    .line 1752
    .end local v17    # "tryEnd":I
    .end local v20    # "lineno":I
    .end local v21    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v22    # "finallyPos":I
    .end local v23    # "lctt":I
    .restart local v2    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .restart local v4    # "lineno":I
    .restart local v5    # "finallyPos":I
    .restart local v7    # "lctt":I
    .restart local v11    # "tryEnd":I
    :cond_f
    move-object/from16 v21, v2

    move/from16 v20, v4

    move/from16 v22, v5

    move/from16 v23, v7

    .end local v2    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v4    # "lineno":I
    .end local v5    # "finallyPos":I
    .end local v7    # "lctt":I
    .restart local v20    # "lineno":I
    .restart local v21    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .restart local v22    # "finallyPos":I
    .restart local v23    # "lctt":I
    const/16 v0, 0x81

    if-eq v14, v0, :cond_10

    .line 1753
    const-string v2, "msg.try.no.catchfinally"

    const/4 v4, 0x1

    invoke-direct {v1, v0, v2, v4}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    goto :goto_7

    .line 1752
    :cond_10
    const/4 v4, 0x1

    .line 1756
    :goto_7
    const/4 v2, 0x0

    .line 1757
    .local v2, "finallyBlock":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {v1, v0, v4}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1758
    iget-object v0, v1, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1759
    .end local v22    # "finallyPos":I
    .restart local v5    # "finallyPos":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->statement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .line 1760
    invoke-static {v2}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v11

    goto :goto_8

    .line 1757
    .end local v5    # "finallyPos":I
    .restart local v22    # "finallyPos":I
    :cond_11
    move/from16 v5, v22

    .line 1763
    .end local v22    # "finallyPos":I
    .restart local v5    # "finallyPos":I
    :goto_8
    sub-int v0, v11, v3

    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/TryStatement;->setLength(I)V

    .line 1764
    invoke-virtual {v6, v10}, Lorg/mozilla/javascript/ast/TryStatement;->setTryBlock(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1765
    invoke-virtual {v6, v12}, Lorg/mozilla/javascript/ast/TryStatement;->setCatchClauses(Ljava/util/List;)V

    .line 1766
    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/ast/TryStatement;->setFinallyBlock(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1767
    const/4 v0, -0x1

    if-eq v5, v0, :cond_12

    .line 1768
    sub-int v0, v5, v3

    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/TryStatement;->setFinallyPosition(I)V

    .line 1770
    :cond_12
    move/from16 v4, v20

    .end local v20    # "lineno":I
    .restart local v4    # "lineno":I
    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/ast/TryStatement;->setLineno(I)V

    .line 1772
    if-eqz v21, :cond_13

    .line 1773
    move-object/from16 v7, v21

    .end local v21    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .local v7, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/ast/TryStatement;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    goto :goto_9

    .line 1772
    .end local v7    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .restart local v21    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    :cond_13
    move-object/from16 v7, v21

    .line 1776
    .end local v21    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .restart local v7    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    :goto_9
    return-object v6

    nop

    :pswitch_data_0
    .packed-switch 0x58
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private unaryExpr()Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2582
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v0

    .line 2583
    .local v0, "tt":I
    const/16 v1, 0xa5

    if-ne v0, v1, :cond_0

    .line 2584
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2585
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/Parser;->peekUntilNonComment(I)I

    move-result v0

    .line 2587
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2589
    .local v1, "line":I
    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 2615
    :sswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2616
    new-instance v3, Lorg/mozilla/javascript/ast/UpdateExpression;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-direct {v3, v0, v4, v2}, Lorg/mozilla/javascript/ast/UpdateExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    move-object v2, v3

    .line 2617
    .local v2, "expr":Lorg/mozilla/javascript/ast/UpdateExpression;
    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ast/UpdateExpression;->setLineno(I)V

    .line 2618
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->checkBadIncDec(Lorg/mozilla/javascript/ast/UpdateExpression;)V

    .line 2619
    return-object v2

    .line 2622
    .end local v2    # "expr":Lorg/mozilla/javascript/ast/UpdateExpression;
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2623
    new-instance v2, Lorg/mozilla/javascript/ast/UnaryExpression;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v2, v0, v3, v4}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2624
    .local v2, "node":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 2625
    return-object v2

    .line 2594
    .end local v2    # "node":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2595
    new-instance v2, Lorg/mozilla/javascript/ast/UnaryExpression;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v2, v0, v3, v4}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2596
    .restart local v2    # "node":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 2597
    return-object v2

    .line 2607
    .end local v2    # "node":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_3
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2609
    new-instance v2, Lorg/mozilla/javascript/ast/UnaryExpression;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    const/16 v5, 0x1d

    invoke-direct {v2, v5, v3, v4}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2610
    .restart local v2    # "node":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 2611
    return-object v2

    .line 2600
    .end local v2    # "node":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_4
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2602
    new-instance v2, Lorg/mozilla/javascript/ast/UnaryExpression;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->unaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    const/16 v5, 0x1c

    invoke-direct {v2, v5, v3, v4}, Lorg/mozilla/javascript/ast/UnaryExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;)V

    .line 2603
    .restart local v2    # "node":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ast/AstNode;->setLineno(I)V

    .line 2604
    return-object v2

    .line 2632
    .end local v2    # "node":Lorg/mozilla/javascript/ast/AstNode;
    :sswitch_5
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v3}, Lorg/mozilla/javascript/CompilerEnvirons;->isXmlAvailable()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2633
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2634
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->xmlInitializer()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/Parser;->memberExprTail(ZLorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    return-object v2

    .line 2628
    :sswitch_6
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2629
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v2

    return-object v2

    .line 2640
    :cond_1
    :goto_0
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->memberExpr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 2642
    .local v3, "pn":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekTokenOrEOL()I

    move-result v0

    .line 2643
    const/16 v4, 0x6e

    if-eq v0, v4, :cond_2

    const/16 v4, 0x6f

    if-eq v0, v4, :cond_2

    .line 2644
    return-object v3

    .line 2646
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 2647
    new-instance v4, Lorg/mozilla/javascript/ast/UpdateExpression;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    invoke-direct {v4, v0, v5, v3, v2}, Lorg/mozilla/javascript/ast/UpdateExpression;-><init>(IILorg/mozilla/javascript/ast/AstNode;Z)V

    move-object v2, v4

    .line 2648
    .local v2, "uexpr":Lorg/mozilla/javascript/ast/UpdateExpression;
    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/ast/UpdateExpression;->setLineno(I)V

    .line 2649
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/Parser;->checkBadIncDec(Lorg/mozilla/javascript/ast/UpdateExpression;)V

    .line 2650
    return-object v2

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_6
        0xe -> :sswitch_5
        0x15 -> :sswitch_4
        0x16 -> :sswitch_3
        0x1a -> :sswitch_2
        0x1b -> :sswitch_2
        0x1f -> :sswitch_1
        0x20 -> :sswitch_2
        0x6e -> :sswitch_0
        0x6f -> :sswitch_0
        0x82 -> :sswitch_2
    .end sparse-switch
.end method

.method private variables(IIZ)Lorg/mozilla/javascript/ast/VariableDeclaration;
    .locals 16
    .param p1, "declType"    # I
    .param p2, "pos"    # I
    .param p3, "isStatement"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2147
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Lorg/mozilla/javascript/ast/VariableDeclaration;

    invoke-direct {v3, v2}, Lorg/mozilla/javascript/ast/VariableDeclaration;-><init>(I)V

    .line 2148
    .local v3, "pn":Lorg/mozilla/javascript/ast/VariableDeclaration;
    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2149
    iget-object v4, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setLineno(I)V

    .line 2150
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v4

    .line 2151
    .local v4, "varjsdocNode":Lorg/mozilla/javascript/ast/Comment;
    if-eqz v4, :cond_0

    .line 2152
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 2158
    :cond_0
    :goto_0
    const/4 v5, 0x0

    .line 2159
    .local v5, "destructuring":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v6, 0x0

    .line 2160
    .local v6, "name":Lorg/mozilla/javascript/ast/Name;
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v7

    .local v7, "tt":I
    iget-object v8, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2161
    .local v8, "kidPos":I
    iget-object v9, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v9, v9, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 2163
    .local v9, "end":I
    const/16 v10, 0x56

    const/4 v11, 0x1

    if-eq v7, v10, :cond_4

    const/16 v10, 0x58

    if-ne v7, v10, :cond_1

    goto :goto_1

    .line 2172
    :cond_1
    const/16 v10, 0x27

    const-string v12, "msg.bad.var"

    invoke-direct {v0, v10, v12, v11}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2173
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->createNameNode()Lorg/mozilla/javascript/ast/Name;

    move-result-object v6

    .line 2174
    iget-object v10, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v10}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v10

    invoke-virtual {v6, v10}, Lorg/mozilla/javascript/ast/Name;->setLineno(I)V

    .line 2175
    iget-boolean v10, v0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v10, :cond_3

    .line 2176
    iget-object v10, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v10}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v10

    .line 2177
    .local v10, "id":Ljava/lang/String;
    const-string v12, "eval"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    iget-object v12, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v12}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "arguments"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 2178
    :cond_2
    const-string v12, "msg.bad.id.strict"

    invoke-virtual {v0, v12, v10}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 2181
    .end local v10    # "id":Ljava/lang/String;
    :cond_3
    iget-object v10, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v10}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v10

    iget-boolean v12, v0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    invoke-virtual {v0, v1, v10, v12}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    goto :goto_2

    .line 2165
    :cond_4
    :goto_1
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->destructuringPrimaryExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 2166
    invoke-static {v5}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v9

    .line 2167
    instance-of v10, v5, Lorg/mozilla/javascript/ast/DestructuringForm;

    if-nez v10, :cond_5

    .line 2168
    const-string v10, "msg.bad.assign.left"

    sub-int v12, v9, v8

    invoke-virtual {v0, v10, v8, v12}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;II)V

    .line 2169
    :cond_5
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2184
    :goto_2
    iget-object v10, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v10, v10, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 2186
    .local v10, "lineno":I
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v12

    .line 2188
    .local v12, "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    const/4 v13, 0x0

    .line 2189
    .local v13, "init":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v14, 0x5d

    invoke-direct {v0, v14, v11}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v14

    if-eqz v14, :cond_6

    .line 2190
    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->assignExpr()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v13

    .line 2191
    invoke-static {v13}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v9

    .line 2194
    :cond_6
    new-instance v14, Lorg/mozilla/javascript/ast/VariableInitializer;

    sub-int v15, v9, v8

    invoke-direct {v14, v8, v15}, Lorg/mozilla/javascript/ast/VariableInitializer;-><init>(II)V

    .line 2195
    .local v14, "vi":Lorg/mozilla/javascript/ast/VariableInitializer;
    if-eqz v5, :cond_8

    .line 2196
    if-nez v13, :cond_7

    iget-boolean v15, v0, Lorg/mozilla/javascript/Parser;->inForInit:Z

    if-nez v15, :cond_7

    .line 2197
    const-string v15, "msg.destruct.assign.no.init"

    invoke-virtual {v0, v15}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2199
    :cond_7
    invoke-virtual {v14, v5}, Lorg/mozilla/javascript/ast/VariableInitializer;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    goto :goto_3

    .line 2201
    :cond_8
    invoke-virtual {v14, v6}, Lorg/mozilla/javascript/ast/VariableInitializer;->setTarget(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2203
    :goto_3
    invoke-virtual {v14, v13}, Lorg/mozilla/javascript/ast/VariableInitializer;->setInitializer(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 2204
    invoke-virtual {v14, v1}, Lorg/mozilla/javascript/ast/VariableInitializer;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2205
    invoke-virtual {v14, v12}, Lorg/mozilla/javascript/ast/VariableInitializer;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 2206
    invoke-virtual {v14, v10}, Lorg/mozilla/javascript/ast/VariableInitializer;->setLineno(I)V

    .line 2207
    invoke-virtual {v3, v14}, Lorg/mozilla/javascript/ast/VariableDeclaration;->addVariable(Lorg/mozilla/javascript/ast/VariableInitializer;)V

    .line 2209
    const/16 v15, 0x5c

    invoke-direct {v0, v15, v11}, Lorg/mozilla/javascript/Parser;->matchToken(IZ)Z

    move-result v11

    if-nez v11, :cond_9

    .line 2211
    .end local v5    # "destructuring":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "name":Lorg/mozilla/javascript/ast/Name;
    .end local v7    # "tt":I
    .end local v8    # "kidPos":I
    .end local v10    # "lineno":I
    .end local v12    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v13    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .end local v14    # "vi":Lorg/mozilla/javascript/ast/VariableInitializer;
    sub-int v5, v9, v2

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setLength(I)V

    .line 2212
    move/from16 v11, p3

    invoke-virtual {v3, v11}, Lorg/mozilla/javascript/ast/VariableDeclaration;->setIsStatement(Z)V

    .line 2213
    return-object v3

    .line 2209
    .restart local v5    # "destructuring":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v6    # "name":Lorg/mozilla/javascript/ast/Name;
    .restart local v7    # "tt":I
    .restart local v8    # "kidPos":I
    .restart local v10    # "lineno":I
    .restart local v12    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .restart local v13    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v14    # "vi":Lorg/mozilla/javascript/ast/VariableInitializer;
    :cond_9
    move/from16 v11, p3

    .line 2210
    .end local v5    # "destructuring":Lorg/mozilla/javascript/ast/AstNode;
    .end local v6    # "name":Lorg/mozilla/javascript/ast/Name;
    .end local v7    # "tt":I
    .end local v8    # "kidPos":I
    .end local v10    # "lineno":I
    .end local v12    # "jsdocNode":Lorg/mozilla/javascript/ast/Comment;
    .end local v13    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .end local v14    # "vi":Lorg/mozilla/javascript/ast/VariableInitializer;
    goto/16 :goto_0
.end method

.method private warnMissingSemi(II)V
    .locals 11
    .param p1, "pos"    # I
    .param p2, "end"    # I

    .line 3926
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3927
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 3928
    .local v0, "linep":[I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1, p2, v0}, Lorg/mozilla/javascript/TokenStream;->getLine(I[I)Ljava/lang/String;

    move-result-object v1

    .line 3932
    .local v1, "line":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    aget v2, v0, v3

    sub-int v2, p2, v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, p1

    :goto_0
    move v10, v2

    .line 3933
    .local v10, "beg":I
    if-eqz v1, :cond_1

    .line 3934
    sub-int v6, p2, v10

    const/4 v2, 0x0

    aget v7, v0, v2

    aget v9, v0, v3

    const-string v3, "msg.missing.semi"

    const-string v4, ""

    move-object v2, p0

    move v5, v10

    move-object v8, v1

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;I)V

    goto :goto_1

    .line 3937
    :cond_1
    const-string v2, ""

    sub-int v3, p2, v10

    const-string v4, "msg.missing.semi"

    invoke-virtual {p0, v4, v2, v10, v3}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 3940
    .end local v0    # "linep":[I
    .end local v1    # "line":Ljava/lang/String;
    .end local v10    # "beg":I
    :cond_2
    :goto_1
    return-void
.end method

.method private warnTrailingComma(ILjava/util/List;I)V
    .locals 2
    .param p1, "pos"    # I
    .param p3, "commaPos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "*>;I)V"
        }
    .end annotation

    .line 3943
    .local p2, "elems":Ljava/util/List;, "Ljava/util/List<*>;"
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->getWarnTrailingComma()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3945
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3946
    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getPosition()I

    move-result p1

    .line 3948
    :cond_0
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/Parser;->lineBeginningFor(I)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 3949
    const-string v0, "msg.extra.trailing.comma"

    sub-int v1, p3, p1

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;II)V

    .line 3951
    :cond_1
    return-void
.end method

.method private whileLoop()Lorg/mozilla/javascript/ast/WhileLoop;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1432
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x79

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1433
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1434
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1435
    .local v0, "pos":I
    new-instance v1, Lorg/mozilla/javascript/ast/WhileLoop;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/ast/WhileLoop;-><init>(I)V

    .line 1436
    .local v1, "pn":Lorg/mozilla/javascript/ast/WhileLoop;
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/WhileLoop;->setLineno(I)V

    .line 1437
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->enterLoop(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1439
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->condition()Lorg/mozilla/javascript/Parser$ConditionData;

    move-result-object v2

    .line 1440
    .local v2, "data":Lorg/mozilla/javascript/Parser$ConditionData;
    iget-object v3, v2, Lorg/mozilla/javascript/Parser$ConditionData;->condition:Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/WhileLoop;->setCondition(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1441
    iget v3, v2, Lorg/mozilla/javascript/Parser$ConditionData;->lp:I

    sub-int/2addr v3, v0

    iget v4, v2, Lorg/mozilla/javascript/Parser$ConditionData;->rp:I

    sub-int/2addr v4, v0

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/javascript/ast/WhileLoop;->setParens(II)V

    .line 1442
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1443
    .local v3, "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/ast/WhileLoop;->setLength(I)V

    .line 1444
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/Parser;->restoreRelativeLoopPosition(Lorg/mozilla/javascript/ast/Loop;)V

    .line 1445
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/ast/WhileLoop;->setBody(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1447
    .end local v2    # "data":Lorg/mozilla/javascript/Parser$ConditionData;
    .end local v3    # "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1448
    nop

    .line 1449
    return-object v1

    .line 1447
    :catchall_0
    move-exception v2

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->exitLoop()V

    .line 1448
    throw v2
.end method

.method private withStatement()Lorg/mozilla/javascript/ast/WithStatement;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1882
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0x7f

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 1883
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->consumeToken()V

    .line 1885
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->getAndResetJsDoc()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v0

    .line 1887
    .local v0, "withComment":Lorg/mozilla/javascript/ast/Comment;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .local v1, "lineno":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v2, "pos":I
    const/4 v3, -0x1

    .local v3, "lp":I
    const/4 v4, -0x1

    .line 1888
    .local v4, "rp":I
    const/16 v5, 0x5a

    const-string v6, "msg.no.paren.with"

    const/4 v7, 0x1

    invoke-direct {p0, v5, v6, v7}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1890
    :cond_1
    const/4 v5, 0x0

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 1892
    .local v5, "obj":Lorg/mozilla/javascript/ast/AstNode;
    const/16 v6, 0x5b

    const-string v8, "msg.no.paren.after.with"

    invoke-direct {p0, v6, v8, v7}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_2

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v6, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 1894
    :cond_2
    new-instance v6, Lorg/mozilla/javascript/ast/WithStatement;

    invoke-direct {v6, v2}, Lorg/mozilla/javascript/ast/WithStatement;-><init>(I)V

    .line 1895
    .local v6, "pn":Lorg/mozilla/javascript/ast/WithStatement;
    invoke-direct {p0, v6}, Lorg/mozilla/javascript/Parser;->getNextStatementAfterInlineComments(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .line 1896
    .local v7, "body":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v8

    sub-int/2addr v8, v2

    invoke-virtual {v6, v8}, Lorg/mozilla/javascript/ast/WithStatement;->setLength(I)V

    .line 1897
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/WithStatement;->setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V

    .line 1898
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/WithStatement;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1899
    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/ast/WithStatement;->setStatement(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1900
    invoke-virtual {v6, v3, v4}, Lorg/mozilla/javascript/ast/WithStatement;->setParens(II)V

    .line 1901
    invoke-virtual {v6, v1}, Lorg/mozilla/javascript/ast/WithStatement;->setLineno(I)V

    .line 1902
    return-object v6
.end method

.method private xmlElemRef(ILorg/mozilla/javascript/ast/Name;I)Lorg/mozilla/javascript/ast/XmlElemRef;
    .locals 8
    .param p1, "atPos"    # I
    .param p2, "namespace"    # Lorg/mozilla/javascript/ast/Name;
    .param p3, "colonPos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3075
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "lb":I
    const/4 v1, -0x1

    .local v1, "rb":I
    const/4 v2, -0x1

    if-eq p1, v2, :cond_0

    move v2, p1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 3076
    .local v2, "pos":I
    :goto_0
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 3077
    .local v3, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-static {v3}, Lorg/mozilla/javascript/Parser;->getNodeEnd(Lorg/mozilla/javascript/ast/AstNode;)I

    move-result v4

    .line 3078
    .local v4, "end":I
    const-string v5, "msg.no.bracket.index"

    const/4 v6, 0x1

    const/16 v7, 0x57

    invoke-direct {p0, v7, v5, v6}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 3079
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 3080
    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v5, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    .line 3082
    :cond_1
    new-instance v5, Lorg/mozilla/javascript/ast/XmlElemRef;

    sub-int v6, v4, v2

    invoke-direct {v5, v2, v6}, Lorg/mozilla/javascript/ast/XmlElemRef;-><init>(II)V

    .line 3083
    .local v5, "ref":Lorg/mozilla/javascript/ast/XmlElemRef;
    invoke-virtual {v5, p2}, Lorg/mozilla/javascript/ast/XmlElemRef;->setNamespace(Lorg/mozilla/javascript/ast/Name;)V

    .line 3084
    invoke-virtual {v5, p3}, Lorg/mozilla/javascript/ast/XmlElemRef;->setColonPos(I)V

    .line 3085
    invoke-virtual {v5, p1}, Lorg/mozilla/javascript/ast/XmlElemRef;->setAtPos(I)V

    .line 3086
    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/ast/XmlElemRef;->setExpression(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 3087
    invoke-virtual {v5, v0, v1}, Lorg/mozilla/javascript/ast/XmlElemRef;->setBrackets(II)V

    .line 3088
    return-object v5
.end method

.method private xmlInitializer()Lorg/mozilla/javascript/ast/AstNode;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2655
    iget v0, p0, Lorg/mozilla/javascript/Parser;->currentToken:I

    const/16 v1, 0xe

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2656
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .local v0, "pos":I
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getFirstXMLToken()I

    move-result v1

    .line 2657
    .local v1, "tt":I
    const/16 v2, 0x95

    const-string v3, "msg.syntax"

    if-eq v1, v2, :cond_1

    const/16 v2, 0x98

    if-eq v1, v2, :cond_1

    .line 2658
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2659
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v2

    return-object v2

    .line 2662
    :cond_1
    new-instance v2, Lorg/mozilla/javascript/ast/XmlLiteral;

    invoke-direct {v2, v0}, Lorg/mozilla/javascript/ast/XmlLiteral;-><init>(I)V

    .line 2663
    .local v2, "pn":Lorg/mozilla/javascript/ast/XmlLiteral;
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->lineno:I

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/XmlLiteral;->setLineno(I)V

    .line 2666
    :goto_0
    sparse-switch v1, :sswitch_data_0

    .line 2687
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2688
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->makeErrorNode()Lorg/mozilla/javascript/ast/ErrorNode;

    move-result-object v3

    return-object v3

    .line 2683
    :sswitch_0
    new-instance v3, Lorg/mozilla/javascript/ast/XmlString;

    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v5}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lorg/mozilla/javascript/ast/XmlString;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/ast/XmlLiteral;->addFragment(Lorg/mozilla/javascript/ast/XmlFragment;)V

    .line 2684
    return-object v2

    .line 2668
    :sswitch_1
    new-instance v4, Lorg/mozilla/javascript/ast/XmlString;

    iget-object v5, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v5, v5, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v6}, Lorg/mozilla/javascript/TokenStream;->getString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lorg/mozilla/javascript/ast/XmlString;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/XmlLiteral;->addFragment(Lorg/mozilla/javascript/ast/XmlFragment;)V

    .line 2669
    const/16 v4, 0x58

    const/4 v5, 0x1

    invoke-direct {p0, v4, v3, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2670
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v4, v4, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 2671
    .local v4, "beg":I
    nop

    .line 2672
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->peekToken()I

    move-result v6

    const/16 v7, 0x59

    if-ne v6, v7, :cond_2

    new-instance v6, Lorg/mozilla/javascript/ast/EmptyExpression;

    iget-object v8, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v8, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v8, v4

    invoke-direct {v6, v4, v8}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>(II)V

    goto :goto_1

    .line 2674
    :cond_2
    const/4 v6, 0x0

    invoke-direct {p0, v6}, Lorg/mozilla/javascript/Parser;->expr(Z)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v6

    :goto_1
    nop

    .line 2675
    .local v6, "expr":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0, v7, v3, v5}, Lorg/mozilla/javascript/Parser;->mustMatchToken(ILjava/lang/String;Z)Z

    .line 2676
    new-instance v5, Lorg/mozilla/javascript/ast/XmlExpression;

    invoke-direct {v5, v4, v6}, Lorg/mozilla/javascript/ast/XmlExpression;-><init>(ILorg/mozilla/javascript/ast/AstNode;)V

    .line 2677
    .local v5, "xexpr":Lorg/mozilla/javascript/ast/XmlExpression;
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v7}, Lorg/mozilla/javascript/TokenStream;->isXMLAttribute()Z

    move-result v7

    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/XmlExpression;->setIsXmlAttribute(Z)V

    .line 2678
    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v7, v7, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    sub-int/2addr v7, v4

    invoke-virtual {v5, v7}, Lorg/mozilla/javascript/ast/XmlExpression;->setLength(I)V

    .line 2679
    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/ast/XmlLiteral;->addFragment(Lorg/mozilla/javascript/ast/XmlFragment;)V

    .line 2680
    nop

    .line 2665
    .end local v4    # "beg":I
    .end local v5    # "xexpr":Lorg/mozilla/javascript/ast/XmlExpression;
    .end local v6    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getNextXMLToken()I

    move-result v1

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x95 -> :sswitch_1
        0x98 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method addError(Ljava/lang/String;)V
    .locals 3
    .param p1, "messageId"    # Ljava/lang/String;

    .line 220
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-nez v0, :cond_0

    .line 221
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;II)V

    goto :goto_0

    .line 223
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v1, v2

    invoke-virtual {p0, p1, v0, v1}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;II)V

    .line 225
    :goto_0
    return-void
.end method

.method addError(Ljava/lang/String;I)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "c"    # I

    .line 240
    int-to-char v0, p2

    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    .line 241
    .local v0, "messageArg":Ljava/lang/String;
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    return-void
.end method

.method addError(Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "position"    # I
    .param p3, "length"    # I

    .line 228
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 229
    return-void
.end method

.method addError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 232
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-nez v0, :cond_0

    .line 233
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 235
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v1, v2

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 237
    :goto_0
    return-void
.end method

.method addError(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 10
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I

    .line 245
    iget v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/Parser;->syntaxErrorCount:I

    .line 246
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 247
    .local v0, "message":Ljava/lang/String;
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v1, :cond_0

    .line 248
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface {v1, v0, v2, p3, p4}, Lorg/mozilla/javascript/ast/IdeErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_1

    .line 250
    :cond_0
    const/4 v1, 0x1

    .local v1, "lineno":I
    const/4 v2, 0x1

    .line 251
    .local v2, "offset":I
    const-string v3, ""

    .line 252
    .local v3, "line":Ljava/lang/String;
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-eqz v4, :cond_1

    .line 253
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v1

    .line 254
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getLine()Ljava/lang/String;

    move-result-object v3

    .line 255
    iget-object v4, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v4}, Lorg/mozilla/javascript/TokenStream;->getOffset()I

    move-result v2

    move v7, v1

    move v8, v2

    move-object v9, v3

    goto :goto_0

    .line 252
    :cond_1
    move v7, v1

    move v8, v2

    move-object v9, v3

    .line 257
    .end local v1    # "lineno":I
    .end local v2    # "offset":I
    .end local v3    # "line":Ljava/lang/String;
    .local v7, "lineno":I
    .local v8, "offset":I
    .local v9, "line":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    move-object v2, v0

    move v4, v7

    move-object v5, v9

    move v6, v8

    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/ErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 259
    .end local v7    # "lineno":I
    .end local v8    # "offset":I
    .end local v9    # "line":Ljava/lang/String;
    :goto_1
    return-void
.end method

.method addStrictWarning(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 181
    const/4 v0, -0x1

    .local v0, "beg":I
    const/4 v1, -0x1

    .line 182
    .local v1, "end":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-eqz v2, :cond_0

    .line 183
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 184
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v2, v3

    .line 186
    :cond_0
    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 187
    return-void
.end method

.method addStrictWarning(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I

    .line 190
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isStrictMode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 191
    :cond_0
    return-void
.end method

.method addWarning(Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "position"    # I
    .param p3, "length"    # I

    .line 203
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 204
    return-void
.end method

.method addWarning(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 194
    const/4 v0, -0x1

    .local v0, "beg":I
    const/4 v1, -0x1

    .line 195
    .local v1, "end":I
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-eqz v2, :cond_0

    .line 196
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    .line 197
    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v3, v3, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int v1, v2, v3

    .line 199
    :cond_0
    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;II)V

    .line 200
    return-void
.end method

.method addWarning(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 7
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I

    .line 207
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 208
    .local v6, "message":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->reportWarningAsError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 210
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    if-eqz v0, :cond_1

    .line 211
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorCollector:Lorg/mozilla/javascript/ast/IdeErrorReporter;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    invoke-interface {v0, v6, v1, p3, p4}, Lorg/mozilla/javascript/ast/IdeErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 212
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-eqz v0, :cond_2

    .line 213
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getLineno()I

    move-result v3

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getLine()Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v1}, Lorg/mozilla/javascript/TokenStream;->getOffset()I

    move-result v5

    move-object v1, v6

    invoke-interface/range {v0 .. v5}, Lorg/mozilla/javascript/ErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    goto :goto_0

    .line 215
    :cond_2
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->errorReporter:Lorg/mozilla/javascript/ErrorReporter;

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    const-string v4, ""

    const/4 v5, 0x1

    const/4 v3, 0x1

    move-object v1, v6

    invoke-interface/range {v0 .. v5}, Lorg/mozilla/javascript/ErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 217
    :goto_0
    return-void
.end method

.method protected checkActivationName(Ljava/lang/String;I)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "token"    # I

    .line 3821
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3822
    return-void

    .line 3824
    :cond_0
    const/4 v0, 0x0

    .line 3825
    .local v0, "activation":Z
    const-string v1, "arguments"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 3828
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    .line 3830
    const/4 v0, 0x1

    goto :goto_0

    .line 3831
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getActivationNames()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 3832
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getActivationNames()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3833
    const/4 v0, 0x1

    goto :goto_0

    .line 3834
    :cond_2
    const-string v1, "length"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 3835
    const/16 v1, 0x21

    if-ne p2, v1, :cond_3

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0x78

    if-ne v1, v2, :cond_3

    .line 3837
    const/4 v0, 0x1

    .line 3840
    :cond_3
    :goto_0
    if-eqz v0, :cond_4

    .line 3841
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 3843
    :cond_4
    return-void
.end method

.method protected checkMutableReference(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/Node;

    .line 4271
    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v0

    .line 4272
    .local v0, "memberTypeFlags":I
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    .line 4273
    const-string v1, "msg.bad.assign.left"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 4275
    :cond_0
    return-void
.end method

.method createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "type"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;

    .line 4012
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v0

    .line 4013
    .local v0, "tempName":Ljava/lang/String;
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/Parser;->destructuringAssignmentHelper(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 4014
    .local v1, "result":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 4015
    .local v2, "comma":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4016
    return-object v1
.end method

.method protected createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "type"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "child"    # Lorg/mozilla/javascript/Node;

    .line 4166
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 4167
    .local v0, "result":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 4168
    if-eqz p3, :cond_0

    invoke-virtual {v0, p3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4169
    :cond_0
    return-object v0
.end method

.method protected createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 4161
    const/16 v0, 0x27

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->checkActivationName(Ljava/lang/String;I)V

    .line 4162
    invoke-static {v0, p1}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method protected createNumber(D)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "number"    # D

    .line 4173
    invoke-static {p1, p2}, Lorg/mozilla/javascript/Node;->newNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method createPerFunctionVariables(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .locals 1
    .param p1, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;

    .line 3998
    new-instance v0, Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;-><init>(Lorg/mozilla/javascript/Parser;Lorg/mozilla/javascript/ast/FunctionNode;)V

    return-object v0
.end method

.method protected createScopeNode(II)Lorg/mozilla/javascript/ast/Scope;
    .locals 1
    .param p1, "token"    # I
    .param p2, "lineno"    # I

    .line 4185
    new-instance v0, Lorg/mozilla/javascript/ast/Scope;

    invoke-direct {v0}, Lorg/mozilla/javascript/ast/Scope;-><init>()V

    .line 4186
    .local v0, "scope":Lorg/mozilla/javascript/ast/Scope;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Scope;->setType(I)Lorg/mozilla/javascript/Node;

    .line 4187
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/ast/Scope;->setLineno(I)V

    .line 4188
    return-object v0
.end method

.method defineSymbol(ILjava/lang/String;)V
    .locals 1
    .param p1, "declType"    # I
    .param p2, "name"    # Ljava/lang/String;

    .line 2257
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 2258
    return-void
.end method

.method defineSymbol(ILjava/lang/String;Z)V
    .locals 8
    .param p1, "declType"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "ignoreNotInBlock"    # Z

    .line 2261
    if-nez p2, :cond_1

    .line 2262
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2263
    return-void

    .line 2265
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    .line 2267
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/ast/Scope;->getDefiningScope(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 2268
    .local v0, "definingScope":Lorg/mozilla/javascript/ast/Scope;
    if-eqz v0, :cond_2

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/ast/Scope;->getSymbol(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Symbol;

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 2269
    .local v1, "symbol":Lorg/mozilla/javascript/ast/Symbol;
    :goto_0
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Symbol;->getDeclType()I

    move-result v2

    goto :goto_1

    :cond_3
    const/4 v2, -0x1

    .line 2270
    .local v2, "symDeclType":I
    :goto_1
    const-string v3, "msg.var.redecl"

    const/16 v4, 0x7e

    if-eqz v1, :cond_9

    const/16 v5, 0x9d

    const/16 v6, 0x9e

    if-eq v2, v6, :cond_4

    if-eq p1, v6, :cond_4

    iget-object v7, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-ne v0, v7, :cond_9

    if-ne v2, v5, :cond_9

    .line 2274
    :cond_4
    if-ne v2, v6, :cond_5

    const-string v3, "msg.const.redecl"

    goto :goto_2

    :cond_5
    if-ne v2, v5, :cond_6

    const-string v3, "msg.let.redecl"

    goto :goto_2

    :cond_6
    if-ne v2, v4, :cond_7

    goto :goto_2

    :cond_7
    const/16 v3, 0x71

    if-ne v2, v3, :cond_8

    const-string v3, "msg.fn.redecl"

    goto :goto_2

    :cond_8
    const-string v3, "msg.parm.redecl"

    :goto_2
    invoke-virtual {p0, v3, p2}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;)V

    .line 2285
    return-void

    .line 2287
    :cond_9
    sparse-switch p1, :sswitch_data_0

    .line 2320
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 2289
    :sswitch_0
    if-nez p3, :cond_b

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 2290
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Scope;->getType()I

    move-result v3

    const/16 v4, 0x74

    if-eq v3, v4, :cond_a

    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    instance-of v3, v3, Lorg/mozilla/javascript/ast/Loop;

    if-eqz v3, :cond_b

    .line 2291
    :cond_a
    const-string v3, "msg.let.decl.not.in.block"

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;)V

    .line 2292
    return-void

    .line 2294
    :cond_b
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    new-instance v4, Lorg/mozilla/javascript/ast/Symbol;

    invoke-direct {v4, p1, p2}, Lorg/mozilla/javascript/ast/Symbol;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/Scope;->putSymbol(Lorg/mozilla/javascript/ast/Symbol;)V

    .line 2295
    return-void

    .line 2300
    :sswitch_1
    if-eqz v1, :cond_d

    .line 2301
    if-ne v2, v4, :cond_c

    invoke-virtual {p0, v3, p2}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 2302
    :cond_c
    const/16 v3, 0x5a

    if-ne v2, v3, :cond_e

    .line 2303
    const-string v3, "msg.var.hides.arg"

    invoke-virtual {p0, v3, p2}, Lorg/mozilla/javascript/Parser;->addStrictWarning(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 2306
    :cond_d
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    new-instance v4, Lorg/mozilla/javascript/ast/Symbol;

    invoke-direct {v4, p1, p2}, Lorg/mozilla/javascript/ast/Symbol;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->putSymbol(Lorg/mozilla/javascript/ast/Symbol;)V

    .line 2308
    :cond_e
    :goto_3
    return-void

    .line 2311
    :sswitch_2
    if-eqz v1, :cond_f

    .line 2314
    const-string v3, "msg.dup.parms"

    invoke-virtual {p0, v3, p2}, Lorg/mozilla/javascript/Parser;->addWarning(Ljava/lang/String;Ljava/lang/String;)V

    .line 2316
    :cond_f
    iget-object v3, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    new-instance v4, Lorg/mozilla/javascript/ast/Symbol;

    invoke-direct {v4, p1, p2}, Lorg/mozilla/javascript/ast/Symbol;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->putSymbol(Lorg/mozilla/javascript/ast/Symbol;)V

    .line 2317
    return-void

    :sswitch_data_0
    .sparse-switch
        0x5a -> :sswitch_2
        0x71 -> :sswitch_1
        0x7e -> :sswitch_1
        0x9d -> :sswitch_0
        0x9e -> :sswitch_1
    .end sparse-switch
.end method

.method destructuringArray(Lorg/mozilla/javascript/ast/ArrayLiteral;ILjava/lang/String;Lorg/mozilla/javascript/Node;Ljava/util/List;)Z
    .locals 10
    .param p1, "array"    # Lorg/mozilla/javascript/ast/ArrayLiteral;
    .param p2, "variableType"    # I
    .param p3, "tempName"    # Ljava/lang/String;
    .param p4, "parent"    # Lorg/mozilla/javascript/Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ast/ArrayLiteral;",
            "I",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 4078
    .local p5, "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x1

    .line 4079
    .local v0, "empty":Z
    const/16 v1, 0x9e

    if-ne p2, v1, :cond_0

    const/16 v1, 0x9f

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 4080
    .local v1, "setOp":I
    :goto_0
    const/4 v2, 0x0

    .line 4081
    .local v2, "index":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getElements()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/AstNode;

    .line 4082
    .local v4, "n":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v5

    const/16 v6, 0x84

    if-ne v5, v6, :cond_1

    .line 4083
    add-int/lit8 v2, v2, 0x1

    .line 4084
    goto :goto_1

    .line 4086
    :cond_1
    new-instance v5, Lorg/mozilla/javascript/Node;

    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    int-to-double v7, v2

    invoke-virtual {p0, v7, v8}, Lorg/mozilla/javascript/Parser;->createNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v7

    const/16 v8, 0x24

    invoke-direct {v5, v8, v6, v7}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4087
    .local v5, "rightElem":Lorg/mozilla/javascript/Node;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v6

    const/16 v7, 0x27

    if-ne v6, v7, :cond_3

    .line 4088
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getString()Ljava/lang/String;

    move-result-object v6

    .line 4089
    .local v6, "name":Ljava/lang/String;
    new-instance v7, Lorg/mozilla/javascript/Node;

    .line 4090
    const/16 v8, 0x31

    const/4 v9, 0x0

    invoke-virtual {p0, v8, v6, v9}, Lorg/mozilla/javascript/Parser;->createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    invoke-direct {v7, v1, v8, v5}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4089
    invoke-virtual {p4, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4091
    const/4 v7, -0x1

    if-eq p2, v7, :cond_2

    .line 4092
    const/4 v7, 0x1

    invoke-virtual {p0, p2, v6, v7}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 4093
    invoke-interface {p5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4095
    .end local v6    # "name":Ljava/lang/String;
    :cond_2
    goto :goto_2

    .line 4096
    :cond_3
    iget-object v6, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 4098
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v6

    .line 4097
    invoke-virtual {p0, p2, v4, v5, v6}, Lorg/mozilla/javascript/Parser;->destructuringAssignmentHelper(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 4096
    invoke-virtual {p4, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4100
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 4101
    const/4 v0, 0x0

    .line 4102
    .end local v4    # "n":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "rightElem":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 4103
    :cond_4
    return v0
.end method

.method destructuringAssignmentHelper(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Ljava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 10
    .param p1, "variableType"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;
    .param p4, "tempName"    # Ljava/lang/String;

    .line 4020
    const/16 v0, 0xa2

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/Parser;->createScopeNode(II)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 4021
    .local v0, "result":Lorg/mozilla/javascript/ast/Scope;
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x27

    invoke-virtual {p0, v2, p4, p3}, Lorg/mozilla/javascript/Parser;->createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    const/16 v3, 0x9d

    invoke-direct {v1, v3, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/Scope;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 4023
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 4024
    const/4 v1, 0x1

    invoke-virtual {p0, v3, p4, v1}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4026
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 4027
    nop

    .line 4028
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x5c

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 4029
    .local v1, "comma":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/Scope;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4030
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4031
    .local v2, "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v9, 0x1

    .line 4032
    .local v9, "empty":Z
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    const-string v4, "msg.bad.assign.left"

    sparse-switch v3, :sswitch_data_0

    .line 4062
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    goto :goto_1

    .line 4043
    :sswitch_0
    move-object v4, p2

    check-cast v4, Lorg/mozilla/javascript/ast/ObjectLiteral;

    .line 4044
    move-object v3, p0

    move v5, p1

    move-object v6, p4

    move-object v7, v1

    move-object v8, v2

    invoke-virtual/range {v3 .. v8}, Lorg/mozilla/javascript/Parser;->destructuringObject(Lorg/mozilla/javascript/ast/ObjectLiteral;ILjava/lang/String;Lorg/mozilla/javascript/Node;Ljava/util/List;)Z

    move-result v9

    .line 4050
    goto :goto_1

    .line 4034
    :sswitch_1
    move-object v4, p2

    check-cast v4, Lorg/mozilla/javascript/ast/ArrayLiteral;

    .line 4035
    move-object v3, p0

    move v5, p1

    move-object v6, p4

    move-object v7, v1

    move-object v8, v2

    invoke-virtual/range {v3 .. v8}, Lorg/mozilla/javascript/Parser;->destructuringArray(Lorg/mozilla/javascript/ast/ArrayLiteral;ILjava/lang/String;Lorg/mozilla/javascript/Node;Ljava/util/List;)Z

    move-result v9

    .line 4041
    goto :goto_1

    .line 4053
    :sswitch_2
    sparse-switch p1, :sswitch_data_1

    goto :goto_0

    .line 4057
    :sswitch_3
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 4059
    :goto_0
    invoke-virtual {p0, p4}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {p0, p2, v3}, Lorg/mozilla/javascript/Parser;->simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4060
    nop

    .line 4064
    :goto_1
    if-eqz v9, :cond_0

    .line 4066
    const-wide/16 v3, 0x0

    invoke-virtual {p0, v3, v4}, Lorg/mozilla/javascript/Parser;->createNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4068
    :cond_0
    const/16 v3, 0x16

    invoke-virtual {v0, v3, v2}, Lorg/mozilla/javascript/ast/Scope;->putProp(ILjava/lang/Object;)V

    .line 4069
    return-object v0

    .line 4026
    .end local v1    # "comma":Lorg/mozilla/javascript/Node;
    .end local v2    # "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v9    # "empty":Z
    :catchall_0
    move-exception v1

    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 4027
    throw v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_2
        0x24 -> :sswitch_2
        0x42 -> :sswitch_1
        0x43 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x7e -> :sswitch_3
        0x9d -> :sswitch_3
        0x9e -> :sswitch_3
    .end sparse-switch
.end method

.method destructuringObject(Lorg/mozilla/javascript/ast/ObjectLiteral;ILjava/lang/String;Lorg/mozilla/javascript/Node;Ljava/util/List;)Z
    .locals 16
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ObjectLiteral;
    .param p2, "variableType"    # I
    .param p3, "tempName"    # Ljava/lang/String;
    .param p4, "parent"    # Lorg/mozilla/javascript/Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ast/ObjectLiteral;",
            "I",
            "Ljava/lang/String;",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 4112
    .local p5, "destructuringNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const/4 v4, 0x1

    .line 4113
    .local v4, "empty":Z
    const/16 v5, 0x9e

    if-ne v1, v5, :cond_0

    const/16 v5, 0x9f

    goto :goto_0

    :cond_0
    const/16 v5, 0x8

    .line 4115
    .local v5, "setOp":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->getElements()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ast/ObjectProperty;

    .line 4116
    .local v7, "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    const/4 v8, 0x0

    .line 4120
    .local v8, "lineno":I
    iget-object v9, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-eqz v9, :cond_1

    .line 4121
    iget-object v9, v0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v8, v9, Lorg/mozilla/javascript/TokenStream;->lineno:I

    .line 4123
    :cond_1
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v9

    .line 4124
    .local v9, "id":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v10, 0x0

    .line 4125
    .local v10, "rightElem":Lorg/mozilla/javascript/Node;
    instance-of v11, v9, Lorg/mozilla/javascript/ast/Name;

    const/16 v12, 0x21

    if-eqz v11, :cond_2

    .line 4126
    move-object v11, v9

    check-cast v11, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 4127
    .local v11, "s":Lorg/mozilla/javascript/Node;
    new-instance v13, Lorg/mozilla/javascript/Node;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v14

    invoke-direct {v13, v12, v14, v11}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v10, v13

    .line 4128
    .end local v11    # "s":Lorg/mozilla/javascript/Node;
    goto :goto_2

    :cond_2
    instance-of v11, v9, Lorg/mozilla/javascript/ast/StringLiteral;

    if-eqz v11, :cond_3

    .line 4129
    move-object v11, v9

    check-cast v11, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 4130
    .restart local v11    # "s":Lorg/mozilla/javascript/Node;
    new-instance v13, Lorg/mozilla/javascript/Node;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v14

    invoke-direct {v13, v12, v14, v11}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v10, v13

    .line 4131
    .end local v11    # "s":Lorg/mozilla/javascript/Node;
    goto :goto_2

    :cond_3
    instance-of v11, v9, Lorg/mozilla/javascript/ast/NumberLiteral;

    if-eqz v11, :cond_6

    .line 4132
    move-object v11, v9

    check-cast v11, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/NumberLiteral;->getNumber()D

    move-result-wide v11

    double-to-int v11, v11

    int-to-double v11, v11

    invoke-virtual {v0, v11, v12}, Lorg/mozilla/javascript/Parser;->createNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 4133
    .restart local v11    # "s":Lorg/mozilla/javascript/Node;
    new-instance v12, Lorg/mozilla/javascript/Node;

    const/16 v13, 0x24

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v14

    invoke-direct {v12, v13, v14, v11}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v10, v12

    .line 4134
    .end local v11    # "s":Lorg/mozilla/javascript/Node;
    nop

    .line 4137
    :goto_2
    invoke-virtual {v10, v8}, Lorg/mozilla/javascript/Node;->setLineno(I)V

    .line 4138
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ObjectProperty;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v11

    .line 4139
    .local v11, "value":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v12

    const/16 v13, 0x27

    if-ne v12, v13, :cond_5

    .line 4140
    move-object v12, v11

    check-cast v12, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v12

    .line 4141
    .local v12, "name":Ljava/lang/String;
    new-instance v13, Lorg/mozilla/javascript/Node;

    .line 4142
    const/16 v14, 0x31

    const/4 v15, 0x0

    invoke-virtual {v0, v14, v12, v15}, Lorg/mozilla/javascript/Parser;->createName(ILjava/lang/String;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v14

    invoke-direct {v13, v5, v14, v10}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 4141
    invoke-virtual {v3, v13}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4143
    const/4 v13, -0x1

    if-eq v1, v13, :cond_4

    .line 4144
    const/4 v13, 0x1

    invoke-virtual {v0, v1, v12, v13}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 4145
    move-object/from16 v13, p5

    invoke-interface {v13, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 4143
    :cond_4
    move-object/from16 v13, p5

    .line 4147
    .end local v12    # "name":Ljava/lang/String;
    :goto_3
    goto :goto_4

    .line 4148
    :cond_5
    move-object/from16 v13, p5

    iget-object v12, v0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 4153
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v12

    .line 4149
    invoke-virtual {v0, v1, v11, v10, v12}, Lorg/mozilla/javascript/Parser;->destructuringAssignmentHelper(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 4148
    invoke-virtual {v3, v12}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 4155
    :goto_4
    const/4 v4, 0x0

    .line 4156
    .end local v7    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    .end local v8    # "lineno":I
    .end local v9    # "id":Lorg/mozilla/javascript/ast/AstNode;
    .end local v10    # "rightElem":Lorg/mozilla/javascript/Node;
    .end local v11    # "value":Lorg/mozilla/javascript/ast/AstNode;
    goto/16 :goto_1

    .line 4135
    .restart local v7    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    .restart local v8    # "lineno":I
    .restart local v9    # "id":Lorg/mozilla/javascript/ast/AstNode;
    .restart local v10    # "rightElem":Lorg/mozilla/javascript/Node;
    :cond_6
    move-object/from16 v13, p5

    invoke-direct/range {p0 .. p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 4157
    .end local v7    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    .end local v8    # "lineno":I
    .end local v9    # "id":Lorg/mozilla/javascript/ast/AstNode;
    .end local v10    # "rightElem":Lorg/mozilla/javascript/Node;
    :cond_7
    move-object/from16 v13, p5

    return v4
.end method

.method public eof()Z
    .locals 1

    .line 483
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    invoke-virtual {v0}, Lorg/mozilla/javascript/TokenStream;->eof()Z

    move-result v0

    return v0
.end method

.method public inUseStrictDirective()Z
    .locals 1

    .line 4309
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    return v0
.end method

.method insideFunction()Z
    .locals 1

    .line 487
    iget v0, p0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method lookupMessage(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;

    .line 310
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method lookupMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 314
    if-nez p2, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    .line 315
    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    .line 316
    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 314
    :goto_0
    return-object v0
.end method

.method markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 4286
    instance-of v0, p1, Lorg/mozilla/javascript/ast/DestructuringForm;

    if-eqz v0, :cond_0

    .line 4287
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/DestructuringForm;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/ast/DestructuringForm;->setIsDestructuring(Z)V

    goto :goto_0

    .line 4288
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v0, :cond_1

    .line 4289
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Parser;->markDestructuring(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 4291
    :cond_1
    :goto_0
    return-void
.end method

.method public parse(Ljava/io/Reader;Ljava/lang/String;I)Lorg/mozilla/javascript/ast/AstRoot;
    .locals 3
    .param p1, "sourceReader"    # Ljava/io/Reader;
    .param p2, "sourceURI"    # Ljava/lang/String;
    .param p3, "lineno"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 579
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    if-nez v0, :cond_1

    .line 580
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 581
    invoke-static {p1}, Lorg/mozilla/javascript/Kit;->readReader(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2, p3}, Lorg/mozilla/javascript/Parser;->parse(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/ast/AstRoot;

    move-result-object v0

    return-object v0

    .line 584
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    iput-object p2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    .line 585
    new-instance v1, Lorg/mozilla/javascript/TokenStream;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2, p3}, Lorg/mozilla/javascript/TokenStream;-><init>(Lorg/mozilla/javascript/Parser;Ljava/io/Reader;Ljava/lang/String;I)V

    iput-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 586
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->parse()Lorg/mozilla/javascript/ast/AstRoot;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 588
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    .line 586
    return-object v1

    .line 588
    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    .line 589
    throw v1

    .line 579
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "parser reused"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public parse(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/ast/AstRoot;
    .locals 3
    .param p1, "sourceString"    # Ljava/lang/String;
    .param p2, "sourceURI"    # Ljava/lang/String;
    .param p3, "lineno"    # I

    .line 554
    iget-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    if-nez v0, :cond_1

    .line 555
    iput-object p2, p0, Lorg/mozilla/javascript/Parser;->sourceURI:Ljava/lang/String;

    .line 556
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isIdeMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 557
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->sourceChars:[C

    .line 559
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/TokenStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1, p3}, Lorg/mozilla/javascript/TokenStream;-><init>(Lorg/mozilla/javascript/Parser;Ljava/io/Reader;Ljava/lang/String;I)V

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    .line 561
    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->parse()Lorg/mozilla/javascript/ast/AstRoot;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 566
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    .line 561
    return-object v1

    .line 566
    :catchall_0
    move-exception v1

    goto :goto_0

    .line 562
    :catch_0
    move-exception v1

    .line 564
    .local v1, "iox":Ljava/io/IOException;
    :try_start_1
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    .end local p1    # "sourceString":Ljava/lang/String;
    .end local p2    # "sourceURI":Ljava/lang/String;
    .end local p3    # "lineno":I
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 566
    .end local v1    # "iox":Ljava/io/IOException;
    .restart local p1    # "sourceString":Ljava/lang/String;
    .restart local p2    # "sourceURI":Ljava/lang/String;
    .restart local p3    # "lineno":I
    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/Parser;->parseFinished:Z

    .line 567
    throw v1

    .line 554
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "parser reused"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method popScope()V
    .locals 1

    .line 503
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Scope;->getParentScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 504
    return-void
.end method

.method pushScope(Lorg/mozilla/javascript/ast/Scope;)V
    .locals 2
    .param p1, "scope"    # Lorg/mozilla/javascript/ast/Scope;

    .line 491
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Scope;->getParentScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 494
    .local v0, "parent":Lorg/mozilla/javascript/ast/Scope;
    if-eqz v0, :cond_0

    .line 495
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-eq v0, v1, :cond_1

    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_0

    .line 497
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/ast/Scope;->addChildScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 499
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 500
    return-void
.end method

.method protected removeParens(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 4279
    nop

    :goto_0
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v0, :cond_0

    .line 4280
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object p1

    goto :goto_0

    .line 4282
    :cond_0
    return-object p1
.end method

.method reportError(Ljava/lang/String;)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;

    .line 320
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    return-void
.end method

.method reportError(Ljava/lang/String;II)V
    .locals 1
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "position"    # I
    .param p3, "length"    # I

    .line 332
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 333
    return-void
.end method

.method reportError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;

    .line 324
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    if-nez v0, :cond_0

    .line 325
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 327
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v0, v0, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    iget-object v1, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v1, v1, Lorg/mozilla/javascript/TokenStream;->tokenEnd:I

    iget-object v2, p0, Lorg/mozilla/javascript/Parser;->ts:Lorg/mozilla/javascript/TokenStream;

    iget v2, v2, Lorg/mozilla/javascript/TokenStream;->tokenBeg:I

    sub-int/2addr v1, v2

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 329
    :goto_0
    return-void
.end method

.method reportError(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "messageArg"    # Ljava/lang/String;
    .param p3, "position"    # I
    .param p4, "length"    # I

    .line 336
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/Parser;->addError(Ljava/lang/String;Ljava/lang/String;II)V

    .line 338
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->recoverFromErrors()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 341
    return-void

    .line 339
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/Parser$ParserException;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Parser$ParserException;-><init>(Lorg/mozilla/javascript/Parser$1;)V

    throw v0
.end method

.method public setDefaultUseStrictDirective(Z)V
    .locals 0
    .param p1, "useStrict"    # Z

    .line 4305
    iput-boolean p1, p0, Lorg/mozilla/javascript/Parser;->defaultUseStrictDirective:Z

    .line 4306
    return-void
.end method

.method protected setIsGenerator()V
    .locals 1

    .line 3859
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3860
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setIsGenerator()V

    .line 3862
    :cond_0
    return-void
.end method

.method protected setRequiresActivation()V
    .locals 1

    .line 3846
    invoke-virtual {p0}, Lorg/mozilla/javascript/Parser;->insideFunction()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3847
    iget-object v0, p0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRequiresActivation()V

    .line 3849
    :cond_0
    return-void
.end method

.method protected simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "left"    # Lorg/mozilla/javascript/Node;
    .param p2, "right"    # Lorg/mozilla/javascript/Node;

    .line 4214
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 4215
    .local v0, "nodeType":I
    sparse-switch v0, :sswitch_data_0

    .line 4267
    invoke-direct {p0}, Lorg/mozilla/javascript/Parser;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 4261
    :sswitch_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 4262
    .local v1, "ref":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Parser;->checkMutableReference(Lorg/mozilla/javascript/Node;)V

    .line 4263
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x45

    invoke-direct {v2, v3, v1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v2

    .line 4217
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    :sswitch_1
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    .line 4218
    .local v1, "name":Ljava/lang/String;
    iget-boolean v2, p0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    if-eqz v2, :cond_1

    const-string v2, "eval"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "arguments"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4219
    :cond_0
    const-string v2, "msg.bad.id.strict"

    invoke-virtual {p0, v2, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 4221
    :cond_1
    const/16 v2, 0x31

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 4222
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x8

    invoke-direct {v2, v3, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v2

    .line 4232
    .end local v1    # "name":Ljava/lang/String;
    :sswitch_2
    instance-of v1, p1, Lorg/mozilla/javascript/ast/PropertyGet;

    if-eqz v1, :cond_2

    .line 4233
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/PropertyGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 4234
    .local v1, "obj":Lorg/mozilla/javascript/Node;
    move-object v2, p1

    check-cast v2, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/PropertyGet;->getProperty()Lorg/mozilla/javascript/ast/Name;

    move-result-object v2

    .local v2, "id":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 4235
    .end local v1    # "obj":Lorg/mozilla/javascript/Node;
    .end local v2    # "id":Lorg/mozilla/javascript/Node;
    :cond_2
    instance-of v1, p1, Lorg/mozilla/javascript/ast/ElementGet;

    if-eqz v1, :cond_3

    .line 4236
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/ElementGet;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ElementGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 4237
    .restart local v1    # "obj":Lorg/mozilla/javascript/Node;
    move-object v2, p1

    check-cast v2, Lorg/mozilla/javascript/ast/ElementGet;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ElementGet;->getElement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    .restart local v2    # "id":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 4240
    .end local v1    # "obj":Lorg/mozilla/javascript/Node;
    .end local v2    # "id":Lorg/mozilla/javascript/Node;
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 4241
    .restart local v1    # "obj":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 4244
    .restart local v2    # "id":Lorg/mozilla/javascript/Node;
    :goto_0
    const/16 v3, 0x21

    if-ne v0, v3, :cond_4

    .line 4245
    const/16 v3, 0x23

    .line 4253
    .local v3, "type":I
    const/16 v4, 0x29

    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto :goto_1

    .line 4255
    .end local v3    # "type":I
    :cond_4
    const/16 v3, 0x25

    .line 4257
    .restart local v3    # "type":I
    :goto_1
    new-instance v4, Lorg/mozilla/javascript/Node;

    invoke-direct {v4, v3, v1, v2, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v4

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_2
        0x24 -> :sswitch_2
        0x27 -> :sswitch_1
        0x44 -> :sswitch_0
    .end sparse-switch
.end method
