package org.mozilla.javascript;

import java.util.Iterator;
import org.mozilla.javascript.Hashtable;
import org.mozilla.javascript.NativeCollectionIterator;

/* loaded from: classes.dex */
public class NativeSet extends IdScriptableObject {
    static final String ITERATOR_TAG = "Set Iterator";
    private static final int Id_add = 2;
    private static final int Id_clear = 5;
    private static final int Id_constructor = 1;
    private static final int Id_delete = 3;
    private static final int Id_entries = 7;
    private static final int Id_forEach = 8;
    private static final int Id_has = 4;
    private static final int Id_keys = 6;
    private static final int Id_values = 6;
    private static final int MAX_PROTOTYPE_ID = 10;
    private static final int SymbolId_getSize = 9;
    private static final int SymbolId_toStringTag = 10;
    private static final long serialVersionUID = -8442212766987072986L;
    private final Hashtable entries = new Hashtable();
    private boolean instanceOfSet = false;
    private static final Object SET_TAG = "Set";
    static final SymbolKey GETSIZE = new SymbolKey("[Symbol.getSize]");

    static void init(Context cx, Scriptable scope, boolean sealed) {
        NativeSet nativeSet = new NativeSet();
        IdFunctionObject constructor = nativeSet.exportAsJSClass(10, scope, false);
        ScriptableObject scriptableObject = (ScriptableObject) cx.newObject(scope);
        scriptableObject.put("enumerable", scriptableObject, Boolean.FALSE);
        scriptableObject.put("configurable", scriptableObject, Boolean.TRUE);
        scriptableObject.put("get", scriptableObject, nativeSet.get(GETSIZE, nativeSet));
        nativeSet.defineOwnProperty(cx, "size", scriptableObject);
        ScriptRuntimeES6.addSymbolSpecies(cx, scope, constructor);
        if (sealed) {
            nativeSet.sealObject();
        }
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Set";
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!f.hasTag(SET_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        switch (id) {
            case 1:
                if (thisObj == null) {
                    NativeSet ns = new NativeSet();
                    ns.instanceOfSet = true;
                    if (args.length > 0) {
                        loadFromIterable(cx, scope, ns, NativeMap.key(args));
                    }
                    return ns;
                }
                throw ScriptRuntime.typeErrorById("msg.no.new", "Set");
            case 2:
                return realThis(thisObj, f).js_add(NativeMap.key(args));
            case 3:
                return realThis(thisObj, f).js_delete(NativeMap.key(args));
            case 4:
                return realThis(thisObj, f).js_has(NativeMap.key(args));
            case 5:
                return realThis(thisObj, f).js_clear();
            case 6:
                return realThis(thisObj, f).js_iterator(scope, NativeCollectionIterator.Type.VALUES);
            case 7:
                return realThis(thisObj, f).js_iterator(scope, NativeCollectionIterator.Type.BOTH);
            case 8:
                return realThis(thisObj, f).js_forEach(cx, scope, NativeMap.key(args), args.length > 1 ? args[1] : Undefined.instance);
            case 9:
                return realThis(thisObj, f).js_getSize();
            default:
                throw new IllegalArgumentException("Set.prototype has no method: " + f.getFunctionName());
        }
    }

    private Object js_add(Object k) {
        Object key = k;
        if ((key instanceof Number) && ((Number) key).doubleValue() == ScriptRuntime.negativeZero) {
            key = ScriptRuntime.zeroObj;
        }
        this.entries.put(key, key);
        return this;
    }

    private Object js_delete(Object arg) {
        return Boolean.valueOf(this.entries.deleteEntry(arg));
    }

    private Object js_has(Object arg) {
        return Boolean.valueOf(this.entries.has(arg));
    }

    private Object js_clear() {
        this.entries.clear();
        return Undefined.instance;
    }

    private Object js_getSize() {
        return Integer.valueOf(this.entries.size());
    }

    private Object js_iterator(Scriptable scope, NativeCollectionIterator.Type type) {
        return new NativeCollectionIterator(scope, ITERATOR_TAG, type, this.entries.iterator());
    }

    private Object js_forEach(Context cx, Scriptable scope, Object arg1, Object arg2) {
        if (!(arg1 instanceof Callable)) {
            throw ScriptRuntime.notFunctionError(arg1);
        }
        Callable f = (Callable) arg1;
        boolean isStrict = cx.isStrictMode();
        Iterator<Hashtable.Entry> it = this.entries.iterator();
        while (it.hasNext()) {
            Hashtable.Entry entry = it.next();
            Scriptable thisObj = ScriptRuntime.toObjectOrNull(cx, arg2, scope);
            if (thisObj == null && !isStrict) {
                thisObj = scope;
            }
            if (thisObj == null) {
                thisObj = Undefined.SCRIPTABLE_UNDEFINED;
            }
            f.call(cx, scope, thisObj, new Object[]{entry.value, entry.value, this});
        }
        return Undefined.instance;
    }

    static void loadFromIterable(Context cx, Scriptable scope, ScriptableObject set, Object arg1) {
        if (arg1 == null || Undefined.instance.equals(arg1)) {
            return;
        }
        Object ito = ScriptRuntime.callIterator(arg1, cx, scope);
        if (Undefined.instance.equals(ito)) {
            return;
        }
        ScriptableObject dummy = ensureScriptableObject(cx.newObject(scope, set.getClassName()));
        Callable add = ScriptRuntime.getPropFunctionAndThis(dummy.getPrototype(), "add", cx, scope);
        ScriptRuntime.lastStoredScriptable(cx);
        IteratorLikeIterable it = new IteratorLikeIterable(cx, scope, ito);
        try {
            Iterator<Object> it2 = it.iterator();
            while (it2.hasNext()) {
                Object val = it2.next();
                Object finalVal = val == Scriptable.NOT_FOUND ? Undefined.instance : val;
                add.call(cx, scope, set, new Object[]{finalVal});
            }
            it.close();
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                try {
                    it.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
                throw th2;
            }
        }
    }

    private static NativeSet realThis(Scriptable thisObj, IdFunctionObject f) {
        NativeSet ns = (NativeSet) ensureType(thisObj, NativeSet.class, f);
        if (!ns.instanceOfSet) {
            throw ScriptRuntime.typeErrorById("msg.incompat.call", f.getFunctionName());
        }
        return ns;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        switch (id) {
            case 9:
                initPrototypeMethod(SET_TAG, id, GETSIZE, "get size", 0);
                return;
            case 10:
                initPrototypeValue(10, SymbolKey.TO_STRING_TAG, getClassName(), 3);
                return;
            default:
                switch (id) {
                    case 1:
                        arity = 0;
                        s = "constructor";
                        break;
                    case 2:
                        arity = 1;
                        s = "add";
                        break;
                    case 3:
                        arity = 1;
                        s = "delete";
                        break;
                    case 4:
                        arity = 1;
                        s = "has";
                        break;
                    case 5:
                        arity = 0;
                        s = "clear";
                        break;
                    case 6:
                        arity = 0;
                        s = "values";
                        break;
                    case 7:
                        arity = 0;
                        s = "entries";
                        break;
                    case 8:
                        arity = 1;
                        s = "forEach";
                        break;
                    default:
                        throw new IllegalArgumentException(String.valueOf(id));
                }
                initPrototypeMethod(SET_TAG, id, s, (String) null, arity);
                return;
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(Symbol k) {
        if (GETSIZE.equals(k)) {
            return 9;
        }
        if (SymbolKey.ITERATOR.equals(k)) {
            return 6;
        }
        if (SymbolKey.TO_STRING_TAG.equals(k)) {
            return 10;
        }
        return 0;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String s) {
        char c;
        switch (s.hashCode()) {
            case -1591573360:
                if (s.equals("entries")) {
                    c = 7;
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
            case -1335458389:
                if (s.equals("delete")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -823812830:
                if (s.equals("values")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case -678635926:
                if (s.equals("forEach")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 96417:
                if (s.equals("add")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 103066:
                if (s.equals("has")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 3288564:
                if (s.equals("keys")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 94746189:
                if (s.equals("clear")) {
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
                return 6;
            case 7:
                return 7;
            case '\b':
                return 8;
            default:
                return 0;
        }
    }
}
