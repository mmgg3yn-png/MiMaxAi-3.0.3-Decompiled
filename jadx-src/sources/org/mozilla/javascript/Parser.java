package org.mozilla.javascript;

import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.mozilla.javascript.Token;
import org.mozilla.javascript.ast.ArrayComprehension;
import org.mozilla.javascript.ast.ArrayComprehensionLoop;
import org.mozilla.javascript.ast.ArrayLiteral;
import org.mozilla.javascript.ast.Assignment;
import org.mozilla.javascript.ast.AstNode;
import org.mozilla.javascript.ast.AstRoot;
import org.mozilla.javascript.ast.BigIntLiteral;
import org.mozilla.javascript.ast.Block;
import org.mozilla.javascript.ast.BreakStatement;
import org.mozilla.javascript.ast.Comment;
import org.mozilla.javascript.ast.ConditionalExpression;
import org.mozilla.javascript.ast.ContinueStatement;
import org.mozilla.javascript.ast.DestructuringForm;
import org.mozilla.javascript.ast.DoLoop;
import org.mozilla.javascript.ast.ElementGet;
import org.mozilla.javascript.ast.EmptyExpression;
import org.mozilla.javascript.ast.EmptyStatement;
import org.mozilla.javascript.ast.ErrorNode;
import org.mozilla.javascript.ast.ExpressionStatement;
import org.mozilla.javascript.ast.FunctionCall;
import org.mozilla.javascript.ast.FunctionNode;
import org.mozilla.javascript.ast.GeneratorExpression;
import org.mozilla.javascript.ast.GeneratorExpressionLoop;
import org.mozilla.javascript.ast.IdeErrorReporter;
import org.mozilla.javascript.ast.IfStatement;
import org.mozilla.javascript.ast.InfixExpression;
import org.mozilla.javascript.ast.Jump;
import org.mozilla.javascript.ast.KeywordLiteral;
import org.mozilla.javascript.ast.Label;
import org.mozilla.javascript.ast.LabeledStatement;
import org.mozilla.javascript.ast.LetNode;
import org.mozilla.javascript.ast.Loop;
import org.mozilla.javascript.ast.Name;
import org.mozilla.javascript.ast.NewExpression;
import org.mozilla.javascript.ast.NumberLiteral;
import org.mozilla.javascript.ast.ObjectLiteral;
import org.mozilla.javascript.ast.ObjectProperty;
import org.mozilla.javascript.ast.ParenthesizedExpression;
import org.mozilla.javascript.ast.PropertyGet;
import org.mozilla.javascript.ast.RegExpLiteral;
import org.mozilla.javascript.ast.ReturnStatement;
import org.mozilla.javascript.ast.Scope;
import org.mozilla.javascript.ast.ScriptNode;
import org.mozilla.javascript.ast.StringLiteral;
import org.mozilla.javascript.ast.SwitchCase;
import org.mozilla.javascript.ast.SwitchStatement;
import org.mozilla.javascript.ast.TaggedTemplateLiteral;
import org.mozilla.javascript.ast.TemplateCharacters;
import org.mozilla.javascript.ast.TemplateLiteral;
import org.mozilla.javascript.ast.ThrowStatement;
import org.mozilla.javascript.ast.UnaryExpression;
import org.mozilla.javascript.ast.UpdateExpression;
import org.mozilla.javascript.ast.VariableDeclaration;
import org.mozilla.javascript.ast.VariableInitializer;
import org.mozilla.javascript.ast.WhileLoop;
import org.mozilla.javascript.ast.WithStatement;
import org.mozilla.javascript.ast.XmlDotQuery;
import org.mozilla.javascript.ast.XmlElemRef;
import org.mozilla.javascript.ast.XmlExpression;
import org.mozilla.javascript.ast.XmlLiteral;
import org.mozilla.javascript.ast.XmlMemberGet;
import org.mozilla.javascript.ast.XmlPropRef;
import org.mozilla.javascript.ast.XmlRef;
import org.mozilla.javascript.ast.XmlString;

/* loaded from: classes.dex */
public class Parser {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final int ARGC_LIMIT = 65536;
    static final int CLEAR_TI_MASK = 65535;
    private static final int GET_ENTRY = 2;
    private static final int METHOD_ENTRY = 8;
    private static final int PROP_ENTRY = 1;
    private static final int SET_ENTRY = 4;
    static final int TI_AFTER_EOL = 65536;
    static final int TI_CHECK_LABEL = 131072;
    boolean calledByCompileFunction;
    CompilerEnvirons compilerEnv;
    private int currentFlaggedToken;
    private Comment currentJsDocComment;
    private LabeledStatement currentLabel;
    Scope currentScope;
    ScriptNode currentScriptOrFn;
    private int currentToken;
    private boolean defaultUseStrictDirective;
    private int endFlags;
    private IdeErrorReporter errorCollector;
    private ErrorReporter errorReporter;
    private boolean inDestructuringAssignment;
    private boolean inForInit;
    protected boolean inUseStrictDirective;
    private Map<String, LabeledStatement> labelSet;
    private List<Jump> loopAndSwitchSet;
    private List<Loop> loopSet;
    protected int nestingOfFunction;
    private boolean parseFinished;
    private int prevNameTokenLineno;
    private int prevNameTokenStart;
    private String prevNameTokenString;
    private List<Comment> scannedComments;
    private char[] sourceChars;
    private String sourceURI;
    private int syntaxErrorCount;
    private TokenStream ts;

    private static class ParserException extends RuntimeException {
        private static final long serialVersionUID = 5882582646773765630L;

        private ParserException() {
        }
    }

    public Parser() {
        this(new CompilerEnvirons());
    }

    public Parser(CompilerEnvirons compilerEnv) {
        this(compilerEnv, compilerEnv.getErrorReporter());
    }

    public Parser(CompilerEnvirons compilerEnv, ErrorReporter errorReporter) {
        this.currentFlaggedToken = 0;
        this.prevNameTokenString = "";
        this.compilerEnv = compilerEnv;
        this.errorReporter = errorReporter;
        if (errorReporter instanceof IdeErrorReporter) {
            this.errorCollector = (IdeErrorReporter) errorReporter;
        }
    }

    void addStrictWarning(String messageId, String messageArg) {
        int beg = -1;
        int end = -1;
        if (this.ts != null) {
            beg = this.ts.tokenBeg;
            end = this.ts.tokenEnd - this.ts.tokenBeg;
        }
        addStrictWarning(messageId, messageArg, beg, end);
    }

    void addStrictWarning(String messageId, String messageArg, int position, int length) {
        if (this.compilerEnv.isStrictMode()) {
            addWarning(messageId, messageArg, position, length);
        }
    }

    void addWarning(String messageId, String messageArg) {
        int beg = -1;
        int end = -1;
        if (this.ts != null) {
            beg = this.ts.tokenBeg;
            end = this.ts.tokenEnd - this.ts.tokenBeg;
        }
        addWarning(messageId, messageArg, beg, end);
    }

    void addWarning(String messageId, int position, int length) {
        addWarning(messageId, null, position, length);
    }

    void addWarning(String messageId, String messageArg, int position, int length) {
        String message = lookupMessage(messageId, messageArg);
        if (this.compilerEnv.reportWarningAsError()) {
            addError(messageId, messageArg, position, length);
            return;
        }
        if (this.errorCollector != null) {
            this.errorCollector.warning(message, this.sourceURI, position, length);
        } else if (this.ts != null) {
            this.errorReporter.warning(message, this.sourceURI, this.ts.getLineno(), this.ts.getLine(), this.ts.getOffset());
        } else {
            this.errorReporter.warning(message, this.sourceURI, 1, "", 1);
        }
    }

    void addError(String messageId) {
        if (this.ts == null) {
            addError(messageId, 0, 0);
        } else {
            addError(messageId, this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg);
        }
    }

    void addError(String messageId, int position, int length) {
        addError(messageId, null, position, length);
    }

    void addError(String messageId, String messageArg) {
        if (this.ts == null) {
            addError(messageId, messageArg, 0, 0);
        } else {
            addError(messageId, messageArg, this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg);
        }
    }

    void addError(String messageId, int c) {
        String messageArg = Character.toString((char) c);
        addError(messageId, messageArg);
    }

    void addError(String messageId, String messageArg, int position, int length) {
        int lineno;
        int offset;
        String line;
        this.syntaxErrorCount++;
        String message = lookupMessage(messageId, messageArg);
        if (this.errorCollector != null) {
            this.errorCollector.error(message, this.sourceURI, position, length);
            return;
        }
        if (this.ts == null) {
            lineno = 1;
            offset = 1;
            line = "";
        } else {
            int lineno2 = this.ts.getLineno();
            String line2 = this.ts.getLine();
            int offset2 = this.ts.getOffset();
            lineno = lineno2;
            offset = offset2;
            line = line2;
        }
        this.errorReporter.error(message, this.sourceURI, lineno, line, offset);
    }

    private void addStrictWarning(String messageId, String messageArg, int position, int length, int line, String lineSource, int lineOffset) {
        if (this.compilerEnv.isStrictMode()) {
            addWarning(messageId, messageArg, position, length, line, lineSource, lineOffset);
        }
    }

    private void addWarning(String messageId, String messageArg, int position, int length, int line, String lineSource, int lineOffset) {
        String message = lookupMessage(messageId, messageArg);
        if (this.compilerEnv.reportWarningAsError()) {
            addError(messageId, messageArg, position, length, line, lineSource, lineOffset);
        } else if (this.errorCollector != null) {
            this.errorCollector.warning(message, this.sourceURI, position, length);
        } else {
            this.errorReporter.warning(message, this.sourceURI, line, lineSource, lineOffset);
        }
    }

    private void addError(String messageId, String messageArg, int position, int length, int line, String lineSource, int lineOffset) {
        this.syntaxErrorCount++;
        String message = lookupMessage(messageId, messageArg);
        if (this.errorCollector != null) {
            this.errorCollector.error(message, this.sourceURI, position, length);
        } else {
            this.errorReporter.error(message, this.sourceURI, line, lineSource, lineOffset);
        }
    }

    String lookupMessage(String messageId) {
        return lookupMessage(messageId, null);
    }

    String lookupMessage(String messageId, String messageArg) {
        if (messageArg == null) {
            return ScriptRuntime.getMessageById(messageId, new Object[0]);
        }
        return ScriptRuntime.getMessageById(messageId, messageArg);
    }

    void reportError(String messageId) {
        reportError(messageId, null);
    }

    void reportError(String messageId, String messageArg) {
        if (this.ts == null) {
            reportError(messageId, messageArg, 1, 1);
        } else {
            reportError(messageId, messageArg, this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg);
        }
    }

    void reportError(String messageId, int position, int length) {
        reportError(messageId, null, position, length);
    }

    void reportError(String messageId, String messageArg, int position, int length) {
        addError(messageId, messageArg, position, length);
        if (!this.compilerEnv.recoverFromErrors()) {
            throw new ParserException();
        }
    }

    private static int getNodeEnd(AstNode n) {
        return n.getPosition() + n.getLength();
    }

    private void recordComment(int lineno, String comment) {
        if (this.scannedComments == null) {
            this.scannedComments = new ArrayList();
        }
        Comment commentNode = new Comment(this.ts.tokenBeg, this.ts.getTokenLength(), this.ts.commentType, comment);
        if (this.ts.commentType == Token.CommentType.JSDOC && this.compilerEnv.isRecordingLocalJsDocComments()) {
            this.currentJsDocComment = new Comment(this.ts.tokenBeg, this.ts.getTokenLength(), this.ts.commentType, comment);
            this.currentJsDocComment.setLineno(lineno);
        }
        commentNode.setLineno(lineno);
        this.scannedComments.add(commentNode);
    }

    private Comment getAndResetJsDoc() {
        Comment saved = this.currentJsDocComment;
        this.currentJsDocComment = null;
        return saved;
    }

    private int peekToken() throws IOException {
        if (this.currentFlaggedToken != 0) {
            return this.currentToken;
        }
        int lineno = this.ts.getLineno();
        int tt = this.ts.getToken();
        boolean sawEOL = false;
        while (true) {
            if (tt != 1 && tt != 165) {
                break;
            }
            if (tt == 1) {
                lineno++;
                sawEOL = true;
                tt = this.ts.getToken();
            } else {
                if (this.compilerEnv.isRecordingComments()) {
                    String comment = this.ts.getAndResetCurrentComment();
                    recordComment(lineno, comment);
                    break;
                }
                tt = this.ts.getToken();
            }
        }
        this.currentToken = tt;
        this.currentFlaggedToken = (sawEOL ? 65536 : 0) | tt;
        return this.currentToken;
    }

    private int peekFlaggedToken() throws IOException {
        peekToken();
        return this.currentFlaggedToken;
    }

    private void consumeToken() {
        this.currentFlaggedToken = 0;
    }

    private int nextToken() throws IOException {
        int tt = peekToken();
        consumeToken();
        return tt;
    }

    private boolean matchToken(int toMatch, boolean ignoreComment) throws IOException {
        int tt = peekToken();
        while (tt == 165 && ignoreComment) {
            consumeToken();
            tt = peekToken();
        }
        if (tt != toMatch) {
            return false;
        }
        consumeToken();
        return true;
    }

    private int peekTokenOrEOL() throws IOException {
        int tt = peekToken();
        if ((this.currentFlaggedToken & 65536) != 0) {
            return 1;
        }
        return tt;
    }

    private boolean mustMatchToken(int toMatch, String messageId, boolean ignoreComment) throws IOException {
        return mustMatchToken(toMatch, messageId, this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg, ignoreComment);
    }

    private boolean mustMatchToken(int toMatch, String msgId, int pos, int len, boolean ignoreComment) throws IOException {
        if (matchToken(toMatch, ignoreComment)) {
            return true;
        }
        reportError(msgId, pos, len);
        return false;
    }

    private void mustHaveXML() {
        if (!this.compilerEnv.isXmlAvailable()) {
            reportError("msg.XML.not.available");
        }
    }

    public boolean eof() {
        return this.ts.eof();
    }

    boolean insideFunction() {
        return this.nestingOfFunction != 0;
    }

    void pushScope(Scope scope) {
        Scope parent = scope.getParentScope();
        if (parent != null) {
            if (parent != this.currentScope) {
                codeBug();
            }
        } else {
            this.currentScope.addChildScope(scope);
        }
        this.currentScope = scope;
    }

    void popScope() {
        this.currentScope = this.currentScope.getParentScope();
    }

    private void enterLoop(Loop loop) {
        if (this.loopSet == null) {
            this.loopSet = new ArrayList();
        }
        this.loopSet.add(loop);
        if (this.loopAndSwitchSet == null) {
            this.loopAndSwitchSet = new ArrayList();
        }
        this.loopAndSwitchSet.add(loop);
        pushScope(loop);
        if (this.currentLabel != null) {
            this.currentLabel.setStatement(loop);
            this.currentLabel.getFirstLabel().setLoop(loop);
            loop.setRelative(-this.currentLabel.getPosition());
        }
    }

    private void exitLoop() {
        this.loopSet.remove(this.loopSet.size() - 1);
        this.loopAndSwitchSet.remove(this.loopAndSwitchSet.size() - 1);
        popScope();
    }

    private void restoreRelativeLoopPosition(Loop loop) {
        if (loop.getParent() != null) {
            loop.setRelative(loop.getParent().getPosition());
        }
    }

    private void enterSwitch(SwitchStatement node) {
        if (this.loopAndSwitchSet == null) {
            this.loopAndSwitchSet = new ArrayList();
        }
        this.loopAndSwitchSet.add(node);
    }

    private void exitSwitch() {
        this.loopAndSwitchSet.remove(this.loopAndSwitchSet.size() - 1);
    }

    public AstRoot parse(String sourceString, String sourceURI, int lineno) {
        if (this.parseFinished) {
            throw new IllegalStateException("parser reused");
        }
        this.sourceURI = sourceURI;
        if (this.compilerEnv.isIdeMode()) {
            this.sourceChars = sourceString.toCharArray();
        }
        this.ts = new TokenStream(this, null, sourceString, lineno);
        try {
            try {
                return parse();
            } catch (IOException e) {
                throw new IllegalStateException();
            }
        } finally {
            this.parseFinished = true;
        }
    }

    @Deprecated
    public AstRoot parse(Reader sourceReader, String sourceURI, int lineno) throws IOException {
        if (this.parseFinished) {
            throw new IllegalStateException("parser reused");
        }
        if (this.compilerEnv.isIdeMode()) {
            return parse(Kit.readReader(sourceReader), sourceURI, lineno);
        }
        try {
            this.sourceURI = sourceURI;
            this.ts = new TokenStream(this, sourceReader, null, lineno);
            return parse();
        } finally {
            this.parseFinished = true;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:24:0x0094  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00ba  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private org.mozilla.javascript.ast.AstRoot parse() throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 268
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.Parser.parse():org.mozilla.javascript.ast.AstRoot");
    }

    private AstNode parseFunctionBody(int type, FunctionNode fnNode) throws IOException {
        Comment n;
        boolean isExpressionClosure = false;
        if (!matchToken(88, true)) {
            if (this.compilerEnv.getLanguageVersion() < 180 && type != 4) {
                reportError("msg.no.brace.body");
            } else {
                isExpressionClosure = true;
            }
        }
        boolean isArrow = type == 4;
        this.nestingOfFunction++;
        int pos = this.ts.tokenBeg;
        Block pn = new Block(pos);
        boolean inDirectivePrologue = true;
        boolean savedStrictMode = this.inUseStrictDirective;
        this.inUseStrictDirective = false;
        pn.setLineno(this.ts.lineno);
        try {
            if (isExpressionClosure) {
                AstNode returnValue = assignExpr();
                ReturnStatement n2 = new ReturnStatement(returnValue.getPosition(), returnValue.getLength(), returnValue);
                n2.putProp(25, Boolean.TRUE);
                pn.putProp(25, Boolean.TRUE);
                if (isArrow) {
                    n2.putProp(27, Boolean.TRUE);
                }
                pn.addStatement(n2);
            } else {
                while (true) {
                    int tt = peekToken();
                    switch (tt) {
                        case -1:
                        case 0:
                        case 89:
                            break;
                        case 113:
                            consumeToken();
                            n = function(1);
                            continue;
                            pn.addStatement(n);
                        case 165:
                            consumeToken();
                            n = this.scannedComments.get(this.scannedComments.size() - 1);
                            continue;
                            pn.addStatement(n);
                        default:
                            n = statement();
                            if (inDirectivePrologue) {
                                String directive = getDirective(n);
                                if (directive == null) {
                                    inDirectivePrologue = false;
                                } else if (directive.equals("use strict")) {
                                    this.inUseStrictDirective = true;
                                    fnNode.setInStrictMode(true);
                                    if (!savedStrictMode) {
                                        setRequiresActivation();
                                        continue;
                                    }
                                }
                            }
                            pn.addStatement(n);
                    }
                }
            }
        } catch (ParserException e) {
        } catch (Throwable th) {
            this.nestingOfFunction--;
            this.inUseStrictDirective = savedStrictMode;
            throw th;
        }
        this.nestingOfFunction--;
        this.inUseStrictDirective = savedStrictMode;
        int end = this.ts.tokenEnd;
        getAndResetJsDoc();
        if (!isExpressionClosure && mustMatchToken(89, "msg.no.brace.after.body", true)) {
            end = this.ts.tokenEnd;
        }
        pn.setLength(end - pos);
        return pn;
    }

    private static String getDirective(AstNode n) {
        if (n instanceof ExpressionStatement) {
            AstNode e = ((ExpressionStatement) n).getExpression();
            if (e instanceof StringLiteral) {
                return ((StringLiteral) e).getValue();
            }
            return null;
        }
        return null;
    }

    private void parseFunctionParams(FunctionNode fnNode) throws IOException {
        if (matchToken(91, true)) {
            fnNode.setRp(this.ts.tokenBeg - fnNode.getPosition());
            return;
        }
        Map<String, Node> destructuring = null;
        Set<String> paramNames = new HashSet<>();
        while (true) {
            int tt = peekToken();
            if (tt == 91) {
                if (fnNode.hasRestParameter()) {
                    reportError("msg.parm.after.rest", this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg);
                }
                fnNode.putIntProp(29, 1);
            } else {
                if (tt == 86 || tt == 88) {
                    boolean wasRest = fnNode.hasRestParameter();
                    if (wasRest) {
                        reportError("msg.parm.after.rest", this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg);
                    }
                    AstNode expr = destructuringPrimaryExpr();
                    markDestructuring(expr);
                    fnNode.addParam(expr);
                    if (destructuring == null) {
                        destructuring = new HashMap<>();
                    }
                    String pname = this.currentScriptOrFn.getNextTempName();
                    defineSymbol(90, pname, false);
                    destructuring.put(pname, expr);
                } else {
                    boolean wasRest2 = false;
                    if (tt == 174) {
                        if (fnNode.hasRestParameter()) {
                            reportError("msg.parm.after.rest", this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg);
                        }
                        fnNode.setHasRestParameter(true);
                        wasRest2 = true;
                        consumeToken();
                    }
                    if (mustMatchToken(39, "msg.no.parm", true)) {
                        if (!wasRest2 && fnNode.hasRestParameter()) {
                            reportError("msg.parm.after.rest", this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg);
                        }
                        Name paramNameNode = createNameNode();
                        Comment jsdocNodeForName = getAndResetJsDoc();
                        if (jsdocNodeForName != null) {
                            paramNameNode.setJsDocNode(jsdocNodeForName);
                        }
                        fnNode.addParam(paramNameNode);
                        String paramName = this.ts.getString();
                        defineSymbol(90, paramName);
                        if (this.inUseStrictDirective) {
                            if ("eval".equals(paramName) || "arguments".equals(paramName)) {
                                reportError("msg.bad.id.strict", paramName);
                            }
                            if (paramNames.contains(paramName)) {
                                addError("msg.dup.param.strict", paramName);
                            }
                            paramNames.add(paramName);
                        }
                    } else {
                        fnNode.addParam(makeErrorNode());
                    }
                }
                if (!matchToken(92, true)) {
                    break;
                }
            }
        }
        if (destructuring != null) {
            Node destructuringNode = new Node(92);
            for (Map.Entry<String, Node> param : destructuring.entrySet()) {
                Node assign = createDestructuringAssignment(126, param.getValue(), createName(param.getKey()));
                destructuringNode.addChildToBack(assign);
            }
            fnNode.putProp(23, destructuringNode);
        }
        if (mustMatchToken(91, "msg.no.paren.after.parms", true)) {
            fnNode.setRp(this.ts.tokenBeg - fnNode.getPosition());
        }
    }

    private FunctionNode function(int type) throws IOException {
        return function(type, false);
    }

    private FunctionNode function(int type, boolean isGenerator) throws IOException {
        int syntheticType = type;
        int baseLineno = this.ts.lineno;
        int functionSourceStart = this.ts.tokenBeg;
        Name name = null;
        AstNode memberExprNode = null;
        if (matchToken(39, true)) {
            name = createNameNode(true, 39);
            if (this.inUseStrictDirective) {
                String id = name.getIdentifier();
                if ("eval".equals(id) || "arguments".equals(id)) {
                    reportError("msg.bad.id.strict", id);
                }
            }
            if (!matchToken(90, true)) {
                if (this.compilerEnv.isAllowMemberExprAsFunctionName()) {
                    name = null;
                    memberExprNode = memberExprTail(false, name);
                }
                mustMatchToken(90, "msg.no.paren.parms", true);
            }
        } else if (!matchToken(90, true)) {
            if (matchToken(23, true) && this.compilerEnv.getLanguageVersion() >= 200) {
                return function(type, true);
            }
            if (this.compilerEnv.isAllowMemberExprAsFunctionName()) {
                memberExprNode = memberExpr(false);
            }
            mustMatchToken(90, "msg.no.paren.parms", true);
        }
        int lpPos = this.currentToken == 90 ? this.ts.tokenBeg : -1;
        if (memberExprNode != null) {
            syntheticType = 2;
        }
        if (syntheticType != 2 && name != null && name.length() > 0) {
            defineSymbol(113, name.getIdentifier());
        }
        FunctionNode fnNode = new FunctionNode(functionSourceStart, name);
        fnNode.setFunctionType(type);
        if (isGenerator) {
            fnNode.setIsES6Generator();
        }
        if (lpPos != -1) {
            fnNode.setLp(lpPos - functionSourceStart);
        }
        fnNode.setJsDocNode(getAndResetJsDoc());
        PerFunctionVariables savedVars = new PerFunctionVariables(fnNode);
        try {
            parseFunctionParams(fnNode);
            fnNode.setBody(parseFunctionBody(type, fnNode));
            fnNode.setEncodedSourceBounds(functionSourceStart, this.ts.tokenEnd);
            fnNode.setLength(this.ts.tokenEnd - functionSourceStart);
            if (this.compilerEnv.isStrictMode() && !fnNode.getBody().hasConsistentReturnUsage()) {
                String msg = (name == null || name.length() <= 0) ? "msg.anon.no.return.value" : "msg.no.return.value";
                addStrictWarning(msg, name == null ? "" : name.getIdentifier());
            }
            if (memberExprNode != null) {
                Kit.codeBug();
                fnNode.setMemberExprNode(memberExprNode);
            }
            fnNode.setSourceName(this.sourceURI);
            fnNode.setBaseLineno(baseLineno);
            fnNode.setEndLineno(this.ts.lineno);
            if (this.compilerEnv.isIdeMode()) {
                fnNode.setParentScope(this.currentScope);
            }
            return fnNode;
        } finally {
            savedVars.restore();
        }
    }

    private AstNode arrowFunction(AstNode params) throws IOException {
        int baseLineno = this.ts.lineno;
        int functionSourceStart = params != null ? params.getPosition() : -1;
        FunctionNode fnNode = new FunctionNode(functionSourceStart);
        fnNode.setFunctionType(4);
        fnNode.setJsDocNode(getAndResetJsDoc());
        Map<String, Node> destructuring = new HashMap<>();
        Set<String> paramNames = new HashSet<>();
        PerFunctionVariables savedVars = new PerFunctionVariables(fnNode);
        try {
            if (params instanceof ParenthesizedExpression) {
                fnNode.setParens(0, params.getLength());
                if (params.getIntProp(29, 0) == 1) {
                    fnNode.putIntProp(29, 1);
                }
                AstNode p = ((ParenthesizedExpression) params).getExpression();
                if (!(p instanceof EmptyExpression)) {
                    arrowFunctionParams(fnNode, p, destructuring, paramNames);
                }
            } else {
                arrowFunctionParams(fnNode, params, destructuring, paramNames);
            }
            if (!destructuring.isEmpty()) {
                Node destructuringNode = new Node(92);
                for (Map.Entry<String, Node> param : destructuring.entrySet()) {
                    Node assign = createDestructuringAssignment(126, param.getValue(), createName(param.getKey()));
                    destructuringNode.addChildToBack(assign);
                }
                fnNode.putProp(23, destructuringNode);
            }
            fnNode.setBody(parseFunctionBody(4, fnNode));
            fnNode.setEncodedSourceBounds(functionSourceStart, this.ts.tokenEnd);
            fnNode.setLength(this.ts.tokenEnd - functionSourceStart);
            savedVars.restore();
            if (fnNode.isGenerator()) {
                reportError("msg.arrowfunction.generator");
                return makeErrorNode();
            }
            fnNode.setSourceName(this.sourceURI);
            fnNode.setBaseLineno(baseLineno);
            fnNode.setEndLineno(this.ts.lineno);
            return fnNode;
        } catch (Throwable th) {
            savedVars.restore();
            throw th;
        }
    }

    private void arrowFunctionParams(FunctionNode fnNode, AstNode params, Map<String, Node> destructuring, Set<String> paramNames) {
        if ((params instanceof ArrayLiteral) || (params instanceof ObjectLiteral)) {
            markDestructuring(params);
            fnNode.addParam(params);
            String pname = this.currentScriptOrFn.getNextTempName();
            defineSymbol(90, pname, false);
            destructuring.put(pname, params);
            return;
        }
        if ((params instanceof InfixExpression) && params.getType() == 92) {
            arrowFunctionParams(fnNode, ((InfixExpression) params).getLeft(), destructuring, paramNames);
            arrowFunctionParams(fnNode, ((InfixExpression) params).getRight(), destructuring, paramNames);
            return;
        }
        if (params instanceof Name) {
            fnNode.addParam(params);
            String paramName = ((Name) params).getIdentifier();
            defineSymbol(90, paramName);
            if (this.inUseStrictDirective) {
                if ("eval".equals(paramName) || "arguments".equals(paramName)) {
                    reportError("msg.bad.id.strict", paramName);
                }
                if (paramNames.contains(paramName)) {
                    addError("msg.dup.param.strict", paramName);
                }
                paramNames.add(paramName);
                return;
            }
            return;
        }
        reportError("msg.no.parm", params.getPosition(), params.getLength());
        fnNode.addParam(makeErrorNode());
    }

    private AstNode statements(AstNode parent) throws IOException {
        if (this.currentToken != 88 && !this.compilerEnv.isIdeMode()) {
            codeBug();
        }
        int pos = this.ts.tokenBeg;
        AstNode block = parent != null ? parent : new Block(pos);
        block.setLineno(this.ts.lineno);
        while (true) {
            int tt = peekToken();
            if (tt <= 0 || tt == 89) {
                break;
            }
            block.addChild(statement());
        }
        block.setLength(this.ts.tokenBeg - pos);
        return block;
    }

    private AstNode statements() throws IOException {
        return statements(null);
    }

    private static class ConditionData {
        AstNode condition;
        int lp;
        int rp;

        private ConditionData() {
            this.lp = -1;
            this.rp = -1;
        }
    }

    private ConditionData condition() throws IOException {
        ConditionData data = new ConditionData();
        if (mustMatchToken(90, "msg.no.paren.cond", true)) {
            data.lp = this.ts.tokenBeg;
        }
        data.condition = expr(false);
        if (mustMatchToken(91, "msg.no.paren.after.cond", true)) {
            data.rp = this.ts.tokenBeg;
        }
        if (data.condition instanceof Assignment) {
            addStrictWarning("msg.equal.as.assign", "", data.condition.getPosition(), data.condition.getLength());
        }
        return data;
    }

    private AstNode statement() throws IOException {
        int pos = this.ts.tokenBeg;
        try {
            AstNode pn = statementHelper();
            if (pn != null) {
                if (this.compilerEnv.isStrictMode() && !pn.hasSideEffects()) {
                    int beg = pn.getPosition();
                    int beg2 = Math.max(beg, lineBeginningFor(beg));
                    addStrictWarning(pn instanceof EmptyStatement ? "msg.extra.trailing.semi" : "msg.no.side.effects", "", beg2, nodeEnd(pn) - beg2);
                }
                int ntt = peekToken();
                if (ntt == 165 && pn.getLineno() == this.scannedComments.get(this.scannedComments.size() - 1).getLineno()) {
                    pn.setInlineComment(this.scannedComments.get(this.scannedComments.size() - 1));
                    consumeToken();
                }
                return pn;
            }
        } catch (ParserException e) {
        }
        while (true) {
            int tt = peekTokenOrEOL();
            consumeToken();
            switch (tt) {
                case -1:
                case 0:
                case 1:
                case 85:
                    return new EmptyStatement(pos, this.ts.tokenBeg - pos);
            }
        }
    }

    private AstNode statementHelper() throws IOException {
        AstNode pn;
        if (this.currentLabel != null && this.currentLabel.getStatement() != null) {
            this.currentLabel = null;
        }
        int tt = peekToken();
        int i = this.ts.tokenBeg;
        switch (tt) {
            case -1:
                consumeToken();
                return makeErrorNode();
            case 4:
            case 73:
                pn = returnOrYield(tt, false);
                break;
            case 39:
                pn = nameOrLabel();
                if (!(pn instanceof ExpressionStatement)) {
                    return pn;
                }
                break;
            case 50:
                pn = throwStatement();
                break;
            case 84:
                return tryStatement();
            case 85:
                consumeToken();
                int pos = this.ts.tokenBeg;
                AstNode pn2 = new EmptyStatement(pos, this.ts.tokenEnd - pos);
                pn2.setLineno(this.ts.lineno);
                return pn2;
            case 88:
                return block();
            case 113:
                consumeToken();
                return function(3);
            case 116:
                return ifStatement();
            case 118:
                return switchStatement();
            case 120:
                pn = defaultXmlNamespace();
                break;
            case 121:
                return whileLoop();
            case 122:
                return doLoop();
            case 123:
                return forLoop();
            case 124:
                pn = breakStatement();
                break;
            case 125:
                pn = continueStatement();
                break;
            case 126:
            case 158:
                consumeToken();
                int lineno = this.ts.lineno;
                pn = variables(this.currentToken, this.ts.tokenBeg, true);
                pn.setLineno(lineno);
                break;
            case 127:
                if (this.inUseStrictDirective) {
                    reportError("msg.no.with.strict");
                }
                return withStatement();
            case 157:
                pn = letStatement();
                if (!(pn instanceof VariableDeclaration) || peekToken() != 85) {
                    return pn;
                }
                break;
            case 164:
                consumeToken();
                pn = new KeywordLiteral(this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg, tt);
                pn.setLineno(this.ts.lineno);
                break;
            case 165:
                AstNode pn3 = this.scannedComments.get(this.scannedComments.size() - 1);
                return pn3;
            default:
                int lineno2 = this.ts.lineno;
                pn = new ExpressionStatement(expr(false), true ^ insideFunction());
                pn.setLineno(lineno2);
                break;
        }
        autoInsertSemicolon(pn);
        return pn;
    }

    private void autoInsertSemicolon(AstNode pn) throws IOException {
        int ttFlagged = peekFlaggedToken();
        int pos = pn.getPosition();
        switch (CLEAR_TI_MASK & ttFlagged) {
            case -1:
            case 0:
            case 89:
                warnMissingSemi(pos, Math.max(pos + 1, nodeEnd(pn)));
                break;
            case 85:
                consumeToken();
                pn.setLength(this.ts.tokenEnd - pos);
                break;
            default:
                if ((65536 & ttFlagged) == 0) {
                    reportError("msg.no.semi.stmt");
                    break;
                } else {
                    warnMissingSemi(pos, nodeEnd(pn));
                    break;
                }
        }
    }

    private IfStatement ifStatement() throws IOException {
        if (this.currentToken != 116) {
            codeBug();
        }
        consumeToken();
        int pos = this.ts.tokenBeg;
        int lineno = this.ts.lineno;
        int elsePos = -1;
        IfStatement pn = new IfStatement(pos);
        ConditionData data = condition();
        AstNode ifTrue = getNextStatementAfterInlineComments(pn);
        AstNode ifFalse = null;
        if (matchToken(117, true)) {
            int tt = peekToken();
            if (tt == 165) {
                pn.setElseKeyWordInlineComment(this.scannedComments.get(this.scannedComments.size() - 1));
                consumeToken();
            }
            elsePos = this.ts.tokenBeg - pos;
            ifFalse = statement();
        }
        int end = getNodeEnd(ifFalse != null ? ifFalse : ifTrue);
        pn.setLength(end - pos);
        pn.setCondition(data.condition);
        pn.setParens(data.lp - pos, data.rp - pos);
        pn.setThenPart(ifTrue);
        pn.setElsePart(ifFalse);
        pn.setElsePosition(elsePos);
        pn.setLineno(lineno);
        return pn;
    }

    private SwitchStatement switchStatement() throws IOException {
        if (this.currentToken != 118) {
            codeBug();
        }
        consumeToken();
        int pos = this.ts.tokenBeg;
        SwitchStatement pn = new SwitchStatement(pos);
        if (mustMatchToken(90, "msg.no.paren.switch", true)) {
            pn.setLp(this.ts.tokenBeg - pos);
        }
        pn.setLineno(this.ts.lineno);
        AstNode discriminant = expr(false);
        pn.setExpression(discriminant);
        enterSwitch(pn);
        try {
            if (mustMatchToken(91, "msg.no.paren.after.switch", true)) {
                pn.setRp(this.ts.tokenBeg - pos);
            }
            mustMatchToken(88, "msg.no.brace.switch", true);
            boolean hasDefault = false;
            while (true) {
                int tt = nextToken();
                int casePos = this.ts.tokenBeg;
                int caseLineno = this.ts.lineno;
                AstNode caseExpression = null;
                switch (tt) {
                    case 89:
                        pn.setLength(this.ts.tokenEnd - pos);
                        break;
                    case 119:
                        caseExpression = expr(false);
                        mustMatchToken(107, "msg.no.colon.case", true);
                        break;
                    case 120:
                        if (hasDefault) {
                            reportError("msg.double.switch.default");
                        }
                        hasDefault = true;
                        mustMatchToken(107, "msg.no.colon.case", true);
                        break;
                    case 165:
                        AstNode n = this.scannedComments.get(this.scannedComments.size() - 1);
                        pn.addChild(n);
                        continue;
                    default:
                        reportError("msg.bad.switch");
                        break;
                }
                SwitchCase caseNode = new SwitchCase(casePos);
                caseNode.setExpression(caseExpression);
                caseNode.setLength(this.ts.tokenEnd - pos);
                caseNode.setLineno(caseLineno);
                while (true) {
                    int tt2 = peekToken();
                    if (tt2 != 89 && tt2 != 119 && tt2 != 120 && tt2 != 0) {
                        if (tt2 == 165) {
                            Comment inlineComment = this.scannedComments.get(this.scannedComments.size() - 1);
                            if (caseNode.getInlineComment() == null && inlineComment.getLineno() == caseNode.getLineno()) {
                                caseNode.setInlineComment(inlineComment);
                            } else {
                                caseNode.addStatement(inlineComment);
                            }
                            consumeToken();
                        } else {
                            AstNode nextStmt = statement();
                            caseNode.addStatement(nextStmt);
                        }
                    }
                }
                pn.addCase(caseNode);
            }
            return pn;
        } finally {
            exitSwitch();
        }
    }

    private WhileLoop whileLoop() throws IOException {
        if (this.currentToken != 121) {
            codeBug();
        }
        consumeToken();
        int pos = this.ts.tokenBeg;
        WhileLoop pn = new WhileLoop(pos);
        pn.setLineno(this.ts.lineno);
        enterLoop(pn);
        try {
            ConditionData data = condition();
            pn.setCondition(data.condition);
            pn.setParens(data.lp - pos, data.rp - pos);
            AstNode body = getNextStatementAfterInlineComments(pn);
            pn.setLength(getNodeEnd(body) - pos);
            restoreRelativeLoopPosition(pn);
            pn.setBody(body);
            return pn;
        } finally {
            exitLoop();
        }
    }

    private DoLoop doLoop() throws IOException {
        if (this.currentToken != 122) {
            codeBug();
        }
        consumeToken();
        int pos = this.ts.tokenBeg;
        DoLoop pn = new DoLoop(pos);
        pn.setLineno(this.ts.lineno);
        enterLoop(pn);
        try {
            AstNode body = getNextStatementAfterInlineComments(pn);
            mustMatchToken(121, "msg.no.while.do", true);
            pn.setWhilePosition(this.ts.tokenBeg - pos);
            ConditionData data = condition();
            pn.setCondition(data.condition);
            pn.setParens(data.lp - pos, data.rp - pos);
            int end = getNodeEnd(body);
            restoreRelativeLoopPosition(pn);
            pn.setBody(body);
            exitLoop();
            if (matchToken(85, true)) {
                end = this.ts.tokenEnd;
            }
            pn.setLength(end - pos);
            return pn;
        } catch (Throwable th) {
            exitLoop();
            throw th;
        }
    }

    private int peekUntilNonComment(int tt) throws IOException {
        while (tt == 165) {
            consumeToken();
            tt = peekToken();
        }
        return tt;
    }

    private AstNode getNextStatementAfterInlineComments(AstNode pn) throws IOException {
        AstNode body = statement();
        if (165 == body.getType()) {
            body = statement();
            if (pn != null) {
                pn.setInlineComment(body);
            } else {
                body.setInlineComment(body);
            }
        }
        return body;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(19:(10:(5:9|10|11|12|(26:14|15|16|17|18|19|20|(3:125|126|127)|22|23|(4:25|26|27|28)(3:96|97|(5:108|(1:110)(2:123|124)|111|112|(2:114|115)(3:119|120|121))(3:104|105|106))|29|30|31|32|(3:84|85|86)(1:34)|(6:64|65|(3:67|68|(2:78|79))(1:81)|(1:72)|73|74)(3:37|38|39)|40|41|42|43|44|45|(1:47)|48|49)(1:132))(1:137)|40|41|42|43|44|45|(0)|48|49)|19|20|(0)|22|23|(0)(0)|29|30|31|32|(0)(0)|(0)|64|65|(0)(0)|(1:72)|73|74) */
    /* JADX WARN: Code restructure failed: missing block: B:82:0x0201, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:0x0207, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Removed duplicated region for block: B:125:0x0075 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0097  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0166  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x01e7  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0232  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x018d A[Catch: all -> 0x0201, TRY_LEAVE, TryCatch #0 {all -> 0x0201, blocks: (B:65:0x0184, B:67:0x018d), top: B:64:0x0184 }] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x01a3  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x0158 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:96:0x00b8 A[Catch: all -> 0x0217, TRY_ENTER, TRY_LEAVE, TryCatch #7 {all -> 0x0217, blocks: (B:20:0x006f, B:22:0x0083, B:96:0x00b8, B:108:0x00ee, B:111:0x0118, B:120:0x0140, B:124:0x0112), top: B:19:0x006f }] */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 4 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private org.mozilla.javascript.ast.Loop forLoop() throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 566
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.Parser.forLoop():org.mozilla.javascript.ast.Loop");
    }

    private AstNode forLoopInit(int tt) throws IOException {
        AstNode init;
        try {
            this.inForInit = true;
            if (tt == 85) {
                init = new EmptyExpression(this.ts.tokenBeg, 1);
                init.setLineno(this.ts.lineno);
            } else {
                if (tt != 126 && tt != 157) {
                    init = expr(false);
                }
                consumeToken();
                init = variables(tt, this.ts.tokenBeg, false);
            }
            return init;
        } finally {
            this.inForInit = false;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:32:0x0198  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x01b2  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x01c0  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x01c6 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:42:0x01b7  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private org.mozilla.javascript.ast.TryStatement tryStatement() throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 590
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.Parser.tryStatement():org.mozilla.javascript.ast.TryStatement");
    }

    private ThrowStatement throwStatement() throws IOException {
        if (this.currentToken != 50) {
            codeBug();
        }
        consumeToken();
        int pos = this.ts.tokenBeg;
        int lineno = this.ts.lineno;
        if (peekTokenOrEOL() == 1) {
            reportError("msg.bad.throw.eol");
        }
        AstNode expr = expr(false);
        ThrowStatement pn = new ThrowStatement(pos, expr);
        pn.setLineno(lineno);
        return pn;
    }

    private LabeledStatement matchJumpLabelName() throws IOException {
        LabeledStatement label = null;
        if (peekTokenOrEOL() == 39) {
            consumeToken();
            if (this.labelSet != null) {
                label = this.labelSet.get(this.ts.getString());
            }
            if (label == null) {
                reportError("msg.undef.label");
            }
        }
        return label;
    }

    private BreakStatement breakStatement() throws IOException {
        if (this.currentToken != 124) {
            codeBug();
        }
        consumeToken();
        int lineno = this.ts.lineno;
        int pos = this.ts.tokenBeg;
        int end = this.ts.tokenEnd;
        Name breakLabel = null;
        if (peekTokenOrEOL() == 39) {
            breakLabel = createNameNode();
            end = getNodeEnd(breakLabel);
        }
        LabeledStatement labels = matchJumpLabelName();
        Jump breakTarget = labels == null ? null : labels.getFirstLabel();
        if (breakTarget == null && breakLabel == null) {
            if (this.loopAndSwitchSet == null || this.loopAndSwitchSet.size() == 0) {
                reportError("msg.bad.break", pos, end - pos);
            } else {
                breakTarget = this.loopAndSwitchSet.get(this.loopAndSwitchSet.size() - 1);
            }
        }
        BreakStatement pn = new BreakStatement(pos, end - pos);
        pn.setBreakLabel(breakLabel);
        if (breakTarget != null) {
            pn.setBreakTarget(breakTarget);
        }
        pn.setLineno(lineno);
        return pn;
    }

    private ContinueStatement continueStatement() throws IOException {
        if (this.currentToken != 125) {
            codeBug();
        }
        consumeToken();
        int lineno = this.ts.lineno;
        int pos = this.ts.tokenBeg;
        int end = this.ts.tokenEnd;
        Name label = null;
        if (peekTokenOrEOL() == 39) {
            label = createNameNode();
            end = getNodeEnd(label);
        }
        LabeledStatement labels = matchJumpLabelName();
        Loop target = null;
        if (labels == null && label == null) {
            if (this.loopSet == null || this.loopSet.size() == 0) {
                reportError("msg.continue.outside");
            } else {
                Loop target2 = this.loopSet.get(this.loopSet.size() - 1);
                target = target2;
            }
        } else {
            if (labels == null || !(labels.getStatement() instanceof Loop)) {
                reportError("msg.continue.nonloop", pos, end - pos);
            }
            target = labels == null ? null : (Loop) labels.getStatement();
        }
        ContinueStatement pn = new ContinueStatement(pos, end - pos);
        if (target != null) {
            pn.setTarget(target);
        }
        pn.setLabel(label);
        pn.setLineno(lineno);
        return pn;
    }

    private WithStatement withStatement() throws IOException {
        if (this.currentToken != 127) {
            codeBug();
        }
        consumeToken();
        Comment withComment = getAndResetJsDoc();
        int lineno = this.ts.lineno;
        int pos = this.ts.tokenBeg;
        int lp = mustMatchToken(90, "msg.no.paren.with", true) ? this.ts.tokenBeg : -1;
        AstNode obj = expr(false);
        int rp = mustMatchToken(91, "msg.no.paren.after.with", true) ? this.ts.tokenBeg : -1;
        WithStatement pn = new WithStatement(pos);
        AstNode body = getNextStatementAfterInlineComments(pn);
        pn.setLength(getNodeEnd(body) - pos);
        pn.setJsDocNode(withComment);
        pn.setExpression(obj);
        pn.setStatement(body);
        pn.setParens(lp, rp);
        pn.setLineno(lineno);
        return pn;
    }

    private AstNode letStatement() throws IOException {
        AstNode pn;
        if (this.currentToken != 157) {
            codeBug();
        }
        consumeToken();
        int lineno = this.ts.lineno;
        int pos = this.ts.tokenBeg;
        if (peekToken() == 90) {
            pn = let(true, pos);
        } else {
            pn = variables(157, pos, true);
        }
        pn.setLineno(lineno);
        return pn;
    }

    private static final boolean nowAllSet(int before, int after, int mask) {
        return (before & mask) != mask && (after & mask) == mask;
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x004b, code lost:
    
        if (r11.compilerEnv.getLanguageVersion() < 200) goto L23;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private org.mozilla.javascript.ast.AstNode returnOrYield(int r12, boolean r13) throws java.io.IOException {
        /*
            r11 = this;
            boolean r0 = r11.insideFunction()
            java.lang.String r1 = "msg.bad.yield"
            r2 = 4
            if (r0 != 0) goto L12
            if (r12 != r2) goto Le
            java.lang.String r0 = "msg.bad.return"
            goto Lf
        Le:
            r0 = r1
        Lf:
            r11.reportError(r0)
        L12:
            r11.consumeToken()
            org.mozilla.javascript.TokenStream r0 = r11.ts
            int r0 = r0.lineno
            org.mozilla.javascript.TokenStream r3 = r11.ts
            int r3 = r3.tokenBeg
            org.mozilla.javascript.TokenStream r4 = r11.ts
            int r4 = r4.tokenEnd
            r5 = 0
            r6 = 73
            r7 = 200(0xc8, float:2.8E-43)
            if (r12 != r6) goto L3c
            org.mozilla.javascript.CompilerEnvirons r6 = r11.compilerEnv
            int r6 = r6.getLanguageVersion()
            if (r6 < r7) goto L3c
            int r6 = r11.peekToken()
            r8 = 23
            if (r6 != r8) goto L3c
            r5 = 1
            r11.consumeToken()
        L3c:
            r6 = 0
            int r8 = r11.peekTokenOrEOL()
            switch(r8) {
                case -1: goto L4e;
                case 0: goto L4e;
                case 1: goto L4e;
                case 73: goto L45;
                case 85: goto L4e;
                case 87: goto L4e;
                case 89: goto L4e;
                case 91: goto L4e;
                default: goto L44;
            }
        L44:
            goto L4f
        L45:
            org.mozilla.javascript.CompilerEnvirons r8 = r11.compilerEnv
            int r8 = r8.getLanguageVersion()
            if (r8 >= r7) goto L4f
            goto L58
        L4e:
            goto L58
        L4f:
            r7 = 0
            org.mozilla.javascript.ast.AstNode r6 = r11.expr(r7)
            int r4 = getNodeEnd(r6)
        L58:
            int r7 = r11.endFlags
            java.lang.String r8 = ""
            if (r12 != r2) goto L7e
            int r1 = r11.endFlags
            if (r6 != 0) goto L63
            r2 = 2
        L63:
            r1 = r1 | r2
            r11.endFlags = r1
            org.mozilla.javascript.ast.ReturnStatement r1 = new org.mozilla.javascript.ast.ReturnStatement
            int r2 = r4 - r3
            r1.<init>(r3, r2, r6)
            int r2 = r11.endFlags
            r9 = 6
            boolean r2 = nowAllSet(r7, r2, r9)
            if (r2 == 0) goto La2
            java.lang.String r2 = "msg.return.inconsistent"
            int r9 = r4 - r3
            r11.addStrictWarning(r2, r8, r3, r9)
            goto La2
        L7e:
            boolean r2 = r11.insideFunction()
            if (r2 != 0) goto L87
            r11.reportError(r1)
        L87:
            int r1 = r11.endFlags
            r1 = r1 | 8
            r11.endFlags = r1
            org.mozilla.javascript.ast.Yield r1 = new org.mozilla.javascript.ast.Yield
            int r2 = r4 - r3
            r1.<init>(r3, r2, r6, r5)
            r11.setRequiresActivation()
            r11.setIsGenerator()
            if (r13 != 0) goto La2
            org.mozilla.javascript.ast.ExpressionStatement r2 = new org.mozilla.javascript.ast.ExpressionStatement
            r2.<init>(r1)
            r1 = r2
        La2:
            boolean r2 = r11.insideFunction()
            if (r2 == 0) goto Ldc
            int r2 = r11.endFlags
            r9 = 12
            boolean r2 = nowAllSet(r7, r2, r9)
            if (r2 == 0) goto Ldc
            org.mozilla.javascript.ast.ScriptNode r2 = r11.currentScriptOrFn
            org.mozilla.javascript.ast.FunctionNode r2 = (org.mozilla.javascript.ast.FunctionNode) r2
            boolean r9 = r2.isES6Generator()
            if (r9 != 0) goto Ldc
            org.mozilla.javascript.ast.ScriptNode r9 = r11.currentScriptOrFn
            org.mozilla.javascript.ast.FunctionNode r9 = (org.mozilla.javascript.ast.FunctionNode) r9
            org.mozilla.javascript.ast.Name r9 = r9.getFunctionName()
            if (r9 == 0) goto Ld7
            int r10 = r9.length()
            if (r10 != 0) goto Lcd
            goto Ld7
        Lcd:
            java.lang.String r8 = "msg.generator.returns"
            java.lang.String r10 = r9.getIdentifier()
            r11.addError(r8, r10)
            goto Ldc
        Ld7:
            java.lang.String r10 = "msg.anon.generator.returns"
            r11.addError(r10, r8)
        Ldc:
            r1.setLineno(r0)
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.Parser.returnOrYield(int, boolean):org.mozilla.javascript.ast.AstNode");
    }

    private AstNode block() throws IOException {
        if (this.currentToken != 88) {
            codeBug();
        }
        consumeToken();
        int pos = this.ts.tokenBeg;
        Scope block = new Scope(pos);
        block.setLineno(this.ts.lineno);
        pushScope(block);
        try {
            statements(block);
            mustMatchToken(89, "msg.no.brace.block", true);
            block.setLength(this.ts.tokenEnd - pos);
            return block;
        } finally {
            popScope();
        }
    }

    private AstNode defaultXmlNamespace() throws IOException {
        if (this.currentToken != 120) {
            codeBug();
        }
        consumeToken();
        mustHaveXML();
        setRequiresActivation();
        int lineno = this.ts.lineno;
        int pos = this.ts.tokenBeg;
        if (!matchToken(39, true) || !"xml".equals(this.ts.getString())) {
            reportError("msg.bad.namespace");
        }
        if (!matchToken(39, true) || !"namespace".equals(this.ts.getString())) {
            reportError("msg.bad.namespace");
        }
        if (!matchToken(93, true)) {
            reportError("msg.bad.namespace");
        }
        AstNode e = expr(false);
        UnaryExpression dxmln = new UnaryExpression(pos, getNodeEnd(e) - pos);
        dxmln.setOperator(76);
        dxmln.setOperand(e);
        dxmln.setLineno(lineno);
        ExpressionStatement es = new ExpressionStatement((AstNode) dxmln, true);
        return es;
    }

    private void recordLabel(Label label, LabeledStatement bundle) throws IOException {
        if (peekToken() != 107) {
            codeBug();
        }
        consumeToken();
        String name = label.getName();
        if (this.labelSet == null) {
            this.labelSet = new HashMap();
        } else {
            LabeledStatement ls = this.labelSet.get(name);
            if (ls != null) {
                if (this.compilerEnv.isIdeMode()) {
                    Label dup = ls.getLabelByName(name);
                    reportError("msg.dup.label", dup.getAbsolutePosition(), dup.getLength());
                }
                reportError("msg.dup.label", label.getPosition(), label.getLength());
            }
        }
        bundle.addLabel(label);
        this.labelSet.put(name, bundle);
    }

    private AstNode nameOrLabel() throws IOException {
        if (this.currentToken != 39) {
            throw codeBug();
        }
        int pos = this.ts.tokenBeg;
        this.currentFlaggedToken |= TI_CHECK_LABEL;
        AstNode expr = expr(false);
        if (expr.getType() != 134) {
            AstNode n = new ExpressionStatement(expr, !insideFunction());
            n.lineno = expr.lineno;
            return n;
        }
        LabeledStatement bundle = new LabeledStatement(pos);
        recordLabel((Label) expr, bundle);
        bundle.setLineno(this.ts.lineno);
        AstNode stmt = null;
        while (true) {
            if (peekToken() != 39) {
                break;
            }
            this.currentFlaggedToken |= TI_CHECK_LABEL;
            AstNode expr2 = expr(false);
            if (expr2.getType() != 134) {
                stmt = new ExpressionStatement(expr2, !insideFunction());
                autoInsertSemicolon(stmt);
                break;
            }
            recordLabel((Label) expr2, bundle);
        }
        try {
            this.currentLabel = bundle;
            if (stmt == null) {
                stmt = statementHelper();
                int ntt = peekToken();
                if (ntt == 165 && stmt.getLineno() == this.scannedComments.get(this.scannedComments.size() - 1).getLineno()) {
                    stmt.setInlineComment(this.scannedComments.get(this.scannedComments.size() - 1));
                    consumeToken();
                }
            }
            bundle.setLength(stmt.getParent() == null ? getNodeEnd(stmt) - pos : getNodeEnd(stmt));
            bundle.setStatement(stmt);
            return bundle;
        } finally {
            this.currentLabel = null;
            for (Label lb : bundle.getLabels()) {
                this.labelSet.remove(lb.getName());
            }
        }
    }

    private VariableDeclaration variables(int declType, int pos, boolean isStatement) throws IOException {
        int end;
        VariableDeclaration pn = new VariableDeclaration(pos);
        pn.setType(declType);
        pn.setLineno(this.ts.lineno);
        Comment varjsdocNode = getAndResetJsDoc();
        if (varjsdocNode != null) {
            pn.setJsDocNode(varjsdocNode);
        }
        do {
            AstNode destructuring = null;
            Name name = null;
            int tt = peekToken();
            int kidPos = this.ts.tokenBeg;
            end = this.ts.tokenEnd;
            if (tt != 86 && tt != 88) {
                mustMatchToken(39, "msg.bad.var", true);
                name = createNameNode();
                name.setLineno(this.ts.getLineno());
                if (this.inUseStrictDirective) {
                    String id = this.ts.getString();
                    if ("eval".equals(id) || "arguments".equals(this.ts.getString())) {
                        reportError("msg.bad.id.strict", id);
                    }
                }
                defineSymbol(declType, this.ts.getString(), this.inForInit);
            } else {
                destructuring = destructuringPrimaryExpr();
                end = getNodeEnd(destructuring);
                if (!(destructuring instanceof DestructuringForm)) {
                    reportError("msg.bad.assign.left", kidPos, end - kidPos);
                }
                markDestructuring(destructuring);
            }
            int lineno = this.ts.lineno;
            Comment jsdocNode = getAndResetJsDoc();
            AstNode init = null;
            if (matchToken(93, true)) {
                init = assignExpr();
                end = getNodeEnd(init);
            }
            VariableInitializer vi = new VariableInitializer(kidPos, end - kidPos);
            if (destructuring != null) {
                if (init == null && !this.inForInit) {
                    reportError("msg.destruct.assign.no.init");
                }
                vi.setTarget(destructuring);
            } else {
                vi.setTarget(name);
            }
            vi.setInitializer(init);
            vi.setType(declType);
            vi.setJsDocNode(jsdocNode);
            vi.setLineno(lineno);
            pn.addVariable(vi);
        } while (matchToken(92, true));
        pn.setLength(end - pos);
        pn.setIsStatement(isStatement);
        return pn;
    }

    private AstNode let(boolean isStatement, int pos) throws IOException {
        LetNode pn = new LetNode(pos);
        pn.setLineno(this.ts.lineno);
        boolean z = true;
        if (mustMatchToken(90, "msg.no.paren.after.let", true)) {
            pn.setLp(this.ts.tokenBeg - pos);
        }
        pushScope(pn);
        try {
            VariableDeclaration vars = variables(157, this.ts.tokenBeg, isStatement);
            pn.setVariables(vars);
            if (mustMatchToken(91, "msg.no.paren.let", true)) {
                pn.setRp(this.ts.tokenBeg - pos);
            }
            if (isStatement && peekToken() == 88) {
                consumeToken();
                int beg = this.ts.tokenBeg;
                AstNode stmt = statements();
                mustMatchToken(89, "msg.no.curly.let", true);
                stmt.setLength(this.ts.tokenEnd - beg);
                pn.setLength(this.ts.tokenEnd - pos);
                pn.setBody(stmt);
                pn.setType(157);
            } else {
                AstNode expr = expr(false);
                pn.setLength(getNodeEnd(expr) - pos);
                pn.setBody(expr);
                if (isStatement) {
                    if (insideFunction()) {
                        z = false;
                    }
                    ExpressionStatement es = new ExpressionStatement(pn, z);
                    es.setLineno(pn.getLineno());
                    return es;
                }
            }
            return pn;
        } finally {
            popScope();
        }
    }

    void defineSymbol(int declType, String name) {
        defineSymbol(declType, name, false);
    }

    void defineSymbol(int declType, String name, boolean ignoreNotInBlock) {
        if (name == null) {
            if (this.compilerEnv.isIdeMode()) {
                return;
            } else {
                codeBug();
            }
        }
        Scope definingScope = this.currentScope.getDefiningScope(name);
        org.mozilla.javascript.ast.Symbol symbol = definingScope != null ? definingScope.getSymbol(name) : null;
        int symDeclType = symbol != null ? symbol.getDeclType() : -1;
        String str = "msg.var.redecl";
        if (symbol != null && (symDeclType == 158 || declType == 158 || (definingScope == this.currentScope && symDeclType == 157))) {
            if (symDeclType == 158) {
                str = "msg.const.redecl";
            } else if (symDeclType == 157) {
                str = "msg.let.redecl";
            } else if (symDeclType != 126) {
                str = symDeclType == 113 ? "msg.fn.redecl" : "msg.parm.redecl";
            }
            addError(str, name);
            return;
        }
        switch (declType) {
            case 90:
                if (symbol != null) {
                    addWarning("msg.dup.parms", name);
                }
                this.currentScriptOrFn.putSymbol(new org.mozilla.javascript.ast.Symbol(declType, name));
                return;
            case 113:
            case 126:
            case 158:
                if (symbol != null) {
                    if (symDeclType == 126) {
                        addStrictWarning("msg.var.redecl", name);
                        return;
                    } else {
                        if (symDeclType == 90) {
                            addStrictWarning("msg.var.hides.arg", name);
                            return;
                        }
                        return;
                    }
                }
                this.currentScriptOrFn.putSymbol(new org.mozilla.javascript.ast.Symbol(declType, name));
                return;
            case 157:
                if (!ignoreNotInBlock && (this.currentScope.getType() == 116 || (this.currentScope instanceof Loop))) {
                    addError("msg.let.decl.not.in.block");
                    return;
                } else {
                    this.currentScope.putSymbol(new org.mozilla.javascript.ast.Symbol(declType, name));
                    return;
                }
            default:
                throw codeBug();
        }
    }

    private AstNode expr(boolean allowTrailingComma) throws IOException {
        AstNode pn = assignExpr();
        int pos = pn.getPosition();
        while (matchToken(92, true)) {
            int opPos = this.ts.tokenBeg;
            if (this.compilerEnv.isStrictMode() && !pn.hasSideEffects()) {
                addStrictWarning("msg.no.side.effects", "", pos, nodeEnd(pn) - pos);
            }
            if (peekToken() == 73) {
                reportError("msg.yield.parenthesized");
            }
            if (allowTrailingComma && peekToken() == 91) {
                pn.putIntProp(29, 1);
                return pn;
            }
            pn = new InfixExpression(92, pn, assignExpr(), opPos);
        }
        return pn;
    }

    private AstNode assignExpr() throws IOException {
        int tt = peekToken();
        if (tt == 73) {
            return returnOrYield(tt, true);
        }
        AstNode pn = condExpr();
        boolean hasEOL = false;
        int tt2 = peekTokenOrEOL();
        if (tt2 == 1) {
            hasEOL = true;
            tt2 = peekToken();
        }
        if (93 > tt2 || tt2 > 105) {
            if (tt2 == 85) {
                if (this.currentJsDocComment != null) {
                    pn.setJsDocNode(getAndResetJsDoc());
                    return pn;
                }
                return pn;
            }
            if (!hasEOL && tt2 == 168) {
                consumeToken();
                return arrowFunction(pn);
            }
            return pn;
        }
        if (this.inDestructuringAssignment) {
            reportError("msg.destruct.default.vals");
        }
        consumeToken();
        Comment jsdocNode = getAndResetJsDoc();
        markDestructuring(pn);
        int opPos = this.ts.tokenBeg;
        AstNode pn2 = new Assignment(tt2, pn, assignExpr(), opPos);
        if (jsdocNode == null) {
            return pn2;
        }
        pn2.setJsDocNode(jsdocNode);
        return pn2;
    }

    private AstNode condExpr() throws IOException {
        AstNode pn = orExpr();
        if (matchToken(106, true)) {
            int line = this.ts.lineno;
            int qmarkPos = this.ts.tokenBeg;
            boolean wasInForInit = this.inForInit;
            this.inForInit = false;
            try {
                AstNode ifTrue = assignExpr();
                this.inForInit = wasInForInit;
                int colonPos = mustMatchToken(107, "msg.no.colon.cond", true) ? this.ts.tokenBeg : -1;
                AstNode ifFalse = assignExpr();
                int beg = pn.getPosition();
                int len = getNodeEnd(ifFalse) - beg;
                ConditionalExpression ce = new ConditionalExpression(beg, len);
                ce.setLineno(line);
                ce.setTestExpression(pn);
                ce.setTrueExpression(ifTrue);
                ce.setFalseExpression(ifFalse);
                ce.setQuestionMarkPosition(qmarkPos - beg);
                ce.setColonPosition(colonPos - beg);
                return ce;
            } catch (Throwable th) {
                this.inForInit = wasInForInit;
                throw th;
            }
        }
        return pn;
    }

    private AstNode orExpr() throws IOException {
        AstNode pn = andExpr();
        if (matchToken(108, true)) {
            int opPos = this.ts.tokenBeg;
            return new InfixExpression(108, pn, orExpr(), opPos);
        }
        return pn;
    }

    private AstNode andExpr() throws IOException {
        AstNode pn = bitOrExpr();
        if (matchToken(109, true)) {
            int opPos = this.ts.tokenBeg;
            return new InfixExpression(109, pn, andExpr(), opPos);
        }
        return pn;
    }

    private AstNode bitOrExpr() throws IOException {
        AstNode pn = bitXorExpr();
        while (matchToken(9, true)) {
            int opPos = this.ts.tokenBeg;
            pn = new InfixExpression(9, pn, bitXorExpr(), opPos);
        }
        return pn;
    }

    private AstNode bitXorExpr() throws IOException {
        AstNode pn = bitAndExpr();
        while (matchToken(10, true)) {
            int opPos = this.ts.tokenBeg;
            pn = new InfixExpression(10, pn, bitAndExpr(), opPos);
        }
        return pn;
    }

    private AstNode bitAndExpr() throws IOException {
        AstNode pn = eqExpr();
        while (matchToken(11, true)) {
            int opPos = this.ts.tokenBeg;
            pn = new InfixExpression(11, pn, eqExpr(), opPos);
        }
        return pn;
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Failed to find switch 'out' block (already processed)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.calcSwitchOut(SwitchRegionMaker.java:202)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:61)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeEndlessLoop(LoopRegionMaker.java:281)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:64)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    private org.mozilla.javascript.ast.AstNode eqExpr() throws java.io.IOException {
        /*
            r6 = this;
            org.mozilla.javascript.ast.AstNode r0 = r6.relExpr()
        L4:
            int r1 = r6.peekToken()
            org.mozilla.javascript.TokenStream r2 = r6.ts
            int r2 = r2.tokenBeg
            switch(r1) {
                case 12: goto L10;
                case 13: goto L10;
                case 46: goto L10;
                case 47: goto L10;
                default: goto Lf;
            }
        Lf:
            goto L36
        L10:
            r6.consumeToken()
            r3 = r1
            org.mozilla.javascript.CompilerEnvirons r4 = r6.compilerEnv
            int r4 = r4.getLanguageVersion()
            r5 = 120(0x78, float:1.68E-43)
            if (r4 != r5) goto L2b
            r4 = 12
            if (r1 != r4) goto L25
            r3 = 46
            goto L2b
        L25:
            r4 = 13
            if (r1 != r4) goto L2b
            r3 = 47
        L2b:
            org.mozilla.javascript.ast.InfixExpression r4 = new org.mozilla.javascript.ast.InfixExpression
            org.mozilla.javascript.ast.AstNode r5 = r6.relExpr()
            r4.<init>(r3, r0, r5, r2)
            r0 = r4
            goto L4
        L36:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.Parser.eqExpr():org.mozilla.javascript.ast.AstNode");
    }

    private AstNode relExpr() throws IOException {
        AstNode pn = shiftExpr();
        while (true) {
            int tt = peekToken();
            int opPos = this.ts.tokenBeg;
            switch (tt) {
                case 14:
                case 15:
                case 16:
                case 17:
                case 53:
                    break;
                case 52:
                    if (!this.inForInit) {
                        break;
                    } else {
                        break;
                    }
            }
            consumeToken();
            pn = new InfixExpression(tt, pn, shiftExpr(), opPos);
        }
        return pn;
    }

    private AstNode shiftExpr() throws IOException {
        AstNode pn = addExpr();
        while (true) {
            int tt = peekToken();
            int opPos = this.ts.tokenBeg;
            switch (tt) {
                case 18:
                case 19:
                case 20:
                    consumeToken();
                    pn = new InfixExpression(tt, pn, addExpr(), opPos);
                default:
                    return pn;
            }
        }
    }

    private AstNode addExpr() throws IOException {
        AstNode pn = mulExpr();
        while (true) {
            int tt = peekToken();
            int opPos = this.ts.tokenBeg;
            if (tt == 21 || tt == 22) {
                consumeToken();
                pn = new InfixExpression(tt, pn, mulExpr(), opPos);
            } else {
                return pn;
            }
        }
    }

    private AstNode mulExpr() throws IOException {
        AstNode pn = expExpr();
        while (true) {
            int tt = peekToken();
            int opPos = this.ts.tokenBeg;
            switch (tt) {
                case 23:
                case 24:
                case 25:
                    consumeToken();
                    pn = new InfixExpression(tt, pn, expExpr(), opPos);
                default:
                    return pn;
            }
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Failed to find switch 'out' block (already processed)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.calcSwitchOut(SwitchRegionMaker.java:202)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.process(SwitchRegionMaker.java:61)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:115)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeEndlessLoop(LoopRegionMaker.java:281)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:64)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    private org.mozilla.javascript.ast.AstNode expExpr() throws java.io.IOException {
        /*
            r5 = this;
            org.mozilla.javascript.ast.AstNode r0 = r5.unaryExpr()
        L4:
            int r1 = r5.peekToken()
            org.mozilla.javascript.TokenStream r2 = r5.ts
            int r2 = r2.tokenBeg
            switch(r1) {
                case 75: goto L10;
                default: goto Lf;
            }
        Lf:
            goto L35
        L10:
            boolean r3 = r0 instanceof org.mozilla.javascript.ast.UnaryExpression
            if (r3 == 0) goto L27
        L15:
            int r3 = r0.getType()
            java.lang.String r3 = org.mozilla.javascript.ast.AstNode.operatorToString(r3)
            java.lang.String r4 = "msg.no.unary.expr.on.left.exp"
            r5.reportError(r4, r3)
            org.mozilla.javascript.ast.ErrorNode r3 = r5.makeErrorNode()
            return r3
        L27:
            r5.consumeToken()
            org.mozilla.javascript.ast.InfixExpression r3 = new org.mozilla.javascript.ast.InfixExpression
            org.mozilla.javascript.ast.AstNode r4 = r5.expExpr()
            r3.<init>(r1, r0, r4, r2)
            r0 = r3
            goto L4
        L35:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.Parser.expExpr():org.mozilla.javascript.ast.AstNode");
    }

    private AstNode unaryExpr() throws IOException {
        int tt = peekToken();
        if (tt == 165) {
            consumeToken();
            tt = peekUntilNonComment(tt);
        }
        int line = this.ts.lineno;
        switch (tt) {
            case -1:
                consumeToken();
                return makeErrorNode();
            case 14:
                if (this.compilerEnv.isXmlAvailable()) {
                    consumeToken();
                    return memberExprTail(true, xmlInitializer());
                }
                break;
            case 21:
                consumeToken();
                AstNode node = new UnaryExpression(28, this.ts.tokenBeg, unaryExpr());
                node.setLineno(line);
                return node;
            case 22:
                consumeToken();
                AstNode node2 = new UnaryExpression(29, this.ts.tokenBeg, unaryExpr());
                node2.setLineno(line);
                return node2;
            case 26:
            case 27:
            case 32:
            case 130:
                consumeToken();
                AstNode node3 = new UnaryExpression(tt, this.ts.tokenBeg, unaryExpr());
                node3.setLineno(line);
                return node3;
            case 31:
                consumeToken();
                AstNode node4 = new UnaryExpression(tt, this.ts.tokenBeg, unaryExpr());
                node4.setLineno(line);
                return node4;
            case 110:
            case 111:
                consumeToken();
                UpdateExpression expr = new UpdateExpression(tt, this.ts.tokenBeg, memberExpr(true));
                expr.setLineno(line);
                checkBadIncDec(expr);
                return expr;
        }
        AstNode pn = memberExpr(true);
        int tt2 = peekTokenOrEOL();
        if (tt2 != 110 && tt2 != 111) {
            return pn;
        }
        consumeToken();
        UpdateExpression uexpr = new UpdateExpression(tt2, this.ts.tokenBeg, pn, true);
        uexpr.setLineno(line);
        checkBadIncDec(uexpr);
        return uexpr;
    }

    private AstNode xmlInitializer() throws IOException {
        if (this.currentToken != 14) {
            codeBug();
        }
        int pos = this.ts.tokenBeg;
        int tt = this.ts.getFirstXMLToken();
        if (tt != 149 && tt != 152) {
            reportError("msg.syntax");
            return makeErrorNode();
        }
        XmlLiteral pn = new XmlLiteral(pos);
        pn.setLineno(this.ts.lineno);
        while (true) {
            switch (tt) {
                case 149:
                    pn.addFragment(new XmlString(this.ts.tokenBeg, this.ts.getString()));
                    mustMatchToken(88, "msg.syntax", true);
                    int beg = this.ts.tokenBeg;
                    AstNode expr = peekToken() == 89 ? new EmptyExpression(beg, this.ts.tokenEnd - beg) : expr(false);
                    mustMatchToken(89, "msg.syntax", true);
                    XmlExpression xexpr = new XmlExpression(beg, expr);
                    xexpr.setIsXmlAttribute(this.ts.isXMLAttribute());
                    xexpr.setLength(this.ts.tokenEnd - beg);
                    pn.addFragment(xexpr);
                    tt = this.ts.getNextXMLToken();
                case 152:
                    pn.addFragment(new XmlString(this.ts.tokenBeg, this.ts.getString()));
                    return pn;
                default:
                    reportError("msg.syntax");
                    return makeErrorNode();
            }
        }
    }

    private List<AstNode> argumentList() throws IOException {
        if (matchToken(91, true)) {
            return null;
        }
        List<AstNode> result = new ArrayList<>();
        boolean wasInForInit = this.inForInit;
        this.inForInit = false;
        do {
            try {
                if (peekToken() == 91) {
                    break;
                }
                if (peekToken() == 73) {
                    reportError("msg.yield.parenthesized");
                }
                AstNode en = assignExpr();
                if (peekToken() == 123) {
                    try {
                        result.add(generatorExpression(en, 0, true));
                    } catch (IOException e) {
                    }
                } else {
                    result.add(en);
                }
            } catch (Throwable th) {
                this.inForInit = wasInForInit;
                throw th;
            }
        } while (matchToken(92, true));
        this.inForInit = wasInForInit;
        mustMatchToken(91, "msg.no.paren.arg", true);
        return result;
    }

    private AstNode memberExpr(boolean allowCallSyntax) throws IOException {
        AstNode pn;
        int tt = peekToken();
        int lineno = this.ts.lineno;
        if (tt != 30) {
            pn = primaryExpr();
        } else {
            consumeToken();
            int pos = this.ts.tokenBeg;
            NewExpression nx = new NewExpression(pos);
            AstNode target = memberExpr(false);
            int end = getNodeEnd(target);
            nx.setTarget(target);
            if (matchToken(90, true)) {
                int lp = this.ts.tokenBeg;
                List<AstNode> args = argumentList();
                if (args != null && args.size() > 65536) {
                    reportError("msg.too.many.constructor.args");
                }
                int rp = this.ts.tokenBeg;
                end = this.ts.tokenEnd;
                if (args != null) {
                    nx.setArguments(args);
                }
                nx.setParens(lp - pos, rp - pos);
            }
            if (matchToken(88, true)) {
                ObjectLiteral initializer = objectLiteral();
                end = getNodeEnd(initializer);
                nx.setInitializer(initializer);
            }
            nx.setLength(end - pos);
            pn = nx;
        }
        pn.setLineno(lineno);
        AstNode tail = memberExprTail(allowCallSyntax, pn);
        return tail;
    }

    private AstNode memberExprTail(boolean allowCallSyntax, AstNode pn) throws IOException {
        if (pn == null) {
            codeBug();
        }
        int pos = pn.getPosition();
        while (true) {
            int tt = peekToken();
            switch (tt) {
                case 86:
                    consumeToken();
                    int lb = this.ts.tokenBeg;
                    int rb = -1;
                    int lineno = this.ts.lineno;
                    AstNode expr = expr(false);
                    int end = getNodeEnd(expr);
                    if (mustMatchToken(87, "msg.no.bracket.index", true)) {
                        rb = this.ts.tokenBeg;
                        end = this.ts.tokenEnd;
                    }
                    ElementGet g = new ElementGet(pos, end - pos);
                    g.setTarget(pn);
                    g.setElement(expr);
                    g.setParens(lb, rb);
                    g.setLineno(lineno);
                    pn = g;
                    break;
                case 90:
                    if (!allowCallSyntax) {
                        break;
                    } else {
                        int lineno2 = this.ts.lineno;
                        consumeToken();
                        checkCallRequiresActivation(pn);
                        FunctionCall f = new FunctionCall(pos);
                        f.setTarget(pn);
                        f.setLineno(lineno2);
                        f.setLp(this.ts.tokenBeg - pos);
                        List<AstNode> args = argumentList();
                        if (args != null && args.size() > 65536) {
                            reportError("msg.too.many.function.args");
                        }
                        f.setArguments(args);
                        f.setRp(this.ts.tokenBeg - pos);
                        f.setLength(this.ts.tokenEnd - pos);
                        pn = f;
                        break;
                    }
                case 112:
                case 147:
                    int lineno3 = this.ts.lineno;
                    pn = propertyAccess(tt, pn);
                    pn.setLineno(lineno3);
                    break;
                case 150:
                    consumeToken();
                    int opPos = this.ts.tokenBeg;
                    int rp = -1;
                    int lineno4 = this.ts.lineno;
                    mustHaveXML();
                    setRequiresActivation();
                    AstNode filter = expr(false);
                    int end2 = getNodeEnd(filter);
                    if (mustMatchToken(91, "msg.no.paren", true)) {
                        rp = this.ts.tokenBeg;
                        end2 = this.ts.tokenEnd;
                    }
                    XmlDotQuery q = new XmlDotQuery(pos, end2 - pos);
                    q.setLeft(pn);
                    q.setRight(filter);
                    q.setOperatorPosition(opPos);
                    q.setRp(rp - pos);
                    q.setLineno(lineno4);
                    pn = q;
                    break;
                case 165:
                    int currentFlagTOken = this.currentFlaggedToken;
                    peekUntilNonComment(tt);
                    this.currentFlaggedToken = (65536 & this.currentFlaggedToken) != 0 ? this.currentFlaggedToken : currentFlagTOken;
                    break;
                case 170:
                    consumeToken();
                    pn = taggedTemplateLiteral(pn);
                    break;
            }
        }
        return pn;
    }

    private AstNode taggedTemplateLiteral(AstNode pn) throws IOException {
        AstNode templateLiteral = templateLiteral(true);
        TaggedTemplateLiteral tagged = new TaggedTemplateLiteral();
        tagged.setTarget(pn);
        tagged.setTemplateLiteral(templateLiteral);
        return tagged;
    }

    private AstNode propertyAccess(int tt, AstNode pn) throws IOException {
        AstNode ref;
        String name;
        if (pn == null) {
            codeBug();
        }
        int memberTypeFlags = 0;
        int lineno = this.ts.lineno;
        int dotPos = this.ts.tokenBeg;
        consumeToken();
        if (tt == 147) {
            mustHaveXML();
            memberTypeFlags = 4;
        }
        if (!this.compilerEnv.isXmlAvailable()) {
            int maybeName = nextToken();
            if (maybeName != 39 && (!this.compilerEnv.isReservedKeywordAsIdentifier() || !TokenStream.isKeyword(this.ts.getString(), this.compilerEnv.getLanguageVersion(), this.inUseStrictDirective))) {
                reportError("msg.no.name.after.dot");
            }
            Name name2 = createNameNode(true, 33);
            PropertyGet pg = new PropertyGet(pn, name2, dotPos);
            pg.setLineno(lineno);
            return pg;
        }
        int token = nextToken();
        switch (token) {
            case 23:
                saveNameTokenData(this.ts.tokenBeg, "*", this.ts.lineno);
                ref = propertyName(-1, memberTypeFlags);
                break;
            case 39:
                ref = propertyName(-1, memberTypeFlags);
                break;
            case 50:
                saveNameTokenData(this.ts.tokenBeg, "throw", this.ts.lineno);
                ref = propertyName(-1, memberTypeFlags);
                break;
            case 131:
                String name3 = this.ts.getString();
                saveNameTokenData(this.ts.tokenBeg, name3, this.ts.lineno);
                ref = propertyName(-1, memberTypeFlags);
                break;
            case 151:
                ref = attributeAccess();
                break;
            default:
                if (this.compilerEnv.isReservedKeywordAsIdentifier() && (name = Token.keywordToName(token)) != null) {
                    saveNameTokenData(this.ts.tokenBeg, name, this.ts.lineno);
                    ref = propertyName(-1, memberTypeFlags);
                    break;
                } else {
                    reportError("msg.no.name.after.dot");
                    return makeErrorNode();
                }
        }
        boolean xml = ref instanceof XmlRef;
        InfixExpression result = xml ? new XmlMemberGet() : new PropertyGet();
        if (xml && tt == 112) {
            result.setType(112);
        }
        int pos = pn.getPosition();
        result.setPosition(pos);
        result.setLength(getNodeEnd(ref) - pos);
        result.setOperatorPosition(dotPos - pos);
        result.setLineno(pn.getLineno());
        result.setLeft(pn);
        result.setRight(ref);
        return result;
    }

    private AstNode attributeAccess() throws IOException {
        int tt = nextToken();
        int atPos = this.ts.tokenBeg;
        switch (tt) {
            case 23:
                saveNameTokenData(this.ts.tokenBeg, "*", this.ts.lineno);
                return propertyName(atPos, 0);
            case 39:
                return propertyName(atPos, 0);
            case 86:
                return xmlElemRef(atPos, null, -1);
            default:
                reportError("msg.no.name.after.xmlAttr");
                return makeErrorNode();
        }
    }

    private AstNode propertyName(int atPos, int memberTypeFlags) throws IOException {
        int pos = atPos != -1 ? atPos : this.ts.tokenBeg;
        int lineno = this.ts.lineno;
        int colonPos = -1;
        Name name = createNameNode(true, this.currentToken);
        Name ns = null;
        if (matchToken(148, true)) {
            ns = name;
            colonPos = this.ts.tokenBeg;
            switch (nextToken()) {
                case 23:
                    saveNameTokenData(this.ts.tokenBeg, "*", this.ts.lineno);
                    name = createNameNode(false, -1);
                    break;
                case 39:
                    name = createNameNode();
                    break;
                case 86:
                    return xmlElemRef(atPos, ns, colonPos);
                default:
                    reportError("msg.no.name.after.coloncolon");
                    return makeErrorNode();
            }
        }
        if (ns == null && memberTypeFlags == 0 && atPos == -1) {
            return name;
        }
        XmlPropRef ref = new XmlPropRef(pos, getNodeEnd(name) - pos);
        ref.setAtPos(atPos);
        ref.setNamespace(ns);
        ref.setColonPos(colonPos);
        ref.setPropName(name);
        ref.setLineno(lineno);
        return ref;
    }

    private XmlElemRef xmlElemRef(int atPos, Name namespace, int colonPos) throws IOException {
        int lb = this.ts.tokenBeg;
        int rb = -1;
        int pos = atPos != -1 ? atPos : lb;
        AstNode expr = expr(false);
        int end = getNodeEnd(expr);
        if (mustMatchToken(87, "msg.no.bracket.index", true)) {
            rb = this.ts.tokenBeg;
            end = this.ts.tokenEnd;
        }
        XmlElemRef ref = new XmlElemRef(pos, end - pos);
        ref.setNamespace(namespace);
        ref.setColonPos(colonPos);
        ref.setAtPos(atPos);
        ref.setExpression(expr);
        ref.setBrackets(lb, rb);
        return ref;
    }

    private AstNode destructuringPrimaryExpr() throws IOException, ParserException {
        try {
            this.inDestructuringAssignment = true;
            return primaryExpr();
        } finally {
            this.inDestructuringAssignment = false;
        }
    }

    private AstNode primaryExpr() throws IOException {
        int ttFlagged = peekFlaggedToken();
        int tt = CLEAR_TI_MASK & ttFlagged;
        switch (tt) {
            case -1:
                consumeToken();
                break;
            case 0:
                consumeToken();
                reportError("msg.unexpected.eof");
                break;
            case 24:
            case 103:
                consumeToken();
                this.ts.readRegExp(tt);
                int pos = this.ts.tokenBeg;
                int end = this.ts.tokenEnd;
                RegExpLiteral re = new RegExpLiteral(pos, end - pos);
                re.setValue(this.ts.getString());
                re.setFlags(this.ts.readAndClearRegExpFlags());
                return re;
            case 39:
                consumeToken();
                return name(ttFlagged, tt);
            case 40:
            case 83:
                consumeToken();
                return createNumericLiteral(tt, false);
            case 41:
                consumeToken();
                return createStringLiteral();
            case 42:
            case 43:
            case 44:
            case 45:
                consumeToken();
                int pos2 = this.ts.tokenBeg;
                int end2 = this.ts.tokenEnd;
                return new KeywordLiteral(pos2, end2 - pos2, tt);
            case 86:
                consumeToken();
                return arrayLiteral();
            case 88:
                consumeToken();
                return objectLiteral();
            case 90:
                consumeToken();
                return parenExpr();
            case 113:
                consumeToken();
                return function(2);
            case 131:
                consumeToken();
                reportError("msg.reserved.id", this.ts.getString());
                break;
            case 151:
                consumeToken();
                mustHaveXML();
                return attributeAccess();
            case 157:
                consumeToken();
                return let(false, this.ts.tokenBeg);
            case 170:
                consumeToken();
                return templateLiteral(false);
            default:
                consumeToken();
                reportError("msg.syntax");
                break;
        }
        consumeToken();
        return makeErrorNode();
    }

    private AstNode parenExpr() throws IOException {
        boolean wasInForInit = this.inForInit;
        this.inForInit = false;
        try {
            Comment jsdocNode = getAndResetJsDoc();
            int lineno = this.ts.lineno;
            int begin = this.ts.tokenBeg;
            AstNode e = peekToken() == 91 ? new EmptyExpression(begin) : expr(true);
            if (peekToken() == 123) {
                return generatorExpression(e, begin);
            }
            mustMatchToken(91, "msg.no.paren", true);
            int length = this.ts.tokenEnd - begin;
            boolean hasTrailingComma = e.getIntProp(29, 0) == 1;
            if ((hasTrailingComma || e.getType() == 132) && peekToken() != 168) {
                reportError("msg.syntax");
                return makeErrorNode();
            }
            ParenthesizedExpression pn = new ParenthesizedExpression(begin, length, e);
            pn.setLineno(lineno);
            if (jsdocNode == null) {
                jsdocNode = getAndResetJsDoc();
            }
            if (jsdocNode != null) {
                pn.setJsDocNode(jsdocNode);
            }
            if (hasTrailingComma) {
                pn.putIntProp(29, 1);
            }
            return pn;
        } finally {
            this.inForInit = wasInForInit;
        }
    }

    private AstNode name(int ttFlagged, int tt) throws IOException {
        String nameString = this.ts.getString();
        int namePos = this.ts.tokenBeg;
        int nameLineno = this.ts.lineno;
        if ((TI_CHECK_LABEL & ttFlagged) != 0 && peekToken() == 107) {
            Label label = new Label(namePos, this.ts.tokenEnd - namePos);
            label.setName(nameString);
            label.setLineno(this.ts.lineno);
            return label;
        }
        saveNameTokenData(namePos, nameString, nameLineno);
        if (this.compilerEnv.isXmlAvailable()) {
            return propertyName(-1, 0);
        }
        return createNameNode(true, 39);
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x0087, code lost:
    
        r7 = r2.iterator();
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x008f, code lost:
    
        if (r7.hasNext() == false) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0091, code lost:
    
        r8 = r7.next();
        r3.addElement(r8);
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x009b, code lost:
    
        r3.setLength(r1 - r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00a0, code lost:
    
        return r3;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private org.mozilla.javascript.ast.AstNode arrayLiteral() throws java.io.IOException {
        /*
            r11 = this;
            int r0 = r11.currentToken
            r1 = 86
            if (r0 == r1) goto L9
            r11.codeBug()
        L9:
            org.mozilla.javascript.TokenStream r0 = r11.ts
            int r0 = r0.tokenBeg
            org.mozilla.javascript.TokenStream r1 = r11.ts
            int r1 = r1.tokenEnd
            java.util.ArrayList r2 = new java.util.ArrayList
            r2.<init>()
            org.mozilla.javascript.ast.ArrayLiteral r3 = new org.mozilla.javascript.ast.ArrayLiteral
            r3.<init>(r0)
            r4 = 1
            r5 = -1
            r6 = 0
        L1e:
            int r7 = r11.peekToken()
            r8 = 92
            r9 = 1
            if (r7 != r8) goto L42
            r11.consumeToken()
            org.mozilla.javascript.TokenStream r8 = r11.ts
            int r5 = r8.tokenEnd
            if (r4 != 0) goto L33
            r4 = 1
            goto Laf
        L33:
            org.mozilla.javascript.ast.EmptyExpression r8 = new org.mozilla.javascript.ast.EmptyExpression
            org.mozilla.javascript.TokenStream r10 = r11.ts
            int r10 = r10.tokenBeg
            r8.<init>(r10, r9)
            r2.add(r8)
            int r6 = r6 + 1
            goto Laf
        L42:
            r8 = 165(0xa5, float:2.31E-43)
            if (r7 != r8) goto L4a
            r11.consumeToken()
            goto Laf
        L4a:
            r8 = 87
            if (r7 != r8) goto L67
            r11.consumeToken()
            org.mozilla.javascript.TokenStream r8 = r11.ts
            int r1 = r8.tokenEnd
            int r8 = r2.size()
            int r8 = r8 + r4
            r3.setDestructuringLength(r8)
            r3.setSkipCount(r6)
            r8 = -1
            if (r5 == r8) goto L87
            r11.warnTrailingComma(r0, r2, r5)
            goto L87
        L67:
            r8 = 123(0x7b, float:1.72E-43)
            if (r7 != r8) goto L7f
            if (r4 != 0) goto L7f
            int r8 = r2.size()
            if (r8 != r9) goto L7f
            r8 = 0
            java.lang.Object r8 = r2.get(r8)
            org.mozilla.javascript.ast.AstNode r8 = (org.mozilla.javascript.ast.AstNode) r8
            org.mozilla.javascript.ast.AstNode r8 = r11.arrayComprehension(r8, r0)
            return r8
        L7f:
            java.lang.String r8 = "msg.no.bracket.arg"
            if (r7 != 0) goto La1
            r11.reportError(r8)
        L87:
            java.util.Iterator r7 = r2.iterator()
        L8b:
            boolean r8 = r7.hasNext()
            if (r8 == 0) goto L9b
            java.lang.Object r8 = r7.next()
            org.mozilla.javascript.ast.AstNode r8 = (org.mozilla.javascript.ast.AstNode) r8
            r3.addElement(r8)
            goto L8b
        L9b:
            int r7 = r1 - r0
            r3.setLength(r7)
            return r3
        La1:
            if (r4 != 0) goto La6
            r11.reportError(r8)
        La6:
            org.mozilla.javascript.ast.AstNode r8 = r11.assignExpr()
            r2.add(r8)
            r4 = 0
            r5 = -1
        Laf:
            goto L1e
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.Parser.arrayLiteral():org.mozilla.javascript.ast.AstNode");
    }

    private AstNode arrayComprehension(AstNode result, int pos) throws IOException {
        List<ArrayComprehensionLoop> loops = new ArrayList<>();
        while (peekToken() == 123) {
            loops.add(arrayComprehensionLoop());
        }
        int ifPos = -1;
        ConditionData data = null;
        if (peekToken() == 116) {
            consumeToken();
            ifPos = this.ts.tokenBeg - pos;
            data = condition();
        }
        mustMatchToken(87, "msg.no.bracket.arg", true);
        ArrayComprehension pn = new ArrayComprehension(pos, this.ts.tokenEnd - pos);
        pn.setResult(result);
        pn.setLoops(loops);
        if (data != null) {
            pn.setIfPosition(ifPos);
            pn.setFilter(data.condition);
            pn.setFilterLp(data.lp - pos);
            pn.setFilterRp(data.rp - pos);
        }
        return pn;
    }

    private ArrayComprehensionLoop arrayComprehensionLoop() throws IOException {
        if (nextToken() != 123) {
            codeBug();
        }
        int pos = this.ts.tokenBeg;
        int eachPos = -1;
        int inPos = -1;
        boolean isForOf = false;
        ArrayComprehensionLoop pn = new ArrayComprehensionLoop(pos);
        pushScope(pn);
        boolean z = true;
        try {
            if (matchToken(39, true)) {
                if (this.ts.getString().equals("each")) {
                    eachPos = this.ts.tokenBeg - pos;
                } else {
                    reportError("msg.no.paren.for");
                }
            }
            int lp = mustMatchToken(90, "msg.no.paren.for", true) ? this.ts.tokenBeg - pos : -1;
            AstNode iter = null;
            switch (peekToken()) {
                case 39:
                    consumeToken();
                    iter = createNameNode();
                    break;
                case 86:
                case 88:
                    iter = destructuringPrimaryExpr();
                    markDestructuring(iter);
                    break;
                default:
                    reportError("msg.bad.var");
                    break;
            }
            if (iter.getType() == 39) {
                defineSymbol(157, this.ts.getString(), true);
            }
            switch (nextToken()) {
                case 39:
                    if ("of".equals(this.ts.getString())) {
                        if (eachPos != -1) {
                            reportError("msg.invalid.for.each");
                        }
                        inPos = this.ts.tokenBeg - pos;
                        isForOf = true;
                        break;
                    }
                    reportError("msg.in.after.for.name");
                    break;
                case 52:
                    inPos = this.ts.tokenBeg - pos;
                    break;
                default:
                    reportError("msg.in.after.for.name");
                    break;
            }
            AstNode obj = expr(false);
            int rp = mustMatchToken(91, "msg.no.paren.for.ctrl", true) ? this.ts.tokenBeg - pos : -1;
            pn.setLength(this.ts.tokenEnd - pos);
            pn.setIterator(iter);
            pn.setIteratedObject(obj);
            pn.setInPosition(inPos);
            pn.setEachPosition(eachPos);
            if (eachPos == -1) {
                z = false;
            }
            pn.setIsForEach(z);
            pn.setParens(lp, rp);
            pn.setIsForOf(isForOf);
            return pn;
        } finally {
            popScope();
        }
    }

    private AstNode generatorExpression(AstNode result, int pos) throws IOException {
        return generatorExpression(result, pos, false);
    }

    private AstNode generatorExpression(AstNode result, int pos, boolean inFunctionParams) throws IOException {
        List<GeneratorExpressionLoop> loops = new ArrayList<>();
        while (peekToken() == 123) {
            loops.add(generatorExpressionLoop());
        }
        int ifPos = -1;
        ConditionData data = null;
        if (peekToken() == 116) {
            consumeToken();
            ifPos = this.ts.tokenBeg - pos;
            data = condition();
        }
        if (!inFunctionParams) {
            mustMatchToken(91, "msg.no.paren.let", true);
        }
        GeneratorExpression pn = new GeneratorExpression(pos, this.ts.tokenEnd - pos);
        pn.setResult(result);
        pn.setLoops(loops);
        if (data != null) {
            pn.setIfPosition(ifPos);
            pn.setFilter(data.condition);
            pn.setFilterLp(data.lp - pos);
            pn.setFilterRp(data.rp - pos);
        }
        return pn;
    }

    private GeneratorExpressionLoop generatorExpressionLoop() throws IOException {
        if (nextToken() != 123) {
            codeBug();
        }
        int pos = this.ts.tokenBeg;
        int lp = -1;
        GeneratorExpressionLoop pn = new GeneratorExpressionLoop(pos);
        pushScope(pn);
        try {
            if (mustMatchToken(90, "msg.no.paren.for", true)) {
                lp = this.ts.tokenBeg - pos;
            }
            AstNode iter = null;
            switch (peekToken()) {
                case 39:
                    consumeToken();
                    iter = createNameNode();
                    break;
                case 86:
                case 88:
                    iter = destructuringPrimaryExpr();
                    markDestructuring(iter);
                    break;
                default:
                    reportError("msg.bad.var");
                    break;
            }
            if (iter.getType() == 39) {
                defineSymbol(157, this.ts.getString(), true);
            }
            int inPos = mustMatchToken(52, "msg.in.after.for.name", true) ? this.ts.tokenBeg - pos : -1;
            AstNode obj = expr(false);
            int rp = mustMatchToken(91, "msg.no.paren.for.ctrl", true) ? this.ts.tokenBeg - pos : -1;
            pn.setLength(this.ts.tokenEnd - pos);
            pn.setIterator(iter);
            pn.setIteratedObject(obj);
            pn.setInPosition(inPos);
            pn.setParens(lp, rp);
            return pn;
        } finally {
            popScope();
        }
    }

    private ObjectLiteral objectLiteral() throws IOException {
        boolean z;
        int pos = this.ts.tokenBeg;
        int lineno = this.ts.lineno;
        int afterComma = -1;
        List<ObjectProperty> elems = new ArrayList<>();
        Set<String> getterNames = null;
        Set<String> setterNames = null;
        if (this.inUseStrictDirective) {
            getterNames = new HashSet<>();
            setterNames = new HashSet<>();
        }
        Comment objJsdocNode = getAndResetJsDoc();
        while (true) {
            String propertyName = null;
            int entryKind = 1;
            int tt = peekToken();
            Comment jsdocNode = getAndResetJsDoc();
            if (tt == 165) {
                consumeToken();
                tt = peekUntilNonComment(tt);
            }
            if (tt == 89) {
                if (afterComma != -1) {
                    warnTrailingComma(pos, elems, afterComma);
                }
                z = true;
            } else {
                AstNode pname = objliteralProperty();
                if (pname == null) {
                    reportError("msg.bad.prop");
                } else {
                    propertyName = this.ts.getString();
                    int ppos = this.ts.tokenBeg;
                    consumeToken();
                    int peeked = peekToken();
                    if (peeked != 92 && peeked != 107 && peeked != 89) {
                        if (peeked == 90) {
                            entryKind = 8;
                        } else if (pname.getType() == 39) {
                            if ("get".equals(propertyName)) {
                                entryKind = 2;
                            } else if ("set".equals(propertyName)) {
                                entryKind = 4;
                            }
                        }
                        if (entryKind == 2 || entryKind == 4) {
                            pname = objliteralProperty();
                            if (pname == null) {
                                reportError("msg.bad.prop");
                            }
                            consumeToken();
                        }
                        if (pname == null) {
                            propertyName = null;
                        } else {
                            propertyName = this.ts.getString();
                            ObjectProperty objectProp = methodDefinition(ppos, pname, entryKind);
                            pname.setJsDocNode(jsdocNode);
                            elems.add(objectProp);
                        }
                    } else {
                        pname.setJsDocNode(jsdocNode);
                        elems.add(plainProperty(pname, tt));
                    }
                }
                if (this.inUseStrictDirective && propertyName != null) {
                    switch (entryKind) {
                        case 1:
                        case 8:
                            if (getterNames.contains(propertyName) || setterNames.contains(propertyName)) {
                                addError("msg.dup.obj.lit.prop.strict", propertyName);
                            }
                            getterNames.add(propertyName);
                            setterNames.add(propertyName);
                            break;
                        case 2:
                            if (getterNames.contains(propertyName)) {
                                addError("msg.dup.obj.lit.prop.strict", propertyName);
                            }
                            getterNames.add(propertyName);
                            break;
                        case 4:
                            if (setterNames.contains(propertyName)) {
                                addError("msg.dup.obj.lit.prop.strict", propertyName);
                            }
                            setterNames.add(propertyName);
                            break;
                    }
                }
                getAndResetJsDoc();
                z = true;
                if (matchToken(92, true)) {
                    afterComma = this.ts.tokenEnd;
                }
            }
        }
        mustMatchToken(89, "msg.no.brace.prop", z);
        ObjectLiteral pn = new ObjectLiteral(pos, this.ts.tokenEnd - pos);
        if (objJsdocNode != null) {
            pn.setJsDocNode(objJsdocNode);
        }
        pn.setElements(elems);
        pn.setLineno(lineno);
        return pn;
    }

    private AstNode objliteralProperty() throws IOException {
        int tt = peekToken();
        switch (tt) {
            case 39:
                AstNode pname = createNameNode();
                return pname;
            case 40:
            case 83:
                AstNode pname2 = createNumericLiteral(tt, true);
                return pname2;
            case 41:
                AstNode pname3 = createStringLiteral();
                return pname3;
            default:
                if (this.compilerEnv.isReservedKeywordAsIdentifier() && TokenStream.isKeyword(this.ts.getString(), this.compilerEnv.getLanguageVersion(), this.inUseStrictDirective)) {
                    AstNode pname4 = createNameNode();
                    return pname4;
                }
                return null;
        }
    }

    private ObjectProperty plainProperty(AstNode property, int ptt) throws IOException {
        int tt = peekToken();
        if ((tt == 92 || tt == 89) && ptt == 39 && this.compilerEnv.getLanguageVersion() >= 180) {
            if (!this.inDestructuringAssignment && this.compilerEnv.getLanguageVersion() < 200) {
                reportError("msg.bad.object.init");
            }
            AstNode nn = new Name(property.getPosition(), property.getString());
            ObjectProperty pn = new ObjectProperty();
            pn.putProp(26, Boolean.TRUE);
            pn.setLeftAndRight(property, nn);
            return pn;
        }
        mustMatchToken(107, "msg.no.colon.prop", true);
        ObjectProperty pn2 = new ObjectProperty();
        pn2.setOperatorPosition(this.ts.tokenBeg);
        pn2.setLeftAndRight(property, assignExpr());
        return pn2;
    }

    private ObjectProperty methodDefinition(int pos, AstNode propName, int entryKind) throws IOException {
        FunctionNode fn = function(2);
        Name name = fn.getFunctionName();
        if (name != null && name.length() != 0) {
            reportError("msg.bad.prop");
        }
        ObjectProperty pn = new ObjectProperty(pos);
        switch (entryKind) {
            case 2:
                pn.setIsGetterMethod();
                fn.setFunctionIsGetterMethod();
                break;
            case 4:
                pn.setIsSetterMethod();
                fn.setFunctionIsSetterMethod();
                break;
            case 8:
                pn.setIsNormalMethod();
                fn.setFunctionIsNormalMethod();
                break;
        }
        int end = getNodeEnd(fn);
        pn.setLeft(propName);
        pn.setRight(fn);
        pn.setLength(end - pos);
        return pn;
    }

    private Name createNameNode() {
        return createNameNode(false, 39);
    }

    private Name createNameNode(boolean checkActivation, int token) {
        int beg = this.ts.tokenBeg;
        String s = this.ts.getString();
        int lineno = this.ts.lineno;
        if (!"".equals(this.prevNameTokenString)) {
            beg = this.prevNameTokenStart;
            s = this.prevNameTokenString;
            lineno = this.prevNameTokenLineno;
            this.prevNameTokenStart = 0;
            this.prevNameTokenString = "";
            this.prevNameTokenLineno = 0;
        }
        if (s == null) {
            if (this.compilerEnv.isIdeMode()) {
                s = "";
            } else {
                codeBug();
            }
        }
        Name name = new Name(beg, s);
        name.setLineno(lineno);
        if (checkActivation) {
            checkActivationName(s, token);
        }
        return name;
    }

    private StringLiteral createStringLiteral() {
        int pos = this.ts.tokenBeg;
        int end = this.ts.tokenEnd;
        StringLiteral s = new StringLiteral(pos, end - pos);
        s.setLineno(this.ts.lineno);
        s.setValue(this.ts.getString());
        s.setQuoteCharacter(this.ts.getQuoteChar());
        return s;
    }

    private AstNode templateLiteral(boolean isTaggedLiteral) throws IOException {
        if (this.currentToken != 170) {
            codeBug();
        }
        int pos = this.ts.tokenBeg;
        int i = this.ts.tokenEnd;
        List<AstNode> elements = new ArrayList<>();
        TemplateLiteral pn = new TemplateLiteral(pos);
        int posChars = this.ts.tokenBeg + 1;
        int tt = this.ts.readTemplateLiteral(isTaggedLiteral);
        while (tt == 172) {
            elements.add(createTemplateLiteralCharacters(posChars));
            elements.add(expr(false));
            mustMatchToken(89, "msg.syntax", true);
            posChars = this.ts.tokenBeg + 1;
            tt = this.ts.readTemplateLiteral(isTaggedLiteral);
        }
        if (tt == -1) {
            return makeErrorNode();
        }
        if (tt != 170) {
            throw new AssertionError();
        }
        elements.add(createTemplateLiteralCharacters(posChars));
        int end = this.ts.tokenEnd;
        pn.setElements(elements);
        pn.setLength(end - pos);
        return pn;
    }

    private TemplateCharacters createTemplateLiteralCharacters(int pos) {
        TemplateCharacters chars = new TemplateCharacters(pos, (this.ts.tokenEnd - pos) - 1);
        chars.setValue(this.ts.getString());
        chars.setRawValue(this.ts.getRawString());
        return chars;
    }

    private AstNode createNumericLiteral(int tt, boolean isProperty) {
        String s = this.ts.getString();
        if (this.inUseStrictDirective && this.ts.isNumericOldOctal() && (this.compilerEnv.getLanguageVersion() >= 200 || !isProperty)) {
            if (tt == 83) {
                reportError("msg.no.old.octal.bigint");
            } else {
                reportError("msg.no.old.octal.strict");
            }
        }
        if (this.compilerEnv.getLanguageVersion() >= 200 || !isProperty) {
            if (this.ts.isNumericBinary()) {
                s = "0b" + s;
            } else if (this.ts.isNumericOldOctal()) {
                s = "0" + s;
            } else if (this.ts.isNumericOctal()) {
                s = "0o" + s;
            } else if (this.ts.isNumericHex()) {
                s = "0x" + s;
            }
        }
        if (tt == 83) {
            return new BigIntLiteral(this.ts.tokenBeg, s + "n", this.ts.getBigInt());
        }
        return new NumberLiteral(this.ts.tokenBeg, s, this.ts.getNumber());
    }

    protected void checkActivationName(String name, int token) {
        if (!insideFunction()) {
            return;
        }
        boolean activation = false;
        if ("arguments".equals(name) && ((FunctionNode) this.currentScriptOrFn).getFunctionType() != 4) {
            activation = true;
        } else if (this.compilerEnv.getActivationNames() != null && this.compilerEnv.getActivationNames().contains(name)) {
            activation = true;
        } else if ("length".equals(name) && token == 33 && this.compilerEnv.getLanguageVersion() == 120) {
            activation = true;
        }
        if (activation) {
            setRequiresActivation();
        }
    }

    protected void setRequiresActivation() {
        if (insideFunction()) {
            ((FunctionNode) this.currentScriptOrFn).setRequiresActivation();
        }
    }

    private void checkCallRequiresActivation(AstNode pn) {
        if ((pn.getType() == 39 && "eval".equals(((Name) pn).getIdentifier())) || (pn.getType() == 33 && "eval".equals(((PropertyGet) pn).getProperty().getIdentifier()))) {
            setRequiresActivation();
        }
    }

    protected void setIsGenerator() {
        if (insideFunction()) {
            ((FunctionNode) this.currentScriptOrFn).setIsGenerator();
        }
    }

    private void checkBadIncDec(UpdateExpression expr) {
        AstNode op = removeParens(expr.getOperand());
        int tt = op.getType();
        if (tt != 39 && tt != 33 && tt != 36 && tt != 68 && tt != 38) {
            reportError(expr.getType() == 110 ? "msg.bad.incr" : "msg.bad.decr");
        }
    }

    private ErrorNode makeErrorNode() {
        ErrorNode pn = new ErrorNode(this.ts.tokenBeg, this.ts.tokenEnd - this.ts.tokenBeg);
        pn.setLineno(this.ts.lineno);
        return pn;
    }

    private static int nodeEnd(AstNode node) {
        return node.getPosition() + node.getLength();
    }

    private void saveNameTokenData(int pos, String name, int lineno) {
        this.prevNameTokenStart = pos;
        this.prevNameTokenString = name;
        this.prevNameTokenLineno = lineno;
    }

    private int lineBeginningFor(int pos) {
        char c;
        if (this.sourceChars == null) {
            return -1;
        }
        if (pos <= 0) {
            return 0;
        }
        char[] buf = this.sourceChars;
        if (pos >= buf.length) {
            pos = buf.length - 1;
        }
        do {
            pos--;
            if (pos < 0) {
                return 0;
            }
            c = buf[pos];
        } while (!ScriptRuntime.isJSLineTerminator(c));
        return pos + 1;
    }

    private void warnMissingSemi(int pos, int end) {
        if (this.compilerEnv.isStrictMode()) {
            int[] linep = new int[2];
            String line = this.ts.getLine(end, linep);
            int beg = this.compilerEnv.isIdeMode() ? Math.max(pos, end - linep[1]) : pos;
            if (line != null) {
                addStrictWarning("msg.missing.semi", "", beg, end - beg, linep[0], line, linep[1]);
            } else {
                addStrictWarning("msg.missing.semi", "", beg, end - beg);
            }
        }
    }

    private void warnTrailingComma(int pos, List<?> elems, int commaPos) {
        if (this.compilerEnv.getWarnTrailingComma()) {
            if (!elems.isEmpty()) {
                pos = ((AstNode) elems.get(0)).getPosition();
            }
            int pos2 = Math.max(pos, lineBeginningFor(commaPos));
            addWarning("msg.extra.trailing.comma", pos2, commaPos - pos2);
        }
    }

    protected class PerFunctionVariables {
        private Scope savedCurrentScope;
        private ScriptNode savedCurrentScriptOrFn;
        private int savedEndFlags;
        private boolean savedInForInit;
        private Map<String, LabeledStatement> savedLabelSet;
        private List<Jump> savedLoopAndSwitchSet;
        private List<Loop> savedLoopSet;

        PerFunctionVariables(FunctionNode fnNode) {
            this.savedCurrentScriptOrFn = Parser.this.currentScriptOrFn;
            Parser.this.currentScriptOrFn = fnNode;
            this.savedCurrentScope = Parser.this.currentScope;
            Parser.this.currentScope = fnNode;
            this.savedLabelSet = Parser.this.labelSet;
            Parser.this.labelSet = null;
            this.savedLoopSet = Parser.this.loopSet;
            Parser.this.loopSet = null;
            this.savedLoopAndSwitchSet = Parser.this.loopAndSwitchSet;
            Parser.this.loopAndSwitchSet = null;
            this.savedEndFlags = Parser.this.endFlags;
            Parser.this.endFlags = 0;
            this.savedInForInit = Parser.this.inForInit;
            Parser.this.inForInit = false;
        }

        void restore() {
            Parser.this.currentScriptOrFn = this.savedCurrentScriptOrFn;
            Parser.this.currentScope = this.savedCurrentScope;
            Parser.this.labelSet = this.savedLabelSet;
            Parser.this.loopSet = this.savedLoopSet;
            Parser.this.loopAndSwitchSet = this.savedLoopAndSwitchSet;
            Parser.this.endFlags = this.savedEndFlags;
            Parser.this.inForInit = this.savedInForInit;
        }
    }

    PerFunctionVariables createPerFunctionVariables(FunctionNode fnNode) {
        return new PerFunctionVariables(fnNode);
    }

    Node createDestructuringAssignment(int type, Node left, Node right) {
        String tempName = this.currentScriptOrFn.getNextTempName();
        Node result = destructuringAssignmentHelper(type, left, right, tempName);
        Node comma = result.getLastChild();
        comma.addChildToBack(createName(tempName));
        return result;
    }

    Node destructuringAssignmentHelper(int variableType, Node left, Node right, String tempName) {
        Scope result = createScopeNode(162, left.getLineno());
        result.addChildToFront(new Node(157, createName(39, tempName, right)));
        try {
            pushScope(result);
            defineSymbol(157, tempName, true);
            popScope();
            Node comma = new Node(92);
            result.addChildToBack(comma);
            List<String> destructuringNames = new ArrayList<>();
            boolean empty = true;
            switch (left.getType()) {
                case 33:
                case 36:
                    switch (variableType) {
                        case 126:
                        case 157:
                        case 158:
                            reportError("msg.bad.assign.left");
                            break;
                    }
                    comma.addChildToBack(simpleAssignment(left, createName(tempName)));
                    break;
                case 66:
                    empty = destructuringArray((ArrayLiteral) left, variableType, tempName, comma, destructuringNames);
                    break;
                case 67:
                    empty = destructuringObject((ObjectLiteral) left, variableType, tempName, comma, destructuringNames);
                    break;
                default:
                    reportError("msg.bad.assign.left");
                    break;
            }
            if (empty) {
                comma.addChildToBack(createNumber(0.0d));
            }
            result.putProp(22, destructuringNames);
            return result;
        } catch (Throwable th) {
            popScope();
            throw th;
        }
    }

    boolean destructuringArray(ArrayLiteral array, int variableType, String tempName, Node parent, List<String> destructuringNames) {
        boolean empty = true;
        int setOp = variableType == 158 ? 159 : 8;
        int index = 0;
        for (AstNode n : array.getElements()) {
            if (n.getType() == 132) {
                index++;
            } else {
                Node rightElem = new Node(36, createName(tempName), createNumber(index));
                if (n.getType() == 39) {
                    String name = n.getString();
                    parent.addChildToBack(new Node(setOp, createName(49, name, null), rightElem));
                    if (variableType != -1) {
                        defineSymbol(variableType, name, true);
                        destructuringNames.add(name);
                    }
                } else {
                    parent.addChildToBack(destructuringAssignmentHelper(variableType, n, rightElem, this.currentScriptOrFn.getNextTempName()));
                }
                index++;
                empty = false;
            }
        }
        return empty;
    }

    boolean destructuringObject(ObjectLiteral node, int variableType, String tempName, Node parent, List<String> destructuringNames) {
        Node rightElem;
        boolean empty = true;
        int setOp = variableType == 158 ? 159 : 8;
        for (ObjectProperty prop : node.getElements()) {
            int lineno = 0;
            if (this.ts != null) {
                lineno = this.ts.lineno;
            }
            AstNode id = prop.getLeft();
            if (id instanceof Name) {
                Node s = Node.newString(((Name) id).getIdentifier());
                rightElem = new Node(33, createName(tempName), s);
            } else if (!(id instanceof StringLiteral)) {
                if (!(id instanceof NumberLiteral)) {
                    throw codeBug();
                }
                Node s2 = createNumber((int) ((NumberLiteral) id).getNumber());
                rightElem = new Node(36, createName(tempName), s2);
            } else {
                Node s3 = Node.newString(((StringLiteral) id).getValue());
                rightElem = new Node(33, createName(tempName), s3);
            }
            rightElem.setLineno(lineno);
            AstNode value = prop.getRight();
            if (value.getType() == 39) {
                String name = ((Name) value).getIdentifier();
                parent.addChildToBack(new Node(setOp, createName(49, name, null), rightElem));
                if (variableType != -1) {
                    defineSymbol(variableType, name, true);
                    destructuringNames.add(name);
                }
            } else {
                parent.addChildToBack(destructuringAssignmentHelper(variableType, value, rightElem, this.currentScriptOrFn.getNextTempName()));
            }
            empty = false;
        }
        return empty;
    }

    protected Node createName(String name) {
        checkActivationName(name, 39);
        return Node.newString(39, name);
    }

    protected Node createName(int type, String name, Node child) {
        Node result = createName(name);
        result.setType(type);
        if (child != null) {
            result.addChildToBack(child);
        }
        return result;
    }

    protected Node createNumber(double number) {
        return Node.newNumber(number);
    }

    protected Scope createScopeNode(int token, int lineno) {
        Scope scope = new Scope();
        scope.setType(token);
        scope.setLineno(lineno);
        return scope;
    }

    protected Node simpleAssignment(Node left, Node right) {
        Node obj;
        Node id;
        int type;
        int nodeType = left.getType();
        switch (nodeType) {
            case 33:
            case 36:
                if (left instanceof PropertyGet) {
                    obj = ((PropertyGet) left).getTarget();
                    id = ((PropertyGet) left).getProperty();
                } else if (left instanceof ElementGet) {
                    obj = ((ElementGet) left).getTarget();
                    id = ((ElementGet) left).getElement();
                } else {
                    obj = left.getFirstChild();
                    id = left.getLastChild();
                }
                if (nodeType == 33) {
                    type = 35;
                    id.setType(41);
                } else {
                    type = 37;
                }
                return new Node(type, obj, id, right);
            case 39:
                String name = ((Name) left).getIdentifier();
                if (this.inUseStrictDirective && ("eval".equals(name) || "arguments".equals(name))) {
                    reportError("msg.bad.id.strict", name);
                }
                left.setType(49);
                return new Node(8, left, right);
            case 68:
                Node ref = left.getFirstChild();
                checkMutableReference(ref);
                return new Node(69, ref, right);
            default:
                throw codeBug();
        }
    }

    protected void checkMutableReference(Node n) {
        int memberTypeFlags = n.getIntProp(16, 0);
        if ((memberTypeFlags & 4) != 0) {
            reportError("msg.bad.assign.left");
        }
    }

    protected AstNode removeParens(AstNode node) {
        while (node instanceof ParenthesizedExpression) {
            node = ((ParenthesizedExpression) node).getExpression();
        }
        return node;
    }

    /* JADX WARN: Multi-variable type inference failed */
    void markDestructuring(AstNode astNode) {
        if (astNode instanceof DestructuringForm) {
            ((DestructuringForm) astNode).setIsDestructuring(true);
        } else if (astNode instanceof ParenthesizedExpression) {
            markDestructuring(((ParenthesizedExpression) astNode).getExpression());
        }
    }

    private RuntimeException codeBug() throws RuntimeException {
        throw Kit.codeBug("ts.cursor=" + this.ts.cursor + ", ts.tokenBeg=" + this.ts.tokenBeg + ", currentToken=" + this.currentToken);
    }

    public void setDefaultUseStrictDirective(boolean useStrict) {
        this.defaultUseStrictDirective = useStrict;
    }

    public boolean inUseStrictDirective() {
        return this.inUseStrictDirective;
    }
}
