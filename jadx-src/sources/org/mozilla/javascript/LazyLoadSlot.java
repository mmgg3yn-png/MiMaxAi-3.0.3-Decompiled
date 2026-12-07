package org.mozilla.javascript;

/* loaded from: classes.dex */
public class LazyLoadSlot extends Slot {
    LazyLoadSlot(Slot oldSlot) {
        super(oldSlot);
    }

    @Override // org.mozilla.javascript.Slot
    public Object getValue(Scriptable start) {
        Object val = this.value;
        if (val instanceof LazilyLoadedCtor) {
            LazilyLoadedCtor initializer = (LazilyLoadedCtor) val;
            try {
                initializer.init();
                return initializer.getValue();
            } finally {
                this.value = initializer.getValue();
            }
        }
        return val;
    }
}
