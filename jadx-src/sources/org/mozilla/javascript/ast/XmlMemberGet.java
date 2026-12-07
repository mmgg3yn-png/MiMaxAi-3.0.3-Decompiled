package org.mozilla.javascript.ast;

/* loaded from: classes.dex */
public class XmlMemberGet extends InfixExpression {
    public XmlMemberGet() {
        this.type = 147;
    }

    public XmlMemberGet(int pos) {
        super(pos);
        this.type = 147;
    }

    public XmlMemberGet(int pos, int len) {
        super(pos, len);
        this.type = 147;
    }

    public XmlMemberGet(int pos, int len, AstNode target, XmlRef ref) {
        super(pos, len, target, ref);
        this.type = 147;
    }

    public XmlMemberGet(AstNode target, XmlRef ref) {
        super(target, ref);
        this.type = 147;
    }

    public XmlMemberGet(AstNode target, XmlRef ref, int opPos) {
        super(147, target, ref, opPos);
        this.type = 147;
    }

    public AstNode getTarget() {
        return getLeft();
    }

    public void setTarget(AstNode target) {
        setLeft(target);
    }

    public XmlRef getMemberRef() {
        return (XmlRef) getRight();
    }

    public void setProperty(XmlRef ref) {
        setRight(ref);
    }

    @Override // org.mozilla.javascript.ast.InfixExpression, org.mozilla.javascript.ast.AstNode
    public String toSource(int depth) {
        return makeIndent(depth) + getLeft().toSource(0) + dotsToString() + getRight().toSource(0);
    }

    private String dotsToString() {
        switch (getType()) {
            case 112:
                return ".";
            case 147:
                return "..";
            default:
                throw new IllegalArgumentException("Invalid type of XmlMemberGet: " + getType());
        }
    }
}
