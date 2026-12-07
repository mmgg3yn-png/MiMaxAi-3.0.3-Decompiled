package org.mozilla.javascript;

import java.util.Iterator;

/* loaded from: classes.dex */
class SlotMapContainer implements SlotMap {
    private static final int DEFAULT_SIZE = 10;
    private static final int LARGE_HASH_SIZE = 2000;
    protected SlotMap map;

    SlotMapContainer() {
        this(10);
    }

    SlotMapContainer(int initialSize) {
        if (initialSize > LARGE_HASH_SIZE) {
            this.map = new HashSlotMap();
        } else {
            this.map = new EmbeddedSlotMap();
        }
    }

    @Override // org.mozilla.javascript.SlotMap
    public int size() {
        return this.map.size();
    }

    public int dirtySize() {
        return this.map.size();
    }

    @Override // org.mozilla.javascript.SlotMap
    public boolean isEmpty() {
        return this.map.isEmpty();
    }

    @Override // org.mozilla.javascript.SlotMap
    public Slot modify(Object key, int index, int attributes) {
        checkMapSize();
        return this.map.modify(key, index, attributes);
    }

    @Override // org.mozilla.javascript.SlotMap
    public void replace(Slot oldSlot, Slot newSlot) {
        this.map.replace(oldSlot, newSlot);
    }

    @Override // org.mozilla.javascript.SlotMap
    public Slot query(Object key, int index) {
        return this.map.query(key, index);
    }

    @Override // org.mozilla.javascript.SlotMap
    public void add(Slot newSlot) {
        checkMapSize();
        this.map.add(newSlot);
    }

    @Override // org.mozilla.javascript.SlotMap
    public void remove(Object key, int index) {
        this.map.remove(key, index);
    }

    @Override // java.lang.Iterable
    public Iterator<Slot> iterator() {
        return this.map.iterator();
    }

    public long readLock() {
        return 0L;
    }

    public void unlockRead(long stamp) {
    }

    protected void checkMapSize() {
        if ((this.map instanceof EmbeddedSlotMap) && this.map.size() >= LARGE_HASH_SIZE) {
            SlotMap newMap = new HashSlotMap();
            for (Slot s : this.map) {
                newMap.add(s);
            }
            this.map = newMap;
        }
    }
}
