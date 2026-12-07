package org.mozilla.javascript.ast;

/* loaded from: classes.dex */
public class EmptyStatement extends AstNode {
    public EmptyStatement() {
        this.type = 132;
    }

    public EmptyStatement(int pos) {
        super(pos);
        this.type = 132;
    }

    public EmptyStatement(int pos, int len) {
        super(pos, len);
        this.type = 132;
    }

    @Override // org.mozilla.javascript.ast.AstNode
    public String toSource(int depth) {
        StringBuilder sb = new StringBuilder();
        sb.append(makeIndent(depth)).append(";\n");
        return sb.toString();
    }

    @Override // org.mozilla.javascript.ast.AstNode
    public void visit(NodeVisitor v) {
        v.visit(this);
    }
}
