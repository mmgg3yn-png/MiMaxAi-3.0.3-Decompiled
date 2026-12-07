package org.mozilla.javascript;

import org.mozilla.javascript.ScriptRuntime;

/* loaded from: classes.dex */
class AbstractEcmaObjectOperations {

    enum INTEGRITY_LEVEL {
        FROZEN,
        SEALED
    }

    AbstractEcmaObjectOperations() {
    }

    static boolean hasOwnProperty(Context cx, Object o, Object property) {
        Scriptable obj = ScriptableObject.ensureScriptable(o);
        if (property instanceof Symbol) {
            boolean result = ScriptableObject.ensureSymbolScriptable(o).has((Symbol) property, obj);
            return result;
        }
        ScriptRuntime.StringIdOrIndex s = ScriptRuntime.toStringIdOrIndex(property);
        if (s.stringId == null) {
            boolean result2 = obj.has(s.index, obj);
            return result2;
        }
        boolean result3 = obj.has(s.stringId, obj);
        return result3;
    }

    static boolean testIntegrityLevel(Context cx, Object o, INTEGRITY_LEVEL level) {
        ScriptableObject obj = ScriptableObject.ensureScriptableObject(o);
        if (obj.isExtensible()) {
            return false;
        }
        for (Object name : obj.getIds(true, true)) {
            ScriptableObject desc = obj.getOwnPropertyDescriptor(cx, name);
            if (Boolean.TRUE.equals(desc.get("configurable"))) {
                return false;
            }
            if (level == INTEGRITY_LEVEL.FROZEN && ScriptableObject.isDataDescriptor(desc) && Boolean.TRUE.equals(desc.get("writable"))) {
                return false;
            }
        }
        return true;
    }

    static boolean setIntegrityLevel(Context cx, Object o, INTEGRITY_LEVEL level) {
        ScriptableObject ensureScriptableObject = ScriptableObject.ensureScriptableObject(o);
        ensureScriptableObject.preventExtensions();
        for (Object key : ensureScriptableObject.getIds(true, true)) {
            ScriptableObject ownPropertyDescriptor = ensureScriptableObject.getOwnPropertyDescriptor(cx, key);
            if (level == INTEGRITY_LEVEL.SEALED) {
                if (Boolean.TRUE.equals(ownPropertyDescriptor.get("configurable"))) {
                    ownPropertyDescriptor.put("configurable", ownPropertyDescriptor, Boolean.FALSE);
                    ensureScriptableObject.defineOwnProperty(cx, key, ownPropertyDescriptor, false);
                }
            } else {
                if (ScriptableObject.isDataDescriptor(ownPropertyDescriptor) && Boolean.TRUE.equals(ownPropertyDescriptor.get("writable"))) {
                    ownPropertyDescriptor.put("writable", ownPropertyDescriptor, Boolean.FALSE);
                }
                if (Boolean.TRUE.equals(ownPropertyDescriptor.get("configurable"))) {
                    ownPropertyDescriptor.put("configurable", ownPropertyDescriptor, Boolean.FALSE);
                }
                ensureScriptableObject.defineOwnProperty(cx, key, ownPropertyDescriptor, false);
            }
        }
        return true;
    }

    static Constructable speciesConstructor(Context cx, Scriptable s, Constructable defaultConstructor) {
        Object constructor = ScriptableObject.getProperty(s, "constructor");
        if (constructor == Scriptable.NOT_FOUND || Undefined.isUndefined(constructor)) {
            return defaultConstructor;
        }
        if (!ScriptRuntime.isObject(constructor)) {
            throw ScriptRuntime.typeErrorById("msg.arg.not.object", ScriptRuntime.typeof(constructor));
        }
        Object species = ScriptableObject.getProperty((Scriptable) constructor, SymbolKey.SPECIES);
        if (species == Scriptable.NOT_FOUND || species == null || Undefined.isUndefined(species)) {
            return defaultConstructor;
        }
        if (!(species instanceof Constructable)) {
            throw ScriptRuntime.typeErrorById("msg.not.ctor", ScriptRuntime.typeof(species));
        }
        return (Constructable) species;
    }

    static void put(Context cx, Scriptable o, String p, Object v, boolean isThrow) {
        Scriptable base = ScriptableObject.getBase(o, p);
        if (base == null) {
            base = o;
        }
        if (base instanceof ScriptableObject) {
            if (((ScriptableObject) base).putImpl(p, 0, o, v, isThrow)) {
                return;
            }
            o.put(p, o, v);
            return;
        }
        base.put(p, o, v);
    }

    static void put(Context cx, Scriptable o, int p, Object v, boolean isThrow) {
        Scriptable base = ScriptableObject.getBase(o, p);
        if (base == null) {
            base = o;
        }
        if (base instanceof ScriptableObject) {
            if (((ScriptableObject) base).putImpl(null, p, o, v, isThrow)) {
                return;
            }
            o.put(p, o, v);
            return;
        }
        base.put(p, o, v);
    }
}
