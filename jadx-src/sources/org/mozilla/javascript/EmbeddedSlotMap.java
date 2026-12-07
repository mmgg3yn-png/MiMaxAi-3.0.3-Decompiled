package org.mozilla.javascript;

import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.Objects;

/* loaded from: classes.dex */
public class EmbeddedSlotMap implements SlotMap {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final int INITIAL_SLOT_SIZE = 4;
    private int count;
    private Slot firstAdded;
    private Slot lastAdded;
    private Slot[] slots;

    private static final class Iter implements Iterator<Slot> {
        private Slot next;

        Iter(Slot slot) {
            this.next = slot;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.next != null;
        }

        @Override // java.util.Iterator
        public Slot next() {
            Slot ret = this.next;
            if (ret == null) {
                throw new NoSuchElementException();
            }
            this.next = this.next.orderedNext;
            return ret;
        }
    }

    @Override // org.mozilla.javascript.SlotMap
    public int size() {
        return this.count;
    }

    @Override // org.mozilla.javascript.SlotMap
    public boolean isEmpty() {
        return this.count == 0;
    }

    @Override // java.lang.Iterable
    public Iterator<Slot> iterator() {
        return new Iter(this.firstAdded);
    }

    @Override // org.mozilla.javascript.SlotMap
    public Slot query(Object key, int index) {
        if (this.slots == null) {
            return null;
        }
        int indexOrHash = key != null ? key.hashCode() : index;
        int slotIndex = getSlotIndex(this.slots.length, indexOrHash);
        for (Slot slot = this.slots[slotIndex]; slot != null; slot = slot.next) {
            if (indexOrHash == slot.indexOrHash && Objects.equals(slot.name, key)) {
                return slot;
            }
        }
        return null;
    }

    @Override // org.mozilla.javascript.SlotMap
    public Slot modify(Object key, int index, int attributes) {
        int indexOrHash = key != null ? key.hashCode() : index;
        if (this.slots != null) {
            int slotIndex = getSlotIndex(this.slots.length, indexOrHash);
            Slot slot = this.slots[slotIndex];
            while (slot != null && (indexOrHash != slot.indexOrHash || !Objects.equals(slot.name, key))) {
                slot = slot.next;
            }
            if (slot != null) {
                return slot;
            }
        }
        return createSlot(key, indexOrHash, attributes);
    }

    private Slot createSlot(Object key, int indexOrHash, int attributes) {
        if (this.count == 0) {
            this.slots = new Slot[4];
        }
        if ((this.count + 1) * 4 > this.slots.length * 3) {
            Slot[] newSlots = new Slot[this.slots.length * 2];
            copyTable(this.slots, newSlots);
            this.slots = newSlots;
        }
        Slot newSlot = new Slot(key, indexOrHash, attributes);
        insertNewSlot(newSlot);
        return newSlot;
    }

    @Override // org.mozilla.javascript.SlotMap
    public void replace(Slot oldSlot, Slot newSlot) {
        int insertPos = getSlotIndex(this.slots.length, oldSlot.indexOrHash);
        Slot prev = this.slots[insertPos];
        Slot tmpSlot = prev;
        while (tmpSlot != null && tmpSlot != oldSlot) {
            prev = tmpSlot;
            tmpSlot = tmpSlot.next;
        }
        if (tmpSlot != oldSlot) {
            throw new AssertionError();
        }
        if (prev == oldSlot) {
            this.slots[insertPos] = newSlot;
        } else {
            prev.next = newSlot;
        }
        newSlot.next = oldSlot.next;
        if (oldSlot == this.firstAdded) {
            this.firstAdded = newSlot;
        } else {
            Slot ps = this.firstAdded;
            while (ps != null && ps.orderedNext != oldSlot) {
                ps = ps.orderedNext;
            }
            if (ps != null) {
                ps.orderedNext = newSlot;
            }
        }
        Slot ps2 = oldSlot.orderedNext;
        newSlot.orderedNext = ps2;
        if (oldSlot == this.lastAdded) {
            this.lastAdded = newSlot;
        }
    }

    @Override // org.mozilla.javascript.SlotMap
    public void add(Slot newSlot) {
        if (this.slots == null) {
            this.slots = new Slot[4];
        }
        insertNewSlot(newSlot);
    }

    private void insertNewSlot(Slot newSlot) {
        this.count++;
        if (this.lastAdded != null) {
            this.lastAdded.orderedNext = newSlot;
        }
        if (this.firstAdded == null) {
            this.firstAdded = newSlot;
        }
        this.lastAdded = newSlot;
        addKnownAbsentSlot(this.slots, newSlot);
    }

    @Override // org.mozilla.javascript.SlotMap
    public void remove(Object key, int index) {
        Slot prev;
        int indexOrHash = key != null ? key.hashCode() : index;
        if (this.count != 0) {
            int slotIndex = getSlotIndex(this.slots.length, indexOrHash);
            Slot prev2 = this.slots[slotIndex];
            Slot slot = prev2;
            while (slot != null && (slot.indexOrHash != indexOrHash || !Objects.equals(slot.name, key))) {
                prev2 = slot;
                slot = slot.next;
            }
            if (slot != null) {
                if ((slot.getAttributes() & 4) != 0) {
                    Context cx = Context.getContext();
                    if (cx.isStrictMode()) {
                        throw ScriptRuntime.typeErrorById("msg.delete.property.with.configurable.false", key);
                    }
                    return;
                }
                this.count--;
                if (prev2 == slot) {
                    this.slots[slotIndex] = slot.next;
                } else {
                    prev2.next = slot.next;
                }
                if (slot == this.firstAdded) {
                    prev = null;
                    this.firstAdded = slot.orderedNext;
                } else {
                    prev = this.firstAdded;
                    while (prev.orderedNext != slot) {
                        prev = prev.orderedNext;
                    }
                    prev.orderedNext = slot.orderedNext;
                }
                if (slot == this.lastAdded) {
                    this.lastAdded = prev;
                }
            }
        }
    }

    private static void copyTable(Slot[] oldSlots, Slot[] newSlots) {
        for (Slot slot : oldSlots) {
            while (slot != null) {
                Slot nextSlot = slot.next;
                slot.next = null;
                addKnownAbsentSlot(newSlots, slot);
                slot = nextSlot;
            }
        }
    }

    private static void addKnownAbsentSlot(Slot[] addSlots, Slot slot) {
        int insertPos = getSlotIndex(addSlots.length, slot.indexOrHash);
        Slot old = addSlots[insertPos];
        addSlots[insertPos] = slot;
        slot.next = old;
    }

    private static int getSlotIndex(int tableSize, int indexOrHash) {
        return (tableSize - 1) & indexOrHash;
    }
}
