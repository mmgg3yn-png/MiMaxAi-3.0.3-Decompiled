package org.mozilla.javascript.optimizer;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import org.mozilla.classfile.ByteCode;
import org.mozilla.classfile.ClassFileWriter;
import org.mozilla.javascript.CompilerEnvirons;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.Kit;
import org.mozilla.javascript.Node;
import org.mozilla.javascript.Token;
import org.mozilla.javascript.ast.FunctionNode;
import org.mozilla.javascript.ast.Jump;
import org.mozilla.javascript.ast.ScriptNode;

/* loaded from: classes.dex */
class BodyCodegen {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int ECMAERROR_EXCEPTION = 2;
    private static final int EVALUATOR_EXCEPTION = 1;
    private static final int EXCEPTION_MAX = 5;
    private static final int FINALLY_EXCEPTION = 4;
    static final int GENERATOR_START = 0;
    static final int GENERATOR_TERMINATE = -1;
    static final int GENERATOR_YIELD_START = 1;
    private static final int JAVASCRIPT_EXCEPTION = 0;
    private static final int MAX_LOCALS = 1024;
    private static final int THROWABLE_EXCEPTION = 3;
    private short argsLocal;
    ClassFileWriter cfw;
    Codegen codegen;
    CompilerEnvirons compilerEnv;
    private short contextLocal;
    private int enterAreaStartLabel;
    private int epilogueLabel;
    private Map<Node, FinallyReturnPoint> finallys;
    private short firstFreeLocal;
    private OptFunctionNode fnCurrent;
    private short funObjLocal;
    private short generatorStateLocal;
    private int generatorSwitch;
    private boolean hasVarsInRegs;
    private boolean inDirectCallFunction;
    private boolean inLocalBlock;
    private boolean isGenerator;
    private boolean itsForcedObjectParameters;
    private int itsLineNumber;
    private short itsOneArgArray;
    private short itsZeroArgArray;
    private List<Node> literals;
    private int[] locals;
    private short localsMax;
    private short operationLocal;
    private short popvLocal;
    private int savedCodeOffset;
    ScriptNode scriptOrFn;
    public int scriptOrFnIndex;
    private short thisObjLocal;
    private short[] varRegisters;
    private short variableObjectLocal;
    private ExceptionManager exceptionManager = new ExceptionManager();
    private int maxLocals = 0;
    private int maxStack = 0;
    private int unnestedYieldCount = 0;
    private IdentityHashMap<Node, String> unnestedYields = new IdentityHashMap<>();

    BodyCodegen() {
    }

    void generateBodyCode() {
        Node treeTop;
        this.isGenerator = Codegen.isGenerator(this.scriptOrFn);
        initBodyGeneration();
        if (this.isGenerator) {
            this.cfw.startMethod(this.codegen.getBodyMethodName(this.scriptOrFn) + "_gen", "(" + this.codegen.mainClassSignature + "Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;I)Ljava/lang/Object;", (short) 10);
        } else {
            this.cfw.startMethod(this.codegen.getBodyMethodName(this.scriptOrFn), this.codegen.getBodyMethodSignature(this.scriptOrFn), (short) 10);
        }
        generatePrologue();
        if (this.fnCurrent != null) {
            treeTop = this.scriptOrFn.getLastChild();
        } else {
            treeTop = this.scriptOrFn;
        }
        generateStatement(treeTop);
        generateEpilogue();
        this.cfw.stopMethod((short) (this.localsMax + 1));
        if (this.isGenerator) {
            generateGenerator();
        }
        if (this.literals != null) {
            for (int i = 0; i < this.literals.size(); i++) {
                Node node = this.literals.get(i);
                int type = node.getType();
                switch (type) {
                    case 66:
                        generateArrayLiteralFactory(node, i + 1);
                        break;
                    case 67:
                        generateObjectLiteralFactory(node, i + 1);
                        break;
                    default:
                        Kit.codeBug(Token.typeToName(type));
                        break;
                }
            }
        }
    }

    private void generateGenerator() {
        this.cfw.startMethod(this.codegen.getBodyMethodName(this.scriptOrFn), this.codegen.getBodyMethodSignature(this.scriptOrFn), (short) 10);
        initBodyGeneration();
        short s = this.firstFreeLocal;
        this.firstFreeLocal = (short) (s + 1);
        this.argsLocal = s;
        this.localsMax = this.firstFreeLocal;
        if (this.fnCurrent != null) {
            this.cfw.addALoad(this.funObjLocal);
            this.cfw.addInvoke(ByteCode.INVOKEINTERFACE, "org/mozilla/javascript/Scriptable", "getParentScope", "()Lorg/mozilla/javascript/Scriptable;");
            this.cfw.addAStore(this.variableObjectLocal);
        }
        this.cfw.addALoad(this.funObjLocal);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addALoad(this.argsLocal);
        this.cfw.addPush(this.scriptOrFn.isInStrictMode());
        this.cfw.addPush(this.scriptOrFn.hasRestParameter());
        addScriptRuntimeInvoke("createFunctionActivation", "(Lorg/mozilla/javascript/NativeFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;ZZ)Lorg/mozilla/javascript/Scriptable;");
        this.cfw.addAStore(this.variableObjectLocal);
        this.cfw.add(ByteCode.NEW, this.codegen.mainClassName);
        this.cfw.add(89);
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addPush(this.scriptOrFnIndex);
        this.cfw.addInvoke(ByteCode.INVOKESPECIAL, this.codegen.mainClassName, "<init>", "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;I)V");
        generateNestedFunctionInits();
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addALoad(this.thisObjLocal);
        this.cfw.addLoadConstant(this.maxLocals);
        this.cfw.addLoadConstant(this.maxStack);
        addOptRuntimeInvoke("createNativeGenerator", "(Lorg/mozilla/javascript/NativeFunction;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;II)Lorg/mozilla/javascript/Scriptable;");
        this.cfw.add(ByteCode.ARETURN);
        this.cfw.stopMethod((short) (this.localsMax + 1));
    }

    private void generateNestedFunctionInits() {
        int functionCount = this.scriptOrFn.getFunctionCount();
        for (int i = 0; i != functionCount; i++) {
            OptFunctionNode ofn = OptFunctionNode.get(this.scriptOrFn, i);
            if (ofn.fnode.getFunctionType() == 1) {
                visitFunction(ofn, 1);
            }
        }
    }

    private void initBodyGeneration() {
        int n;
        this.varRegisters = null;
        if (this.scriptOrFn.getType() == 113) {
            this.fnCurrent = OptFunctionNode.get(this.scriptOrFn);
            this.hasVarsInRegs = !this.fnCurrent.fnode.requiresActivation();
            if (this.hasVarsInRegs && (n = this.fnCurrent.fnode.getParamAndVarCount()) != 0) {
                this.varRegisters = new short[n];
            }
            this.inDirectCallFunction = this.fnCurrent.isTargetOfDirectCall();
            if (this.inDirectCallFunction && !this.hasVarsInRegs) {
                Codegen.badTree();
            }
        } else {
            this.fnCurrent = null;
            this.hasVarsInRegs = false;
            this.inDirectCallFunction = false;
        }
        this.locals = new int[MAX_LOCALS];
        this.funObjLocal = (short) 0;
        this.contextLocal = (short) 1;
        this.variableObjectLocal = (short) 2;
        this.thisObjLocal = (short) 3;
        this.localsMax = (short) 4;
        this.firstFreeLocal = (short) 4;
        this.popvLocal = (short) -1;
        this.argsLocal = (short) -1;
        this.itsZeroArgArray = (short) -1;
        this.itsOneArgArray = (short) -1;
        this.epilogueLabel = -1;
        this.enterAreaStartLabel = -1;
        this.generatorStateLocal = (short) -1;
    }

    private void generatePrologue() {
        String debugVariableName;
        if (this.inDirectCallFunction) {
            int directParameterCount = this.scriptOrFn.getParamCount();
            if (this.firstFreeLocal != 4) {
                Kit.codeBug();
            }
            for (int i = 0; i != directParameterCount; i++) {
                this.varRegisters[i] = this.firstFreeLocal;
                this.firstFreeLocal = (short) (this.firstFreeLocal + 3);
            }
            if (!this.fnCurrent.getParameterNumberContext()) {
                this.itsForcedObjectParameters = true;
                for (int i2 = 0; i2 != directParameterCount; i2++) {
                    short reg = this.varRegisters[i2];
                    this.cfw.addALoad(reg);
                    this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
                    int isObjectLabel = this.cfw.acquireLabel();
                    this.cfw.add(166, isObjectLabel);
                    this.cfw.addDLoad(reg + 1);
                    addDoubleWrap();
                    this.cfw.addAStore(reg);
                    this.cfw.markLabel(isObjectLabel);
                }
            }
        }
        if (this.fnCurrent != null) {
            this.cfw.addALoad(this.funObjLocal);
            this.cfw.addInvoke(ByteCode.INVOKEINTERFACE, "org/mozilla/javascript/Scriptable", "getParentScope", "()Lorg/mozilla/javascript/Scriptable;");
            this.cfw.addAStore(this.variableObjectLocal);
        }
        short s = this.firstFreeLocal;
        this.firstFreeLocal = (short) (s + 1);
        this.argsLocal = s;
        this.localsMax = this.firstFreeLocal;
        if (this.isGenerator) {
            short s2 = this.firstFreeLocal;
            this.firstFreeLocal = (short) (s2 + 1);
            this.operationLocal = s2;
            this.localsMax = this.firstFreeLocal;
            this.cfw.addALoad(this.thisObjLocal);
            short s3 = this.firstFreeLocal;
            this.firstFreeLocal = (short) (s3 + 1);
            this.generatorStateLocal = s3;
            this.localsMax = this.firstFreeLocal;
            this.cfw.add(ByteCode.CHECKCAST, "org/mozilla/javascript/optimizer/OptRuntime$GeneratorState");
            this.cfw.add(89);
            this.cfw.addAStore(this.generatorStateLocal);
            this.cfw.add(180, "org/mozilla/javascript/optimizer/OptRuntime$GeneratorState", "thisObj", "Lorg/mozilla/javascript/Scriptable;");
            this.cfw.addAStore(this.thisObjLocal);
            if (this.epilogueLabel == -1) {
                this.epilogueLabel = this.cfw.acquireLabel();
            }
            List<Node> targets = ((FunctionNode) this.scriptOrFn).getResumptionPoints();
            if (targets != null) {
                generateGetGeneratorResumptionPoint();
                this.generatorSwitch = this.cfw.addTableSwitch(0, targets.size() + 0);
                generateCheckForThrowOrClose(-1, false, 0);
            }
        }
        if (this.fnCurrent == null) {
            if (this.scriptOrFn.getRegexpCount() != 0) {
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addInvoke(ByteCode.INVOKESTATIC, this.codegen.mainClassName, "_reInit", "(Lorg/mozilla/javascript/Context;)V");
            }
            if (this.scriptOrFn.getTemplateLiteralCount() != 0) {
                this.cfw.addInvoke(ByteCode.INVOKESTATIC, this.codegen.mainClassName, "_qInit", "()V");
            }
        }
        if (this.compilerEnv.isGenerateObserverCount()) {
            saveCurrentCodeOffset();
        }
        if (this.isGenerator) {
            return;
        }
        if (this.hasVarsInRegs) {
            int parmCount = this.scriptOrFn.getParamCount();
            if (parmCount > 0 && !this.inDirectCallFunction) {
                if (this.scriptOrFn.hasRestParameter()) {
                    this.cfw.addALoad(this.contextLocal);
                    this.cfw.addALoad(this.variableObjectLocal);
                    this.cfw.addALoad(this.argsLocal);
                    this.cfw.addPush(parmCount);
                    addScriptRuntimeInvoke("padAndRestArguments", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)[Ljava/lang/Object;");
                    this.cfw.addAStore(this.argsLocal);
                } else {
                    this.cfw.addALoad(this.argsLocal);
                    this.cfw.add(ByteCode.ARRAYLENGTH);
                    this.cfw.addPush(parmCount);
                    int label = this.cfw.acquireLabel();
                    this.cfw.add(162, label);
                    this.cfw.addALoad(this.argsLocal);
                    this.cfw.addPush(parmCount);
                    addScriptRuntimeInvoke("padArguments", "([Ljava/lang/Object;I)[Ljava/lang/Object;");
                    this.cfw.addAStore(this.argsLocal);
                    this.cfw.markLabel(label);
                }
            }
            int paramCount = this.fnCurrent.fnode.getParamCount();
            int varCount = this.fnCurrent.fnode.getParamAndVarCount();
            boolean[] constDeclarations = this.fnCurrent.fnode.getParamAndVarConst();
            short firstUndefVar = -1;
            for (int i3 = 0; i3 != varCount; i3++) {
                short reg2 = -1;
                if (i3 < paramCount) {
                    if (!this.inDirectCallFunction) {
                        reg2 = getNewWordLocal();
                        this.cfw.addALoad(this.argsLocal);
                        this.cfw.addPush(i3);
                        this.cfw.add(50);
                        this.cfw.addAStore(reg2);
                    }
                } else if (this.fnCurrent.isNumberVar(i3)) {
                    reg2 = getNewWordPairLocal(constDeclarations[i3]);
                    this.cfw.addPush(0.0d);
                    this.cfw.addDStore(reg2);
                } else {
                    reg2 = getNewWordLocal(constDeclarations[i3]);
                    if (firstUndefVar == -1) {
                        Codegen.pushUndefined(this.cfw);
                        firstUndefVar = reg2;
                    } else {
                        this.cfw.addALoad(firstUndefVar);
                    }
                    this.cfw.addAStore(reg2);
                }
                if (reg2 >= 0) {
                    if (constDeclarations[i3]) {
                        this.cfw.addPush(0);
                        this.cfw.addIStore((this.fnCurrent.isNumberVar(i3) ? (short) 2 : (short) 1) + reg2);
                    }
                    this.varRegisters[i3] = reg2;
                }
                if (this.compilerEnv.isGenerateDebugInfo()) {
                    String name = this.fnCurrent.fnode.getParamOrVarName(i3);
                    String type = this.fnCurrent.isNumberVar(i3) ? "D" : "Ljava/lang/Object;";
                    int startPC = this.cfw.getCurrentCodeOffset();
                    if (reg2 < 0) {
                        reg2 = this.varRegisters[i3];
                    }
                    this.cfw.addVariableDescriptor(name, type, startPC, reg2);
                }
            }
            return;
        }
        int parmCount2 = 0;
        if (this.scriptOrFn instanceof FunctionNode) {
            parmCount2 = ((FunctionNode) this.scriptOrFn).getFunctionType() == 4 ? 1 : 0;
        }
        if (this.fnCurrent != null) {
            debugVariableName = "activation";
            this.cfw.addALoad(this.funObjLocal);
            this.cfw.addALoad(this.contextLocal);
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.addALoad(this.argsLocal);
            this.cfw.addPush(this.scriptOrFn.isInStrictMode());
            this.cfw.addPush(this.scriptOrFn.hasRestParameter());
            String methodName = parmCount2 != 0 ? "createArrowFunctionActivation" : "createFunctionActivation";
            addScriptRuntimeInvoke(methodName, "(Lorg/mozilla/javascript/NativeFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;ZZ)Lorg/mozilla/javascript/Scriptable;");
            this.cfw.addAStore(this.variableObjectLocal);
            this.cfw.addALoad(this.contextLocal);
            this.cfw.addALoad(this.variableObjectLocal);
            addScriptRuntimeInvoke("enterActivationFunction", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V");
        } else {
            debugVariableName = "global";
            this.cfw.addALoad(this.funObjLocal);
            this.cfw.addALoad(this.thisObjLocal);
            this.cfw.addALoad(this.contextLocal);
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.addPush(0);
            addScriptRuntimeInvoke("initScript", "(Lorg/mozilla/javascript/NativeFunction;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V");
        }
        this.enterAreaStartLabel = this.cfw.acquireLabel();
        this.epilogueLabel = this.cfw.acquireLabel();
        this.cfw.markLabel(this.enterAreaStartLabel);
        generateNestedFunctionInits();
        if (this.compilerEnv.isGenerateDebugInfo()) {
            this.cfw.addVariableDescriptor(debugVariableName, "Lorg/mozilla/javascript/Scriptable;", this.cfw.getCurrentCodeOffset(), this.variableObjectLocal);
        }
        if (this.fnCurrent == null) {
            this.popvLocal = getNewWordLocal();
            Codegen.pushUndefined(this.cfw);
            this.cfw.addAStore(this.popvLocal);
            int linenum = this.scriptOrFn.getEndLineno();
            if (linenum != -1) {
                this.cfw.addLineNumberEntry((short) linenum);
                return;
            }
            return;
        }
        if (this.fnCurrent.itsContainsCalls0) {
            this.itsZeroArgArray = getNewWordLocal();
            this.cfw.add(ByteCode.GETSTATIC, "org/mozilla/javascript/ScriptRuntime", "emptyArgs", "[Ljava/lang/Object;");
            this.cfw.addAStore(this.itsZeroArgArray);
        }
        if (this.fnCurrent.itsContainsCalls1) {
            this.itsOneArgArray = getNewWordLocal();
            this.cfw.addPush(1);
            this.cfw.add(ByteCode.ANEWARRAY, "java/lang/Object");
            this.cfw.addAStore(this.itsOneArgArray);
        }
    }

    private void generateGetGeneratorResumptionPoint() {
        this.cfw.addALoad(this.generatorStateLocal);
        this.cfw.add(180, "org/mozilla/javascript/optimizer/OptRuntime$GeneratorState", "resumptionPoint", "I");
    }

    private void generateSetGeneratorResumptionPoint(int nextState) {
        this.cfw.addALoad(this.generatorStateLocal);
        this.cfw.addLoadConstant(nextState);
        this.cfw.add(ByteCode.PUTFIELD, "org/mozilla/javascript/optimizer/OptRuntime$GeneratorState", "resumptionPoint", "I");
    }

    private void generateGetGeneratorStackState() {
        this.cfw.addALoad(this.generatorStateLocal);
        addOptRuntimeInvoke("getGeneratorStackState", "(Ljava/lang/Object;)[Ljava/lang/Object;");
    }

    private void generateEpilogue() {
        if (this.compilerEnv.isGenerateObserverCount()) {
            addInstructionCount();
        }
        if (this.isGenerator) {
            Map<Node, int[]> liveLocals = ((FunctionNode) this.scriptOrFn).getLiveLocals();
            if (liveLocals != null) {
                List<Node> nodes = ((FunctionNode) this.scriptOrFn).getResumptionPoints();
                for (Node node : nodes) {
                    int[] live = liveLocals.get(node);
                    if (live != null) {
                        this.cfw.markTableSwitchCase(this.generatorSwitch, getNextGeneratorState(node));
                        generateGetGeneratorLocalsState();
                        for (int j = 0; j < live.length; j++) {
                            this.cfw.add(89);
                            this.cfw.addLoadConstant(j);
                            this.cfw.add(50);
                            this.cfw.addAStore(live[j]);
                        }
                        this.cfw.add(87);
                        this.cfw.add(167, getTargetLabel(node));
                    }
                }
            }
            if (this.finallys != null) {
                for (Map.Entry<Node, FinallyReturnPoint> e : this.finallys.entrySet()) {
                    if (e.getKey().getType() == 129) {
                        FinallyReturnPoint ret = e.getValue();
                        this.cfw.markLabel(ret.tableLabel, (short) 1);
                        int startSwitch = this.cfw.addTableSwitch(0, ret.jsrPoints.size() - 1);
                        int c = 0;
                        this.cfw.markTableSwitchDefault(startSwitch);
                        for (int i = 0; i < ret.jsrPoints.size(); i++) {
                            this.cfw.markTableSwitchCase(startSwitch, c);
                            this.cfw.add(167, ret.jsrPoints.get(i).intValue());
                            c++;
                        }
                    }
                }
            }
        }
        if (this.epilogueLabel != -1) {
            this.cfw.markLabel(this.epilogueLabel);
        }
        if (this.isGenerator) {
            if (((FunctionNode) this.scriptOrFn).getResumptionPoints() != null) {
                this.cfw.markTableSwitchDefault(this.generatorSwitch);
            }
            generateSetGeneratorResumptionPoint(-1);
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.addALoad(this.generatorStateLocal);
            addOptRuntimeInvoke("throwStopIteration", "(Ljava/lang/Object;Ljava/lang/Object;)V");
            Codegen.pushUndefined(this.cfw);
            this.cfw.add(ByteCode.ARETURN);
            return;
        }
        if (this.hasVarsInRegs) {
            this.cfw.add(ByteCode.ARETURN);
            return;
        }
        if (this.fnCurrent == null) {
            this.cfw.addALoad(this.popvLocal);
            this.cfw.add(ByteCode.ARETURN);
            return;
        }
        generateActivationExit();
        this.cfw.add(ByteCode.ARETURN);
        int finallyHandler = this.cfw.acquireLabel();
        this.cfw.markHandler(finallyHandler);
        short exceptionObject = getNewWordLocal();
        this.cfw.addAStore(exceptionObject);
        generateActivationExit();
        this.cfw.addALoad(exceptionObject);
        releaseWordLocal(exceptionObject);
        this.cfw.add(ByteCode.ATHROW);
        this.cfw.addExceptionHandler(this.enterAreaStartLabel, this.epilogueLabel, finallyHandler, null);
    }

    private void generateGetGeneratorLocalsState() {
        this.cfw.addALoad(this.generatorStateLocal);
        addOptRuntimeInvoke("getGeneratorLocalsState", "(Ljava/lang/Object;)[Ljava/lang/Object;");
    }

    private void generateSetGeneratorReturnValue() {
        this.cfw.addALoad(this.generatorStateLocal);
        this.cfw.add(95);
        addOptRuntimeInvoke("setGeneratorReturnValue", "(Ljava/lang/Object;Ljava/lang/Object;)V");
    }

    private void generateActivationExit() {
        if (this.fnCurrent == null || this.hasVarsInRegs) {
            throw Kit.codeBug();
        }
        this.cfw.addALoad(this.contextLocal);
        addScriptRuntimeInvoke("exitActivationFunction", "(Lorg/mozilla/javascript/Context;)V");
    }

    private void generateStatement(Node node) {
        updateLineNumber(node);
        int type = node.getType();
        Node child = node.getFirstChild();
        int i = 2;
        switch (type) {
            case 2:
                generateExpression(child, node);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("enterWith", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;");
                this.cfw.addAStore(this.variableObjectLocal);
                incReferenceWordLocal(this.variableObjectLocal);
                return;
            case 3:
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("leaveWith", "(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;");
                this.cfw.addAStore(this.variableObjectLocal);
                decReferenceWordLocal(this.variableObjectLocal);
                return;
            case 4:
            case 65:
                if (child != null) {
                    generateExpression(child, node);
                } else if (type == 4) {
                    Codegen.pushUndefined(this.cfw);
                } else {
                    if (this.popvLocal < 0) {
                        throw Codegen.badTree();
                    }
                    this.cfw.addALoad(this.popvLocal);
                }
                if (this.isGenerator) {
                    generateSetGeneratorReturnValue();
                }
                if (this.compilerEnv.isGenerateObserverCount()) {
                    addInstructionCount();
                }
                if (this.epilogueLabel == -1) {
                    if (!this.hasVarsInRegs) {
                        throw Codegen.badTree();
                    }
                    this.epilogueLabel = this.cfw.acquireLabel();
                }
                this.cfw.add(167, this.epilogueLabel);
                return;
            case 5:
            case 6:
            case 7:
            case 139:
                if (this.compilerEnv.isGenerateObserverCount()) {
                    addInstructionCount();
                }
                visitGoto((Jump) node, type, child);
                return;
            case 50:
                generateExpression(child, node);
                if (this.compilerEnv.isGenerateObserverCount()) {
                    addInstructionCount();
                }
                generateThrowJavaScriptException();
                return;
            case 51:
                if (this.compilerEnv.isGenerateObserverCount()) {
                    addInstructionCount();
                }
                this.cfw.addALoad(getLocalBlockRegister(node));
                this.cfw.add(ByteCode.ATHROW);
                return;
            case 57:
                this.cfw.setStackTop((short) 0);
                int local = getLocalBlockRegister(node);
                int scopeIndex = node.getExistingIntProp(14);
                String name = null;
                if (child.getType() == 39) {
                    name = child.getString();
                }
                generateExpression(child.getNext(), node);
                if (scopeIndex == 0) {
                    this.cfw.add(1);
                } else {
                    this.cfw.addALoad(local);
                }
                if (name != null) {
                    this.cfw.addPush(name);
                } else {
                    this.cfw.add(1);
                }
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("newCatchScope", "(Ljava/lang/Throwable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;");
                this.cfw.addAStore(local);
                return;
            case 58:
            case 59:
            case 60:
            case 61:
                generateExpression(child, node);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                if (type == 58) {
                    i = 0;
                } else if (type == 59) {
                    i = 1;
                } else if (type == 61) {
                    i = 6;
                }
                int enumType = i;
                this.cfw.addPush(enumType);
                addScriptRuntimeInvoke("enumInit", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;");
                this.cfw.addAStore(getLocalBlockRegister(node));
                return;
            case 84:
                visitTryCatchFinally((Jump) node, child);
                return;
            case 113:
                int fnIndex = node.getExistingIntProp(1);
                OptFunctionNode ofn = OptFunctionNode.get(this.scriptOrFn, fnIndex);
                int t = ofn.fnode.getFunctionType();
                if (t == 3) {
                    visitFunction(ofn, t);
                    return;
                } else {
                    if (t != 1) {
                        throw Codegen.badTree();
                    }
                    return;
                }
            case 118:
                if (this.compilerEnv.isGenerateObserverCount()) {
                    addInstructionCount();
                }
                visitSwitch((Jump) node, child);
                return;
            case 127:
            case 132:
            case 133:
            case 134:
            case 136:
            case 140:
                if (this.compilerEnv.isGenerateObserverCount()) {
                    addInstructionCount(1);
                }
                while (child != null) {
                    generateStatement(child);
                    child = child.getNext();
                }
                return;
            case 129:
                if (this.isGenerator) {
                    if (this.compilerEnv.isGenerateObserverCount()) {
                        saveCurrentCodeOffset();
                    }
                    this.cfw.setStackTop((short) 1);
                    int finallyRegister = getNewWordLocal();
                    int finallyStart = this.cfw.acquireLabel();
                    int finallyEnd = this.cfw.acquireLabel();
                    this.cfw.markLabel(finallyStart);
                    generateIntegerWrap();
                    this.cfw.addAStore(finallyRegister);
                    while (child != null) {
                        generateStatement(child);
                        child = child.getNext();
                    }
                    this.cfw.addALoad(finallyRegister);
                    this.cfw.add(ByteCode.CHECKCAST, "java/lang/Integer");
                    generateIntegerUnwrap();
                    FinallyReturnPoint ret = this.finallys.get(node);
                    ret.tableLabel = this.cfw.acquireLabel();
                    this.cfw.add(167, ret.tableLabel);
                    this.cfw.setStackTop((short) 0);
                    releaseWordLocal((short) finallyRegister);
                    this.cfw.markLabel(finallyEnd);
                    return;
                }
                return;
            case 135:
                if (this.compilerEnv.isGenerateObserverCount()) {
                    addInstructionCount();
                }
                int label = getTargetLabel(node);
                this.cfw.markLabel(label);
                if (this.compilerEnv.isGenerateObserverCount()) {
                    saveCurrentCodeOffset();
                    return;
                }
                return;
            case 137:
                if (child.getType() == 56) {
                    visitSetVar(child, child.getFirstChild(), false);
                    return;
                }
                if (child.getType() == 160) {
                    visitSetConstVar(child, child.getFirstChild(), false);
                    return;
                }
                if (child.getType() == 73 || child.getType() == 169) {
                    generateYieldPoint(child, false);
                    return;
                }
                generateExpression(child, node);
                if (node.getIntProp(8, -1) == -1) {
                    this.cfw.add(87);
                    return;
                } else {
                    this.cfw.add(88);
                    return;
                }
            case 138:
                generateExpression(child, node);
                if (this.popvLocal < 0) {
                    this.popvLocal = getNewWordLocal();
                }
                this.cfw.addAStore(this.popvLocal);
                return;
            case 145:
                boolean prevLocal = this.inLocalBlock;
                this.inLocalBlock = true;
                int local2 = getNewWordLocal();
                if (this.isGenerator) {
                    this.cfw.add(1);
                    this.cfw.addAStore(local2);
                }
                node.putIntProp(2, local2);
                while (child != null) {
                    generateStatement(child);
                    child = child.getNext();
                }
                releaseWordLocal((short) local2);
                node.removeProp(2);
                this.inLocalBlock = prevLocal;
                return;
            case 164:
                return;
            default:
                throw Codegen.badTree();
        }
    }

    private void generateIntegerWrap() {
        this.cfw.addInvoke(ByteCode.INVOKESTATIC, "java/lang/Integer", "valueOf", "(I)Ljava/lang/Integer;");
    }

    private void generateIntegerUnwrap() {
        this.cfw.addInvoke(ByteCode.INVOKEVIRTUAL, "java/lang/Integer", "intValue", "()I");
    }

    private void generateThrowJavaScriptException() {
        this.cfw.add(ByteCode.NEW, "org/mozilla/javascript/JavaScriptException");
        this.cfw.add(90);
        this.cfw.add(95);
        this.cfw.addPush(this.scriptOrFn.getSourceName());
        this.cfw.addPush(this.itsLineNumber);
        this.cfw.addInvoke(ByteCode.INVOKESPECIAL, "org/mozilla/javascript/JavaScriptException", "<init>", "(Ljava/lang/Object;Ljava/lang/String;I)V");
        this.cfw.add(ByteCode.ATHROW);
    }

    private int getNextGeneratorState(Node node) {
        int nodeIndex = ((FunctionNode) this.scriptOrFn).getResumptionPoints().indexOf(node);
        return nodeIndex + 1;
    }

    private void generateExpression(Node node, Node parent) {
        String methodName;
        String signature;
        int i;
        int type = node.getType();
        Node child = node.getFirstChild();
        switch (type) {
            case 8:
                visitSetName(node, child);
                return;
            case 9:
            case 10:
            case 11:
            case 18:
            case 19:
            case 20:
                visitBitOp(node, type, child);
                return;
            case 12:
            case 13:
            case 46:
            case 47:
                int trueGOTO = this.cfw.acquireLabel();
                int falseGOTO = this.cfw.acquireLabel();
                visitIfJumpEqOp(node, child, trueGOTO, falseGOTO);
                addJumpedBooleanWrap(trueGOTO, falseGOTO);
                return;
            case 14:
            case 15:
            case 16:
            case 17:
            case 52:
            case 53:
                int trueGOTO2 = this.cfw.acquireLabel();
                int falseGOTO2 = this.cfw.acquireLabel();
                visitIfJumpRelOp(node, child, trueGOTO2, falseGOTO2);
                addJumpedBooleanWrap(trueGOTO2, falseGOTO2);
                return;
            case 21:
                generateExpression(child, node);
                generateExpression(child.getNext(), node);
                switch (node.getIntProp(8, -1)) {
                    case 0:
                        this.cfw.add(99);
                        return;
                    case 1:
                        this.cfw.addALoad(this.contextLocal);
                        addOptRuntimeInvoke("add", "(DLjava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                        return;
                    case 2:
                        this.cfw.addALoad(this.contextLocal);
                        addOptRuntimeInvoke("add", "(Ljava/lang/Object;DLorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                        return;
                    default:
                        this.cfw.addALoad(this.contextLocal);
                        addScriptRuntimeInvoke("add", "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                        return;
                }
            case 22:
            case 23:
            case 24:
            case 25:
                visitArithmetic(node, type, child, parent);
                return;
            case 26:
                int trueTarget = this.cfw.acquireLabel();
                int falseTarget = this.cfw.acquireLabel();
                int beyond = this.cfw.acquireLabel();
                generateIfJump(child, node, trueTarget, falseTarget);
                this.cfw.markLabel(trueTarget);
                this.cfw.add(ByteCode.GETSTATIC, "java/lang/Boolean", "FALSE", "Ljava/lang/Boolean;");
                this.cfw.add(167, beyond);
                this.cfw.markLabel(falseTarget);
                this.cfw.add(ByteCode.GETSTATIC, "java/lang/Boolean", "TRUE", "Ljava/lang/Boolean;");
                this.cfw.markLabel(beyond);
                this.cfw.adjustStackTop(-1);
                return;
            case 27:
                visitBitNot(node, child);
                return;
            case 28:
                int childNumberFlag = node.getIntProp(8, -1);
                generateExpression(child, node);
                if (childNumberFlag == -1) {
                    addObjectToDouble();
                    addDoubleWrap();
                    return;
                }
                return;
            case 29:
                int childNumberFlag2 = node.getIntProp(8, -1);
                generateExpression(child, node);
                if (childNumberFlag2 == -1) {
                    addObjectToNumeric();
                    addScriptRuntimeInvoke("negate", "(Ljava/lang/Number;)Ljava/lang/Number;");
                    return;
                } else {
                    this.cfw.add(119);
                    return;
                }
            case 30:
            case 38:
                int specialType = node.getIntProp(10, 0);
                if (specialType == 0) {
                    OptFunctionNode target = (OptFunctionNode) node.getProp(9);
                    if (target != null) {
                        visitOptimizedCall(node, target, type, child);
                        return;
                    } else if (type == 38) {
                        visitStandardCall(node, child);
                        return;
                    } else {
                        visitStandardNew(node, child);
                        return;
                    }
                }
                visitSpecialCall(node, type, specialType, child);
                return;
            case 31:
                boolean isName = child.getType() == 49;
                generateExpression(child, node);
                generateExpression(child.getNext(), node);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addPush(isName);
                addScriptRuntimeInvoke("delete", "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Z)Ljava/lang/Object;");
                return;
            case 32:
                generateExpression(child, node);
                addScriptRuntimeInvoke("typeof", "(Ljava/lang/Object;)Ljava/lang/String;");
                return;
            case 33:
            case 34:
                visitGetProp(node, child);
                return;
            case 35:
            case 143:
                visitSetProp(type, node, child);
                return;
            case 36:
                generateExpression(child, node);
                generateExpression(child.getNext(), node);
                this.cfw.addALoad(this.contextLocal);
                if (node.getIntProp(8, -1) != -1) {
                    addScriptRuntimeInvoke("getObjectIndex", "(Ljava/lang/Object;DLorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                    return;
                } else {
                    this.cfw.addALoad(this.variableObjectLocal);
                    addScriptRuntimeInvoke("getObjectElem", "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
                    return;
                }
            case 37:
            case 144:
                visitSetElem(type, node, child);
                return;
            case 39:
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                this.cfw.addPush(node.getString());
                addScriptRuntimeInvoke("name", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;");
                return;
            case 40:
                double num = node.getDouble();
                if (node.getIntProp(8, -1) == -1) {
                    this.codegen.pushNumberAsObject(this.cfw, num);
                    return;
                } else {
                    this.cfw.addPush(num);
                    return;
                }
            case 41:
                this.cfw.addPush(node.getString());
                return;
            case 42:
                this.cfw.add(1);
                return;
            case 43:
                this.cfw.addALoad(this.thisObjLocal);
                return;
            case 44:
                this.cfw.add(ByteCode.GETSTATIC, "java/lang/Boolean", "FALSE", "Ljava/lang/Boolean;");
                return;
            case 45:
                this.cfw.add(ByteCode.GETSTATIC, "java/lang/Boolean", "TRUE", "Ljava/lang/Boolean;");
                return;
            case 48:
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                int i2 = node.getExistingIntProp(4);
                this.cfw.add(ByteCode.GETSTATIC, this.codegen.mainClassName, this.codegen.getCompiledRegexpName(this.scriptOrFn, i2), "Ljava/lang/Object;");
                this.cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/ScriptRuntime", "wrapRegExp", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;");
                return;
            case 49:
                break;
            case 50:
            case 51:
            case 57:
            case 58:
            case 59:
            case 60:
            case 61:
            case 65:
            case 84:
            case 85:
            case 86:
            case 87:
            case 88:
            case 89:
            case 90:
            case 91:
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
            case 105:
            case 107:
            case 112:
            case 114:
            case 115:
            case 116:
            case 117:
            case 118:
            case 119:
            case 120:
            case 121:
            case 122:
            case 123:
            case 124:
            case 125:
            case 126:
            case 127:
            case 128:
            case 129:
            case 131:
            case 132:
            case 133:
            case 134:
            case 135:
            case 136:
            case 137:
            case 138:
            case 139:
            case 140:
            case 145:
            case 147:
            case 148:
            case 149:
            case 151:
            case 152:
            case 155:
            case 156:
            case 157:
            case 158:
            case 162:
            case 164:
            case 165:
            case 166:
            case 167:
            case 168:
            default:
                throw new RuntimeException("Unexpected node type " + type);
            case 54:
                this.cfw.addALoad(getLocalBlockRegister(node));
                return;
            case 55:
                visitGetVar(node);
                return;
            case 56:
                visitSetVar(node, child, true);
                return;
            case 62:
            case 63:
                int local = getLocalBlockRegister(node);
                this.cfw.addALoad(local);
                this.cfw.addALoad(this.contextLocal);
                if (type == 62) {
                    addScriptRuntimeInvoke("enumNext", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Boolean;");
                    return;
                } else {
                    addScriptRuntimeInvoke("enumId", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                    return;
                }
            case 64:
                this.cfw.add(42);
                return;
            case 66:
                visitArrayLiteral(node, child, false);
                return;
            case 67:
                visitObjectLiteral(node, child, false);
                return;
            case 68:
                generateExpression(child, node);
                this.cfw.addALoad(this.contextLocal);
                addScriptRuntimeInvoke("refGet", "(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                return;
            case 69:
            case 146:
                generateExpression(child, node);
                Node child2 = child.getNext();
                if (type == 146) {
                    this.cfw.add(89);
                    this.cfw.addALoad(this.contextLocal);
                    addScriptRuntimeInvoke("refGet", "(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                }
                generateExpression(child2, node);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("refSet", "(Lorg/mozilla/javascript/Ref;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
                return;
            case 70:
                generateExpression(child, node);
                this.cfw.addALoad(this.contextLocal);
                addScriptRuntimeInvoke("refDel", "(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                return;
            case 71:
                generateFunctionAndThisObj(child, node);
                generateCallArgArray(node, child.getNext(), false);
                this.cfw.addALoad(this.contextLocal);
                addScriptRuntimeInvoke("callRef", "(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Ref;");
                return;
            case 72:
                String special = (String) node.getProp(17);
                generateExpression(child, node);
                this.cfw.addPush(special);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("specialRef", "(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Ref;");
                return;
            case 73:
            case 169:
                generateYieldPoint(node, true);
                return;
            case 74:
                visitStrictSetName(node, child);
                return;
            case 75:
                visitExponentiation(node, child, parent);
                return;
            case 76:
                generateExpression(child, node);
                this.cfw.addALoad(this.contextLocal);
                addScriptRuntimeInvoke("setDefaultNamespace", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
                return;
            case 77:
                generateExpression(child, node);
                this.cfw.addALoad(this.contextLocal);
                addScriptRuntimeInvoke("escapeAttributeValue", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/String;");
                return;
            case 78:
                generateExpression(child, node);
                this.cfw.addALoad(this.contextLocal);
                addScriptRuntimeInvoke("escapeTextValue", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/String;");
                return;
            case 79:
            case 80:
            case 81:
            case 82:
                int memberTypeFlags = node.getIntProp(16, 0);
                do {
                    generateExpression(child, node);
                    child = child.getNext();
                } while (child != null);
                this.cfw.addALoad(this.contextLocal);
                switch (type) {
                    case 79:
                        methodName = "memberRef";
                        signature = "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;I)Lorg/mozilla/javascript/Ref;";
                        break;
                    case 80:
                        methodName = "memberRef";
                        signature = "(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;I)Lorg/mozilla/javascript/Ref;";
                        break;
                    case 81:
                        methodName = "nameRef";
                        signature = "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Ref;";
                        this.cfw.addALoad(this.variableObjectLocal);
                        break;
                    case 82:
                        methodName = "nameRef";
                        signature = "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Ref;";
                        this.cfw.addALoad(this.variableObjectLocal);
                        break;
                    default:
                        throw Kit.codeBug();
                }
                this.cfw.addPush(memberTypeFlags);
                addScriptRuntimeInvoke(methodName, signature);
                return;
            case 83:
                byte[] bytes = node.getBigInt().toByteArray();
                this.cfw.add(ByteCode.NEW, "java/math/BigInteger");
                this.cfw.add(89);
                this.cfw.addPush(bytes.length);
                this.cfw.add(ByteCode.NEWARRAY, 8);
                for (int i3 = 0; i3 < bytes.length; i3++) {
                    this.cfw.add(89);
                    this.cfw.addPush(i3);
                    this.cfw.add(16, bytes[i3]);
                    this.cfw.add(84);
                }
                this.cfw.addInvoke(ByteCode.INVOKESPECIAL, "java/math/BigInteger", "<init>", "([B)V");
                return;
            case 92:
                for (Node next = child.getNext(); next != null; next = next.getNext()) {
                    generateExpression(child, node);
                    this.cfw.add(87);
                    child = next;
                }
                generateExpression(child, node);
                return;
            case 106:
                Node ifThen = child.getNext();
                Node ifElse = ifThen.getNext();
                generateExpression(child, node);
                addScriptRuntimeInvoke("toBoolean", "(Ljava/lang/Object;)Z");
                int elseTarget = this.cfw.acquireLabel();
                this.cfw.add(153, elseTarget);
                short stack = this.cfw.getStackTop();
                generateExpression(ifThen, node);
                int afterHook = this.cfw.acquireLabel();
                this.cfw.add(167, afterHook);
                this.cfw.markLabel(elseTarget, stack);
                generateExpression(ifElse, node);
                this.cfw.markLabel(afterHook);
                return;
            case 108:
            case 109:
                generateExpression(child, node);
                this.cfw.add(89);
                addScriptRuntimeInvoke("toBoolean", "(Ljava/lang/Object;)Z");
                int falseTarget2 = this.cfw.acquireLabel();
                if (type == 109) {
                    this.cfw.add(153, falseTarget2);
                } else {
                    this.cfw.add(154, falseTarget2);
                }
                this.cfw.add(87);
                generateExpression(child.getNext(), node);
                this.cfw.markLabel(falseTarget2);
                return;
            case 110:
            case 111:
                visitIncDec(node);
                return;
            case 113:
                if (this.fnCurrent != null || parent.getType() != 140) {
                    int fnIndex = node.getExistingIntProp(1);
                    OptFunctionNode ofn = OptFunctionNode.get(this.scriptOrFn, fnIndex);
                    int t = ofn.fnode.getFunctionType();
                    if (t != 2 && t != 4) {
                        throw Codegen.badTree();
                    }
                    visitFunction(ofn, t);
                    return;
                }
                return;
            case 130:
                generateExpression(child, node);
                this.cfw.add(87);
                Codegen.pushUndefined(this.cfw);
                return;
            case 141:
                visitTypeofname(node);
                return;
            case 142:
                return;
            case 150:
                visitDotQuery(node, child);
                return;
            case 153:
                int prop = -1;
                if (child.getType() != 40) {
                    i = 8;
                } else {
                    i = 8;
                    prop = child.getIntProp(8, -1);
                }
                if (prop != -1) {
                    child.removeProp(i);
                    generateExpression(child, node);
                    child.putIntProp(i, prop);
                    return;
                } else {
                    generateExpression(child, node);
                    addDoubleWrap();
                    return;
                }
            case 154:
                generateExpression(child, node);
                addObjectToDouble();
                return;
            case 159:
                visitSetConst(node, child);
                return;
            case 160:
                visitSetConstVar(node, child, true);
                return;
            case 161:
                Node expr = child.getNext();
                generateStatement(child);
                generateExpression(expr, node);
                return;
            case 163:
                Node with = child.getNext();
                Node leaveWith = with.getNext();
                generateStatement(child);
                generateExpression(with.getFirstChild(), with);
                generateStatement(leaveWith);
                return;
            case 170:
                visitTemplateLiteral(node);
                return;
        }
        while (child != null) {
            generateExpression(child, node);
            child = child.getNext();
        }
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addPush(node.getString());
        addScriptRuntimeInvoke("bind", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;");
    }

    private Node findNestedYield(Node node) {
        for (Node child = node.getFirstChild(); child != null; child = child.getNext()) {
            if (child.getType() == 73 || child.getType() == 169) {
                return child;
            }
            Node grandchild = findNestedYield(child);
            if (grandchild != null) {
                return grandchild;
            }
        }
        return null;
    }

    private void generateYieldPoint(Node node, boolean exprContext) {
        if (this.unnestedYields.containsKey(node)) {
            if (exprContext) {
                this.cfw.addALoad(this.variableObjectLocal);
                this.cfw.addLoadConstant(this.unnestedYields.get(node));
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("getObjectPropNoWarn", "(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
                return;
            }
            return;
        }
        Node nestedYield = findNestedYield(node);
        if (nestedYield != null) {
            generateYieldPoint(nestedYield, true);
            String nn = "__nested__yield__" + this.unnestedYieldCount;
            this.unnestedYieldCount++;
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.add(95);
            this.cfw.addLoadConstant(nn);
            this.cfw.add(95);
            this.cfw.addALoad(this.contextLocal);
            addScriptRuntimeInvoke("setObjectProp", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
            this.cfw.add(87);
            this.unnestedYields.put(nestedYield, nn);
        }
        generateLocalYieldPoint(node, exprContext);
    }

    private void generateLocalYieldPoint(Node node, boolean exprContext) {
        int top = this.cfw.getStackTop();
        this.maxStack = this.maxStack > top ? this.maxStack : top;
        if (top != 0) {
            generateGetGeneratorStackState();
            for (int i = 0; i < top; i++) {
                this.cfw.add(90);
                this.cfw.add(95);
                this.cfw.addLoadConstant(i);
                this.cfw.add(95);
                this.cfw.add(83);
            }
            this.cfw.add(87);
        }
        Node child = node.getFirstChild();
        if (child != null) {
            generateExpression(child, node);
        } else {
            Codegen.pushUndefined(this.cfw);
        }
        if (node.getType() == 169) {
            this.cfw.add(ByteCode.NEW, "org/mozilla/javascript/ES6Generator$YieldStarResult");
            this.cfw.add(90);
            this.cfw.add(95);
            this.cfw.addInvoke(ByteCode.INVOKESPECIAL, "org/mozilla/javascript/ES6Generator$YieldStarResult", "<init>", "(Ljava/lang/Object;)V");
        }
        int nextState = getNextGeneratorState(node);
        generateSetGeneratorResumptionPoint(nextState);
        boolean hasLocals = generateSaveLocals(node);
        this.cfw.add(ByteCode.ARETURN);
        generateCheckForThrowOrClose(getTargetLabel(node), hasLocals, nextState);
        if (top != 0) {
            generateGetGeneratorStackState();
            for (int i2 = top - 1; i2 >= 0; i2--) {
                this.cfw.add(89);
                this.cfw.addLoadConstant(i2);
                this.cfw.add(50);
                this.cfw.add(95);
            }
            this.cfw.add(87);
        }
        if (exprContext) {
            this.cfw.addALoad(this.argsLocal);
        }
    }

    private void generateCheckForThrowOrClose(int label, boolean hasLocals, int nextState) {
        int throwLabel = this.cfw.acquireLabel();
        int closeLabel = this.cfw.acquireLabel();
        this.cfw.markLabel(throwLabel);
        this.cfw.addALoad(this.argsLocal);
        generateThrowJavaScriptException();
        this.cfw.markLabel(closeLabel);
        this.cfw.addALoad(this.argsLocal);
        this.cfw.add(ByteCode.CHECKCAST, "java/lang/Throwable");
        this.cfw.add(ByteCode.ATHROW);
        if (label != -1) {
            this.cfw.markLabel(label);
        }
        if (!hasLocals) {
            this.cfw.markTableSwitchCase(this.generatorSwitch, nextState);
        }
        this.cfw.addILoad(this.operationLocal);
        this.cfw.addLoadConstant(2);
        this.cfw.add(159, closeLabel);
        this.cfw.addILoad(this.operationLocal);
        this.cfw.addLoadConstant(1);
        this.cfw.add(159, throwLabel);
    }

    private void visitTemplateLiteral(Node node) {
        int index = node.getExistingIntProp(28);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.add(ByteCode.GETSTATIC, this.codegen.mainClassName, this.codegen.getTemplateLiteralName(this.scriptOrFn), "[Ljava/lang/Object;");
        this.cfw.addPush(index);
        this.cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/ScriptRuntime", "getTemplateLiteralCallSite", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Lorg/mozilla/javascript/Scriptable;");
    }

    private void generateIfJump(Node node, Node parent, int trueLabel, int falseLabel) {
        int type = node.getType();
        Node child = node.getFirstChild();
        switch (type) {
            case 12:
            case 13:
            case 46:
            case 47:
                visitIfJumpEqOp(node, child, trueLabel, falseLabel);
                break;
            case 14:
            case 15:
            case 16:
            case 17:
            case 52:
            case 53:
                visitIfJumpRelOp(node, child, trueLabel, falseLabel);
                break;
            case 26:
                generateIfJump(child, node, falseLabel, trueLabel);
                break;
            case 108:
            case 109:
                int interLabel = this.cfw.acquireLabel();
                if (type == 109) {
                    generateIfJump(child, node, interLabel, falseLabel);
                } else {
                    generateIfJump(child, node, trueLabel, interLabel);
                }
                this.cfw.markLabel(interLabel);
                generateIfJump(child.getNext(), node, trueLabel, falseLabel);
                break;
            default:
                generateExpression(node, parent);
                addScriptRuntimeInvoke("toBoolean", "(Ljava/lang/Object;)Z");
                this.cfw.add(154, trueLabel);
                this.cfw.add(167, falseLabel);
                break;
        }
    }

    private void visitFunction(OptFunctionNode ofn, int functionType) {
        int fnIndex = this.codegen.getIndex(ofn.fnode);
        this.cfw.add(ByteCode.NEW, this.codegen.mainClassName);
        this.cfw.add(89);
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addPush(fnIndex);
        this.cfw.addInvoke(ByteCode.INVOKESPECIAL, this.codegen.mainClassName, "<init>", "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;I)V");
        if (functionType == 4) {
            this.cfw.addALoad(this.contextLocal);
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.addALoad(this.thisObjLocal);
            addOptRuntimeInvoke("bindThis", "(Lorg/mozilla/javascript/NativeFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Function;");
        }
        if (functionType == 2 || functionType == 4) {
            return;
        }
        this.cfw.addPush(functionType);
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addALoad(this.contextLocal);
        addOptRuntimeInvoke("initFunction", "(Lorg/mozilla/javascript/NativeFunction;ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;)V");
    }

    private int getTargetLabel(Node target) {
        int labelId = target.labelId();
        if (labelId == -1) {
            int labelId2 = this.cfw.acquireLabel();
            target.labelId(labelId2);
            return labelId2;
        }
        return labelId;
    }

    private void visitGoto(Jump node, int type, Node child) {
        Node target = node.target;
        if (type == 6 || type == 7) {
            if (child == null) {
                throw Codegen.badTree();
            }
            int targetLabel = getTargetLabel(target);
            int fallThruLabel = this.cfw.acquireLabel();
            if (type == 6) {
                generateIfJump(child, node, targetLabel, fallThruLabel);
            } else {
                generateIfJump(child, node, fallThruLabel, targetLabel);
            }
            this.cfw.markLabel(fallThruLabel);
            return;
        }
        if (type == 139) {
            if (this.isGenerator) {
                addGotoWithReturn(target);
                return;
            } else {
                inlineFinally(target);
                return;
            }
        }
        addGoto(target, 167);
    }

    private void addGotoWithReturn(Node target) {
        FinallyReturnPoint ret = this.finallys.get(target);
        this.cfw.addLoadConstant(ret.jsrPoints.size());
        addGoto(target, 167);
        this.cfw.add(87);
        int retLabel = this.cfw.acquireLabel();
        this.cfw.markLabel(retLabel);
        ret.jsrPoints.add(Integer.valueOf(retLabel));
    }

    private void generateArrayLiteralFactory(Node node, int count) {
        String methodName = this.codegen.getBodyMethodName(this.scriptOrFn) + "_literal" + count;
        initBodyGeneration();
        short s = this.firstFreeLocal;
        this.firstFreeLocal = (short) (s + 1);
        this.argsLocal = s;
        this.localsMax = this.firstFreeLocal;
        this.cfw.startMethod(methodName, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;", (short) 2);
        visitArrayLiteral(node, node.getFirstChild(), true);
        this.cfw.add(ByteCode.ARETURN);
        this.cfw.stopMethod((short) (this.localsMax + 1));
    }

    private void generateObjectLiteralFactory(Node node, int count) {
        String methodName = this.codegen.getBodyMethodName(this.scriptOrFn) + "_literal" + count;
        initBodyGeneration();
        short s = this.firstFreeLocal;
        this.firstFreeLocal = (short) (s + 1);
        this.argsLocal = s;
        this.localsMax = this.firstFreeLocal;
        this.cfw.startMethod(methodName, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;", (short) 2);
        visitObjectLiteral(node, node.getFirstChild(), true);
        this.cfw.add(ByteCode.ARETURN);
        this.cfw.stopMethod((short) (this.localsMax + 1));
    }

    private void visitArrayLiteral(Node node, Node child, boolean topLevel) {
        int count = 0;
        for (Node cursor = child; cursor != null; cursor = cursor.getNext()) {
            count++;
        }
        if (!topLevel && ((count > 10 || this.cfw.getCurrentCodeOffset() > 30000) && !this.hasVarsInRegs && !this.isGenerator && !this.inLocalBlock)) {
            if (this.literals == null) {
                this.literals = new LinkedList();
            }
            this.literals.add(node);
            String methodName = this.codegen.getBodyMethodName(this.scriptOrFn) + "_literal" + this.literals.size();
            this.cfw.addALoad(this.funObjLocal);
            this.cfw.addALoad(this.contextLocal);
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.addALoad(this.thisObjLocal);
            this.cfw.addALoad(this.argsLocal);
            this.cfw.addInvoke(ByteCode.INVOKEVIRTUAL, this.codegen.mainClassName, methodName, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;");
            return;
        }
        if (this.isGenerator) {
            for (int i = 0; i != count; i++) {
                generateExpression(child, node);
                child = child.getNext();
            }
            addNewObjectArray(count);
            for (int i2 = 0; i2 != count; i2++) {
                this.cfw.add(90);
                this.cfw.add(95);
                this.cfw.addPush((count - i2) - 1);
                this.cfw.add(95);
                this.cfw.add(83);
            }
        } else {
            addNewObjectArray(count);
            for (int i3 = 0; i3 != count; i3++) {
                this.cfw.add(89);
                this.cfw.addPush(i3);
                generateExpression(child, node);
                this.cfw.add(83);
                child = child.getNext();
            }
        }
        int[] skipIndexes = (int[]) node.getProp(11);
        if (skipIndexes == null) {
            this.cfw.add(1);
            this.cfw.add(3);
        } else {
            this.cfw.addPush(OptRuntime.encodeIntArray(skipIndexes));
            this.cfw.addPush(skipIndexes.length);
        }
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        addOptRuntimeInvoke("newArrayLiteral", "([Ljava/lang/Object;Ljava/lang/String;ILorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;");
    }

    private void addLoadPropertyIds(Object[] properties, int count) {
        addNewObjectArray(count);
        for (int i = 0; i != count; i++) {
            this.cfw.add(89);
            this.cfw.addPush(i);
            Object id = properties[i];
            if (id instanceof String) {
                this.cfw.addPush((String) id);
            } else {
                this.cfw.addPush(((Integer) id).intValue());
                addScriptRuntimeInvoke("wrapInt", "(I)Ljava/lang/Integer;");
            }
            this.cfw.add(83);
        }
    }

    private void addLoadPropertyValues(Node node, Node child, int count) {
        if (this.isGenerator) {
            for (int i = 0; i != count; i++) {
                int childType = child.getType();
                if (childType == 155 || childType == 156 || childType == 167) {
                    generateExpression(child.getFirstChild(), node);
                } else {
                    generateExpression(child, node);
                }
                child = child.getNext();
            }
            addNewObjectArray(count);
            for (int i2 = 0; i2 != count; i2++) {
                this.cfw.add(90);
                this.cfw.add(95);
                this.cfw.addPush((count - i2) - 1);
                this.cfw.add(95);
                this.cfw.add(83);
            }
            return;
        }
        addNewObjectArray(count);
        Node child2 = child;
        for (int i3 = 0; i3 != count; i3++) {
            this.cfw.add(89);
            this.cfw.addPush(i3);
            int childType2 = child2.getType();
            if (childType2 == 155 || childType2 == 156 || childType2 == 167) {
                generateExpression(child2.getFirstChild(), node);
            } else {
                generateExpression(child2, node);
            }
            this.cfw.add(83);
            child2 = child2.getNext();
        }
    }

    private void visitObjectLiteral(Node node, Node child, boolean topLevel) {
        Object[] properties = (Object[]) node.getProp(12);
        int count = properties == null ? 0 : properties.length;
        if (!topLevel && ((count > 10 || this.cfw.getCurrentCodeOffset() > 30000) && !this.hasVarsInRegs && !this.isGenerator && !this.inLocalBlock)) {
            if (this.literals == null) {
                this.literals = new LinkedList();
            }
            this.literals.add(node);
            String methodName = this.codegen.getBodyMethodName(this.scriptOrFn) + "_literal" + this.literals.size();
            this.cfw.addALoad(this.funObjLocal);
            this.cfw.addALoad(this.contextLocal);
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.addALoad(this.thisObjLocal);
            this.cfw.addALoad(this.argsLocal);
            this.cfw.addInvoke(ByteCode.INVOKEVIRTUAL, this.codegen.mainClassName, methodName, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;");
            return;
        }
        if (this.isGenerator) {
            addLoadPropertyValues(node, child, count);
            addLoadPropertyIds(properties, count);
            this.cfw.add(95);
        } else {
            addLoadPropertyIds(properties, count);
            addLoadPropertyValues(node, child, count);
        }
        boolean hasGetterSetters = false;
        Node child2 = child;
        for (int i = 0; i != count; i++) {
            int childType = child2.getType();
            if (childType == 155 || childType == 156) {
                hasGetterSetters = true;
                break;
            }
            child2 = child2.getNext();
        }
        if (hasGetterSetters) {
            this.cfw.addPush(count);
            this.cfw.add(ByteCode.NEWARRAY, 10);
            Node child22 = child;
            for (int i2 = 0; i2 != count; i2++) {
                this.cfw.add(89);
                this.cfw.addPush(i2);
                int childType2 = child22.getType();
                if (childType2 == 155) {
                    this.cfw.add(2);
                } else if (childType2 == 156) {
                    this.cfw.add(4);
                } else {
                    this.cfw.add(3);
                }
                this.cfw.add(79);
                child22 = child22.getNext();
            }
        } else {
            this.cfw.add(1);
        }
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        addScriptRuntimeInvoke("newObjectLiteral", "([Ljava/lang/Object;[Ljava/lang/Object;[ILorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;");
    }

    private void visitSpecialCall(Node node, int type, int specialType, Node child) {
        String methodName;
        String callSignature;
        this.cfw.addALoad(this.contextLocal);
        if (type == 30) {
            generateExpression(child, node);
        } else {
            generateFunctionAndThisObj(child, node);
        }
        generateCallArgArray(node, child.getNext(), false);
        if (type == 30) {
            methodName = "newObjectSpecial";
            callSignature = "(Lorg/mozilla/javascript/Context;Ljava/lang/Object;[Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;";
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.addALoad(this.thisObjLocal);
            this.cfw.addPush(specialType);
        } else {
            methodName = "callSpecial";
            callSignature = "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ILjava/lang/String;I)Ljava/lang/Object;";
            this.cfw.addALoad(this.variableObjectLocal);
            this.cfw.addALoad(this.thisObjLocal);
            this.cfw.addPush(specialType);
            String sourceName = this.scriptOrFn.getSourceName();
            this.cfw.addPush(sourceName == null ? "" : sourceName);
            this.cfw.addPush(this.itsLineNumber);
        }
        addOptRuntimeInvoke(methodName, callSignature);
    }

    private void visitStandardCall(Node node, Node child) {
        String methodName;
        String name;
        if (node.getType() != 38) {
            throw Codegen.badTree();
        }
        Node firstArgChild = child.getNext();
        int childType = child.getType();
        if (firstArgChild != null) {
            if (childType == 39) {
                String name2 = child.getString();
                generateCallArgArray(node, firstArgChild, false);
                this.cfw.addPush(name2);
                methodName = "callName";
                name = "([Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;";
            } else {
                int argCount = 0;
                for (Node arg = firstArgChild; arg != null; arg = arg.getNext()) {
                    argCount++;
                }
                generateFunctionAndThisObj(child, node);
                if (argCount == 1) {
                    generateExpression(firstArgChild, node);
                    methodName = "call1";
                    name = "(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;";
                } else if (argCount == 2) {
                    generateExpression(firstArgChild, node);
                    generateExpression(firstArgChild.getNext(), node);
                    methodName = "call2";
                    name = "(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;";
                } else {
                    generateCallArgArray(node, firstArgChild, false);
                    methodName = "callN";
                    name = "(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;";
                }
            }
        } else if (childType == 39) {
            String name3 = child.getString();
            this.cfw.addPush(name3);
            methodName = "callName0";
            name = "(Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;";
        } else if (childType == 33) {
            Node propTarget = child.getFirstChild();
            generateExpression(propTarget, node);
            Node id = propTarget.getNext();
            String property = id.getString();
            this.cfw.addPush(property);
            name = "(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;";
            methodName = "callProp0";
        } else {
            if (childType == 34) {
                throw Kit.codeBug();
            }
            generateFunctionAndThisObj(child, node);
            methodName = "call0";
            name = "(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;";
        }
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        addOptRuntimeInvoke(methodName, name);
    }

    private void visitStandardNew(Node node, Node child) {
        if (node.getType() != 30) {
            throw Codegen.badTree();
        }
        Node firstArgChild = child.getNext();
        generateExpression(child, node);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        generateCallArgArray(node, firstArgChild, false);
        addScriptRuntimeInvoke("newObject", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;");
    }

    private void visitOptimizedCall(Node node, OptFunctionNode target, int type, Node child) {
        String bodyMethodName;
        Node firstArgChild = child.getNext();
        String className = this.codegen.mainClassName;
        short thisObjLocal = 0;
        if (type == 30) {
            generateExpression(child, node);
        } else {
            generateFunctionAndThisObj(child, node);
            thisObjLocal = getNewWordLocal();
            this.cfw.addAStore(thisObjLocal);
        }
        int beyond = this.cfw.acquireLabel();
        int regularCall = this.cfw.acquireLabel();
        this.cfw.add(89);
        this.cfw.add(ByteCode.INSTANCEOF, className);
        this.cfw.add(153, regularCall);
        this.cfw.add(ByteCode.CHECKCAST, className);
        this.cfw.add(89);
        this.cfw.add(180, className, "_id", "I");
        this.cfw.addPush(this.codegen.getIndex(target.fnode));
        this.cfw.add(160, regularCall);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        if (type == 30) {
            this.cfw.add(1);
        } else {
            this.cfw.addALoad(thisObjLocal);
        }
        for (Node argChild = firstArgChild; argChild != null; argChild = argChild.getNext()) {
            int dcp_register = nodeIsDirectCallParameter(argChild);
            if (dcp_register >= 0) {
                this.cfw.addALoad(dcp_register);
                this.cfw.addDLoad(dcp_register + 1);
            } else if (argChild.getIntProp(8, -1) == 0) {
                this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
                generateExpression(argChild, node);
            } else {
                generateExpression(argChild, node);
                this.cfw.addPush(0.0d);
            }
        }
        this.cfw.add(ByteCode.GETSTATIC, "org/mozilla/javascript/ScriptRuntime", "emptyArgs", "[Ljava/lang/Object;");
        ClassFileWriter classFileWriter = this.cfw;
        String str = this.codegen.mainClassName;
        if (type == 30) {
            bodyMethodName = this.codegen.getDirectCtorName(target.fnode);
        } else {
            bodyMethodName = this.codegen.getBodyMethodName(target.fnode);
        }
        classFileWriter.addInvoke(ByteCode.INVOKESTATIC, str, bodyMethodName, this.codegen.getBodyMethodSignature(target.fnode));
        this.cfw.add(167, beyond);
        this.cfw.markLabel(regularCall);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        if (type != 30) {
            this.cfw.addALoad(thisObjLocal);
            releaseWordLocal(thisObjLocal);
        }
        generateCallArgArray(node, firstArgChild, true);
        if (type == 30) {
            addScriptRuntimeInvoke("newObject", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;");
        } else {
            this.cfw.addInvoke(ByteCode.INVOKEINTERFACE, "org/mozilla/javascript/Callable", "call", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;");
        }
        this.cfw.markLabel(beyond);
    }

    private void generateCallArgArray(Node node, Node argChild, boolean directCall) {
        int argCount = 0;
        for (Node child = argChild; child != null; child = child.getNext()) {
            argCount++;
        }
        if (argCount == 1 && this.itsOneArgArray >= 0) {
            this.cfw.addALoad(this.itsOneArgArray);
        } else {
            addNewObjectArray(argCount);
        }
        for (int i = 0; i != argCount; i++) {
            if (!this.isGenerator) {
                this.cfw.add(89);
                this.cfw.addPush(i);
            }
            if (!directCall) {
                generateExpression(argChild, node);
            } else {
                int dcp_register = nodeIsDirectCallParameter(argChild);
                if (dcp_register >= 0) {
                    dcpLoadAsObject(dcp_register);
                } else {
                    generateExpression(argChild, node);
                    int childNumberFlag = argChild.getIntProp(8, -1);
                    if (childNumberFlag == 0) {
                        addDoubleWrap();
                    }
                }
            }
            if (this.isGenerator) {
                short tempLocal = getNewWordLocal();
                this.cfw.addAStore(tempLocal);
                this.cfw.add(ByteCode.CHECKCAST, "[Ljava/lang/Object;");
                this.cfw.add(89);
                this.cfw.addPush(i);
                this.cfw.addALoad(tempLocal);
                releaseWordLocal(tempLocal);
            }
            this.cfw.add(83);
            argChild = argChild.getNext();
        }
    }

    private void generateFunctionAndThisObj(Node node, Node parent) {
        int type = node.getType();
        switch (node.getType()) {
            case 33:
            case 36:
                Node target = node.getFirstChild();
                generateExpression(target, node);
                Node id = target.getNext();
                if (type == 33) {
                    String property = id.getString();
                    this.cfw.addPush(property);
                    this.cfw.addALoad(this.contextLocal);
                    this.cfw.addALoad(this.variableObjectLocal);
                    addScriptRuntimeInvoke("getPropFunctionAndThis", "(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;");
                    break;
                } else {
                    generateExpression(id, node);
                    if (node.getIntProp(8, -1) != -1) {
                        addDoubleWrap();
                    }
                    this.cfw.addALoad(this.contextLocal);
                    this.cfw.addALoad(this.variableObjectLocal);
                    addScriptRuntimeInvoke("getElemFunctionAndThis", "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;");
                    break;
                }
            case 34:
                throw Kit.codeBug();
            case 35:
            case 37:
            case 38:
            default:
                generateExpression(node, parent);
                this.cfw.addALoad(this.contextLocal);
                addScriptRuntimeInvoke("getValueFunctionAndThis", "(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Callable;");
                break;
            case 39:
                String name = node.getString();
                this.cfw.addPush(name);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("getNameFunctionAndThis", "(Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;");
                break;
        }
        this.cfw.addALoad(this.contextLocal);
        addScriptRuntimeInvoke("lastStoredScriptable", "(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;");
    }

    private void updateLineNumber(Node node) {
        this.itsLineNumber = node.getLineno();
        if (this.itsLineNumber == -1) {
            return;
        }
        this.cfw.addLineNumberEntry((short) this.itsLineNumber);
    }

    private void visitTryCatchFinally(Jump node, Node child) {
        int exceptionLocal;
        int realEnd;
        short savedVariableObject = getNewWordLocal();
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addAStore(savedVariableObject);
        int startLabel = this.cfw.acquireLabel();
        this.cfw.markLabel(startLabel, (short) 0);
        Node catchTarget = node.target;
        Node finallyTarget = node.getFinally();
        int[] handlerLabels = new int[5];
        this.exceptionManager.pushExceptionInfo(node);
        if (catchTarget != null) {
            handlerLabels[0] = this.cfw.acquireLabel();
            handlerLabels[1] = this.cfw.acquireLabel();
            handlerLabels[2] = this.cfw.acquireLabel();
            Context cx = Context.getCurrentContext();
            if (cx != null && cx.hasFeature(13)) {
                handlerLabels[3] = this.cfw.acquireLabel();
            }
        }
        if (finallyTarget != null) {
            handlerLabels[4] = this.cfw.acquireLabel();
        }
        this.exceptionManager.setHandlers(handlerLabels, startLabel);
        if (this.isGenerator && finallyTarget != null) {
            FinallyReturnPoint ret = new FinallyReturnPoint();
            if (this.finallys == null) {
                this.finallys = new HashMap();
            }
            this.finallys.put(finallyTarget, ret);
            this.finallys.put(finallyTarget.getNext(), ret);
        }
        for (Node child2 = child; child2 != null; child2 = child2.getNext()) {
            if (child2 == catchTarget) {
                int catchLabel = getTargetLabel(catchTarget);
                this.exceptionManager.removeHandler(0, catchLabel);
                this.exceptionManager.removeHandler(1, catchLabel);
                this.exceptionManager.removeHandler(2, catchLabel);
                this.exceptionManager.removeHandler(3, catchLabel);
            }
            generateStatement(child2);
        }
        int realEnd2 = this.cfw.acquireLabel();
        this.cfw.add(167, realEnd2);
        int exceptionLocal2 = getLocalBlockRegister(node);
        if (catchTarget == null) {
            exceptionLocal = exceptionLocal2;
            realEnd = realEnd2;
        } else {
            int catchLabel2 = catchTarget.labelId();
            exceptionLocal = exceptionLocal2;
            realEnd = realEnd2;
            generateCatchBlock(0, savedVariableObject, catchLabel2, exceptionLocal, handlerLabels[0]);
            generateCatchBlock(1, savedVariableObject, catchLabel2, exceptionLocal, handlerLabels[1]);
            generateCatchBlock(2, savedVariableObject, catchLabel2, exceptionLocal, handlerLabels[2]);
            Context cx2 = Context.getCurrentContext();
            if (cx2 != null && cx2.hasFeature(13)) {
                generateCatchBlock(3, savedVariableObject, catchLabel2, exceptionLocal, handlerLabels[3]);
            }
        }
        if (finallyTarget != null) {
            int finallyHandler = this.cfw.acquireLabel();
            int finallyEnd = this.cfw.acquireLabel();
            this.cfw.markHandler(finallyHandler);
            if (!this.isGenerator) {
                this.cfw.markLabel(handlerLabels[4]);
            }
            int exceptionLocal3 = exceptionLocal;
            this.cfw.addAStore(exceptionLocal3);
            this.cfw.addALoad(savedVariableObject);
            this.cfw.addAStore(this.variableObjectLocal);
            int finallyLabel = finallyTarget.labelId();
            if (this.isGenerator) {
                addGotoWithReturn(finallyTarget);
            } else {
                inlineFinally(finallyTarget, handlerLabels[4], finallyEnd);
            }
            this.cfw.addALoad(exceptionLocal3);
            if (this.isGenerator) {
                this.cfw.add(ByteCode.CHECKCAST, "java/lang/Throwable");
            }
            this.cfw.add(ByteCode.ATHROW);
            this.cfw.markLabel(finallyEnd);
            if (this.isGenerator) {
                this.cfw.addExceptionHandler(startLabel, finallyLabel, finallyHandler, null);
            }
        }
        releaseWordLocal(savedVariableObject);
        this.cfw.markLabel(realEnd);
        if (!this.isGenerator) {
            this.exceptionManager.popExceptionInfo();
        }
    }

    private void generateCatchBlock(int exceptionType, short savedVariableObject, int catchLabel, int exceptionLocal, int handler) {
        if (handler == 0) {
            handler = this.cfw.acquireLabel();
        }
        this.cfw.markHandler(handler);
        this.cfw.addAStore(exceptionLocal);
        this.cfw.addALoad(savedVariableObject);
        this.cfw.addAStore(this.variableObjectLocal);
        this.cfw.add(167, catchLabel);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String exceptionTypeToName(int exceptionType) {
        if (exceptionType == 0) {
            return "org/mozilla/javascript/JavaScriptException";
        }
        if (exceptionType == 1) {
            return "org/mozilla/javascript/EvaluatorException";
        }
        if (exceptionType == 2) {
            return "org/mozilla/javascript/EcmaError";
        }
        if (exceptionType == 3) {
            return "java/lang/Throwable";
        }
        if (exceptionType == 4) {
            return null;
        }
        throw Kit.codeBug();
    }

    private class ExceptionManager {
        private LinkedList<ExceptionInfo> exceptionInfo = new LinkedList<>();

        ExceptionManager() {
        }

        void pushExceptionInfo(Jump node) {
            Node fBlock = BodyCodegen.getFinallyAtTarget(node.getFinally());
            ExceptionInfo ei = new ExceptionInfo(node, fBlock);
            this.exceptionInfo.add(ei);
        }

        void addHandler(int exceptionType, int handlerLabel, int startLabel) {
            ExceptionInfo top = getTop();
            top.handlerLabels[exceptionType] = handlerLabel;
            top.exceptionStarts[exceptionType] = startLabel;
        }

        void setHandlers(int[] handlerLabels, int startLabel) {
            for (int i = 0; i < handlerLabels.length; i++) {
                if (handlerLabels[i] != 0) {
                    addHandler(i, handlerLabels[i], startLabel);
                }
            }
        }

        int removeHandler(int exceptionType, int endLabel) {
            ExceptionInfo top = getTop();
            if (top.handlerLabels[exceptionType] == 0) {
                return 0;
            }
            int handlerLabel = top.handlerLabels[exceptionType];
            endCatch(top, exceptionType, endLabel);
            top.handlerLabels[exceptionType] = 0;
            return handlerLabel;
        }

        void popExceptionInfo() {
            this.exceptionInfo.removeLast();
        }

        void markInlineFinallyStart(Node finallyBlock, int finallyStart) {
            ListIterator<ExceptionInfo> iter = this.exceptionInfo.listIterator(this.exceptionInfo.size());
            while (iter.hasPrevious()) {
                ExceptionInfo ei = iter.previous();
                for (int i = 0; i < 5; i++) {
                    if (ei.handlerLabels[i] != 0 && ei.currentFinally == null) {
                        endCatch(ei, i, finallyStart);
                        ei.exceptionStarts[i] = 0;
                        ei.currentFinally = finallyBlock;
                    }
                }
                if (ei.finallyBlock == finallyBlock) {
                    return;
                }
            }
        }

        void markInlineFinallyEnd(Node finallyBlock, int finallyEnd) {
            ListIterator<ExceptionInfo> iter = this.exceptionInfo.listIterator(this.exceptionInfo.size());
            while (iter.hasPrevious()) {
                ExceptionInfo ei = iter.previous();
                for (int i = 0; i < 5; i++) {
                    if (ei.handlerLabels[i] != 0 && ei.currentFinally == finallyBlock) {
                        ei.exceptionStarts[i] = finallyEnd;
                        ei.currentFinally = null;
                    }
                }
                if (ei.finallyBlock == finallyBlock) {
                    return;
                }
            }
        }

        private void endCatch(ExceptionInfo ei, int exceptionType, int catchEnd) {
            if (ei.exceptionStarts[exceptionType] == 0) {
                throw new IllegalStateException("bad exception start");
            }
            int currentStart = ei.exceptionStarts[exceptionType];
            int currentStartPC = BodyCodegen.this.cfw.getLabelPC(currentStart);
            int catchEndPC = BodyCodegen.this.cfw.getLabelPC(catchEnd);
            if (currentStartPC != catchEndPC) {
                BodyCodegen.this.cfw.addExceptionHandler(ei.exceptionStarts[exceptionType], catchEnd, ei.handlerLabels[exceptionType], BodyCodegen.exceptionTypeToName(exceptionType));
            }
        }

        private ExceptionInfo getTop() {
            return this.exceptionInfo.getLast();
        }

        private class ExceptionInfo {
            Node finallyBlock;
            int[] handlerLabels = new int[5];
            int[] exceptionStarts = new int[5];
            Node currentFinally = null;

            ExceptionInfo(Jump node, Node finallyBlock) {
                this.finallyBlock = finallyBlock;
            }
        }
    }

    private void inlineFinally(Node finallyTarget, int finallyStart, int finallyEnd) {
        Node fBlock = getFinallyAtTarget(finallyTarget);
        fBlock.resetTargets();
        this.exceptionManager.markInlineFinallyStart(fBlock, finallyStart);
        for (Node child = fBlock.getFirstChild(); child != null; child = child.getNext()) {
            generateStatement(child);
        }
        this.exceptionManager.markInlineFinallyEnd(fBlock, finallyEnd);
    }

    private void inlineFinally(Node finallyTarget) {
        int finallyStart = this.cfw.acquireLabel();
        int finallyEnd = this.cfw.acquireLabel();
        this.cfw.markLabel(finallyStart);
        inlineFinally(finallyTarget, finallyStart, finallyEnd);
        this.cfw.markLabel(finallyEnd);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Node getFinallyAtTarget(Node node) {
        Node fBlock;
        if (node == null) {
            return null;
        }
        if (node.getType() == 129) {
            return node;
        }
        if (node.getType() == 135 && (fBlock = node.getNext()) != null && fBlock.getType() == 129) {
            return fBlock;
        }
        throw Kit.codeBug("bad finally target");
    }

    private boolean generateSaveLocals(Node node) {
        int count = 0;
        for (int i = 0; i < this.firstFreeLocal; i++) {
            if (this.locals[i] != 0) {
                count++;
            }
        }
        if (count == 0) {
            ((FunctionNode) this.scriptOrFn).addLiveLocals(node, null);
            return false;
        }
        this.maxLocals = this.maxLocals > count ? this.maxLocals : count;
        int[] ls = new int[count];
        int s = 0;
        for (int i2 = 0; i2 < this.firstFreeLocal; i2++) {
            if (this.locals[i2] != 0) {
                ls[s] = i2;
                s++;
            }
        }
        ((FunctionNode) this.scriptOrFn).addLiveLocals(node, ls);
        generateGetGeneratorLocalsState();
        for (int i3 = 0; i3 < count; i3++) {
            this.cfw.add(89);
            this.cfw.addLoadConstant(i3);
            this.cfw.addALoad(ls[i3]);
            this.cfw.add(83);
        }
        this.cfw.add(87);
        return true;
    }

    private void visitSwitch(Jump switchNode, Node child) {
        generateExpression(child, switchNode);
        short selector = getNewWordLocal();
        this.cfw.addAStore(selector);
        Jump caseNode = (Jump) child.getNext();
        while (caseNode != null) {
            if (caseNode.getType() != 119) {
                throw Codegen.badTree();
            }
            Node test = caseNode.getFirstChild();
            generateExpression(test, caseNode);
            this.cfw.addALoad(selector);
            addScriptRuntimeInvoke("shallowEq", "(Ljava/lang/Object;Ljava/lang/Object;)Z");
            addGoto(caseNode.target, 154);
            Node test2 = caseNode.getNext();
            caseNode = (Jump) test2;
        }
        releaseWordLocal(selector);
    }

    private void visitTypeofname(Node node) {
        int varIndex;
        if (this.hasVarsInRegs && (varIndex = this.fnCurrent.fnode.getIndexForNameNode(node)) >= 0) {
            if (this.fnCurrent.isNumberVar(varIndex)) {
                this.cfw.addPush("number");
                return;
            }
            if (varIsDirectCallParameter(varIndex)) {
                short s = this.varRegisters[varIndex];
                this.cfw.addALoad(s);
                this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
                int isNumberLabel = this.cfw.acquireLabel();
                this.cfw.add(165, isNumberLabel);
                short stack = this.cfw.getStackTop();
                this.cfw.addALoad(s);
                addScriptRuntimeInvoke("typeof", "(Ljava/lang/Object;)Ljava/lang/String;");
                int beyond = this.cfw.acquireLabel();
                this.cfw.add(167, beyond);
                this.cfw.markLabel(isNumberLabel, stack);
                this.cfw.addPush("number");
                this.cfw.markLabel(beyond);
                return;
            }
            this.cfw.addALoad(this.varRegisters[varIndex]);
            addScriptRuntimeInvoke("typeof", "(Ljava/lang/Object;)Ljava/lang/String;");
            return;
        }
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addPush(node.getString());
        addScriptRuntimeInvoke("typeofName", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/String;");
    }

    private void saveCurrentCodeOffset() {
        this.savedCodeOffset = this.cfw.getCurrentCodeOffset();
    }

    private void addInstructionCount() {
        int count = this.cfw.getCurrentCodeOffset() - this.savedCodeOffset;
        addInstructionCount(Math.max(count, 1));
    }

    private void addInstructionCount(int count) {
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addPush(count);
        addScriptRuntimeInvoke("addInstructionCount", "(Lorg/mozilla/javascript/Context;I)V");
    }

    private void visitIncDec(Node node) {
        int existingIntProp = node.getExistingIntProp(13);
        Node firstChild = node.getFirstChild();
        switch (firstChild.getType()) {
            case 33:
                Node firstChild2 = firstChild.getFirstChild();
                generateExpression(firstChild2, node);
                generateExpression(firstChild2.getNext(), node);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                this.cfw.addPush(existingIntProp);
                addScriptRuntimeInvoke("propIncrDecr", "(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;");
                return;
            case 34:
                throw Kit.codeBug();
            case 36:
                Node firstChild3 = firstChild.getFirstChild();
                generateExpression(firstChild3, node);
                generateExpression(firstChild3.getNext(), node);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                this.cfw.addPush(existingIntProp);
                if (firstChild3.getNext().getIntProp(8, -1) != -1) {
                    addOptRuntimeInvoke("elemIncrDecr", "(Ljava/lang/Object;DLorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;");
                    return;
                } else {
                    addScriptRuntimeInvoke("elemIncrDecr", "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;");
                    return;
                }
            case 39:
                this.cfw.addALoad(this.variableObjectLocal);
                this.cfw.addPush(firstChild.getString());
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addPush(existingIntProp);
                addScriptRuntimeInvoke("nameIncrDecr", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;I)Ljava/lang/Object;");
                return;
            case 55:
                if (!this.hasVarsInRegs) {
                    Kit.codeBug();
                }
                boolean z = (existingIntProp & 2) != 0;
                int varIndex = this.fnCurrent.getVarIndex(firstChild);
                short s = this.varRegisters[varIndex];
                if (this.fnCurrent.fnode.getParamAndVarConst()[varIndex]) {
                    if (node.getIntProp(8, -1) != -1) {
                        this.cfw.addDLoad(s + (varIsDirectCallParameter(varIndex) ? 1 : 0));
                        if (!z) {
                            this.cfw.addPush(1.0d);
                            if ((existingIntProp & 1) == 0) {
                                this.cfw.add(99);
                                return;
                            } else {
                                this.cfw.add(103);
                                return;
                            }
                        }
                        return;
                    }
                    if (varIsDirectCallParameter(varIndex)) {
                        dcpLoadAsObject(s);
                    } else {
                        this.cfw.addALoad(s);
                    }
                    if (z) {
                        this.cfw.add(89);
                        addObjectToDouble();
                        this.cfw.add(88);
                        return;
                    } else {
                        addObjectToDouble();
                        this.cfw.addPush(1.0d);
                        if ((existingIntProp & 1) == 0) {
                            this.cfw.add(99);
                        } else {
                            this.cfw.add(103);
                        }
                        addDoubleWrap();
                        return;
                    }
                }
                if (node.getIntProp(8, -1) != -1) {
                    boolean varIsDirectCallParameter = varIsDirectCallParameter(varIndex);
                    this.cfw.addDLoad(s + (varIsDirectCallParameter ? 1 : 0));
                    if (z) {
                        this.cfw.add(92);
                    }
                    this.cfw.addPush(1.0d);
                    if ((existingIntProp & 1) == 0) {
                        this.cfw.add(99);
                    } else {
                        this.cfw.add(103);
                    }
                    if (!z) {
                        this.cfw.add(92);
                    }
                    this.cfw.addDStore(s + (varIsDirectCallParameter ? 1 : 0));
                    return;
                }
                if (varIsDirectCallParameter(varIndex)) {
                    dcpLoadAsObject(s);
                } else {
                    this.cfw.addALoad(s);
                }
                addObjectToDouble();
                if (z) {
                    this.cfw.add(92);
                }
                this.cfw.addPush(1.0d);
                if ((existingIntProp & 1) == 0) {
                    this.cfw.add(99);
                } else {
                    this.cfw.add(103);
                }
                addDoubleWrap();
                if (!z) {
                    this.cfw.add(89);
                }
                this.cfw.addAStore(s);
                if (z) {
                    addDoubleWrap();
                    return;
                }
                return;
            case 68:
                generateExpression(firstChild.getFirstChild(), node);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                this.cfw.addPush(existingIntProp);
                addScriptRuntimeInvoke("refIncrDecr", "(Lorg/mozilla/javascript/Ref;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;");
                return;
            default:
                Codegen.badTree();
                return;
        }
    }

    private static boolean isArithmeticNode(Node node) {
        int type = node.getType();
        return type == 22 || type == 25 || type == 24 || type == 23;
    }

    private void visitArithmetic(Node node, int type, Node child, Node parent) {
        int childNumberFlag = node.getIntProp(8, -1);
        if (childNumberFlag != -1) {
            generateExpression(child, node);
            generateExpression(child.getNext(), node);
            switch (type) {
                case 22:
                    this.cfw.add(103);
                    return;
                case 23:
                    this.cfw.add(107);
                    return;
                case 24:
                    this.cfw.add(111);
                    return;
                case 25:
                    this.cfw.add(115);
                    return;
                default:
                    throw Kit.codeBug(Token.typeToName(type));
            }
        }
        generateExpression(child, node);
        if (!isArithmeticNode(child)) {
            addObjectToNumeric();
        }
        generateExpression(child.getNext(), node);
        if (!isArithmeticNode(child.getNext())) {
            addObjectToNumeric();
        }
        switch (type) {
            case 22:
                addScriptRuntimeInvoke("subtract", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                return;
            case 23:
                addScriptRuntimeInvoke("multiply", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                return;
            case 24:
                addScriptRuntimeInvoke("divide", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                return;
            case 25:
                addScriptRuntimeInvoke("remainder", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                return;
            default:
                throw Kit.codeBug(Token.typeToName(type));
        }
    }

    private void visitExponentiation(Node node, Node child, Node parent) {
        int childNumberFlag = node.getIntProp(8, -1);
        if (childNumberFlag != -1) {
            generateExpression(child, node);
            generateExpression(child.getNext(), node);
            this.cfw.addInvoke(ByteCode.INVOKESTATIC, "java/lang/Math", "pow", "(DD)D");
            return;
        }
        generateExpression(child, node);
        generateExpression(child.getNext(), node);
        short reg = getNewWordLocal();
        this.cfw.addAStore(reg);
        addObjectToNumeric();
        this.cfw.addALoad(reg);
        addObjectToNumeric();
        addScriptRuntimeInvoke("exponentiate", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
    }

    private void visitBitNot(Node node, Node child) {
        int childNumberFlag = node.getIntProp(8, -1);
        generateExpression(child, node);
        if (childNumberFlag == -1) {
            addObjectToNumeric();
            addScriptRuntimeInvoke("bitwiseNOT", "(Ljava/lang/Number;)Ljava/lang/Number;");
        } else {
            addScriptRuntimeInvoke("toInt32", "(D)I");
            this.cfw.addPush(-1);
            this.cfw.add(130);
            this.cfw.add(135);
        }
    }

    private void visitBitOp(Node node, int type, Node child) {
        int childNumberFlag = node.getIntProp(8, -1);
        generateExpression(child, node);
        if (type == 20) {
            addScriptRuntimeInvoke("toUint32", "(Ljava/lang/Object;)J");
            generateExpression(child.getNext(), node);
            addScriptRuntimeInvoke("toInt32", "(Ljava/lang/Object;)I");
            this.cfw.addPush(31);
            this.cfw.add(126);
            this.cfw.add(125);
            this.cfw.add(138);
            addDoubleWrap();
            return;
        }
        if (childNumberFlag == -1) {
            addObjectToNumeric();
            generateExpression(child.getNext(), node);
            addObjectToNumeric();
            switch (type) {
                case 9:
                    addScriptRuntimeInvoke("bitwiseOR", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                    return;
                case 10:
                    addScriptRuntimeInvoke("bitwiseXOR", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                    return;
                case 11:
                    addScriptRuntimeInvoke("bitwiseAND", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                    return;
                case 18:
                    addScriptRuntimeInvoke("leftShift", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                    return;
                case 19:
                    addScriptRuntimeInvoke("signedRightShift", "(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;");
                    return;
                default:
                    throw Kit.codeBug(Token.typeToName(type));
            }
        }
        addScriptRuntimeInvoke("toInt32", "(D)I");
        generateExpression(child.getNext(), node);
        addScriptRuntimeInvoke("toInt32", "(D)I");
        switch (type) {
            case 9:
                this.cfw.add(128);
                break;
            case 10:
                this.cfw.add(130);
                break;
            case 11:
                this.cfw.add(126);
                break;
            case 18:
                this.cfw.add(120);
                break;
            case 19:
                this.cfw.add(122);
                break;
            default:
                throw Kit.codeBug(Token.typeToName(type));
        }
        this.cfw.add(135);
    }

    private int nodeIsDirectCallParameter(Node node) {
        if (node.getType() == 55 && this.inDirectCallFunction && !this.itsForcedObjectParameters) {
            int varIndex = this.fnCurrent.getVarIndex(node);
            if (this.fnCurrent.isParameter(varIndex)) {
                return this.varRegisters[varIndex];
            }
            return -1;
        }
        return -1;
    }

    private boolean varIsDirectCallParameter(int varIndex) {
        return this.fnCurrent.isParameter(varIndex) && this.inDirectCallFunction && !this.itsForcedObjectParameters;
    }

    private void genSimpleCompare(int type, int trueGOTO, int falseGOTO) {
        if (trueGOTO == -1) {
            throw Codegen.badTree();
        }
        switch (type) {
            case 14:
                this.cfw.add(152);
                this.cfw.add(155, trueGOTO);
                break;
            case 15:
                this.cfw.add(152);
                this.cfw.add(158, trueGOTO);
                break;
            case 16:
                this.cfw.add(151);
                this.cfw.add(157, trueGOTO);
                break;
            case 17:
                this.cfw.add(151);
                this.cfw.add(156, trueGOTO);
                break;
            default:
                throw Codegen.badTree();
        }
        if (falseGOTO != -1) {
            this.cfw.add(167, falseGOTO);
        }
    }

    private void visitIfJumpRelOp(Node node, Node child, int trueGOTO, int falseGOTO) {
        if (trueGOTO == -1 || falseGOTO == -1) {
            throw Codegen.badTree();
        }
        int type = node.getType();
        Node rChild = child.getNext();
        if (type == 53 || type == 52) {
            generateExpression(child, node);
            generateExpression(rChild, node);
            this.cfw.addALoad(this.contextLocal);
            addScriptRuntimeInvoke(type == 53 ? "instanceOf" : "in", "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Z");
            this.cfw.add(154, trueGOTO);
            this.cfw.add(167, falseGOTO);
            return;
        }
        int childNumberFlag = node.getIntProp(8, -1);
        int left_dcp_register = nodeIsDirectCallParameter(child);
        int right_dcp_register = nodeIsDirectCallParameter(rChild);
        if (childNumberFlag != -1) {
            if (childNumberFlag != 2) {
                generateExpression(child, node);
            } else if (left_dcp_register != -1) {
                dcpLoadAsNumber(left_dcp_register);
            } else {
                generateExpression(child, node);
                addObjectToDouble();
            }
            if (childNumberFlag != 1) {
                generateExpression(rChild, node);
            } else if (right_dcp_register != -1) {
                dcpLoadAsNumber(right_dcp_register);
            } else {
                generateExpression(rChild, node);
                addObjectToDouble();
            }
            genSimpleCompare(type, trueGOTO, falseGOTO);
            return;
        }
        if (left_dcp_register != -1 && right_dcp_register != -1) {
            short stack = this.cfw.getStackTop();
            int leftIsNotNumber = this.cfw.acquireLabel();
            this.cfw.addALoad(left_dcp_register);
            this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
            this.cfw.add(166, leftIsNotNumber);
            this.cfw.addDLoad(left_dcp_register + 1);
            dcpLoadAsNumber(right_dcp_register);
            genSimpleCompare(type, trueGOTO, falseGOTO);
            if (stack != this.cfw.getStackTop()) {
                throw Codegen.badTree();
            }
            this.cfw.markLabel(leftIsNotNumber);
            int rightIsNotNumber = this.cfw.acquireLabel();
            this.cfw.addALoad(right_dcp_register);
            this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
            this.cfw.add(166, rightIsNotNumber);
            this.cfw.addALoad(left_dcp_register);
            addObjectToDouble();
            this.cfw.addDLoad(right_dcp_register + 1);
            genSimpleCompare(type, trueGOTO, falseGOTO);
            if (stack != this.cfw.getStackTop()) {
                throw Codegen.badTree();
            }
            this.cfw.markLabel(rightIsNotNumber);
            this.cfw.addALoad(left_dcp_register);
            this.cfw.addALoad(right_dcp_register);
        } else {
            generateExpression(child, node);
            generateExpression(rChild, node);
        }
        this.cfw.addPush(type);
        addScriptRuntimeInvoke("compare", "(Ljava/lang/Object;Ljava/lang/Object;I)Z");
        this.cfw.add(154, trueGOTO);
        this.cfw.add(167, falseGOTO);
    }

    private void visitIfJumpEqOp(Node node, Node child, int trueGOTO, int falseGOTO) {
        String name;
        int testCode;
        Node child2 = child;
        int trueGOTO2 = trueGOTO;
        int falseGOTO2 = falseGOTO;
        if (trueGOTO2 == -1 || falseGOTO2 == -1) {
            throw Codegen.badTree();
        }
        short stackInitial = this.cfw.getStackTop();
        int type = node.getType();
        Node rChild = child.getNext();
        if (child.getType() == 42 || rChild.getType() == 42) {
            if (child.getType() == 42) {
                child2 = rChild;
            }
            generateExpression(child2, node);
            int testCode2 = ByteCode.IFNONNULL;
            if (type == 46 || type == 47) {
                if (type == 46) {
                    testCode2 = ByteCode.IFNULL;
                }
                this.cfw.add(testCode2, trueGOTO2);
            } else {
                if (type != 12) {
                    if (type != 13) {
                        throw Codegen.badTree();
                    }
                    trueGOTO2 = falseGOTO;
                    falseGOTO2 = trueGOTO;
                }
                this.cfw.add(89);
                int undefCheckLabel = this.cfw.acquireLabel();
                this.cfw.add(ByteCode.IFNONNULL, undefCheckLabel);
                short stack = this.cfw.getStackTop();
                this.cfw.add(87);
                this.cfw.add(167, trueGOTO2);
                this.cfw.markLabel(undefCheckLabel, stack);
                Codegen.pushUndefined(this.cfw);
                this.cfw.add(165, trueGOTO2);
            }
            this.cfw.add(167, falseGOTO2);
        } else {
            int child_dcp_register = nodeIsDirectCallParameter(child2);
            if (child_dcp_register != -1 && rChild.getType() == 153) {
                Node convertChild = rChild.getFirstChild();
                if (convertChild.getType() == 40) {
                    this.cfw.addALoad(child_dcp_register);
                    this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
                    int notNumbersLabel = this.cfw.acquireLabel();
                    this.cfw.add(166, notNumbersLabel);
                    this.cfw.addDLoad(child_dcp_register + 1);
                    this.cfw.addPush(convertChild.getDouble());
                    this.cfw.add(151);
                    if (type == 12) {
                        this.cfw.add(153, trueGOTO2);
                    } else {
                        this.cfw.add(154, trueGOTO2);
                    }
                    this.cfw.add(167, falseGOTO2);
                    this.cfw.markLabel(notNumbersLabel);
                }
            }
            generateExpression(child2, node);
            generateExpression(rChild, node);
            switch (type) {
                case 12:
                    name = "eq";
                    testCode = 154;
                    break;
                case 13:
                    name = "eq";
                    testCode = 153;
                    break;
                case 46:
                    name = "shallowEq";
                    testCode = 154;
                    break;
                case 47:
                    name = "shallowEq";
                    testCode = 153;
                    break;
                default:
                    throw Codegen.badTree();
            }
            addScriptRuntimeInvoke(name, "(Ljava/lang/Object;Ljava/lang/Object;)Z");
            this.cfw.add(testCode, trueGOTO2);
            this.cfw.add(167, falseGOTO2);
        }
        if (stackInitial != this.cfw.getStackTop()) {
            throw Codegen.badTree();
        }
    }

    private void visitSetName(Node node, Node child) {
        String name = node.getFirstChild().getString();
        while (child != null) {
            generateExpression(child, node);
            child = child.getNext();
        }
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addPush(name);
        addScriptRuntimeInvoke("setName", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;");
    }

    private void visitStrictSetName(Node node, Node child) {
        String name = node.getFirstChild().getString();
        while (child != null) {
            generateExpression(child, node);
            child = child.getNext();
        }
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        this.cfw.addPush(name);
        addScriptRuntimeInvoke("strictSetName", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;");
    }

    private void visitSetConst(Node node, Node child) {
        String name = node.getFirstChild().getString();
        while (child != null) {
            generateExpression(child, node);
            child = child.getNext();
        }
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addPush(name);
        addScriptRuntimeInvoke("setConst", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Ljava/lang/String;)Ljava/lang/Object;");
    }

    private void visitGetVar(Node node) {
        if (!this.hasVarsInRegs) {
            Kit.codeBug();
        }
        int varIndex = this.fnCurrent.getVarIndex(node);
        short reg = this.varRegisters[varIndex];
        if (varIsDirectCallParameter(varIndex)) {
            if (node.getIntProp(8, -1) != -1) {
                dcpLoadAsNumber(reg);
                return;
            } else {
                dcpLoadAsObject(reg);
                return;
            }
        }
        if (this.fnCurrent.isNumberVar(varIndex)) {
            this.cfw.addDLoad(reg);
        } else {
            this.cfw.addALoad(reg);
        }
    }

    private void visitSetVar(Node node, Node child, boolean needValue) {
        if (!this.hasVarsInRegs) {
            Kit.codeBug();
        }
        int varIndex = this.fnCurrent.getVarIndex(node);
        generateExpression(child.getNext(), node);
        boolean isNumber = node.getIntProp(8, -1) != -1;
        short reg = this.varRegisters[varIndex];
        boolean[] constDeclarations = this.fnCurrent.fnode.getParamAndVarConst();
        if (constDeclarations[varIndex]) {
            if (!needValue) {
                if (!isNumber) {
                    this.cfw.add(87);
                    return;
                } else {
                    this.cfw.add(88);
                    return;
                }
            }
            return;
        }
        if (varIsDirectCallParameter(varIndex)) {
            if (isNumber) {
                if (needValue) {
                    this.cfw.add(92);
                }
                this.cfw.addALoad(reg);
                this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
                int isNumberLabel = this.cfw.acquireLabel();
                int beyond = this.cfw.acquireLabel();
                this.cfw.add(165, isNumberLabel);
                short stack = this.cfw.getStackTop();
                addDoubleWrap();
                this.cfw.addAStore(reg);
                this.cfw.add(167, beyond);
                this.cfw.markLabel(isNumberLabel, stack);
                this.cfw.addDStore(reg + 1);
                this.cfw.markLabel(beyond);
                return;
            }
            if (needValue) {
                this.cfw.add(89);
            }
            this.cfw.addAStore(reg);
            return;
        }
        boolean isNumberVar = this.fnCurrent.isNumberVar(varIndex);
        if (isNumber) {
            if (isNumberVar) {
                this.cfw.addDStore(reg);
                if (needValue) {
                    this.cfw.addDLoad(reg);
                    return;
                }
                return;
            }
            if (needValue) {
                this.cfw.add(92);
            }
            addDoubleWrap();
            this.cfw.addAStore(reg);
            return;
        }
        if (isNumberVar) {
            Kit.codeBug();
        }
        this.cfw.addAStore(reg);
        if (needValue) {
            this.cfw.addALoad(reg);
        }
    }

    private void visitSetConstVar(Node node, Node child, boolean needValue) {
        if (!this.hasVarsInRegs) {
            Kit.codeBug();
        }
        int varIndex = this.fnCurrent.getVarIndex(node);
        generateExpression(child.getNext(), node);
        boolean isNumber = node.getIntProp(8, -1) != -1;
        short reg = this.varRegisters[varIndex];
        int beyond = this.cfw.acquireLabel();
        int noAssign = this.cfw.acquireLabel();
        if (isNumber) {
            this.cfw.addILoad(reg + 2);
            this.cfw.add(154, noAssign);
            short stack = this.cfw.getStackTop();
            this.cfw.addPush(1);
            this.cfw.addIStore(reg + 2);
            this.cfw.addDStore(reg);
            if (!needValue) {
                this.cfw.add(167, beyond);
                this.cfw.markLabel(noAssign, stack);
                this.cfw.add(88);
            } else {
                this.cfw.addDLoad(reg);
                this.cfw.markLabel(noAssign, stack);
            }
        } else {
            this.cfw.addILoad(reg + 1);
            this.cfw.add(154, noAssign);
            short stack2 = this.cfw.getStackTop();
            this.cfw.addPush(1);
            this.cfw.addIStore(reg + 1);
            this.cfw.addAStore(reg);
            if (!needValue) {
                this.cfw.add(167, beyond);
                this.cfw.markLabel(noAssign, stack2);
                this.cfw.add(87);
            } else {
                this.cfw.addALoad(reg);
                this.cfw.markLabel(noAssign, stack2);
            }
        }
        this.cfw.markLabel(beyond);
    }

    private void visitGetProp(Node node, Node child) {
        generateExpression(child, node);
        Node nameChild = child.getNext();
        generateExpression(nameChild, node);
        if (node.getType() == 34) {
            this.cfw.addALoad(this.contextLocal);
            this.cfw.addALoad(this.variableObjectLocal);
            addScriptRuntimeInvoke("getObjectPropNoWarn", "(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
            return;
        }
        int childType = child.getType();
        if (childType == 43 && nameChild.getType() == 41) {
            this.cfw.addALoad(this.contextLocal);
            addScriptRuntimeInvoke("getObjectProp", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
        } else {
            this.cfw.addALoad(this.contextLocal);
            this.cfw.addALoad(this.variableObjectLocal);
            addScriptRuntimeInvoke("getObjectProp", "(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
        }
    }

    private void visitSetProp(int type, Node node, Node child) {
        generateExpression(child, node);
        Node child2 = child.getNext();
        if (type == 143) {
            this.cfw.add(89);
        }
        generateExpression(child2, node);
        Node child3 = child2.getNext();
        if (type == 143) {
            this.cfw.add(90);
            if (child.getType() == 43 && child2.getType() == 41) {
                this.cfw.addALoad(this.contextLocal);
                addScriptRuntimeInvoke("getObjectProp", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;");
            } else {
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("getObjectProp", "(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
            }
        }
        generateExpression(child3, node);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        addScriptRuntimeInvoke("setObjectProp", "(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
    }

    private void visitSetElem(int type, Node node, Node child) {
        generateExpression(child, node);
        Node child2 = child.getNext();
        if (type == 144) {
            this.cfw.add(89);
        }
        generateExpression(child2, node);
        Node child3 = child2.getNext();
        boolean indexIsNumber = node.getIntProp(8, -1) != -1;
        if (type == 144) {
            if (indexIsNumber) {
                this.cfw.add(93);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("getObjectIndex", "(Ljava/lang/Object;DLorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
            } else {
                this.cfw.add(90);
                this.cfw.addALoad(this.contextLocal);
                this.cfw.addALoad(this.variableObjectLocal);
                addScriptRuntimeInvoke("getObjectElem", "(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
            }
        }
        generateExpression(child3, node);
        this.cfw.addALoad(this.contextLocal);
        this.cfw.addALoad(this.variableObjectLocal);
        if (indexIsNumber) {
            addScriptRuntimeInvoke("setObjectIndex", "(Ljava/lang/Object;DLjava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
        } else {
            addScriptRuntimeInvoke("setObjectElem", "(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
        }
    }

    private void visitDotQuery(Node node, Node child) {
        updateLineNumber(node);
        generateExpression(child, node);
        this.cfw.addALoad(this.variableObjectLocal);
        addScriptRuntimeInvoke("enterDotQuery", "(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;");
        this.cfw.addAStore(this.variableObjectLocal);
        this.cfw.add(1);
        int queryLoopStart = this.cfw.acquireLabel();
        this.cfw.markLabel(queryLoopStart);
        this.cfw.add(87);
        generateExpression(child.getNext(), node);
        addScriptRuntimeInvoke("toBoolean", "(Ljava/lang/Object;)Z");
        this.cfw.addALoad(this.variableObjectLocal);
        addScriptRuntimeInvoke("updateDotQuery", "(ZLorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;");
        this.cfw.add(89);
        this.cfw.add(ByteCode.IFNULL, queryLoopStart);
        this.cfw.addALoad(this.variableObjectLocal);
        addScriptRuntimeInvoke("leaveDotQuery", "(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;");
        this.cfw.addAStore(this.variableObjectLocal);
    }

    private static int getLocalBlockRegister(Node node) {
        Node localBlock = (Node) node.getProp(3);
        int localSlot = localBlock.getExistingIntProp(2);
        return localSlot;
    }

    private void dcpLoadAsNumber(int dcp_register) {
        this.cfw.addALoad(dcp_register);
        this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
        int isNumberLabel = this.cfw.acquireLabel();
        this.cfw.add(165, isNumberLabel);
        short stack = this.cfw.getStackTop();
        this.cfw.addALoad(dcp_register);
        addObjectToDouble();
        int beyond = this.cfw.acquireLabel();
        this.cfw.add(167, beyond);
        this.cfw.markLabel(isNumberLabel, stack);
        this.cfw.addDLoad(dcp_register + 1);
        this.cfw.markLabel(beyond);
    }

    private void dcpLoadAsObject(int dcp_register) {
        this.cfw.addALoad(dcp_register);
        this.cfw.add(ByteCode.GETSTATIC, "java/lang/Void", "TYPE", "Ljava/lang/Class;");
        int isNumberLabel = this.cfw.acquireLabel();
        this.cfw.add(165, isNumberLabel);
        short stack = this.cfw.getStackTop();
        this.cfw.addALoad(dcp_register);
        int beyond = this.cfw.acquireLabel();
        this.cfw.add(167, beyond);
        this.cfw.markLabel(isNumberLabel, stack);
        this.cfw.addDLoad(dcp_register + 1);
        addDoubleWrap();
        this.cfw.markLabel(beyond);
    }

    private void addGoto(Node target, int jumpcode) {
        int targetLabel = getTargetLabel(target);
        this.cfw.add(jumpcode, targetLabel);
    }

    private void addObjectToDouble() {
        addScriptRuntimeInvoke("toNumber", "(Ljava/lang/Object;)D");
    }

    private void addObjectToNumeric() {
        addScriptRuntimeInvoke("toNumeric", "(Ljava/lang/Object;)Ljava/lang/Number;");
    }

    private void addNewObjectArray(int size) {
        if (size == 0) {
            if (this.itsZeroArgArray >= 0) {
                this.cfw.addALoad(this.itsZeroArgArray);
                return;
            } else {
                this.cfw.add(ByteCode.GETSTATIC, "org/mozilla/javascript/ScriptRuntime", "emptyArgs", "[Ljava/lang/Object;");
                return;
            }
        }
        this.cfw.addPush(size);
        this.cfw.add(ByteCode.ANEWARRAY, "java/lang/Object");
    }

    private void addScriptRuntimeInvoke(String methodName, String methodSignature) {
        this.cfw.addInvoke(ByteCode.INVOKESTATIC, "org.mozilla.javascript.ScriptRuntime", methodName, methodSignature);
    }

    private void addOptRuntimeInvoke(String methodName, String methodSignature) {
        this.cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/optimizer/OptRuntime", methodName, methodSignature);
    }

    private void addJumpedBooleanWrap(int trueLabel, int falseLabel) {
        this.cfw.markLabel(falseLabel);
        int skip = this.cfw.acquireLabel();
        this.cfw.add(ByteCode.GETSTATIC, "java/lang/Boolean", "FALSE", "Ljava/lang/Boolean;");
        this.cfw.add(167, skip);
        this.cfw.markLabel(trueLabel);
        this.cfw.add(ByteCode.GETSTATIC, "java/lang/Boolean", "TRUE", "Ljava/lang/Boolean;");
        this.cfw.markLabel(skip);
        this.cfw.adjustStackTop(-1);
    }

    private void addDoubleWrap() {
        addOptRuntimeInvoke("wrapDouble", "(D)Ljava/lang/Double;");
    }

    private short getNewWordPairLocal(boolean isConst) {
        return getNewWordIntern(isConst ? 3 : 2);
    }

    private short getNewWordLocal(boolean isConst) {
        return getNewWordIntern(isConst ? 2 : 1);
    }

    private short getNewWordLocal() {
        return getNewWordIntern(1);
    }

    private short getNewWordIntern(int count) {
        int j;
        if (count < 1 || count > 3) {
            throw new AssertionError();
        }
        int[] locals = this.locals;
        int result = -1;
        if (count > 1) {
            int i = this.firstFreeLocal;
            loop0: while (true) {
                if (i + count > MAX_LOCALS) {
                    break;
                }
                j = 0;
                while (j < count) {
                    if (locals[i + j] != 0) {
                        break;
                    }
                    j++;
                }
                result = i;
                break loop0;
                i += j + 1;
            }
        } else {
            result = this.firstFreeLocal;
        }
        if (result != -1) {
            locals[result] = 1;
            if (count > 1) {
                locals[result + 1] = 1;
            }
            if (count > 2) {
                locals[result + 2] = 1;
            }
            if (result == this.firstFreeLocal) {
                for (int i2 = result + count; i2 < MAX_LOCALS; i2++) {
                    if (locals[i2] == 0) {
                        this.firstFreeLocal = (short) i2;
                        if (this.localsMax < this.firstFreeLocal) {
                            this.localsMax = this.firstFreeLocal;
                        }
                        return (short) result;
                    }
                }
            } else {
                return (short) result;
            }
        }
        throw Context.reportRuntimeError("Program too complex (out of locals)");
    }

    private void incReferenceWordLocal(short local) {
        int[] iArr = this.locals;
        iArr[local] = iArr[local] + 1;
    }

    private void decReferenceWordLocal(short local) {
        this.locals[local] = r0[local] - 1;
    }

    private void releaseWordLocal(short local) {
        if (local < this.firstFreeLocal) {
            this.firstFreeLocal = local;
        }
        this.locals[local] = 0;
    }

    static class FinallyReturnPoint {
        public List<Integer> jsrPoints = new ArrayList();
        public int tableLabel = 0;

        FinallyReturnPoint() {
        }
    }
}
