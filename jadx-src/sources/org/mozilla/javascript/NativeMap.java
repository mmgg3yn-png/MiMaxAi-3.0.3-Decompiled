package org.mozilla.javascript;

import java.util.Iterator;
import java.util.function.BiConsumer;
import org.mozilla.javascript.Hashtable;
import org.mozilla.javascript.NativeCollectionIterator;

/* loaded from: classes.dex */
public class NativeMap extends IdScriptableObject {
    static final String ITERATOR_TAG = "Map Iterator";
    private static final int Id_clear = 6;
    private static final int Id_constructor = 1;
    private static final int Id_delete = 4;
    private static final int Id_entries = 9;
    private static final int Id_forEach = 10;
    private static final int Id_get = 3;
    private static final int Id_has = 5;
    private static final int Id_keys = 7;
    private static final int Id_set = 2;
    private static final int Id_values = 8;
    private static final Object MAP_TAG = "Map";
    private static final int MAX_PROTOTYPE_ID = 12;
    private static final int SymbolId_getSize = 11;
    private static final int SymbolId_toStringTag = 12;
    private static final long serialVersionUID = 1171922614280016891L;
    private final Hashtable entries = new Hashtable();
    private boolean instanceOfMap = false;

    static void init(Context cx, Scriptable scope, boolean sealed) {
        NativeMap nativeMap = new NativeMap();
        IdFunctionObject constructor = nativeMap.exportAsJSClass(12, scope, false);
        ScriptableObject scriptableObject = (ScriptableObject) cx.newObject(scope);
        scriptableObject.put("enumerable", scriptableObject, Boolean.FALSE);
        scriptableObject.put("configurable", scriptableObject, Boolean.TRUE);
        scriptableObject.put("get", scriptableObject, nativeMap.get(NativeSet.GETSIZE, nativeMap));
        nativeMap.defineOwnProperty(cx, "size", scriptableObject);
        ScriptRuntimeES6.addSymbolSpecies(cx, scope, constructor);
        if (sealed) {
            nativeMap.sealObject();
        }
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Map";
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!f.hasTag(MAP_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int id = f.methodId();
        switch (id) {
            case 1:
                if (thisObj == null) {
                    NativeMap nm = new NativeMap();
                    nm.instanceOfMap = true;
                    if (args.length > 0) {
                        loadFromIterable(cx, scope, nm, key(args));
                    }
                    return nm;
                }
                throw ScriptRuntime.typeErrorById("msg.no.new", "Map");
            case 2:
                return realThis(thisObj, f).js_set(key(args), args.length > 1 ? args[1] : Undefined.instance);
            case 3:
                return realThis(thisObj, f).js_get(key(args));
            case 4:
                return realThis(thisObj, f).js_delete(key(args));
            case 5:
                return realThis(thisObj, f).js_has(key(args));
            case 6:
                return realThis(thisObj, f).js_clear();
            case 7:
                return realThis(thisObj, f).js_iterator(scope, NativeCollectionIterator.Type.KEYS);
            case 8:
                return realThis(thisObj, f).js_iterator(scope, NativeCollectionIterator.Type.VALUES);
            case 9:
                return realThis(thisObj, f).js_iterator(scope, NativeCollectionIterator.Type.BOTH);
            case 10:
                return realThis(thisObj, f).js_forEach(cx, scope, args.length > 0 ? args[0] : Undefined.instance, args.length > 1 ? args[1] : Undefined.instance);
            case 11:
                return realThis(thisObj, f).js_getSize();
            default:
                throw new IllegalArgumentException("Map.prototype has no method: " + f.getFunctionName());
        }
    }

    private Object js_set(Object k, Object v) {
        Object key = k;
        if ((key instanceof Number) && ((Number) key).doubleValue() == ScriptRuntime.negativeZero) {
            key = ScriptRuntime.zeroObj;
        }
        this.entries.put(key, v);
        return this;
    }

    private Object js_delete(Object arg) {
        return Boolean.valueOf(this.entries.deleteEntry(arg));
    }

    private Object js_get(Object arg) {
        Hashtable.Entry entry = this.entries.getEntry(arg);
        if (entry == null) {
            return Undefined.instance;
        }
        return entry.value;
    }

    private Object js_has(Object arg) {
        return Boolean.valueOf(this.entries.has(arg));
    }

    private Object js_getSize() {
        return Integer.valueOf(this.entries.size());
    }

    private Object js_iterator(Scriptable scope, NativeCollectionIterator.Type type) {
        return new NativeCollectionIterator(scope, ITERATOR_TAG, type, this.entries.iterator());
    }

    private Object js_clear() {
        this.entries.clear();
        return Undefined.instance;
    }

    private Object js_forEach(Context cx, Scriptable scope, Object arg1, Object arg2) {
        if (!(arg1 instanceof Callable)) {
            throw ScriptRuntime.typeErrorById("msg.isnt.function", arg1, ScriptRuntime.typeof(arg1));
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
            f.call(cx, scope, thisObj, new Object[]{entry.value, entry.key, this});
        }
        return Undefined.instance;
    }

    static void loadFromIterable(final Context cx, final Scriptable scope, final ScriptableObject map, Object arg1) {
        if (arg1 == null || Undefined.instance.equals(arg1)) {
            return;
        }
        Object ito = ScriptRuntime.callIterator(arg1, cx, scope);
        if (Undefined.instance.equals(ito)) {
            return;
        }
        Scriptable proto = ScriptableObject.getClassPrototype(scope, map.getClassName());
        final Callable set = ScriptRuntime.getPropFunctionAndThis(proto, "set", cx, scope);
        ScriptRuntime.lastStoredScriptable(cx);
        ScriptRuntime.loadFromIterable(cx, scope, arg1, new BiConsumer() { // from class: org.mozilla.javascript.NativeMap$$ExternalSyntheticLambda0
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                Callable.this.call(cx, scope, map, new Object[]{obj, obj2});
            }
        });
    }

    private static NativeMap realThis(Scriptable thisObj, IdFunctionObject f) {
        NativeMap nm = (NativeMap) ensureType(thisObj, NativeMap.class, f);
        if (!nm.instanceOfMap) {
            throw ScriptRuntime.typeErrorById("msg.incompat.call", f.getFunctionName());
        }
        return nm;
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String s;
        switch (id) {
            case 11:
                initPrototypeMethod(MAP_TAG, id, NativeSet.GETSIZE, "get size", 0);
                return;
            case 12:
                initPrototypeValue(12, SymbolKey.TO_STRING_TAG, getClassName(), 3);
                return;
            default:
                switch (id) {
                    case 1:
                        arity = 0;
                        s = "constructor";
                        break;
                    case 2:
                        arity = 2;
                        s = "set";
                        break;
                    case 3:
                        arity = 1;
                        s = "get";
                        break;
                    case 4:
                        arity = 1;
                        s = "delete";
                        break;
                    case 5:
                        arity = 1;
                        s = "has";
                        break;
                    case 6:
                        arity = 0;
                        s = "clear";
                        break;
                    case 7:
                        arity = 0;
                        s = "keys";
                        break;
                    case 8:
                        arity = 0;
                        s = "values";
                        break;
                    case 9:
                        arity = 0;
                        s = "entries";
                        break;
                    case 10:
                        arity = 1;
                        s = "forEach";
                        break;
                    default:
                        throw new IllegalArgumentException(String.valueOf(id));
                }
                initPrototypeMethod(MAP_TAG, id, s, (String) null, arity);
                return;
        }
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(Symbol k) {
        if (NativeSet.GETSIZE.equals(k)) {
            return 11;
        }
        if (SymbolKey.ITERATOR.equals(k)) {
            return 9;
        }
        if (SymbolKey.TO_STRING_TAG.equals(k)) {
            return 12;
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
                    c = '\b';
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
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case -823812830:
                if (s.equals("values")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case -678635926:
                if (s.equals("forEach")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 102230:
                if (s.equals("get")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 103066:
                if (s.equals("has")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 113762:
                if (s.equals("set")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3288564:
                if (s.equals("keys")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 94746189:
                if (s.equals("clear")) {
                    c = 5;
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
            default:
                return 0;
        }
    }

    static Object key(Object[] args) {
        if (args.length > 0) {
            Object key = args[0];
            if (key instanceof Delegator) {
                return ((Delegator) key).getDelegee();
            }
            return key;
        }
        return Undefined.instance;
    }
}
