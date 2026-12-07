package org.mozilla.javascript;

import java.util.ArrayList;
import java.util.List;
import org.mozilla.javascript.ast.FunctionNode;
import org.mozilla.javascript.ast.Scope;
import org.mozilla.javascript.ast.ScriptNode;

/* loaded from: classes.dex */
public class NodeTransformer {
    private boolean hasFinally;
    private ObjArray loopEnds;
    private ObjArray loops;

    public final void transform(ScriptNode tree, CompilerEnvirons env) {
        transform(tree, false, env);
    }

    public final void transform(ScriptNode tree, boolean inStrictMode, CompilerEnvirons env) {
        boolean useStrictMode = inStrictMode;
        if (env.getLanguageVersion() >= 200 && tree.isInStrictMode()) {
            useStrictMode = true;
        }
        transformCompilationUnit(tree, useStrictMode);
        for (int i = 0; i != tree.getFunctionCount(); i++) {
            FunctionNode fn = tree.getFunctionNode(i);
            transform(fn, useStrictMode, env);
        }
    }

    private void transformCompilationUnit(ScriptNode tree, boolean inStrictMode) {
        this.loops = new ObjArray();
        this.loopEnds = new ObjArray();
        this.hasFinally = false;
        boolean createScopeObjects = tree.getType() != 113 || ((FunctionNode) tree).requiresActivation();
        tree.flattenSymbolTable(createScopeObjects ? false : true);
        transformCompilationUnit_r(tree, tree, tree, createScopeObjects, inStrictMode);
    }

    /* JADX WARN: Code restructure failed: missing block: B:45:0x0308, code lost:
    
        r15 = new org.mozilla.javascript.ast.Jump(139);
        r15.target = ((org.mozilla.javascript.ast.Jump) r1).getFinally();
        r5 = r15;
     */
    /* JADX WARN: Removed duplicated region for block: B:110:0x00bd A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:114:0x00cc A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:119:0x00e5 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:120:0x0144 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:146:0x01ae A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:148:0x01bf A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:152:0x01d6 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:154:0x01de A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:156:0x01e3 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:158:0x01e8 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:162:0x01f3  */
    /* JADX WARN: Removed duplicated region for block: B:191:0x01ef A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:192:0x0263 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:216:0x0375 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:222:0x038f A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:28:0x02c3  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x0396  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x039b  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0097 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:85:0x00f0  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void transformCompilationUnit_r(org.mozilla.javascript.ast.ScriptNode r19, org.mozilla.javascript.Node r20, org.mozilla.javascript.ast.Scope r21, boolean r22, boolean r23) {
        /*
            Method dump skipped, instructions count: 1042
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NodeTransformer.transformCompilationUnit_r(org.mozilla.javascript.ast.ScriptNode, org.mozilla.javascript.Node, org.mozilla.javascript.ast.Scope, boolean, boolean):void");
    }

    protected void visitNew(Node node, ScriptNode tree) {
    }

    protected void visitCall(Node node, ScriptNode tree) {
    }

    protected Node visitLet(boolean createWith, Node parent, Node previous, Node scopeNode) {
        Node result;
        Node vars = scopeNode.getFirstChild();
        Node body = vars.getNext();
        scopeNode.removeChild(vars);
        scopeNode.removeChild(body);
        int i = 162;
        boolean isExpression = scopeNode.getType() == 162;
        int i2 = 157;
        int i3 = 137;
        int i4 = 92;
        if (createWith) {
            result = replaceCurrent(parent, previous, scopeNode, new Node(isExpression ? 163 : 133));
            ArrayList<Object> list = new ArrayList<>();
            Node objectLiteral = new Node(67);
            Node v = vars.getFirstChild();
            while (v != null) {
                Node current = v;
                if (current.getType() == i) {
                    List<?> destructuringNames = (List) current.getProp(22);
                    Node c = current.getFirstChild();
                    if (c.getType() != i2) {
                        throw Kit.codeBug();
                    }
                    if (isExpression) {
                        body = new Node(i4, c.getNext(), body);
                    } else {
                        body = new Node(133, new Node(i3, c.getNext()), body);
                    }
                    if (destructuringNames != null) {
                        list.addAll(destructuringNames);
                        for (int i5 = 0; i5 < destructuringNames.size(); i5++) {
                            objectLiteral.addChildToBack(new Node(130, Node.newNumber(0.0d)));
                        }
                    }
                    current = c.getFirstChild();
                }
                if (current.getType() != 39) {
                    throw Kit.codeBug();
                }
                list.add(ScriptRuntime.getIndexObject(current.getString()));
                Node init = current.getFirstChild();
                if (init == null) {
                    init = new Node(130, Node.newNumber(0.0d));
                }
                objectLiteral.addChildToBack(init);
                v = v.getNext();
                i = 162;
                i2 = 157;
                i3 = 137;
                i4 = 92;
            }
            objectLiteral.putProp(12, list.toArray());
            result.addChildToBack(new Node(2, objectLiteral));
            result.addChildToBack(new Node(127, body));
            result.addChildToBack(new Node(3));
        } else {
            result = replaceCurrent(parent, previous, scopeNode, new Node(isExpression ? 92 : 133));
            Node newVars = new Node(92);
            for (Node v2 = vars.getFirstChild(); v2 != null; v2 = v2.getNext()) {
                Node current2 = v2;
                if (current2.getType() == 162) {
                    Node c2 = current2.getFirstChild();
                    if (c2.getType() != 157) {
                        throw Kit.codeBug();
                    }
                    if (isExpression) {
                        body = new Node(92, c2.getNext(), body);
                    } else {
                        body = new Node(133, new Node(137, c2.getNext()), body);
                    }
                    Scope.joinScopes((Scope) current2, (Scope) scopeNode);
                    current2 = c2.getFirstChild();
                }
                if (current2.getType() != 39) {
                    throw Kit.codeBug();
                }
                Node stringNode = Node.newString(current2.getString());
                stringNode.setScope((Scope) scopeNode);
                Node init2 = current2.getFirstChild();
                if (init2 == null) {
                    init2 = new Node(130, Node.newNumber(0.0d));
                }
                newVars.addChildToBack(new Node(56, stringNode, init2));
            }
            if (isExpression) {
                result.addChildToBack(newVars);
                scopeNode.setType(92);
                result.addChildToBack(scopeNode);
                scopeNode.addChildToBack(body);
                if (body instanceof Scope) {
                    Scope scopeParent = ((Scope) body).getParentScope();
                    ((Scope) body).setParentScope((Scope) scopeNode);
                    ((Scope) scopeNode).setParentScope(scopeParent);
                }
            } else {
                result.addChildToBack(new Node(137, newVars));
                scopeNode.setType(133);
                result.addChildToBack(scopeNode);
                scopeNode.addChildrenToBack(body);
                if (body instanceof Scope) {
                    Scope scopeParent2 = ((Scope) body).getParentScope();
                    ((Scope) body).setParentScope((Scope) scopeNode);
                    ((Scope) scopeNode).setParentScope(scopeParent2);
                }
            }
        }
        return result;
    }

    private static Node addBeforeCurrent(Node parent, Node previous, Node current, Node toAdd) {
        if (previous == null) {
            if (current != parent.getFirstChild()) {
                Kit.codeBug();
            }
            parent.addChildToFront(toAdd);
        } else {
            if (current != previous.getNext()) {
                Kit.codeBug();
            }
            parent.addChildAfter(toAdd, previous);
        }
        return toAdd;
    }

    private static Node replaceCurrent(Node parent, Node previous, Node current, Node replacement) {
        if (previous == null) {
            if (current != parent.getFirstChild()) {
                Kit.codeBug();
            }
            parent.replaceChild(current, replacement);
        } else if (previous.next == current) {
            parent.replaceChildAfter(previous, replacement);
        } else {
            parent.replaceChild(current, replacement);
        }
        return replacement;
    }
}
