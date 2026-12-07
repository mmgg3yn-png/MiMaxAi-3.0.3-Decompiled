package org.mozilla.javascript.ast;

/* loaded from: classes.dex */
public class EmptyExpression extends AstNode {
    public EmptyExpression() {
        this.type = 132;
    }

    public EmptyExpression(int pos) {
        super(pos);
        this.type = 132;
    }

    public EmptyExpression(int pos, int len) {
        super(pos, len);
        this.type = 132;
    }

    @Override // org.mozilla.javascript.ast.AstNode
    public String toSource(int depth) {
        return makeIndent(depth);
    }

    @Override // org.mozilla.javascript.ast.AstNode
    public void visit(NodeVisitor v) {
        v.visit(this);
    }
}
