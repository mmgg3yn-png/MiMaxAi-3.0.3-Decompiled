package org.mozilla.javascript;

import java.util.function.Consumer;
import java.util.function.Supplier;

/* loaded from: classes.dex */
public class LambdaSlot extends Slot {
    private static final long serialVersionUID = -3046681698806493052L;
    transient Supplier<Object> getter;
    transient Consumer<Object> setter;

    LambdaSlot(Slot oldSlot) {
        super(oldSlot);
    }

    @Override // org.mozilla.javascript.Slot
    boolean isValueSlot() {
        return false;
    }

    @Override // org.mozilla.javascript.Slot
    boolean isSetterSlot() {
        return false;
    }

    @Override // org.mozilla.javascript.Slot
    ScriptableObject getPropertyDescriptor(Context cx, Scriptable scope) {
        ScriptableObject desc = (ScriptableObject) cx.newObject(scope);
        if (this.getter != null) {
            desc.defineProperty(ES6Iterator.VALUE_PROPERTY, this.getter.get(), 0);
        } else {
            desc.defineProperty(ES6Iterator.VALUE_PROPERTY, this.value, 0);
        }
        desc.setCommonDescriptorProperties(getAttributes(), true);
        return desc;
    }

    @Override // org.mozilla.javascript.Slot
    public boolean setValue(Object value, Scriptable owner, Scriptable start, boolean isThrow) {
        if (this.setter != null) {
            if (owner == start) {
                this.setter.accept(value);
                return true;
            }
            return false;
        }
        return super.setValue(value, owner, start, isThrow);
    }

    @Override // org.mozilla.javascript.Slot
    public Object getValue(Scriptable start) {
        if (this.getter != null) {
            return this.getter.get();
        }
        return super.getValue(start);
    }
}
