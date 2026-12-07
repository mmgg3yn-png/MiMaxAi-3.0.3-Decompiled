package org.mozilla.javascript.optimizer;

import org.mozilla.javascript.Node;
import org.mozilla.javascript.ObjArray;
import org.mozilla.javascript.ast.ScriptNode;

/* loaded from: classes.dex */
class Optimizer {
    static final int AnyType = 3;
    static final int NoType = 0;
    static final int NumberType = 1;
    private boolean inDirectCallFunction;
    private boolean parameterUsedInNumberContext;
    OptFunctionNode theFunction;

    Optimizer() {
    }

    void optimize(ScriptNode scriptOrFn) {
        int functionCount = scriptOrFn.getFunctionCount();
        for (int i = 0; i != functionCount; i++) {
            OptFunctionNode f = OptFunctionNode.get(scriptOrFn, i);
            optimizeFunction(f);
        }
    }

    private void optimizeFunction(OptFunctionNode theFunction) {
        if (theFunction.fnode.requiresActivation()) {
            return;
        }
        this.inDirectCallFunction = theFunction.isTargetOfDirectCall();
        this.theFunction = theFunction;
        ObjArray statementsArray = new ObjArray();
        buildStatementList_r(theFunction.fnode, statementsArray);
        Node[] theStatementNodes = new Node[statementsArray.size()];
        statementsArray.toArray(theStatementNodes);
        Block.runFlowAnalyzes(theFunction, theStatementNodes);
        if (!theFunction.fnode.requiresActivation()) {
            this.parameterUsedInNumberContext = false;
            for (Node theStatementNode : theStatementNodes) {
                rewriteForNumberVariables(theStatementNode, 1);
            }
            theFunction.setParameterNumberContext(this.parameterUsedInNumberContext);
        }
    }

    private void markDCPNumberContext(Node n) {
        if (this.inDirectCallFunction && n.getType() == 55) {
            int varIndex = this.theFunction.getVarIndex(n);
            if (this.theFunction.isParameter(varIndex)) {
                this.parameterUsedInNumberContext = true;
            }
        }
    }

    private boolean convertParameter(Node n) {
        if (this.inDirectCallFunction && n.getType() == 55) {
            int varIndex = this.theFunction.getVarIndex(n);
            if (this.theFunction.isParameter(varIndex)) {
                n.removeProp(8);
                return true;
            }
            return false;
        }
        return false;
    }

    private int rewriteForNumberVariables(Node n, int desired) {
        switch (n.getType()) {
            case 9:
            case 10:
            case 11:
            case 18:
            case 19:
            case 22:
            case 23:
            case 24:
            case 25:
            case 75:
                Node lChild = n.getFirstChild();
                Node rChild = lChild.getNext();
                int lType = rewriteForNumberVariables(lChild, 1);
                int rType = rewriteForNumberVariables(rChild, 1);
                markDCPNumberContext(lChild);
                markDCPNumberContext(rChild);
                if (lType == 1) {
                    if (rType == 1) {
                        n.putIntProp(8, 0);
                        break;
                    } else if (!convertParameter(rChild)) {
                        n.removeChild(rChild);
                        n.addChildToBack(new Node(154, rChild));
                        n.putIntProp(8, 0);
                        break;
                    }
                } else if (rType == 1) {
                    if (!convertParameter(lChild)) {
                        n.removeChild(lChild);
                        n.addChildToFront(new Node(154, lChild));
                        n.putIntProp(8, 0);
                        break;
                    }
                }
                break;
            case 14:
            case 15:
            case 16:
            case 17:
                Node lChild2 = n.getFirstChild();
                Node rChild2 = lChild2.getNext();
                int lType2 = rewriteForNumberVariables(lChild2, 1);
                int rType2 = rewriteForNumberVariables(rChild2, 1);
                markDCPNumberContext(lChild2);
                markDCPNumberContext(rChild2);
                if (convertParameter(lChild2)) {
                    if (!convertParameter(rChild2) && rType2 == 1) {
                        n.putIntProp(8, 2);
                        break;
                    }
                } else if (convertParameter(rChild2)) {
                    if (lType2 == 1) {
                        n.putIntProp(8, 1);
                        break;
                    }
                } else if (lType2 == 1) {
                    if (rType2 == 1) {
                        n.putIntProp(8, 0);
                        break;
                    } else {
                        n.putIntProp(8, 1);
                        break;
                    }
                } else if (rType2 == 1) {
                    n.putIntProp(8, 2);
                    break;
                }
                break;
            case 21:
                Node lChild3 = n.getFirstChild();
                Node rChild3 = lChild3.getNext();
                int lType3 = rewriteForNumberVariables(lChild3, 1);
                int rType3 = rewriteForNumberVariables(rChild3, 1);
                if (convertParameter(lChild3)) {
                    if (!convertParameter(rChild3) && rType3 == 1) {
                        n.putIntProp(8, 2);
                        break;
                    }
                } else if (convertParameter(rChild3)) {
                    if (lType3 == 1) {
                        n.putIntProp(8, 1);
                        break;
                    }
                } else if (lType3 == 1) {
                    if (rType3 == 1) {
                        n.putIntProp(8, 0);
                        break;
                    } else {
                        n.putIntProp(8, 1);
                        break;
                    }
                } else if (rType3 == 1) {
                    n.putIntProp(8, 2);
                    break;
                }
                break;
            case 27:
            case 28:
            case 29:
                Node child = n.getFirstChild();
                int type = rewriteForNumberVariables(child, 1);
                if (type == 1 && !convertParameter(child)) {
                    n.putIntProp(8, 0);
                    markDCPNumberContext(child);
                    break;
                }
                break;
            case 36:
                Node arrayBase = n.getFirstChild();
                Node arrayIndex = arrayBase.getNext();
                int baseType = rewriteForNumberVariables(arrayBase, 1);
                if (baseType == 1 && !convertParameter(arrayBase)) {
                    n.removeChild(arrayBase);
                    n.addChildToFront(new Node(153, arrayBase));
                }
                int indexType = rewriteForNumberVariables(arrayIndex, 1);
                if (indexType == 1 && !convertParameter(arrayIndex)) {
                    n.putIntProp(8, 2);
                    break;
                }
                break;
            case 37:
            case 144:
                Node arrayBase2 = n.getFirstChild();
                Node arrayIndex2 = arrayBase2.getNext();
                Node rValue = arrayIndex2.getNext();
                int baseType2 = rewriteForNumberVariables(arrayBase2, 1);
                if (baseType2 == 1 && !convertParameter(arrayBase2)) {
                    n.removeChild(arrayBase2);
                    n.addChildToFront(new Node(153, arrayBase2));
                }
                int indexType2 = rewriteForNumberVariables(arrayIndex2, 1);
                if (indexType2 == 1 && !convertParameter(arrayIndex2)) {
                    n.putIntProp(8, 1);
                }
                int rValueType = rewriteForNumberVariables(rValue, 1);
                if (rValueType == 1 && !convertParameter(rValue)) {
                    n.removeChild(rValue);
                    n.addChildToBack(new Node(153, rValue));
                    break;
                }
                break;
            case 38:
                Node child2 = n.getFirstChild();
                rewriteAsObjectChildren(child2, child2.getFirstChild());
                Node child3 = child2.getNext();
                OptFunctionNode target = (OptFunctionNode) n.getProp(9);
                if (target != null) {
                    while (child3 != null) {
                        int type2 = rewriteForNumberVariables(child3, 1);
                        if (type2 == 1) {
                            markDCPNumberContext(child3);
                        }
                        child3 = child3.getNext();
                    }
                    break;
                } else {
                    rewriteAsObjectChildren(n, child3);
                    break;
                }
            case 40:
                n.putIntProp(8, 0);
                break;
            case 55:
                int varIndex = this.theFunction.getVarIndex(n);
                if (this.inDirectCallFunction && this.theFunction.isParameter(varIndex) && desired == 1) {
                    n.putIntProp(8, 0);
                    break;
                } else if (this.theFunction.isNumberVar(varIndex)) {
                    n.putIntProp(8, 0);
                    break;
                }
                break;
            case 56:
            case 160:
                Node rChild4 = n.getFirstChild().getNext();
                int rType4 = rewriteForNumberVariables(rChild4, 1);
                int varIndex2 = this.theFunction.getVarIndex(n);
                if (this.inDirectCallFunction && this.theFunction.isParameter(varIndex2)) {
                    if (rType4 == 1) {
                        if (!convertParameter(rChild4)) {
                            n.putIntProp(8, 0);
                            break;
                        } else {
                            markDCPNumberContext(rChild4);
                            break;
                        }
                    }
                } else if (this.theFunction.isNumberVar(varIndex2)) {
                    if (rType4 != 1) {
                        n.removeChild(rChild4);
                        n.addChildToBack(new Node(154, rChild4));
                    }
                    n.putIntProp(8, 0);
                    markDCPNumberContext(rChild4);
                    break;
                } else if (rType4 == 1 && !convertParameter(rChild4)) {
                    n.removeChild(rChild4);
                    n.addChildToBack(new Node(153, rChild4));
                    break;
                }
                break;
            case 110:
            case 111:
                Node child4 = n.getFirstChild();
                int type3 = rewriteForNumberVariables(child4, 1);
                if (child4.getType() == 55) {
                    if (type3 == 1 && !convertParameter(child4)) {
                        n.putIntProp(8, 0);
                        markDCPNumberContext(child4);
                        break;
                    }
                } else if (child4.getType() == 36 || child4.getType() == 33) {
                }
                break;
            case 137:
                int type4 = rewriteForNumberVariables(n.getFirstChild(), 1);
                if (type4 == 1) {
                    n.putIntProp(8, 0);
                    break;
                }
                break;
            default:
                rewriteAsObjectChildren(n, n.getFirstChild());
                break;
        }
        return 0;
    }

    private void rewriteAsObjectChildren(Node n, Node child) {
        while (child != null) {
            Node nextChild = child.getNext();
            int type = rewriteForNumberVariables(child, 0);
            if (type == 1 && !convertParameter(child)) {
                n.removeChild(child);
                Node nuChild = new Node(153, child);
                if (nextChild == null) {
                    n.addChildToBack(nuChild);
                } else {
                    n.addChildBefore(nuChild, nextChild);
                }
            }
            child = nextChild;
        }
    }

    private static void buildStatementList_r(Node node, ObjArray statements) {
        int type = node.getType();
        if (type == 133 || type == 145 || type == 136 || type == 113) {
            for (Node child = node.getFirstChild(); child != null; child = child.getNext()) {
                buildStatementList_r(child, statements);
            }
            return;
        }
        statements.add(node);
    }
}
