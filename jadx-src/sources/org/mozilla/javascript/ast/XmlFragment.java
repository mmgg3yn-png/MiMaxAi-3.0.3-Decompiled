package org.mozilla.javascript.ast;

/* loaded from: classes.dex */
public abstract class XmlFragment extends AstNode {
    public XmlFragment() {
        this.type = 149;
    }

    public XmlFragment(int pos) {
        super(pos);
        this.type = 149;
    }

    public XmlFragment(int pos, int len) {
        super(pos, len);
        this.type = 149;
    }
}
