package org.mozilla.javascript;

import java.io.Serializable;
import java.util.function.Consumer;
import java.util.function.Supplier;
import org.mozilla.javascript.NativeError;

/* loaded from: classes.dex */
final class NativeError extends IdScriptableObject {
    private static final int ConstructorId_captureStackTrace = -1;
    public static final int DEFAULT_STACK_LIMIT = -1;
    private static final Object ERROR_TAG = "Error";
    private static final int Id_constructor = 1;
    private static final int Id_toSource = 3;
    private static final int Id_toString = 2;
    private static final int MAX_PROTOTYPE_ID = 3;
    private static final String STACK_HIDE_KEY = "_stackHide";
    private static final String STACK_TAG = "stack";
    private static final long serialVersionUID = -5338413581437645187L;
    private Object stack;
    private RhinoException stackProvider;

    NativeError() {
    }

    static void init(Scriptable scope, boolean sealed) {
        NativeError obj = new NativeError();
        ScriptableObject.putProperty(obj, "name", "Error");
        ScriptableObject.putProperty(obj, "message", "");
        ScriptableObject.putProperty(obj, "fileName", "");
        ScriptableObject.putProperty((Scriptable) obj, "lineNumber", (Object) 0);
        obj.setAttributes("name", 2);
        obj.setAttributes("message", 2);
        obj.exportAsJSClass(3, scope, sealed);
        NativeCallSite.init(obj, sealed);
    }

    static NativeError make(Context cx, Scriptable scope, IdFunctionObject ctorObj, Object[] args) {
        Scriptable proto = (Scriptable) ctorObj.get("prototype", ctorObj);
        NativeError obj = new NativeError();
        obj.setPrototype(proto);
        obj.setParentScope(scope);
        int arglen = args.length;
        if (arglen >= 1) {
            if (!Undefined.isUndefined(args[0])) {
                ScriptableObject.putProperty(obj, "message", ScriptRuntime.toString(args[0]));
                obj.setAttributes("message", 2);
            }
            if (arglen >= 2) {
                ScriptableObject.putProperty(obj, "fileName", args[1]);
                if (arglen >= 3) {
                    int line = ScriptRuntime.toInt32(args[2]);
                    ScriptableObject.putProperty(obj, "lineNumber", Integer.valueOf(line));
                }
            }
        }
        return obj;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void fillConstructorProperties(IdFunctionObject ctor) {
        addIdFunctionProperty(ctor, ERROR_TAG, -1, "captureStackTrace", 2);
        this.stackProvider = new EvaluatorException("");
        final ProtoProps protoProps = new ProtoProps();
        associateValue("_ErrorPrototypeProps", protoProps);
        protoProps.getClass();
        Supplier<Object> supplier = new Supplier() { // from class: org.mozilla.javascript.NativeError$$ExternalSyntheticLambda2
            @Override // java.util.function.Supplier
            public final Object get() {
                return NativeError.ProtoProps.this.getStackTraceLimit();
            }
        };
        protoProps.getClass();
        ctor.defineProperty("stackTraceLimit", supplier, new Consumer() { // from class: org.mozilla.javascript.NativeError$$ExternalSyntheticLambda3
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                NativeError.ProtoProps.this.setStackTraceLimit(obj);
            }
        }, 0);
        protoProps.getClass();
        Supplier<Object> supplier2 = new Supplier() { // from class: org.mozilla.javascript.NativeError$$ExternalSyntheticLambda4
            @Override // java.util.function.Supplier
            public final Object get() {
                return NativeError.ProtoProps.this.getPrepareStackTrace();
            }
        };
        protoProps.getClass();
        ctor.defineProperty("prepareStackTrace", supplier2, new Consumer() { // from class: org.mozilla.javascript.NativeError$$ExternalSyntheticLambda5
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                NativeError.ProtoProps.this.setPrepareStackTrace(obj);
            }
        }, 0);
        super.fillConstructorProperties(ctor);
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Error";
    }

    public String toString() {
        Object toString = js_toString(this);
        return toString instanceof String ? (String) toString : super.toString();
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
                arity = 0;
                s = "toSource";
                break;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
        initPrototypeMethod(ERROR_TAG, id, s, arity);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!f.hasTag(ERROR_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        switch (id) {
            case -1:
                js_captureStackTrace(cx, scope, thisObj, args);
                return Undefined.instance;
            case 0:
            default:
                throw new IllegalArgumentException(String.valueOf(id));
            case 1:
                NativeError err = make(cx, scope, f, args);
                err.setStackProvider(new EvaluatorException(""));
                return err;
            case 2:
                return js_toString(thisObj);
            case 3:
                return js_toSource(cx, scope, thisObj);
        }
    }

    public void setStackProvider(RhinoException re) {
        if (this.stackProvider == null) {
            defineProperty(STACK_TAG, new Supplier() { // from class: org.mozilla.javascript.NativeError$$ExternalSyntheticLambda0
                @Override // java.util.function.Supplier
                public final Object get() {
                    return NativeError.this.getStackDelegated();
                }
            }, new Consumer() { // from class: org.mozilla.javascript.NativeError$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    NativeError.this.setStackDelegated(obj);
                }
            }, 2);
        }
        this.stackProvider = re;
    }

    public Object getStackDelegated() {
        Object value;
        if (this.stack != null) {
            return this.stack;
        }
        if (this.stackProvider == null) {
            return NOT_FOUND;
        }
        int limit = -1;
        Function prepare = null;
        NativeError cons = (NativeError) getPrototype();
        ProtoProps pp = (ProtoProps) cons.getAssociatedValue("_ErrorPrototypeProps");
        if (pp != null) {
            limit = pp.stackTraceLimit;
            prepare = pp.prepareStackTrace;
        }
        String hideFunc = (String) getAssociatedValue(STACK_HIDE_KEY);
        ScriptStackElement[] stackTrace = this.stackProvider.getScriptStack(limit, hideFunc);
        if (prepare == null) {
            value = RhinoException.formatStackTrace(stackTrace, this.stackProvider.details());
        } else {
            value = callPrepareStack(prepare, stackTrace);
        }
        this.stack = value;
        return value;
    }

    public void setStackDelegated(Object value) {
        this.stackProvider = null;
        this.stack = value;
    }

    private Object callPrepareStack(Function prepare, ScriptStackElement[] stack) {
        Context cx = Context.getCurrentContext();
        Object[] elts = new Object[stack.length];
        for (int i = 0; i < stack.length; i++) {
            NativeCallSite site = (NativeCallSite) cx.newObject(this, "CallSite");
            site.setElement(stack[i]);
            elts[i] = site;
        }
        Scriptable eltArray = cx.newArray(this, elts);
        return prepare.call(cx, prepare, this, new Object[]{this, eltArray});
    }

    private static Object js_toString(Scriptable thisObj) {
        String name;
        String msg;
        Object nameObj = ScriptableObject.getProperty(thisObj, "name");
        if (nameObj == NOT_FOUND || Undefined.isUndefined(nameObj)) {
            name = "Error";
        } else {
            name = ScriptRuntime.toString(nameObj);
        }
        Object msgObj = ScriptableObject.getProperty(thisObj, "message");
        if (msgObj == NOT_FOUND || Undefined.isUndefined(msgObj)) {
            msg = "";
        } else {
            msg = ScriptRuntime.toString(msgObj);
        }
        if (name.isEmpty()) {
            return msg;
        }
        if (msg.isEmpty()) {
            return name;
        }
        return name + ": " + msg;
    }

    private static String js_toSource(Context cx, Scriptable scope, Scriptable thisObj) {
        int line;
        Object name = ScriptableObject.getProperty(thisObj, "name");
        Object message = ScriptableObject.getProperty(thisObj, "message");
        Object fileName = ScriptableObject.getProperty(thisObj, "fileName");
        Object lineNumber = ScriptableObject.getProperty(thisObj, "lineNumber");
        StringBuilder sb = new StringBuilder();
        sb.append("(new ");
        if (name == NOT_FOUND) {
            name = Undefined.instance;
        }
        sb.append(ScriptRuntime.toString(name));
        sb.append("(");
        if (message != NOT_FOUND || fileName != NOT_FOUND || lineNumber != NOT_FOUND) {
            if (message == NOT_FOUND) {
                message = "";
            }
            sb.append(ScriptRuntime.uneval(cx, scope, message));
            if (fileName != NOT_FOUND || lineNumber != NOT_FOUND) {
                sb.append(", ");
                if (fileName == NOT_FOUND) {
                    fileName = "";
                }
                sb.append(ScriptRuntime.uneval(cx, scope, fileName));
                if (lineNumber != NOT_FOUND && (line = ScriptRuntime.toInt32(lineNumber)) != 0) {
                    sb.append(", ");
                    sb.append(ScriptRuntime.toString(line));
                }
            }
        }
        sb.append("))");
        return sb.toString();
    }

    private static void js_captureStackTrace(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object funcName;
        ScriptableObject obj = (ScriptableObject) ScriptRuntime.toObject(cx, scope, args[0]);
        Function func = null;
        if (args.length > 1) {
            func = (Function) ScriptRuntime.toObjectOrNull(cx, args[1], scope);
        }
        NativeError err = (NativeError) cx.newObject(thisObj, "Error");
        err.setStackProvider(new EvaluatorException("[object Object]"));
        if (func != null && (funcName = func.get("name", func)) != null && !Undefined.isUndefined(funcName)) {
            err.associateValue(STACK_HIDE_KEY, Context.toString(funcName));
        }
        obj.defineProperty(STACK_TAG, err.get(STACK_TAG), 2);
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
            default:
                return 0;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class ProtoProps implements Serializable {
        static final String KEY = "_ErrorPrototypeProps";
        private static final long serialVersionUID = 1907180507775337939L;
        Function prepareStackTrace;
        int stackTraceLimit;

        private ProtoProps() {
            this.stackTraceLimit = -1;
        }

        public Object getStackTraceLimit() {
            if (this.stackTraceLimit >= 0) {
                return Integer.valueOf(this.stackTraceLimit);
            }
            return Double.valueOf(Double.POSITIVE_INFINITY);
        }

        public void setStackTraceLimit(Object value) {
            double limit = Context.toNumber(value);
            if (Double.isNaN(limit) || Double.isInfinite(limit)) {
                this.stackTraceLimit = -1;
            } else {
                this.stackTraceLimit = (int) limit;
            }
        }

        public Object getPrepareStackTrace() {
            return this.prepareStackTrace == null ? Undefined.instance : this.prepareStackTrace;
        }

        public void setPrepareStackTrace(Object value) {
            if (value == null || Undefined.isUndefined(value)) {
                this.prepareStackTrace = null;
            } else if (value instanceof Function) {
                this.prepareStackTrace = (Function) value;
            }
        }
    }
}
