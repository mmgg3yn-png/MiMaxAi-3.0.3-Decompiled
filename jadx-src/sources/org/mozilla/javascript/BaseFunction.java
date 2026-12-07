package org.mozilla.javascript;

/* loaded from: classes.dex */
public class BaseFunction extends IdScriptableObject implements Function {
    private static final String FUNCTION_CLASS = "Function";
    private static final Object FUNCTION_TAG = FUNCTION_CLASS;
    static final String GENERATOR_FUNCTION_CLASS = "__GeneratorFunction";
    private static final int Id_apply = 4;
    protected static final int Id_arguments = 5;
    protected static final int Id_arity = 2;
    private static final int Id_bind = 6;
    private static final int Id_call = 5;
    private static final int Id_constructor = 1;
    protected static final int Id_length = 1;
    protected static final int Id_name = 3;
    protected static final int Id_prototype = 4;
    private static final int Id_toSource = 3;
    private static final int Id_toString = 2;
    protected static final int MAX_INSTANCE_ID = 5;
    private static final int MAX_PROTOTYPE_ID = 6;
    private static final long serialVersionUID = 5311394446546053859L;
    private int argumentsAttributes;
    private Object argumentsObj;
    private int arityPropertyAttributes;
    private boolean isGeneratorFunction;
    private int lengthPropertyAttributes;
    private int namePropertyAttributes;
    private String nameValue;
    private Object prototypeProperty;
    private int prototypePropertyAttributes;

    static void init(Context cx, Scriptable scope, boolean sealed) {
        BaseFunction obj = new BaseFunction();
        obj.prototypePropertyAttributes = 7;
        if (cx.getLanguageVersion() >= 200) {
            obj.setStandardPropertyAttributes(3);
        }
        obj.exportAsJSClass(6, scope, sealed);
    }

    @Deprecated
    static void init(Scriptable scope, boolean sealed) {
        init(Context.getContext(), scope, sealed);
    }

    static Object initAsGeneratorFunction(Scriptable scope, boolean sealed) {
        BaseFunction obj = new BaseFunction(true);
        obj.prototypePropertyAttributes = 5;
        obj.exportAsJSClass(6, scope, sealed);
        return ScriptableObject.getProperty(scope, GENERATOR_FUNCTION_CLASS);
    }

    public BaseFunction() {
        this.argumentsObj = NOT_FOUND;
        this.nameValue = null;
        this.isGeneratorFunction = false;
        this.prototypePropertyAttributes = 6;
        this.argumentsAttributes = 6;
        this.arityPropertyAttributes = 7;
        this.namePropertyAttributes = 3;
        this.lengthPropertyAttributes = 7;
    }

    public BaseFunction(boolean isGenerator) {
        this.argumentsObj = NOT_FOUND;
        this.nameValue = null;
        this.isGeneratorFunction = false;
        this.prototypePropertyAttributes = 6;
        this.argumentsAttributes = 6;
        this.arityPropertyAttributes = 7;
        this.namePropertyAttributes = 3;
        this.lengthPropertyAttributes = 7;
        this.isGeneratorFunction = isGenerator;
    }

    public BaseFunction(Scriptable scope, Scriptable prototype) {
        super(scope, prototype);
        this.argumentsObj = NOT_FOUND;
        this.nameValue = null;
        this.isGeneratorFunction = false;
        this.prototypePropertyAttributes = 6;
        this.argumentsAttributes = 6;
        this.arityPropertyAttributes = 7;
        this.namePropertyAttributes = 3;
        this.lengthPropertyAttributes = 7;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return isGeneratorFunction() ? GENERATOR_FUNCTION_CLASS : FUNCTION_CLASS;
    }

    protected boolean isGeneratorFunction() {
        return this.isGeneratorFunction;
    }

    @Override // org.mozilla.javascript.ScriptableObject
    public String getTypeOf() {
        return avoidObjectDetection() ? "undefined" : "function";
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public boolean hasInstance(Scriptable instance) {
        Object protoProp = ScriptableObject.getProperty(this, "prototype");
        if (protoProp instanceof Scriptable) {
            return ScriptRuntime.jsDelegatesTo(instance, (Scriptable) protoProp);
        }
        throw ScriptRuntime.typeErrorById("msg.instanceof.bad.prototype", getFunctionName());
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int getMaxInstanceId() {
        return 5;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findInstanceIdInfo(String s) {
        char c;
        switch (s.hashCode()) {
            case -2035517098:
                if (s.equals("arguments")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case -1106363674:
                if (s.equals("length")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case -598792926:
                if (s.equals("prototype")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 3373707:
                if (s.equals("name")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 93082333:
                if (s.equals("arity")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                if (this.lengthPropertyAttributes >= 0) {
                    return instanceIdInfo(this.lengthPropertyAttributes, 1);
                }
                break;
            case 1:
                if (this.arityPropertyAttributes >= 0) {
                    return instanceIdInfo(this.arityPropertyAttributes, 2);
                }
                break;
            case 2:
                if (this.namePropertyAttributes >= 0) {
                    return instanceIdInfo(this.namePropertyAttributes, 3);
                }
                break;
            case 3:
                if (hasPrototypeProperty()) {
                    return instanceIdInfo(this.prototypePropertyAttributes, 4);
                }
                break;
            case 4:
                return instanceIdInfo(this.argumentsAttributes, 5);
        }
        return super.findInstanceIdInfo(s);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected String getInstanceIdName(int id) {
        switch (id) {
            case 1:
                return "length";
            case 2:
                return "arity";
            case 3:
                return "name";
            case 4:
                return "prototype";
            case 5:
                return "arguments";
            default:
                return super.getInstanceIdName(id);
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected Object getInstanceIdValue(int id) {
        switch (id) {
            case 1:
                return this.lengthPropertyAttributes >= 0 ? Integer.valueOf(getLength()) : NOT_FOUND;
            case 2:
                return this.arityPropertyAttributes >= 0 ? Integer.valueOf(getArity()) : NOT_FOUND;
            case 3:
                return this.namePropertyAttributes >= 0 ? this.nameValue != null ? this.nameValue : getFunctionName() : NOT_FOUND;
            case 4:
                return getPrototypeProperty();
            case 5:
                return getArguments();
            default:
                return super.getInstanceIdValue(id);
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void setInstanceIdValue(int id, Object value) {
        switch (id) {
            case 1:
                if (value == NOT_FOUND) {
                    this.lengthPropertyAttributes = -1;
                    break;
                }
                break;
            case 2:
                if (value == NOT_FOUND) {
                    this.arityPropertyAttributes = -1;
                    break;
                }
                break;
            case 3:
                if (value == NOT_FOUND) {
                    this.namePropertyAttributes = -1;
                    this.nameValue = null;
                    break;
                } else if (value instanceof CharSequence) {
                    this.nameValue = ScriptRuntime.toString(value);
                    break;
                } else {
                    this.nameValue = "";
                    break;
                }
            case 4:
                if ((this.prototypePropertyAttributes & 1) == 0) {
                    this.prototypeProperty = value != null ? value : UniqueTag.NULL_VALUE;
                    break;
                }
                break;
            case 5:
                if (value == NOT_FOUND) {
                    Kit.codeBug();
                }
                if (defaultHas("arguments")) {
                    defaultPut("arguments", value);
                    break;
                } else if ((this.argumentsAttributes & 1) == 0) {
                    this.argumentsObj = value;
                    break;
                }
                break;
            default:
                super.setInstanceIdValue(id, value);
                break;
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void setInstanceIdAttributes(int id, int attr) {
        switch (id) {
            case 1:
                this.lengthPropertyAttributes = attr;
                break;
            case 2:
                this.arityPropertyAttributes = attr;
                break;
            case 3:
                this.namePropertyAttributes = attr;
                break;
            case 4:
                this.prototypePropertyAttributes = attr;
                break;
            case 5:
                this.argumentsAttributes = attr;
                break;
            default:
                super.setInstanceIdAttributes(id, attr);
                break;
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void fillConstructorProperties(IdFunctionObject ctor) {
        ctor.setPrototype(this);
        super.fillConstructorProperties(ctor);
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        switch (id) {
            case 1:
                arity = 1;
                s = "constructor";
                break;
            case 2:
                arity = 0;
                s = "toString";
                break;
            case 3:
                arity = 1;
                s = "toSource";
                break;
            case 4:
                arity = 2;
                s = "apply";
                break;
            case 5:
                arity = 1;
                s = "call";
                break;
            case 6:
                arity = 1;
                s = "bind";
                break;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
        initPrototypeMethod(FUNCTION_TAG, id, s, arity);
    }

    static boolean isApply(IdFunctionObject f) {
        return f.hasTag(FUNCTION_TAG) && f.methodId() == 4;
    }

    static boolean isApplyOrCall(IdFunctionObject f) {
        if (f.hasTag(FUNCTION_TAG)) {
            switch (f.methodId()) {
                case 4:
                case 5:
                    return true;
                default:
                    return false;
            }
        }
        return false;
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Scriptable boundThis;
        Object[] boundArgs;
        if (!f.hasTag(FUNCTION_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        switch (id) {
            case 1:
                return jsConstructor(cx, scope, args);
            case 2:
                BaseFunction realf = realFunction(thisObj, f);
                int indent = ScriptRuntime.toInt32(args, 0);
                return realf.decompile(indent, 0);
            case 3:
                BaseFunction realf2 = realFunction(thisObj, f);
                int indent2 = 0;
                int flags = 2;
                if (args.length != 0) {
                    indent2 = ScriptRuntime.toInt32(args[0]);
                    if (indent2 >= 0) {
                        flags = 0;
                    } else {
                        indent2 = 0;
                    }
                }
                return realf2.decompile(indent2, flags);
            case 4:
            case 5:
                return ScriptRuntime.applyOrCall(id == 4, cx, scope, thisObj, args);
            case 6:
                if (!(thisObj instanceof Callable)) {
                    throw ScriptRuntime.notFunctionError(thisObj);
                }
                Callable targetFunction = (Callable) thisObj;
                int argc = args.length;
                if (argc > 0) {
                    Scriptable boundThis2 = ScriptRuntime.toObjectOrNull(cx, args[0], scope);
                    Object[] boundArgs2 = new Object[argc - 1];
                    System.arraycopy(args, 1, boundArgs2, 0, argc - 1);
                    boundThis = boundThis2;
                    boundArgs = boundArgs2;
                } else {
                    boundThis = null;
                    boundArgs = ScriptRuntime.emptyArgs;
                }
                return new BoundFunction(cx, scope, targetFunction, boundThis, boundArgs);
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
    }

    private static BaseFunction realFunction(Scriptable thisObj, IdFunctionObject f) {
        if (thisObj == null) {
            throw ScriptRuntime.notFunctionError(null);
        }
        Object x = thisObj.getDefaultValue(ScriptRuntime.FunctionClass);
        if (x instanceof Delegator) {
            x = ((Delegator) x).getDelegee();
        }
        return (BaseFunction) ensureType(x, BaseFunction.class, f);
    }

    public void setImmunePrototypeProperty(Object value) {
        if ((this.prototypePropertyAttributes & 1) != 0) {
            throw new IllegalStateException();
        }
        this.prototypeProperty = value != null ? value : UniqueTag.NULL_VALUE;
        this.prototypePropertyAttributes = 7;
    }

    protected Scriptable getClassPrototype() {
        Object protoVal = getPrototypeProperty();
        if (protoVal instanceof Scriptable) {
            return (Scriptable) protoVal;
        }
        return ScriptableObject.getObjectPrototype(this);
    }

    public Object call(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        return Undefined.instance;
    }

    public Scriptable construct(Context cx, Scriptable scope, Object[] args) {
        Scriptable parent;
        Scriptable proto;
        Scriptable result = createObject(cx, scope);
        if (result != null) {
            Object val = call(cx, scope, result, args);
            if (val instanceof Scriptable) {
                return (Scriptable) val;
            }
            return result;
        }
        Object val2 = call(cx, scope, null, args);
        if (!(val2 instanceof Scriptable)) {
            throw new IllegalStateException("Bad implementation of call as constructor, name=" + getFunctionName() + " in " + getClass().getName());
        }
        Scriptable result2 = (Scriptable) val2;
        if (result2.getPrototype() == null && result2 != (proto = getClassPrototype())) {
            result2.setPrototype(proto);
        }
        if (result2.getParentScope() == null && result2 != (parent = getParentScope())) {
            result2.setParentScope(parent);
            return result2;
        }
        return result2;
    }

    public Scriptable createObject(Context cx, Scriptable scope) {
        Scriptable newInstance = new NativeObject();
        newInstance.setPrototype(getClassPrototype());
        newInstance.setParentScope(getParentScope());
        return newInstance;
    }

    String decompile(int indent, int flags) {
        StringBuilder sb = new StringBuilder();
        boolean justbody = (flags & 1) != 0;
        if (!justbody) {
            sb.append("function ");
            sb.append(getFunctionName());
            sb.append("() {\n\t");
        }
        sb.append("[native code, arity=");
        sb.append(getArity());
        sb.append("]\n");
        if (!justbody) {
            sb.append("}\n");
        }
        return sb.toString();
    }

    public int getArity() {
        return 0;
    }

    public int getLength() {
        return 0;
    }

    public String getFunctionName() {
        return "";
    }

    public void setStandardPropertyAttributes(int attributes) {
        this.namePropertyAttributes = attributes;
        this.lengthPropertyAttributes = attributes;
        this.arityPropertyAttributes = attributes;
    }

    public void setPrototypePropertyAttributes(int attributes) {
        this.prototypePropertyAttributes = attributes;
    }

    protected boolean hasPrototypeProperty() {
        return this.prototypeProperty != null || (this instanceof NativeFunction);
    }

    protected Object getPrototypeProperty() {
        Object result = this.prototypeProperty;
        if (result == null) {
            if (this instanceof NativeFunction) {
                return setupDefaultPrototype();
            }
            return Undefined.instance;
        }
        if (result == UniqueTag.NULL_VALUE) {
            return null;
        }
        return result;
    }

    protected void setPrototypeProperty(Object prototype) {
        this.prototypeProperty = prototype;
    }

    protected synchronized Object setupDefaultPrototype() {
        if (this.prototypeProperty != null) {
            return this.prototypeProperty;
        }
        NativeObject obj = new NativeObject();
        obj.setParentScope(getParentScope());
        this.prototypeProperty = obj;
        Scriptable proto = getObjectPrototype(this);
        if (proto != obj) {
            obj.setPrototype(proto);
        }
        obj.defineProperty("constructor", this, 2);
        return obj;
    }

    private Object getArguments() {
        Object value = defaultHas("arguments") ? defaultGet("arguments") : this.argumentsObj;
        if (value != NOT_FOUND) {
            return value;
        }
        Context cx = Context.getContext();
        NativeCall activation = ScriptRuntime.findFunctionActivation(cx, this);
        if (activation == null) {
            return null;
        }
        return activation.get("arguments", activation);
    }

    private Object jsConstructor(Context cx, Scriptable scope, Object[] args) {
        String filename;
        int arglen = args.length;
        StringBuilder sourceBuf = new StringBuilder();
        sourceBuf.append("function ");
        if (isGeneratorFunction()) {
            sourceBuf.append("* ");
        }
        if (cx.getLanguageVersion() != 120) {
            sourceBuf.append("anonymous");
        }
        sourceBuf.append('(');
        for (int i = 0; i < arglen - 1; i++) {
            if (i > 0) {
                sourceBuf.append(',');
            }
            sourceBuf.append(ScriptRuntime.toString(args[i]));
        }
        sourceBuf.append(") {");
        if (arglen != 0) {
            String funBody = ScriptRuntime.toString(args[arglen - 1]);
            sourceBuf.append(funBody);
        }
        sourceBuf.append("\n}");
        String source = sourceBuf.toString();
        int[] linep = new int[1];
        String filename2 = Context.getSourcePositionFromStack(linep);
        if (filename2 != null) {
            filename = filename2;
        } else {
            linep[0] = 1;
            filename = "<eval'ed string>";
        }
        String sourceURI = ScriptRuntime.makeUrlForGeneratedScript(false, filename, linep[0]);
        Scriptable global = ScriptableObject.getTopLevelScope(scope);
        ErrorReporter reporter = DefaultErrorReporter.forEval(cx.getErrorReporter());
        Evaluator evaluator = Context.createInterpreter();
        if (evaluator == null) {
            throw new JavaScriptException("Interpreter not present", filename, linep[0]);
        }
        return cx.compileFunction(global, source, evaluator, reporter, sourceURI, 1, null);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String s) {
        char c;
        switch (s.hashCode()) {
            case -1781441930:
                if (s.equals("toSource")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -1776922004:
                if (s.equals("toString")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case -1588406278:
                if (s.equals("constructor")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 3023933:
                if (s.equals("bind")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 3045982:
                if (s.equals("call")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 93029230:
                if (s.equals("apply")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                return 1;
            case 1:
                return 2;
            case 2:
                return 3;
            case 3:
                return 4;
            case 4:
                return 5;
            case 5:
                return 6;
            default:
                return 0;
        }
    }
}
