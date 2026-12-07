package org.mozilla.javascript;

/* loaded from: classes.dex */
class SpecialRef extends Ref {
    private static final int SPECIAL_NONE = 0;
    private static final int SPECIAL_PARENT = 2;
    private static final int SPECIAL_PROTO = 1;
    private static final long serialVersionUID = -7521596632456797847L;
    private String name;
    private Scriptable target;
    private int type;

    private SpecialRef(Scriptable target, int type, String name) {
        this.target = target;
        this.type = type;
        this.name = name;
    }

    static Ref createSpecial(Context cx, Scriptable scope, Object object, String name) {
        int type;
        Scriptable target = ScriptRuntime.toObjectOrNull(cx, object, scope);
        if (target == null) {
            throw ScriptRuntime.undefReadError(object, name);
        }
        if (name.equals("__proto__")) {
            type = 1;
        } else if (name.equals("__parent__")) {
            type = 2;
        } else {
            throw new IllegalArgumentException(name);
        }
        if (!cx.hasFeature(5)) {
            type = 0;
        }
        return new SpecialRef(target, type, name);
    }

    @Override // org.mozilla.javascript.Ref
    public Object get(Context cx) {
        switch (this.type) {
            case 0:
                return ScriptRuntime.getObjectProp(this.target, this.name, cx);
            case 1:
                return this.target.getPrototype();
            case 2:
                return this.target.getParentScope();
            default:
                throw Kit.codeBug();
        }
    }

    @Override // org.mozilla.javascript.Ref
    @Deprecated
    public Object set(Context cx, Object value) {
        throw new IllegalStateException();
    }

    @Override // org.mozilla.javascript.Ref
    public Object set(Context cx, Scriptable scope, Object value) {
        switch (this.type) {
            case 0:
                return ScriptRuntime.setObjectProp(this.target, this.name, value, cx);
            case 1:
            case 2:
                Scriptable obj = ScriptRuntime.toObjectOrNull(cx, value, scope);
                if (obj != null) {
                    Scriptable search = obj;
                    while (search != this.target) {
                        if (this.type == 1) {
                            search = search.getPrototype();
                        } else {
                            search = search.getParentScope();
                        }
                        if (search == null) {
                        }
                    }
                    throw Context.reportRuntimeErrorById("msg.cyclic.value", this.name);
                }
                if (this.type == 1) {
                    if ((this.target instanceof ScriptableObject) && !((ScriptableObject) this.target).isExtensible() && cx.getLanguageVersion() >= 180) {
                        throw ScriptRuntime.typeErrorById("msg.not.extensible", new Object[0]);
                    }
                    if (cx.getLanguageVersion() >= 200) {
                        String typeOfTarget = ScriptRuntime.typeof(this.target);
                        if ("function".equals(typeOfTarget)) {
                            if (value == null) {
                                this.target.setPrototype(Undefined.SCRIPTABLE_UNDEFINED);
                                return value;
                            }
                            String typeOfValue = ScriptRuntime.typeof(value);
                            if ("object".equals(typeOfValue) || "function".equals(typeOfValue)) {
                                this.target.setPrototype(obj);
                            }
                            return value;
                        }
                        String typeOfValue2 = ScriptRuntime.typeof(value);
                        if (NativeSymbol.TYPE_NAME.equals(typeOfTarget)) {
                            return value;
                        }
                        if ((value != null && !"object".equals(typeOfValue2)) || !"object".equals(typeOfTarget)) {
                            return Undefined.instance;
                        }
                        this.target.setPrototype(obj);
                    } else {
                        this.target.setPrototype(obj);
                    }
                } else {
                    this.target.setParentScope(obj);
                }
                return obj;
            default:
                throw Kit.codeBug();
        }
    }

    @Override // org.mozilla.javascript.Ref
    public boolean has(Context cx) {
        if (this.type == 0) {
            return ScriptRuntime.hasObjectElem(this.target, this.name, cx);
        }
        return true;
    }

    @Override // org.mozilla.javascript.Ref
    public boolean delete(Context cx) {
        if (this.type == 0) {
            return ScriptRuntime.deleteObjectElem(this.target, this.name, cx);
        }
        return false;
    }
}
