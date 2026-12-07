package org.mozilla.javascript.optimizer;

import java.lang.reflect.Constructor;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.mozilla.classfile.ByteCode;
import org.mozilla.classfile.ClassFileWriter;
import org.mozilla.javascript.CompilerEnvirons;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.Evaluator;
import org.mozilla.javascript.Function;
import org.mozilla.javascript.GeneratedClassLoader;
import org.mozilla.javascript.Kit;
import org.mozilla.javascript.NativeFunction;
import org.mozilla.javascript.ObjArray;
import org.mozilla.javascript.ObjToIntMap;
import org.mozilla.javascript.RhinoException;
import org.mozilla.javascript.Script;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.SecurityController;
import org.mozilla.javascript.ast.FunctionNode;
import org.mozilla.javascript.ast.Name;
import org.mozilla.javascript.ast.ScriptNode;
import org.mozilla.javascript.ast.TemplateCharacters;

/* loaded from: classes.dex */
public class Codegen implements Evaluator {
    static final String DEFAULT_MAIN_METHOD_CLASS = "org.mozilla.javascript.optimizer.OptRuntime";
    static final String FUNCTION_CONSTRUCTOR_SIGNATURE = "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;I)V";
    static final String FUNCTION_INIT_SIGNATURE = "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V";
    static final String ID_FIELD_NAME = "_id";
    static final String REGEXP_INIT_METHOD_NAME = "_reInit";
    static final String REGEXP_INIT_METHOD_SIGNATURE = "(Lorg/mozilla/javascript/Context;)V";
    private static final String SUPER_CLASS_NAME = "org.mozilla.javascript.NativeFunction";
    static final String TEMPLATE_LITERAL_INIT_METHOD_NAME = "_qInit";
    static final String TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE = "()V";
    private static final Object globalLock = new Object();
    private static int globalSerialClassCounter;
    private CompilerEnvirons compilerEnv;
    private ObjArray directCallTargets;
    private double[] itsConstantList;
    private int itsConstantListSize;
    String mainClassName;
    String mainClassSignature;
    private String mainMethodClass = DEFAULT_MAIN_METHOD_CLASS;
    private ObjToIntMap scriptOrFnIndexes;
    ScriptNode[] scriptOrFnNodes;

    @Override // org.mozilla.javascript.Evaluator
    public void captureStackInfo(RhinoException ex) {
        throw new UnsupportedOperationException();
    }

    @Override // org.mozilla.javascript.Evaluator
    public String getSourcePositionFromStack(Context cx, int[] linep) {
        throw new UnsupportedOperationException();
    }

    @Override // org.mozilla.javascript.Evaluator
    public String getPatchedStack(RhinoException ex, String nativeStackTrace) {
        throw new UnsupportedOperationException();
    }

    @Override // org.mozilla.javascript.Evaluator
    public List<String> getScriptStack(RhinoException ex) {
        throw new UnsupportedOperationException();
    }

    @Override // org.mozilla.javascript.Evaluator
    public void setEvalScriptFlag(Script script) {
        throw new UnsupportedOperationException();
    }

    @Override // org.mozilla.javascript.Evaluator
    public Object compile(CompilerEnvirons compilerEnv, ScriptNode tree, String encodedSource, boolean returnFunction) {
        int serial;
        synchronized (globalLock) {
            serial = globalSerialClassCounter + 1;
            globalSerialClassCounter = serial;
        }
        String baseName = "c";
        if (tree.getSourceName().length() > 0) {
            baseName = tree.getSourceName().replaceAll("\\W", "_");
            if (!Character.isJavaIdentifierStart(baseName.charAt(0))) {
                baseName = "_" + baseName;
            }
        }
        String mainClassName = "org.mozilla.javascript.gen." + baseName + "_" + serial;
        byte[] mainClassBytes = compileToClassFile(compilerEnv, mainClassName, tree, encodedSource, returnFunction);
        return new Object[]{mainClassName, mainClassBytes};
    }

    @Override // org.mozilla.javascript.Evaluator
    public Script createScriptObject(Object bytecode, Object staticSecurityDomain) {
        Class<?> cl = defineClass(bytecode, staticSecurityDomain);
        try {
            Script script = (Script) cl.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
            return script;
        } catch (Exception ex) {
            throw new RuntimeException("Unable to instantiate compiled class:" + ex.toString());
        }
    }

    @Override // org.mozilla.javascript.Evaluator
    public Function createFunctionObject(Context cx, Scriptable scope, Object bytecode, Object staticSecurityDomain) {
        Class<?> cl = defineClass(bytecode, staticSecurityDomain);
        try {
            Constructor<?> ctor = cl.getConstructors()[0];
            Object[] initArgs = {scope, cx, 0};
            NativeFunction f = (NativeFunction) ctor.newInstance(initArgs);
            return f;
        } catch (Exception ex) {
            throw new RuntimeException("Unable to instantiate compiled class:" + ex.toString());
        }
    }

    private Class<?> defineClass(Object bytecode, Object staticSecurityDomain) {
        Exception e;
        Object[] nameBytesPair = (Object[]) bytecode;
        String className = (String) nameBytesPair[0];
        byte[] classBytes = (byte[]) nameBytesPair[1];
        ClassLoader rhinoLoader = getClass().getClassLoader();
        GeneratedClassLoader loader = SecurityController.createLoader(rhinoLoader, staticSecurityDomain);
        try {
            Class<?> cl = loader.defineClass(className, classBytes);
            loader.linkClass(cl);
            return cl;
        } catch (IllegalArgumentException x) {
            e = x;
            throw new RuntimeException("Malformed optimizer package " + e);
        } catch (SecurityException x2) {
            e = x2;
            throw new RuntimeException("Malformed optimizer package " + e);
        }
    }

    public byte[] compileToClassFile(CompilerEnvirons compilerEnv, String mainClassName, ScriptNode scriptOrFn, String encodedSource, boolean returnFunction) {
        this.compilerEnv = compilerEnv;
        transform(scriptOrFn);
        if (returnFunction) {
            scriptOrFn = scriptOrFn.getFunctionNode(0);
        }
        initScriptNodesData(scriptOrFn);
        this.mainClassName = mainClassName;
        this.mainClassSignature = ClassFileWriter.classNameToSignature(mainClassName);
        return generateCode(encodedSource);
    }

    private void transform(ScriptNode tree) {
        initOptFunctions_r(tree);
        int optLevel = this.compilerEnv.getOptimizationLevel();
        Map<String, OptFunctionNode> possibleDirectCalls = null;
        if (optLevel > 0 && tree.getType() == 140) {
            int functionCount = tree.getFunctionCount();
            for (int i = 0; i != functionCount; i++) {
                OptFunctionNode ofn = OptFunctionNode.get(tree, i);
                if (ofn.fnode.getFunctionType() == 1) {
                    String name = ofn.fnode.getName();
                    if (name.length() != 0) {
                        if (possibleDirectCalls == null) {
                            possibleDirectCalls = new HashMap<>();
                        }
                        possibleDirectCalls.put(name, ofn);
                    }
                }
            }
        }
        if (possibleDirectCalls != null) {
            this.directCallTargets = new ObjArray();
        }
        OptTransformer ot = new OptTransformer(possibleDirectCalls, this.directCallTargets);
        ot.transform(tree, this.compilerEnv);
        if (optLevel > 0) {
            new Optimizer().optimize(tree);
        }
    }

    private static void initOptFunctions_r(ScriptNode scriptOrFn) {
        int N = scriptOrFn.getFunctionCount();
        for (int i = 0; i != N; i++) {
            FunctionNode fn = scriptOrFn.getFunctionNode(i);
            new OptFunctionNode(fn);
            initOptFunctions_r(fn);
        }
    }

    private void initScriptNodesData(ScriptNode scriptOrFn) {
        ObjArray x = new ObjArray();
        collectScriptNodes_r(scriptOrFn, x);
        int count = x.size();
        this.scriptOrFnNodes = new ScriptNode[count];
        x.toArray(this.scriptOrFnNodes);
        this.scriptOrFnIndexes = new ObjToIntMap(count);
        for (int i = 0; i != count; i++) {
            this.scriptOrFnIndexes.put(this.scriptOrFnNodes[i], i);
        }
    }

    private static void collectScriptNodes_r(ScriptNode n, ObjArray x) {
        x.add(n);
        int nestedCount = n.getFunctionCount();
        for (int i = 0; i != nestedCount; i++) {
            collectScriptNodes_r(n.getFunctionNode(i), x);
        }
    }

    private byte[] generateCode(String encodedSource) {
        boolean z = true;
        boolean hasScript = this.scriptOrFnNodes[0].getType() == 140;
        if (this.scriptOrFnNodes.length <= 1 && hasScript) {
            z = false;
        }
        boolean hasFunctions = z;
        boolean isStrictMode = this.scriptOrFnNodes[0].isInStrictMode();
        String sourceFile = null;
        if (this.compilerEnv.isGenerateDebugInfo()) {
            sourceFile = this.scriptOrFnNodes[0].getSourceName();
        }
        ClassFileWriter cfw = new ClassFileWriter(this.mainClassName, SUPER_CLASS_NAME, sourceFile);
        cfw.addField(ID_FIELD_NAME, "I", (short) 2);
        if (hasFunctions) {
            generateFunctionConstructor(cfw);
        }
        if (hasScript) {
            cfw.addInterface("org/mozilla/javascript/Script");
            generateScriptCtor(cfw);
            generateMain(cfw);
            generateExecute(cfw);
        }
        generateCallMethod(cfw, isStrictMode);
        generateResumeGenerator(cfw);
        generateNativeFunctionOverrides(cfw, encodedSource);
        int count = this.scriptOrFnNodes.length;
        for (int i = 0; i != count; i++) {
            ScriptNode n = this.scriptOrFnNodes[i];
            BodyCodegen bodygen = new BodyCodegen();
            bodygen.cfw = cfw;
            bodygen.codegen = this;
            bodygen.compilerEnv = this.compilerEnv;
            bodygen.scriptOrFn = n;
            bodygen.scriptOrFnIndex = i;
            bodygen.generateBodyCode();
            if (n.getType() == 113) {
                OptFunctionNode ofn = OptFunctionNode.get(n);
                generateFunctionInit(cfw, ofn);
                if (ofn.isTargetOfDirectCall()) {
                    emitDirectConstructor(cfw, ofn);
                }
            }
        }
        emitRegExpInit(cfw);
        emitTemplateLiteralInit(cfw);
        emitConstantDudeInitializers(cfw);
        return cfw.toByteArray();
    }

    private void emitDirectConstructor(ClassFileWriter cfw, OptFunctionNode ofn) {
        cfw.startMethod(getDirectCtorName(ofn.fnode), getBodyMethodSignature(ofn.fnode), (short) 10);
        int argCount = ofn.fnode.getParamCount();
        int firstLocal = (argCount * 3) + 4 + 1;
        cfw.addALoad(0);
        cfw.addALoad(1);
        cfw.addALoad(2);
        cfw.addInvoke(ByteCode.INVOKEVIRTUAL, "org/mozilla/javascript/BaseFunction", "createObject", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;");
        cfw.addAStore(firstLocal);
        cfw.addALoad(0);
        cfw.addALoad(1);
        cfw.addALoad(2);
        cfw.addALoad(firstLocal);
        for (int i = 0; i < argCount; i++) {
            cfw.addALoad((i * 3) + 4);
            cfw.addDLoad((i * 3) + 5);
        }
        int i2 = argCount * 3;
        cfw.addALoad(i2 + 4);
        cfw.addInvoke(ByteCode.INVOKESTATIC, this.mainClassName, getBodyMethodName(ofn.fnode), getBodyMethodSignature(ofn.fnode));
        int exitLabel = cfw.acquireLabel();
        cfw.add(89);
        cfw.add(ByteCode.INSTANCEOF, "org/mozilla/javascript/Scriptable");
        cfw.add(153, exitLabel);
        cfw.add(ByteCode.CHECKCAST, "org/mozilla/javascript/Scriptable");
        cfw.add(ByteCode.ARETURN);
        cfw.markLabel(exitLabel);
        cfw.addALoad(firstLocal);
        cfw.add(ByteCode.ARETURN);
        cfw.stopMethod((short) (firstLocal + 1));
    }

    static boolean isGenerator(ScriptNode node) {
        return node.getType() == 113 && ((FunctionNode) node).isGenerator();
    }

    private void generateResumeGenerator(ClassFileWriter cfw) {
        boolean hasGenerators = false;
        for (ScriptNode scriptOrFnNode : this.scriptOrFnNodes) {
            if (isGenerator(scriptOrFnNode)) {
                hasGenerators = true;
            }
        }
        if (hasGenerators) {
            cfw.startMethod("resumeGenerator", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", (short) 17);
            cfw.addALoad(0);
            cfw.addALoad(1);
            cfw.addALoad(2);
            cfw.addALoad(4);
            cfw.addALoad(5);
            cfw.addILoad(3);
            cfw.addLoadThis();
            cfw.add(180, cfw.getClassName(), ID_FIELD_NAME, "I");
            int startSwitch = cfw.addTableSwitch(0, this.scriptOrFnNodes.length - 1);
            cfw.markTableSwitchDefault(startSwitch);
            int endlabel = cfw.acquireLabel();
            for (int i = 0; i < this.scriptOrFnNodes.length; i++) {
                ScriptNode n = this.scriptOrFnNodes[i];
                cfw.markTableSwitchCase(startSwitch, i, 6);
                if (isGenerator(n)) {
                    String type = "(" + this.mainClassSignature + "Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;I)Ljava/lang/Object;";
                    cfw.addInvoke(ByteCode.INVOKESTATIC, this.mainClassName, getBodyMethodName(n) + "_gen", type);
                    cfw.add(ByteCode.ARETURN);
                } else {
                    cfw.add(167, endlabel);
                }
            }
            cfw.markLabel(endlabel);
            pushUndefined(cfw);
            cfw.add(ByteCode.ARETURN);
            cfw.stopMethod((short) 6);
        }
    }

    private void generateCallMethod(ClassFileWriter cfw, boolean isStrictMode) {
        int pcount;
        cfw.startMethod("call", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;", (short) 17);
        int nonTopCallLabel = cfw.acquireLabel();
        cfw.addALoad(1);
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/ScriptRuntime", "hasTopCall", "(Lorg/mozilla/javascript/Context;)Z");
        cfw.add(154, nonTopCallLabel);
        boolean generateSwitch = false;
        cfw.addALoad(0);
        cfw.addALoad(1);
        cfw.addALoad(2);
        cfw.addALoad(3);
        int i = 4;
        cfw.addALoad(4);
        cfw.addPush(isStrictMode);
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/ScriptRuntime", "doTopCall", "(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;");
        cfw.add(ByteCode.ARETURN);
        cfw.markLabel(nonTopCallLabel);
        cfw.addALoad(0);
        cfw.addALoad(1);
        cfw.addALoad(2);
        cfw.addALoad(3);
        cfw.addALoad(4);
        int end = this.scriptOrFnNodes.length;
        if (2 <= end) {
            generateSwitch = true;
        }
        int switchStart = 0;
        int switchStackTop = 0;
        if (generateSwitch) {
            cfw.addLoadThis();
            cfw.add(180, cfw.getClassName(), ID_FIELD_NAME, "I");
            switchStart = cfw.addTableSwitch(1, end - 1);
        }
        int i2 = 0;
        while (i2 != end) {
            ScriptNode n = this.scriptOrFnNodes[i2];
            if (generateSwitch) {
                if (i2 == 0) {
                    cfw.markTableSwitchDefault(switchStart);
                    switchStackTop = cfw.getStackTop();
                } else {
                    cfw.markTableSwitchCase(switchStart, i2 - 1, switchStackTop);
                }
            }
            if (n.getType() == 113) {
                OptFunctionNode ofn = OptFunctionNode.get(n);
                if (ofn.isTargetOfDirectCall() && (pcount = ofn.fnode.getParamCount()) != 0) {
                    int p = 0;
                    while (p != pcount) {
                        cfw.add(ByteCode.ARRAYLENGTH);
                        cfw.addPush(p);
                        int undefArg = cfw.acquireLabel();
                        int beyond = cfw.acquireLabel();
                        cfw.add(164, undefArg);
                        cfw.addALoad(i);
                        cfw.addPush(p);
                        cfw.add(50);
                        cfw.add(167, beyond);
                        cfw.markLabel(undefArg);
                        pushUndefined(cfw);
                        cfw.markLabel(beyond);
                        cfw.adjustStackTop(-1);
                        cfw.addPush(0.0d);
                        cfw.addALoad(4);
                        p++;
                        i = 4;
                        switchStackTop = switchStackTop;
                    }
                }
            }
            cfw.addInvoke(ByteCode.INVOKESTATIC, this.mainClassName, getBodyMethodName(n), getBodyMethodSignature(n));
            cfw.add(ByteCode.ARETURN);
            i2++;
            i = i;
            switchStackTop = switchStackTop;
        }
        cfw.stopMethod((short) 5);
    }

    private void generateMain(ClassFileWriter cfw) {
        cfw.startMethod("main", "([Ljava/lang/String;)V", (short) 9);
        cfw.add(ByteCode.NEW, cfw.getClassName());
        cfw.add(89);
        cfw.addInvoke(ByteCode.INVOKESPECIAL, cfw.getClassName(), "<init>", TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE);
        cfw.add(42);
        cfw.addInvoke(ByteCode.INVOKESTATIC, this.mainMethodClass, "main", "(Lorg/mozilla/javascript/Script;[Ljava/lang/String;)V");
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod((short) 1);
    }

    private static void generateExecute(ClassFileWriter cfw) {
        cfw.startMethod("exec", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;", (short) 17);
        cfw.addLoadThis();
        cfw.addALoad(1);
        cfw.addALoad(2);
        cfw.add(89);
        cfw.add(1);
        cfw.addInvoke(ByteCode.INVOKEVIRTUAL, cfw.getClassName(), "call", "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;");
        cfw.addALoad(1);
        cfw.addInvoke(ByteCode.INVOKEVIRTUAL, "org.mozilla.javascript.Context", "processMicrotasks", TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE);
        cfw.add(ByteCode.ARETURN);
        cfw.stopMethod((short) 3);
    }

    private static void generateScriptCtor(ClassFileWriter cfw) {
        cfw.startMethod("<init>", TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE, (short) 1);
        cfw.addLoadThis();
        cfw.addInvoke(ByteCode.INVOKESPECIAL, SUPER_CLASS_NAME, "<init>", TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE);
        cfw.addLoadThis();
        cfw.addPush(0);
        cfw.add(ByteCode.PUTFIELD, cfw.getClassName(), ID_FIELD_NAME, "I");
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod((short) 1);
    }

    private void generateFunctionConstructor(ClassFileWriter cfw) {
        cfw.startMethod("<init>", FUNCTION_CONSTRUCTOR_SIGNATURE, (short) 1);
        cfw.addALoad(0);
        cfw.addInvoke(ByteCode.INVOKESPECIAL, SUPER_CLASS_NAME, "<init>", TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE);
        cfw.addLoadThis();
        cfw.addILoad(3);
        cfw.add(ByteCode.PUTFIELD, cfw.getClassName(), ID_FIELD_NAME, "I");
        cfw.addLoadThis();
        cfw.addALoad(2);
        cfw.addALoad(1);
        int start = this.scriptOrFnNodes[0].getType() == 140 ? 1 : 0;
        int end = this.scriptOrFnNodes.length;
        if (start != end) {
            boolean generateSwitch = 2 <= end - start;
            int switchStart = 0;
            int switchStackTop = 0;
            if (generateSwitch) {
                cfw.addILoad(3);
                switchStart = cfw.addTableSwitch(start + 1, end - 1);
            }
            for (int i = start; i != end; i++) {
                if (generateSwitch) {
                    if (i == start) {
                        cfw.markTableSwitchDefault(switchStart);
                        switchStackTop = cfw.getStackTop();
                    } else {
                        cfw.markTableSwitchCase(switchStart, (i - 1) - start, switchStackTop);
                    }
                }
                OptFunctionNode ofn = OptFunctionNode.get(this.scriptOrFnNodes[i]);
                cfw.addInvoke(ByteCode.INVOKESPECIAL, this.mainClassName, getFunctionInitMethodName(ofn), FUNCTION_INIT_SIGNATURE);
                cfw.add(ByteCode.RETURN);
            }
            cfw.stopMethod((short) 4);
            return;
        }
        throw badTree();
    }

    private void generateFunctionInit(ClassFileWriter cfw, OptFunctionNode ofn) {
        cfw.startMethod(getFunctionInitMethodName(ofn), FUNCTION_INIT_SIGNATURE, (short) 18);
        cfw.addLoadThis();
        cfw.addALoad(1);
        cfw.addALoad(2);
        cfw.addInvoke(ByteCode.INVOKEVIRTUAL, "org/mozilla/javascript/NativeFunction", "initScriptFunction", FUNCTION_INIT_SIGNATURE);
        if (ofn.fnode.getRegexpCount() != 0) {
            cfw.addALoad(1);
            cfw.addInvoke(ByteCode.INVOKESTATIC, this.mainClassName, REGEXP_INIT_METHOD_NAME, REGEXP_INIT_METHOD_SIGNATURE);
        }
        if (ofn.fnode.getTemplateLiteralCount() != 0) {
            cfw.addInvoke(ByteCode.INVOKESTATIC, this.mainClassName, TEMPLATE_LITERAL_INIT_METHOD_NAME, TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE);
        }
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod((short) 3);
    }

    private void generateNativeFunctionOverrides(ClassFileWriter cfw, String encodedSource) {
        int Do_getFunctionName;
        short s;
        short methodLocals;
        String str;
        int Do_getParamCount;
        int Do_getParamAndVarCount;
        char c;
        short s2;
        int count;
        int switchStart;
        int switchStackTop;
        int Do_getParamAndVarCount2;
        int paramAndVarCount;
        int Do_getParamAndVarCount3;
        int paramAndVarCount2;
        int switchStackTop2;
        Codegen codegen = this;
        String str2 = "()I";
        short s3 = 1;
        cfw.startMethod("getLanguageVersion", "()I", (short) 1);
        cfw.addPush(codegen.compilerEnv.getLanguageVersion());
        char c2 = 172;
        cfw.add(172);
        cfw.stopMethod((short) 1);
        int Do_getFunctionName2 = 0;
        int Do_getParamCount2 = 1;
        int Do_getParamAndVarCount4 = 2;
        int methodIndex = 0;
        while (methodIndex != 8) {
            if (methodIndex == 4 && encodedSource == null) {
                c = c2;
                str = str2;
                s2 = s3;
                Do_getFunctionName = Do_getFunctionName2;
                Do_getParamCount = Do_getParamCount2;
                Do_getParamAndVarCount = Do_getParamAndVarCount4;
            } else {
                switch (methodIndex) {
                    case 0:
                        Do_getFunctionName = Do_getFunctionName2;
                        s = s3;
                        cfw.startMethod("getFunctionName", "()Ljava/lang/String;", s);
                        methodLocals = 1;
                        break;
                    case 1:
                        Do_getFunctionName = Do_getFunctionName2;
                        s = s3;
                        methodLocals = 1;
                        cfw.startMethod("getParamCount", str2, s);
                        break;
                    case 2:
                        Do_getFunctionName = Do_getFunctionName2;
                        s = s3;
                        methodLocals = 1;
                        cfw.startMethod("getParamAndVarCount", str2, s);
                        break;
                    case 3:
                        Do_getFunctionName = Do_getFunctionName2;
                        s = s3;
                        methodLocals = 2;
                        cfw.startMethod("getParamOrVarName", "(I)Ljava/lang/String;", s);
                        break;
                    case 4:
                        Do_getFunctionName = Do_getFunctionName2;
                        s = s3;
                        cfw.startMethod("getEncodedSource", "()Ljava/lang/String;", s);
                        cfw.addPush(encodedSource);
                        methodLocals = 1;
                        break;
                    case 5:
                        Do_getFunctionName = Do_getFunctionName2;
                        methodLocals = 3;
                        s = 1;
                        cfw.startMethod("getParamOrVarConst", "(I)Z", (short) 1);
                        break;
                    case 6:
                        Do_getFunctionName = Do_getFunctionName2;
                        methodLocals = 1;
                        cfw.startMethod("isGeneratorFunction", "()Z", (short) 4);
                        s = 1;
                        break;
                    case 7:
                        methodLocals = 1;
                        Do_getFunctionName = Do_getFunctionName2;
                        cfw.startMethod("hasRestParameter", "()Z", s3);
                        s = s3;
                        break;
                    default:
                        throw Kit.codeBug();
                }
                int count2 = codegen.scriptOrFnNodes.length;
                int switchStart2 = 0;
                if (count2 <= s) {
                    str = str2;
                    Do_getParamCount = Do_getParamCount2;
                } else {
                    cfw.addLoadThis();
                    str = str2;
                    Do_getParamCount = Do_getParamCount2;
                    cfw.add(180, cfw.getClassName(), ID_FIELD_NAME, "I");
                    switchStart2 = cfw.addTableSwitch(1, count2 - 1);
                }
                int i = 0;
                int switchStackTop3 = 0;
                while (i != count2) {
                    ScriptNode n = codegen.scriptOrFnNodes[i];
                    if (i == 0) {
                        if (count2 > 1) {
                            cfw.markTableSwitchDefault(switchStart2);
                            switchStackTop3 = cfw.getStackTop();
                        }
                    } else {
                        int switchStackTop4 = i - 1;
                        cfw.markTableSwitchCase(switchStart2, switchStackTop4, switchStackTop3);
                    }
                    switch (methodIndex) {
                        case 0:
                            count = count2;
                            switchStart = switchStart2;
                            switchStackTop = switchStackTop3;
                            Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                            int switchStart3 = n.getType();
                            if (switchStart3 == 140) {
                                cfw.addPush("");
                            } else {
                                String name = ((FunctionNode) n).getName();
                                cfw.addPush(name);
                            }
                            cfw.add(ByteCode.ARETURN);
                            break;
                        case 1:
                            count = count2;
                            switchStart = switchStart2;
                            switchStackTop = switchStackTop3;
                            Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                            if (n.hasRestParameter()) {
                                cfw.addPush(n.getParamCount() - 1);
                            } else {
                                cfw.addPush(n.getParamCount());
                            }
                            cfw.add(172);
                            break;
                        case 2:
                            count = count2;
                            switchStart = switchStart2;
                            switchStackTop = switchStackTop3;
                            Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                            cfw.addPush(n.getParamAndVarCount());
                            cfw.add(172);
                            break;
                        case 3:
                            count = count2;
                            switchStart = switchStart2;
                            switchStackTop = switchStackTop3;
                            int paramAndVarCount3 = n.getParamAndVarCount();
                            if (paramAndVarCount3 == 0) {
                                cfw.add(1);
                                cfw.add(ByteCode.ARETURN);
                                Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                                break;
                            } else if (paramAndVarCount3 == 1) {
                                cfw.addPush(n.getParamOrVarName(0));
                                cfw.add(ByteCode.ARETURN);
                                Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                                break;
                            } else {
                                cfw.addILoad(1);
                                int paramSwitchStart = cfw.addTableSwitch(1, paramAndVarCount3 - 1);
                                int j = 0;
                                while (j != paramAndVarCount3) {
                                    if (cfw.getStackTop() != 0) {
                                        Kit.codeBug();
                                    }
                                    String s4 = n.getParamOrVarName(j);
                                    if (j == 0) {
                                        cfw.markTableSwitchDefault(paramSwitchStart);
                                        paramAndVarCount = paramAndVarCount3;
                                        Do_getParamAndVarCount3 = Do_getParamAndVarCount4;
                                    } else {
                                        paramAndVarCount = paramAndVarCount3;
                                        Do_getParamAndVarCount3 = Do_getParamAndVarCount4;
                                        cfw.markTableSwitchCase(paramSwitchStart, j - 1, 0);
                                    }
                                    cfw.addPush(s4);
                                    cfw.add(ByteCode.ARETURN);
                                    j++;
                                    paramAndVarCount3 = paramAndVarCount;
                                    Do_getParamAndVarCount4 = Do_getParamAndVarCount3;
                                }
                                Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                                break;
                            }
                        case 4:
                            count = count2;
                            switchStart = switchStart2;
                            switchStackTop = switchStackTop3;
                            cfw.addPush(n.getEncodedSourceStart());
                            cfw.addPush(n.getEncodedSourceEnd());
                            cfw.addInvoke(ByteCode.INVOKEVIRTUAL, "java/lang/String", "substring", "(II)Ljava/lang/String;");
                            cfw.add(ByteCode.ARETURN);
                            Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                            break;
                        case 5:
                            int paramAndVarCount4 = n.getParamAndVarCount();
                            boolean[] constness = n.getParamAndVarConst();
                            if (paramAndVarCount4 == 0) {
                                count = count2;
                                cfw.add(3);
                                cfw.add(172);
                                switchStart = switchStart2;
                                switchStackTop = switchStackTop3;
                                Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                                break;
                            } else {
                                count = count2;
                                if (paramAndVarCount4 == 1) {
                                    cfw.addPush(constness[0]);
                                    cfw.add(172);
                                    switchStart = switchStart2;
                                    switchStackTop = switchStackTop3;
                                    Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                                    break;
                                } else {
                                    cfw.addILoad(1);
                                    switchStart = switchStart2;
                                    int switchStart4 = paramAndVarCount4 - 1;
                                    int paramSwitchStart2 = cfw.addTableSwitch(1, switchStart4);
                                    int j2 = 0;
                                    while (j2 != paramAndVarCount4) {
                                        if (cfw.getStackTop() != 0) {
                                            Kit.codeBug();
                                        }
                                        if (j2 == 0) {
                                            cfw.markTableSwitchDefault(paramSwitchStart2);
                                            paramAndVarCount2 = paramAndVarCount4;
                                            switchStackTop2 = switchStackTop3;
                                        } else {
                                            paramAndVarCount2 = paramAndVarCount4;
                                            switchStackTop2 = switchStackTop3;
                                            cfw.markTableSwitchCase(paramSwitchStart2, j2 - 1, 0);
                                        }
                                        cfw.addPush(constness[j2]);
                                        cfw.add(172);
                                        j2++;
                                        paramAndVarCount4 = paramAndVarCount2;
                                        switchStackTop3 = switchStackTop2;
                                    }
                                    switchStackTop = switchStackTop3;
                                    Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                                    break;
                                }
                            }
                        case 6:
                            if (n instanceof FunctionNode) {
                                cfw.addPush(((FunctionNode) n).isES6Generator());
                            } else {
                                cfw.addPush(false);
                            }
                            cfw.add(172);
                            count = count2;
                            switchStart = switchStart2;
                            switchStackTop = switchStackTop3;
                            Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                            break;
                        case 7:
                            cfw.addPush(n.hasRestParameter());
                            cfw.add(172);
                            count = count2;
                            switchStart = switchStart2;
                            switchStackTop = switchStackTop3;
                            Do_getParamAndVarCount2 = Do_getParamAndVarCount4;
                            break;
                        default:
                            throw Kit.codeBug();
                    }
                    i++;
                    codegen = this;
                    count2 = count;
                    switchStart2 = switchStart;
                    switchStackTop3 = switchStackTop;
                    Do_getParamAndVarCount4 = Do_getParamAndVarCount2;
                }
                Do_getParamAndVarCount = Do_getParamAndVarCount4;
                c = 172;
                s2 = 1;
                cfw.stopMethod(methodLocals);
            }
            methodIndex++;
            s3 = s2;
            Do_getFunctionName2 = Do_getFunctionName;
            str2 = str;
            Do_getParamCount2 = Do_getParamCount;
            Do_getParamAndVarCount4 = Do_getParamAndVarCount;
            c2 = c;
            codegen = this;
        }
    }

    private void emitRegExpInit(ClassFileWriter cfw) {
        int totalRegCount = 0;
        for (int i = 0; i != this.scriptOrFnNodes.length; i++) {
            totalRegCount += this.scriptOrFnNodes[i].getRegexpCount();
        }
        if (totalRegCount == 0) {
            return;
        }
        short s = 10;
        cfw.startMethod(REGEXP_INIT_METHOD_NAME, REGEXP_INIT_METHOD_SIGNATURE, (short) 10);
        cfw.addField("_reInitDone", "Z", (short) 74);
        cfw.add(ByteCode.GETSTATIC, this.mainClassName, "_reInitDone", "Z");
        int doInit = cfw.acquireLabel();
        cfw.add(153, doInit);
        cfw.add(ByteCode.RETURN);
        cfw.markLabel(doInit);
        cfw.addALoad(0);
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/ScriptRuntime", "checkRegExpProxy", "(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;");
        int i2 = 1;
        cfw.addAStore(1);
        int i3 = 0;
        while (i3 != this.scriptOrFnNodes.length) {
            ScriptNode n = this.scriptOrFnNodes[i3];
            int regCount = n.getRegexpCount();
            int j = 0;
            while (j != regCount) {
                String reFieldName = getCompiledRegexpName(n, j);
                String reString = n.getRegexpString(j);
                String reFlags = n.getRegexpFlags(j);
                cfw.addField(reFieldName, "Ljava/lang/Object;", s);
                cfw.addALoad(i2);
                cfw.addALoad(0);
                cfw.addPush(reString);
                if (reFlags == null) {
                    cfw.add(i2);
                } else {
                    cfw.addPush(reFlags);
                }
                cfw.addInvoke(ByteCode.INVOKEINTERFACE, "org/mozilla/javascript/RegExpProxy", "compileRegExp", "(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;");
                cfw.add(ByteCode.PUTSTATIC, this.mainClassName, reFieldName, "Ljava/lang/Object;");
                j++;
                totalRegCount = totalRegCount;
                doInit = doInit;
                s = 10;
                i2 = 1;
            }
            i3++;
            s = 10;
            i2 = 1;
        }
        cfw.addPush(1);
        cfw.add(ByteCode.PUTSTATIC, this.mainClassName, "_reInitDone", "Z");
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod((short) 2);
    }

    private void emitTemplateLiteralInit(ClassFileWriter cfw) {
        int totalTemplateLiteralCount = 0;
        for (ScriptNode scriptNode : this.scriptOrFnNodes) {
            totalTemplateLiteralCount += scriptNode.getTemplateLiteralCount();
        }
        if (totalTemplateLiteralCount == 0) {
            return;
        }
        short s = 10;
        cfw.startMethod(TEMPLATE_LITERAL_INIT_METHOD_NAME, TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE, (short) 10);
        cfw.addField("_qInitDone", "Z", (short) 74);
        cfw.add(ByteCode.GETSTATIC, this.mainClassName, "_qInitDone", "Z");
        int doInit = cfw.acquireLabel();
        cfw.add(153, doInit);
        cfw.add(ByteCode.RETURN);
        cfw.markLabel(doInit);
        ScriptNode[] scriptNodeArr = this.scriptOrFnNodes;
        int length = scriptNodeArr.length;
        int i = 0;
        while (i < length) {
            ScriptNode n = scriptNodeArr[i];
            int qCount = n.getTemplateLiteralCount();
            if (qCount != 0) {
                String qFieldName = getTemplateLiteralName(n);
                cfw.addField(qFieldName, "[Ljava/lang/Object;", s);
                cfw.addPush(qCount);
                int i2 = ByteCode.ANEWARRAY;
                cfw.add(ByteCode.ANEWARRAY, "java/lang/Object");
                int j = 0;
                while (j < qCount) {
                    List<TemplateCharacters> strings = n.getTemplateLiteralStrings(j);
                    cfw.add(89);
                    cfw.addPush(j);
                    cfw.addPush(strings.size() * 2);
                    cfw.add(i2, "java/lang/String");
                    int k = 0;
                    for (TemplateCharacters s2 : strings) {
                        cfw.add(89);
                        int k2 = k + 1;
                        cfw.addPush(k);
                        if (s2.getValue() != null) {
                            cfw.addPush(s2.getValue());
                        } else {
                            cfw.add(1);
                        }
                        cfw.add(83);
                        cfw.add(89);
                        cfw.addPush(k2);
                        cfw.addPush(s2.getRawValue());
                        cfw.add(83);
                        k = k2 + 1;
                    }
                    cfw.add(83);
                    j++;
                    i2 = ByteCode.ANEWARRAY;
                }
                cfw.add(ByteCode.PUTSTATIC, this.mainClassName, qFieldName, "[Ljava/lang/Object;");
            }
            i++;
            s = 10;
        }
        cfw.addPush(true);
        cfw.add(ByteCode.PUTSTATIC, this.mainClassName, "_qInitDone", "Z");
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod((short) 0);
    }

    private void emitConstantDudeInitializers(ClassFileWriter cfw) {
        int N = this.itsConstantListSize;
        if (N == 0) {
            return;
        }
        cfw.startMethod("<clinit>", TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE, (short) 24);
        double[] array = this.itsConstantList;
        for (int i = 0; i != N; i++) {
            double num = array[i];
            String constantName = "_k" + i;
            String constantType = getStaticConstantWrapperType(num);
            cfw.addField(constantName, constantType, (short) 10);
            int inum = (int) num;
            if (inum == num) {
                cfw.addPush(inum);
                cfw.addInvoke(ByteCode.INVOKESTATIC, "java/lang/Integer", "valueOf", "(I)Ljava/lang/Integer;");
            } else {
                cfw.addPush(num);
                addDoubleWrap(cfw);
            }
            cfw.add(ByteCode.PUTSTATIC, this.mainClassName, constantName, constantType);
        }
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod((short) 0);
    }

    void pushNumberAsObject(ClassFileWriter cfw, double num) {
        if (num == 0.0d) {
            if (1.0d / num > 0.0d) {
                cfw.add(ByteCode.GETSTATIC, "org/mozilla/javascript/ScriptRuntime", "zeroObj", "Ljava/lang/Double;");
                return;
            } else {
                cfw.addPush(num);
                addDoubleWrap(cfw);
                return;
            }
        }
        if (num == 1.0d) {
            cfw.add(ByteCode.GETSTATIC, "org/mozilla/javascript/optimizer/OptRuntime", "oneObj", "Ljava/lang/Double;");
            return;
        }
        if (num == -1.0d) {
            cfw.add(ByteCode.GETSTATIC, "org/mozilla/javascript/optimizer/OptRuntime", "minusOneObj", "Ljava/lang/Double;");
            return;
        }
        if (Double.isNaN(num)) {
            cfw.add(ByteCode.GETSTATIC, "org/mozilla/javascript/ScriptRuntime", "NaNobj", "Ljava/lang/Double;");
            return;
        }
        if (this.itsConstantListSize >= 2000) {
            cfw.addPush(num);
            addDoubleWrap(cfw);
            return;
        }
        int N = this.itsConstantListSize;
        int index = 0;
        if (N == 0) {
            this.itsConstantList = new double[64];
        } else {
            double[] array = this.itsConstantList;
            while (index != N && array[index] != num) {
                index++;
            }
            if (N == array.length) {
                double[] array2 = new double[N * 2];
                System.arraycopy(this.itsConstantList, 0, array2, 0, N);
                this.itsConstantList = array2;
            }
        }
        if (index == N) {
            this.itsConstantList[N] = num;
            this.itsConstantListSize = N + 1;
        }
        String constantName = "_k" + index;
        String constantType = getStaticConstantWrapperType(num);
        cfw.add(ByteCode.GETSTATIC, this.mainClassName, constantName, constantType);
    }

    private static void addDoubleWrap(ClassFileWriter cfw) {
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/optimizer/OptRuntime", "wrapDouble", "(D)Ljava/lang/Double;");
    }

    private static String getStaticConstantWrapperType(double num) {
        int inum = (int) num;
        if (inum == num) {
            return "Ljava/lang/Integer;";
        }
        return "Ljava/lang/Double;";
    }

    static void pushUndefined(ClassFileWriter cfw) {
        cfw.add(ByteCode.GETSTATIC, "org/mozilla/javascript/Undefined", "instance", "Ljava/lang/Object;");
    }

    int getIndex(ScriptNode n) {
        return this.scriptOrFnIndexes.getExisting(n);
    }

    String getDirectCtorName(ScriptNode n) {
        return "_n" + getIndex(n);
    }

    String getBodyMethodName(ScriptNode n) {
        return "_c_" + cleanName(n) + "_" + getIndex(n);
    }

    String cleanName(ScriptNode n) {
        if (n instanceof FunctionNode) {
            Name name = ((FunctionNode) n).getFunctionName();
            if (name == null) {
                return "anonymous";
            }
            String result = name.getIdentifier();
            return result;
        }
        return "script";
    }

    String getBodyMethodSignature(ScriptNode n) {
        StringBuilder sb = new StringBuilder();
        sb.append('(');
        sb.append(this.mainClassSignature);
        sb.append("Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;");
        if (n.getType() == 113) {
            OptFunctionNode ofn = OptFunctionNode.get(n);
            if (ofn.isTargetOfDirectCall()) {
                int pCount = ofn.fnode.getParamCount();
                for (int i = 0; i != pCount; i++) {
                    sb.append("Ljava/lang/Object;D");
                }
            }
        }
        sb.append("[Ljava/lang/Object;)Ljava/lang/Object;");
        return sb.toString();
    }

    String getFunctionInitMethodName(OptFunctionNode ofn) {
        return "_i" + getIndex(ofn.fnode);
    }

    String getCompiledRegexpName(ScriptNode n, int regexpIndex) {
        return "_re" + getIndex(n) + "_" + regexpIndex;
    }

    String getTemplateLiteralName(ScriptNode n) {
        return "_q" + getIndex(n);
    }

    static RuntimeException badTree() {
        throw new RuntimeException("Bad tree in codegen");
    }

    public void setMainMethodClass(String className) {
        this.mainMethodClass = className;
    }
}
