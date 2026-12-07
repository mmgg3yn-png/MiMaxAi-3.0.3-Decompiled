package org.mozilla.javascript;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* loaded from: classes.dex */
public class Slot implements Serializable {
    private static final long serialVersionUID = -6090581677123995491L;
    private short attributes;
    int indexOrHash;
    Object name;
    transient Slot next;
    transient Slot orderedNext;
    Object value;

    Slot(Object name, int indexOrHash, int attributes) {
        this.name = name;
        this.indexOrHash = indexOrHash;
        this.attributes = (short) attributes;
    }

    boolean isValueSlot() {
        return true;
    }

    boolean isSetterSlot() {
        return false;
    }

    protected Slot(Slot oldSlot) {
        this.name = oldSlot.name;
        this.indexOrHash = oldSlot.indexOrHash;
        this.attributes = oldSlot.attributes;
        this.value = oldSlot.value;
        this.next = oldSlot.next;
        this.orderedNext = oldSlot.orderedNext;
    }

    private void readObject(ObjectInputStream in) throws IOException, ClassNotFoundException {
        in.defaultReadObject();
        if (this.name != null) {
            this.indexOrHash = this.name.hashCode();
        }
    }

    public final boolean setValue(Object value, Scriptable owner, Scriptable start) {
        return setValue(value, owner, start, Context.isCurrentContextStrict());
    }

    public boolean setValue(Object value, Scriptable owner, Scriptable start, boolean isThrow) {
        if ((this.attributes & 1) != 0) {
            if (isThrow) {
                throw ScriptRuntime.typeErrorById("msg.modify.readonly", this.name);
            }
            return true;
        }
        if (owner == start) {
            this.value = value;
            return true;
        }
        return false;
    }

    public Object getValue(Scriptable start) {
        return this.value;
    }

    int getAttributes() {
        return this.attributes;
    }

    synchronized void setAttributes(int value) {
        ScriptableObject.checkValidAttributes(value);
        this.attributes = (short) value;
    }

    ScriptableObject getPropertyDescriptor(Context cx, Scriptable scope) {
        return ScriptableObject.buildDataDescriptor(scope, this.value, this.attributes);
    }

    protected void throwNoSetterException(Scriptable start, Object newValue) {
        Context cx = Context.getContext();
        if (cx.isStrictMode() || cx.hasFeature(11)) {
            String prop = "";
            if (this.name != null) {
                prop = "[" + start.getClassName() + "]." + this.name;
            }
            throw ScriptRuntime.typeErrorById("msg.set.prop.no.setter", prop, Context.toString(newValue));
        }
    }

    Function getSetterFunction(String name, Scriptable scope) {
        return null;
    }

    Function getGetterFunction(String name, Scriptable scope) {
        return null;
    }
}
