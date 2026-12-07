package org.mozilla.javascript.ast;

import java.math.BigInteger;

/* loaded from: classes.dex */
public class BigIntLiteral extends AstNode {
    private BigInteger bigInt;
    private String value;

    public BigIntLiteral() {
        this.type = 83;
    }

    public BigIntLiteral(int pos) {
        super(pos);
        this.type = 83;
    }

    public BigIntLiteral(int pos, int len) {
        super(pos, len);
        this.type = 83;
    }

    public BigIntLiteral(int pos, String value) {
        super(pos);
        this.type = 83;
        setValue(value);
        setLength(value.length());
    }

    public BigIntLiteral(int pos, String value, BigInteger bigInt) {
        this(pos, value);
        setBigInt(bigInt);
    }

    public String getValue() {
        return this.value;
    }

    public void setValue(String value) {
        assertNotNull(value);
        this.value = value;
    }

    @Override // org.mozilla.javascript.Node
    public BigInteger getBigInt() {
        return this.bigInt;
    }

    @Override // org.mozilla.javascript.Node
    public void setBigInt(BigInteger value) {
        this.bigInt = value;
    }

    @Override // org.mozilla.javascript.ast.AstNode
    public String toSource(int depth) {
        return makeIndent(depth) + (this.bigInt == null ? "<null>" : this.bigInt.toString() + "n");
    }

    @Override // org.mozilla.javascript.ast.AstNode
    public void visit(NodeVisitor v) {
        v.visit(this);
    }
}
