package org.mozilla.javascript;

/* loaded from: classes.dex */
public final class NativeCall extends IdScriptableObject {
    private static final Object CALL_TAG = "Call";
    private static final int Id_constructor = 1;
    private static final int MAX_PROTOTYPE_ID = 1;
    private static final long serialVersionUID = -7471457301304454454L;
    private Arguments arguments;
    NativeFunction function;
    boolean isStrict;
    Object[] originalArgs;
    transient NativeCall parentActivationCall;

    static void init(Scriptable scope, boolean sealed) {
        NativeCall obj = new NativeCall();
        obj.exportAsJSClass(1, scope, sealed);
    }

    NativeCall() {
    }

    NativeCall(NativeFunction function, Context cx, Scriptable scope, Object[] args, boolean isArrow, boolean isStrict, boolean argsHasRest) {
        Object[] vals;
        this.function = function;
        setParentScope(scope);
        this.originalArgs = args == null ? ScriptRuntime.emptyArgs : args;
        this.isStrict = isStrict;
        int paramAndVarCount = function.getParamAndVarCount();
        int paramCount = function.getParamCount();
        if (paramAndVarCount != 0) {
            if (argsHasRest) {
                if (args.length >= paramCount) {
                    vals = new Object[args.length - paramCount];
                    System.arraycopy(args, paramCount, vals, 0, args.length - paramCount);
                } else {
                    vals = ScriptRuntime.emptyArgs;
                }
                int i = 0;
                while (i < paramCount) {
                    String name = function.getParamOrVarName(i);
                    Object val = i < args.length ? args[i] : Undefined.instance;
                    defineProperty(name, val, 4);
                    i++;
                }
                defineProperty(function.getParamOrVarName(paramCount), cx.newArray(scope, vals), 4);
            } else {
                int i2 = 0;
                while (i2 < paramCount) {
                    String name2 = function.getParamOrVarName(i2);
                    Object val2 = i2 < args.length ? args[i2] : Undefined.instance;
                    defineProperty(name2, val2, 4);
                    i2++;
                }
            }
        }
        if (!super.has("arguments", this) && !isArrow) {
            this.arguments = new Arguments(this);
            defineProperty("arguments", this.arguments, 4);
        }
        if (paramAndVarCount != 0) {
            for (int i3 = paramCount; i3 < paramAndVarCount; i3++) {
                String name3 = function.getParamOrVarName(i3);
                if (!super.has(name3, this)) {
                    if (function.getParamOrVarConst(i3)) {
                        defineProperty(name3, Undefined.instance, 13);
                    } else if (!(function instanceof InterpretedFunction) || ((InterpretedFunction) function).hasFunctionNamed(name3)) {
                        defineProperty(name3, Undefined.instance, 4);
                    }
                }
            }
        }
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Call";
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String str) {
        return str.equals("constructor") ? 1 : 0;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        if (id == 1) {
            initPrototypeMethod(CALL_TAG, id, "constructor", 1);
            return;
        }
        throw new IllegalArgumentException(String.valueOf(id));
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!f.hasTag(CALL_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        if (id != 1) {
            throw new IllegalArgumentException(String.valueOf(id));
        }
        if (thisObj != null) {
            throw Context.reportRuntimeErrorById("msg.only.from.new", "Call");
        }
        ScriptRuntime.checkDeprecated(cx, "Call");
        NativeCall result = new NativeCall();
        result.setPrototype(getObjectPrototype(scope));
        return result;
    }

    public void defineAttributesForArguments() {
        if (this.arguments != null) {
            this.arguments.defineAttributesForStrictMode();
        }
    }
}
