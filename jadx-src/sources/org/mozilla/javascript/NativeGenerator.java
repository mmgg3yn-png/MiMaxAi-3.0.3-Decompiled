package org.mozilla.javascript;

/* loaded from: classes.dex */
public final class NativeGenerator extends IdScriptableObject {
    public static final int GENERATOR_CLOSE = 2;
    public static final int GENERATOR_SEND = 0;
    private static final Object GENERATOR_TAG = "Generator";
    public static final int GENERATOR_THROW = 1;
    private static final int Id___iterator__ = 5;
    private static final int Id_close = 1;
    private static final int Id_next = 2;
    private static final int Id_send = 3;
    private static final int Id_throw = 4;
    private static final int MAX_PROTOTYPE_ID = 5;
    private static final long serialVersionUID = 1645892441041347273L;
    private boolean firstTime = true;
    private NativeFunction function;
    private int lineNumber;
    private String lineSource;
    private boolean locked;
    private Object savedState;

    public static class GeneratorClosedException extends RuntimeException {
        private static final long serialVersionUID = 2561315658662379681L;
    }

    static NativeGenerator init(ScriptableObject scope, boolean sealed) {
        NativeGenerator prototype = new NativeGenerator();
        if (scope != null) {
            prototype.setParentScope(scope);
            prototype.setPrototype(getObjectPrototype(scope));
        }
        prototype.activatePrototypeMap(5);
        if (sealed) {
            prototype.sealObject();
        }
        if (scope != null) {
            scope.associateValue(GENERATOR_TAG, prototype);
        }
        return prototype;
    }

    private NativeGenerator() {
    }

    public NativeGenerator(Scriptable scope, NativeFunction function, Object savedState) {
        this.function = function;
        this.savedState = savedState;
        Scriptable top = ScriptableObject.getTopLevelScope(scope);
        setParentScope(top);
        NativeGenerator prototype = (NativeGenerator) ScriptableObject.getTopScopeValue(top, GENERATOR_TAG);
        setPrototype(prototype);
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Generator";
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        switch (id) {
            case 1:
                arity = 1;
                s = "close";
                break;
            case 2:
                arity = 1;
                s = ES6Iterator.NEXT_METHOD;
                break;
            case 3:
                arity = 0;
                s = "send";
                break;
            case 4:
                arity = 0;
                s = "throw";
                break;
            case 5:
                arity = 1;
                s = NativeIterator.ITERATOR_PROPERTY_NAME;
                break;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
        initPrototypeMethod(GENERATOR_TAG, id, s, arity);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!f.hasTag(GENERATOR_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        NativeGenerator generator = (NativeGenerator) ensureType(thisObj, NativeGenerator.class, f);
        switch (id) {
            case 1:
                return generator.resume(cx, scope, 2, new GeneratorClosedException());
            case 2:
                generator.firstTime = false;
                return generator.resume(cx, scope, 0, Undefined.instance);
            case 3:
                Object arg = args.length > 0 ? args[0] : Undefined.instance;
                if (generator.firstTime && !arg.equals(Undefined.instance)) {
                    throw ScriptRuntime.typeErrorById("msg.send.newborn", new Object[0]);
                }
                return generator.resume(cx, scope, 0, arg);
            case 4:
                return generator.resume(cx, scope, 1, args.length > 0 ? args[0] : Undefined.instance);
            case 5:
                return thisObj;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
    }

    private Object resume(Context cx, Scriptable scope, int operation, Object value) {
        if (this.savedState == null) {
            if (operation == 2) {
                return Undefined.instance;
            }
            Object thrown = operation == 1 ? value : NativeIterator.getStopIterationObject(scope);
            throw new JavaScriptException(thrown, this.lineSource, this.lineNumber);
        }
        try {
            try {
                synchronized (this) {
                    if (this.locked) {
                        throw ScriptRuntime.typeErrorById("msg.already.exec.gen", new Object[0]);
                    }
                    this.locked = true;
                }
                Object resumeGenerator = this.function.resumeGenerator(cx, scope, operation, this.savedState, value);
                synchronized (this) {
                    this.locked = false;
                }
                if (operation == 2) {
                    this.savedState = null;
                }
                return resumeGenerator;
            } catch (GeneratorClosedException e) {
                Object obj = Undefined.instance;
                synchronized (this) {
                    this.locked = false;
                    if (operation == 2) {
                        this.savedState = null;
                    }
                    return obj;
                }
            } catch (RhinoException e2) {
                this.lineNumber = e2.lineNumber();
                this.lineSource = e2.lineSource();
                this.savedState = null;
                throw e2;
            }
        } catch (Throwable th) {
            synchronized (this) {
                this.locked = false;
                if (operation == 2) {
                    this.savedState = null;
                }
                throw th;
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String s) {
        char c;
        switch (s.hashCode()) {
            case -1285135186:
                if (s.equals(NativeIterator.ITERATOR_PROPERTY_NAME)) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 3377907:
                if (s.equals(ES6Iterator.NEXT_METHOD)) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3526536:
                if (s.equals("send")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 94756344:
                if (s.equals("close")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 110339814:
                if (s.equals("throw")) {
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
            default:
                return 0;
        }
    }
}
