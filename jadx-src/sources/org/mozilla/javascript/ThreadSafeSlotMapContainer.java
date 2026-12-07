package org.mozilla.javascript;

import java.util.Iterator;
import java.util.concurrent.locks.StampedLock;

/* loaded from: classes.dex */
class ThreadSafeSlotMapContainer extends SlotMapContainer {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private final StampedLock lock;

    ThreadSafeSlotMapContainer() {
        this.lock = new StampedLock();
    }

    ThreadSafeSlotMapContainer(int initialSize) {
        super(initialSize);
        this.lock = new StampedLock();
    }

    @Override // org.mozilla.javascript.SlotMapContainer, org.mozilla.javascript.SlotMap
    public int size() {
        long stamp = this.lock.tryOptimisticRead();
        int s = this.map.size();
        if (this.lock.validate(stamp)) {
            return s;
        }
        long stamp2 = this.lock.readLock();
        try {
            return this.map.size();
        } finally {
            this.lock.unlockRead(stamp2);
        }
    }

    @Override // org.mozilla.javascript.SlotMapContainer
    public int dirtySize() {
        if (!this.lock.isReadLocked()) {
            throw new AssertionError();
        }
        return this.map.size();
    }

    @Override // org.mozilla.javascript.SlotMapContainer, org.mozilla.javascript.SlotMap
    public boolean isEmpty() {
        long stamp = this.lock.tryOptimisticRead();
        boolean e = this.map.isEmpty();
        if (this.lock.validate(stamp)) {
            return e;
        }
        long stamp2 = this.lock.readLock();
        try {
            return this.map.isEmpty();
        } finally {
            this.lock.unlockRead(stamp2);
        }
    }

    @Override // org.mozilla.javascript.SlotMapContainer, org.mozilla.javascript.SlotMap
    public Slot modify(Object key, int index, int attributes) {
        long stamp = this.lock.writeLock();
        try {
            checkMapSize();
            return this.map.modify(key, index, attributes);
        } finally {
            this.lock.unlockWrite(stamp);
        }
    }

    @Override // org.mozilla.javascript.SlotMapContainer, org.mozilla.javascript.SlotMap
    public void replace(Slot oldSlot, Slot newSlot) {
        long stamp = this.lock.writeLock();
        try {
            this.map.replace(oldSlot, newSlot);
        } finally {
            this.lock.unlockWrite(stamp);
        }
    }

    @Override // org.mozilla.javascript.SlotMapContainer, org.mozilla.javascript.SlotMap
    public Slot query(Object key, int index) {
        long stamp = this.lock.tryOptimisticRead();
        Slot s = this.map.query(key, index);
        if (this.lock.validate(stamp)) {
            return s;
        }
        long stamp2 = this.lock.readLock();
        try {
            return this.map.query(key, index);
        } finally {
            this.lock.unlockRead(stamp2);
        }
    }

    @Override // org.mozilla.javascript.SlotMapContainer, org.mozilla.javascript.SlotMap
    public void add(Slot newSlot) {
        long stamp = this.lock.writeLock();
        try {
            checkMapSize();
            this.map.add(newSlot);
        } finally {
            this.lock.unlockWrite(stamp);
        }
    }

    @Override // org.mozilla.javascript.SlotMapContainer, org.mozilla.javascript.SlotMap
    public void remove(Object key, int index) {
        long stamp = this.lock.writeLock();
        try {
            this.map.remove(key, index);
        } finally {
            this.lock.unlockWrite(stamp);
        }
    }

    @Override // org.mozilla.javascript.SlotMapContainer
    public long readLock() {
        return this.lock.readLock();
    }

    @Override // org.mozilla.javascript.SlotMapContainer
    public void unlockRead(long stamp) {
        this.lock.unlockRead(stamp);
    }

    @Override // org.mozilla.javascript.SlotMapContainer, java.lang.Iterable
    public Iterator<Slot> iterator() {
        if (!this.lock.isReadLocked()) {
            throw new AssertionError();
        }
        return this.map.iterator();
    }

    @Override // org.mozilla.javascript.SlotMapContainer
    protected void checkMapSize() {
        if (!this.lock.isWriteLocked()) {
            throw new AssertionError();
        }
        super.checkMapSize();
    }
}
