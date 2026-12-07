package org.mozilla.javascript;

import java.util.Iterator;
import java.util.LinkedHashMap;

/* loaded from: classes.dex */
public class HashSlotMap implements SlotMap {
    private final LinkedHashMap<Object, Slot> map = new LinkedHashMap<>();

    @Override // org.mozilla.javascript.SlotMap
    public int size() {
        return this.map.size();
    }

    @Override // org.mozilla.javascript.SlotMap
    public boolean isEmpty() {
        return this.map.isEmpty();
    }

    @Override // org.mozilla.javascript.SlotMap
    public Slot query(Object key, int index) {
        Object name = makeKey(key, index);
        return this.map.get(name);
    }

    @Override // org.mozilla.javascript.SlotMap
    public Slot modify(Object key, int index, int attributes) {
        Object name = makeKey(key, index);
        Slot slot = this.map.get(name);
        if (slot != null) {
            return slot;
        }
        return createSlot(key, index, attributes);
    }

    @Override // org.mozilla.javascript.SlotMap
    public void replace(Slot oldSlot, Slot newSlot) {
        Object name = makeKey(oldSlot);
        this.map.put(name, newSlot);
    }

    private Slot createSlot(Object key, int index, int attributes) {
        Slot newSlot = new Slot(key, index, attributes);
        add(newSlot);
        return newSlot;
    }

    @Override // org.mozilla.javascript.SlotMap
    public void add(Slot newSlot) {
        Object name = makeKey(newSlot);
        this.map.put(name, newSlot);
    }

    @Override // org.mozilla.javascript.SlotMap
    public void remove(Object key, int index) {
        Object name = makeKey(key, index);
        Slot slot = this.map.get(name);
        if (slot != null) {
            if ((slot.getAttributes() & 4) != 0) {
                Context cx = Context.getContext();
                if (cx.isStrictMode()) {
                    throw ScriptRuntime.typeErrorById("msg.delete.property.with.configurable.false", key);
                }
                return;
            }
            this.map.remove(name);
        }
    }

    @Override // java.lang.Iterable
    public Iterator<Slot> iterator() {
        return this.map.values().iterator();
    }

    private Object makeKey(Object name, int index) {
        return name == null ? String.valueOf(index) : name;
    }

    private Object makeKey(Slot slot) {
        return slot.name == null ? String.valueOf(slot.indexOrHash) : slot.name;
    }
}
