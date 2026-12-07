package org.mozilla.javascript;

/* loaded from: classes.dex */
public class NativeCallSite extends IdScriptableObject {
    private static final String CALLSITE_TAG = "CallSite";
    private static final int Id_constructor = 1;
    private static final int Id_getColumnNumber = 9;
    private static final int Id_getEvalOrigin = 10;
    private static final int Id_getFileName = 7;
    private static final int Id_getFunction = 4;
    private static final int Id_getFunctionName = 5;
    private static final int Id_getLineNumber = 8;
    private static final int Id_getMethodName = 6;
    private static final int Id_getThis = 2;
    private static final int Id_getTypeName = 3;
    private static final int Id_isConstructor = 14;
    private static final int Id_isEval = 12;
    private static final int Id_isNative = 13;
    private static final int Id_isToplevel = 11;
    private static final int Id_toString = 15;
    private static final int MAX_PROTOTYPE_ID = 15;
    private static final long serialVersionUID = 2688372752566593594L;
    private ScriptStackElement element;

    static void init(Scriptable scope, boolean sealed) {
        NativeCallSite cs = new NativeCallSite();
        cs.exportAsJSClass(15, scope, sealed);
    }

    static NativeCallSite make(Scriptable scope, Scriptable ctorObj) {
        NativeCallSite cs = new NativeCallSite();
        Scriptable proto = (Scriptable) ctorObj.get("prototype", ctorObj);
        cs.setParentScope(scope);
        cs.setPrototype(proto);
        return cs;
    }

    private NativeCallSite() {
    }

    void setElement(ScriptStackElement elt) {
        this.element = elt;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return CALLSITE_TAG;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        switch (id) {
            case 1:
                arity = 0;
                s = "constructor";
                break;
            case 2:
                arity = 0;
                s = "getThis";
                break;
            case 3:
                arity = 0;
                s = "getTypeName";
                break;
            case 4:
                arity = 0;
                s = "getFunction";
                break;
            case 5:
                arity = 0;
                s = "getFunctionName";
                break;
            case 6:
                arity = 0;
                s = "getMethodName";
                break;
            case 7:
                arity = 0;
                s = "getFileName";
                break;
            case 8:
                arity = 0;
                s = "getLineNumber";
                break;
            case 9:
                arity = 0;
                s = "getColumnNumber";
                break;
            case 10:
                arity = 0;
                s = "getEvalOrigin";
                break;
            case 11:
                arity = 0;
                s = "isToplevel";
                break;
            case 12:
                arity = 0;
                s = "isEval";
                break;
            case 13:
                arity = 0;
                s = "isNative";
                break;
            case 14:
                arity = 0;
                s = "isConstructor";
                break;
            case 15:
                arity = 0;
                s = "toString";
                break;
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
        initPrototypeMethod(CALLSITE_TAG, id, s, arity);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!f.hasTag(CALLSITE_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        switch (id) {
            case 1:
                return make(scope, f);
            case 2:
            case 3:
            case 4:
            case 9:
                return Undefined.instance;
            case 5:
                return getFunctionName(thisObj);
            case 6:
                return null;
            case 7:
                return getFileName(thisObj);
            case 8:
                return getLineNumber(thisObj);
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
                return Boolean.FALSE;
            case 15:
                return js_toString(thisObj);
            default:
                throw new IllegalArgumentException(String.valueOf(id));
        }
    }

    public String toString() {
        if (this.element == null) {
            return "";
        }
        return this.element.toString();
    }

    private static Object js_toString(Scriptable obj) {
        while (obj != null && !(obj instanceof NativeCallSite)) {
            obj = obj.getPrototype();
        }
        if (obj == null) {
            return NOT_FOUND;
        }
        NativeCallSite cs = (NativeCallSite) obj;
        StringBuilder sb = new StringBuilder();
        cs.element.renderJavaStyle(sb);
        return sb.toString();
    }

    private static Object getFunctionName(Scriptable obj) {
        while (obj != null && !(obj instanceof NativeCallSite)) {
            obj = obj.getPrototype();
        }
        if (obj == null) {
            return NOT_FOUND;
        }
        NativeCallSite cs = (NativeCallSite) obj;
        if (cs.element == null) {
            return null;
        }
        return cs.element.functionName;
    }

    private static Object getFileName(Scriptable obj) {
        while (obj != null && !(obj instanceof NativeCallSite)) {
            obj = obj.getPrototype();
        }
        if (obj == null) {
            return NOT_FOUND;
        }
        NativeCallSite cs = (NativeCallSite) obj;
        if (cs.element == null) {
            return null;
        }
        return cs.element.fileName;
    }

    private static Object getLineNumber(Scriptable obj) {
        while (obj != null && !(obj instanceof NativeCallSite)) {
            obj = obj.getPrototype();
        }
        if (obj == null) {
            return NOT_FOUND;
        }
        NativeCallSite cs = (NativeCallSite) obj;
        if (cs.element == null || cs.element.lineNumber < 0) {
            return Undefined.instance;
        }
        return Integer.valueOf(cs.element.lineNumber);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String s) {
        char c;
        switch (s.hashCode()) {
            case -1776922004:
                if (s.equals("toString")) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case -1747710311:
                if (s.equals("isToplevel")) {
                    c = '\n';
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
            case -1180529434:
                if (s.equals("isEval")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case -1020911870:
                if (s.equals("getMethodName")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case -836128434:
                if (s.equals("getFunction")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case -626890669:
                if (s.equals("getLineNumber")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case -511762728:
                if (s.equals("getEvalOrigin")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case -378584607:
                if (s.equals("isNative")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case -75122924:
                if (s.equals("getThis")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 1033688245:
                if (s.equals("getColumnNumber")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 1296528496:
                if (s.equals("isConstructor")) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 1342178205:
                if (s.equals("getFileName")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 1401392731:
                if (s.equals("getTypeName")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 1415137529:
                if (s.equals("getFunctionName")) {
                    c = 4;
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
            case 6:
                return 7;
            case 7:
                return 8;
            case '\b':
                return 9;
            case '\t':
                return 10;
            case '\n':
                return 11;
            case 11:
                return 12;
            case '\f':
                return 13;
            case '\r':
                return 14;
            case 14:
                return 15;
            default:
                return 0;
        }
    }
}
