package org.mozilla.javascript.ast;

import java.io.Serializable;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.mozilla.javascript.Kit;
import org.mozilla.javascript.Node;
import org.mozilla.javascript.Token;

/* loaded from: classes.dex */
public abstract class AstNode extends Node implements Comparable<AstNode> {
    private static final int MAX_INDENT = 42;
    protected AstNode inlineComment;
    protected int length;
    protected AstNode parent;
    protected int position;
    private static Map<Integer, String> operatorNames = new HashMap();
    private static final String[] INDENTATIONS = new String[43];

    public abstract String toSource(int i);

    public abstract void visit(NodeVisitor nodeVisitor);

    static {
        operatorNames.put(52, "in");
        operatorNames.put(32, "typeof");
        operatorNames.put(53, "instanceof");
        operatorNames.put(31, "delete");
        operatorNames.put(92, ",");
        operatorNames.put(107, ":");
        operatorNames.put(108, "||");
        operatorNames.put(109, "&&");
        operatorNames.put(110, "++");
        operatorNames.put(111, "--");
        operatorNames.put(9, "|");
        operatorNames.put(10, "^");
        operatorNames.put(11, "&");
        operatorNames.put(12, "==");
        operatorNames.put(13, "!=");
        operatorNames.put(14, "<");
        operatorNames.put(16, ">");
        operatorNames.put(15, "<=");
        operatorNames.put(17, ">=");
        operatorNames.put(18, "<<");
        operatorNames.put(19, ">>");
        operatorNames.put(20, ">>>");
        operatorNames.put(21, "+");
        operatorNames.put(22, "-");
        operatorNames.put(23, "*");
        operatorNames.put(24, "/");
        operatorNames.put(25, "%");
        operatorNames.put(75, "**");
        operatorNames.put(26, "!");
        operatorNames.put(27, "~");
        operatorNames.put(28, "+");
        operatorNames.put(29, "-");
        operatorNames.put(46, "===");
        operatorNames.put(47, "!==");
        operatorNames.put(93, "=");
        operatorNames.put(94, "|=");
        operatorNames.put(96, "&=");
        operatorNames.put(97, "<<=");
        operatorNames.put(98, ">>=");
        operatorNames.put(99, ">>>=");
        operatorNames.put(100, "+=");
        operatorNames.put(101, "-=");
        operatorNames.put(102, "*=");
        operatorNames.put(103, "/=");
        operatorNames.put(104, "%=");
        operatorNames.put(95, "^=");
        operatorNames.put(105, "**=");
        operatorNames.put(130, "void");
        StringBuilder sb = new StringBuilder();
        INDENTATIONS[0] = sb.toString();
        for (int i = 1; i <= 42; i++) {
            sb.append("  ");
            INDENTATIONS[i] = sb.toString();
        }
    }

    public static class PositionComparator implements Comparator<AstNode>, Serializable {
        private static final long serialVersionUID = 1;

        @Override // java.util.Comparator
        public int compare(AstNode n1, AstNode n2) {
            return n1.position - n2.position;
        }
    }

    public AstNode() {
        super(-1);
        this.position = -1;
        this.length = 1;
    }

    public AstNode(int pos) {
        this();
        this.position = pos;
    }

    public AstNode(int pos, int len) {
        this();
        this.position = pos;
        this.length = len;
    }

    public int getPosition() {
        return this.position;
    }

    public void setPosition(int position) {
        this.position = position;
    }

    public int getAbsolutePosition() {
        int pos = this.position;
        for (AstNode parent = this.parent; parent != null; parent = parent.getParent()) {
            pos += parent.getPosition();
        }
        return pos;
    }

    public int getLength() {
        return this.length;
    }

    public void setLength(int length) {
        this.length = length;
    }

    public void setBounds(int position, int end) {
        setPosition(position);
        setLength(end - position);
    }

    public void setRelative(int parentPosition) {
        this.position -= parentPosition;
    }

    public AstNode getParent() {
        return this.parent;
    }

    public void setParent(AstNode parent) {
        if (parent == this.parent) {
            return;
        }
        if (this.parent != null) {
            setRelative(-this.parent.getAbsolutePosition());
        }
        this.parent = parent;
        if (parent != null) {
            setRelative(parent.getAbsolutePosition());
        }
    }

    public void addChild(AstNode kid) {
        assertNotNull(kid);
        int end = kid.getPosition() + kid.getLength();
        setLength(end - getPosition());
        addChildToBack(kid);
        kid.setParent(this);
    }

    public AstRoot getAstRoot() {
        AstNode parent = this;
        while (parent != null && !(parent instanceof AstRoot)) {
            parent = parent.getParent();
        }
        return (AstRoot) parent;
    }

    public String toSource() {
        return toSource(0);
    }

    public String makeIndent(int indent) {
        return INDENTATIONS[Math.min(42, Math.max(0, indent))];
    }

    public String shortName() {
        String classname = getClass().getName();
        int last = classname.lastIndexOf(".");
        return classname.substring(last + 1);
    }

    public static String operatorToString(int op) {
        String result = operatorNames.get(Integer.valueOf(op));
        if (result == null) {
            throw new IllegalArgumentException("Invalid operator: " + op);
        }
        return result;
    }

    @Override // org.mozilla.javascript.Node
    public boolean hasSideEffects() {
        switch (getType()) {
            case -1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 30:
            case 31:
            case 35:
            case 37:
            case 38:
            case 50:
            case 51:
            case 56:
            case 57:
            case 65:
            case 69:
            case 70:
            case 71:
            case 73:
            case 84:
            case 85:
            case 93:
            case 94:
            case 95:
            case 96:
            case 97:
            case 98:
            case 99:
            case 100:
            case 101:
            case 102:
            case 103:
            case 104:
            case 110:
            case 111:
            case 113:
            case 114:
            case 115:
            case 116:
            case 117:
            case 118:
            case 121:
            case 122:
            case 123:
            case 124:
            case 125:
            case 126:
            case 127:
            case 128:
            case 129:
            case 133:
            case 134:
            case 135:
            case 136:
            case 138:
            case 139:
            case 143:
            case 144:
            case 145:
            case 146:
            case 157:
            case 158:
            case 162:
            case 163:
            case 169:
                return true;
            default:
                return false;
        }
    }

    protected void assertNotNull(Object arg) {
        if (arg == null) {
            throw new IllegalArgumentException("arg cannot be null");
        }
    }

    protected <T extends AstNode> void printList(List<T> items, StringBuilder sb) {
        int max = items.size();
        int count = 0;
        for (AstNode item : items) {
            sb.append(item.toSource(0));
            int count2 = count + 1;
            if (count < max - 1) {
                sb.append(", ");
            } else if (item instanceof EmptyExpression) {
                sb.append(",");
            }
            count = count2;
        }
    }

    public static RuntimeException codeBug() throws RuntimeException {
        throw Kit.codeBug();
    }

    public FunctionNode getEnclosingFunction() {
        AstNode parent = getParent();
        while (parent != null && !(parent instanceof FunctionNode)) {
            parent = parent.getParent();
        }
        return (FunctionNode) parent;
    }

    public Scope getEnclosingScope() {
        AstNode parent = getParent();
        while (parent != null && !(parent instanceof Scope)) {
            parent = parent.getParent();
        }
        return (Scope) parent;
    }

    @Override // java.lang.Comparable
    public int compareTo(AstNode other) {
        if (equals(other)) {
            return 0;
        }
        int abs1 = getAbsolutePosition();
        int abs2 = other.getAbsolutePosition();
        if (abs1 < abs2) {
            return -1;
        }
        if (abs2 < abs1) {
            return 1;
        }
        int len1 = getLength();
        int len2 = other.getLength();
        if (len1 < len2) {
            return -1;
        }
        if (len2 < len1) {
            return 1;
        }
        return hashCode() - other.hashCode();
    }

    public int depth() {
        if (this.parent == null) {
            return 0;
        }
        return this.parent.depth() + 1;
    }

    protected static class DebugPrintVisitor implements NodeVisitor {
        private static final int DEBUG_INDENT = 2;
        private StringBuilder buffer;

        public DebugPrintVisitor(StringBuilder buf) {
            this.buffer = buf;
        }

        public String toString() {
            return this.buffer.toString();
        }

        private static String makeIndent(int depth) {
            StringBuilder sb = new StringBuilder(depth * 2);
            for (int i = 0; i < depth * 2; i++) {
                sb.append(" ");
            }
            return sb.toString();
        }

        @Override // org.mozilla.javascript.ast.NodeVisitor
        public boolean visit(AstNode node) {
            int tt = node.getType();
            String name = Token.typeToName(tt);
            this.buffer.append(node.getAbsolutePosition()).append("\t");
            this.buffer.append(makeIndent(node.depth()));
            this.buffer.append(name).append(" ");
            this.buffer.append(node.getPosition()).append(" ");
            this.buffer.append(node.getLength());
            if (tt == 39) {
                this.buffer.append(" ").append(((Name) node).getIdentifier());
            } else if (tt == 41) {
                this.buffer.append(" ").append(((StringLiteral) node).getValue(true));
            }
            this.buffer.append("\n");
            return true;
        }
    }

    @Override // org.mozilla.javascript.Node
    public int getLineno() {
        if (this.lineno != -1) {
            return this.lineno;
        }
        if (this.parent != null) {
            return this.parent.getLineno();
        }
        return -1;
    }

    public String debugPrint() {
        DebugPrintVisitor dpv = new DebugPrintVisitor(new StringBuilder(1000));
        visit(dpv);
        return dpv.toString();
    }

    public AstNode getInlineComment() {
        return this.inlineComment;
    }

    public void setInlineComment(AstNode inlineComment) {
        this.inlineComment = inlineComment;
    }
}
