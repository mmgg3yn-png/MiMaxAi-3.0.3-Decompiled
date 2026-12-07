package org.mozilla.javascript;

import java.io.Serializable;

/* loaded from: classes.dex */
public class Undefined implements Serializable {
    private static final long serialVersionUID = 9195680630202616767L;
    public static final Object instance = new Undefined();
    private static final int instanceHash = System.identityHashCode(instance);
    public static final Scriptable SCRIPTABLE_UNDEFINED = new Scriptable() { // from class: org.mozilla.javascript.Undefined.1
        @Override // org.mozilla.javascript.Scriptable
        public String getClassName() {
            return "undefined";
        }

        @Override // org.mozilla.javascript.Scriptable
        public Object get(String name, Scriptable start) {
            return NOT_FOUND;
        }

        @Override // org.mozilla.javascript.Scriptable
        public Object get(int index, Scriptable start) {
            return NOT_FOUND;
        }

        @Override // org.mozilla.javascript.Scriptable
        public boolean has(String name, Scriptable start) {
            return false;
        }

        @Override // org.mozilla.javascript.Scriptable
        public boolean has(int index, Scriptable start) {
            return false;
        }

        @Override // org.mozilla.javascript.Scriptable
        public void put(String name, Scriptable start, Object value) {
        }

        @Override // org.mozilla.javascript.Scriptable
        public void put(int index, Scriptable start, Object value) {
        }

        @Override // org.mozilla.javascript.Scriptable
        public void delete(String name) {
        }

        @Override // org.mozilla.javascript.Scriptable
        public void delete(int index) {
        }

        @Override // org.mozilla.javascript.Scriptable
        public Scriptable getPrototype() {
            return null;
        }

        @Override // org.mozilla.javascript.Scriptable
        public void setPrototype(Scriptable prototype) {
        }

        @Override // org.mozilla.javascript.Scriptable
        public Scriptable getParentScope() {
            return null;
        }

        @Override // org.mozilla.javascript.Scriptable
        public void setParentScope(Scriptable parent) {
        }

        @Override // org.mozilla.javascript.Scriptable
        public Object[] getIds() {
            return ScriptRuntime.emptyArgs;
        }

        @Override // org.mozilla.javascript.Scriptable
        public Object getDefaultValue(Class<?> hint) {
            if (hint == null || hint == ScriptRuntime.StringClass) {
                return toString();
            }
            return null;
        }

        @Override // org.mozilla.javascript.Scriptable
        public boolean hasInstance(Scriptable instance2) {
            return false;
        }

        public String toString() {
            return "undefined";
        }

        public boolean equals(Object obj) {
            return Undefined.isUndefined(obj) || super.equals(obj);
        }

        public int hashCode() {
            return Undefined.instanceHash;
        }
    };

    private Undefined() {
    }

    public Object readResolve() {
        return instance;
    }

    public boolean equals(Object obj) {
        return isUndefined(obj) || super.equals(obj);
    }

    public int hashCode() {
        return instanceHash;
    }

    public static boolean isUndefined(Object obj) {
        return instance == obj || SCRIPTABLE_UNDEFINED == obj;
    }
}
