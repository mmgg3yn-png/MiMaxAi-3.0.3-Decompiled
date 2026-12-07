package org.mozilla.javascript;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;

/* loaded from: classes.dex */
public class ObjToIntMap implements Serializable {
    private static final int A = -1640531527;
    private static final Object DELETED = new Object();
    private static final boolean check = false;
    private static final long serialVersionUID = -1542220580748809402L;
    private int keyCount;
    private transient Object[] keys;
    private transient int occupiedCount;
    private int power;
    private transient int[] values;

    public static class Iterator {
        private int cursor;
        private Object[] keys;
        ObjToIntMap master;
        private int remaining;
        private int[] values;

        Iterator(ObjToIntMap master) {
            this.master = master;
        }

        final void init(Object[] keys, int[] values, int keyCount) {
            this.keys = keys;
            this.values = values;
            this.cursor = -1;
            this.remaining = keyCount;
        }

        public void start() {
            this.master.initIterator(this);
            next();
        }

        public boolean done() {
            return this.remaining < 0;
        }

        public void next() {
            if (this.remaining == -1) {
                Kit.codeBug();
            }
            if (this.remaining == 0) {
                this.remaining = -1;
                this.cursor = -1;
                return;
            }
            int i = this.cursor;
            while (true) {
                this.cursor = i + 1;
                Object key = this.keys[this.cursor];
                if (key == null || key == ObjToIntMap.DELETED) {
                    i = this.cursor;
                } else {
                    this.remaining--;
                    return;
                }
            }
        }

        public Object getKey() {
            Object key = this.keys[this.cursor];
            if (key == UniqueTag.NULL_VALUE) {
                return null;
            }
            return key;
        }

        public int getValue() {
            return this.values[this.cursor];
        }

        public void setValue(int value) {
            this.values[this.cursor] = value;
        }
    }

    public ObjToIntMap() {
        this(4);
    }

    public ObjToIntMap(int keyCountHint) {
        if (keyCountHint < 0) {
            Kit.codeBug();
        }
        int minimalCapacity = (keyCountHint * 4) / 3;
        int i = 2;
        while ((1 << i) < minimalCapacity) {
            i++;
        }
        this.power = i;
    }

    public boolean isEmpty() {
        return this.keyCount == 0;
    }

    public int size() {
        return this.keyCount;
    }

    public boolean has(Object key) {
        if (key == null) {
            key = UniqueTag.NULL_VALUE;
        }
        return findIndex(key) >= 0;
    }

    public int get(Object key, int defaultValue) {
        if (key == null) {
            key = UniqueTag.NULL_VALUE;
        }
        int index = findIndex(key);
        if (index >= 0) {
            return this.values[index];
        }
        return defaultValue;
    }

    public int getExisting(Object key) {
        if (key == null) {
            key = UniqueTag.NULL_VALUE;
        }
        int index = findIndex(key);
        if (index >= 0) {
            return this.values[index];
        }
        Kit.codeBug();
        return 0;
    }

    public void put(Object key, int value) {
        if (key == null) {
            key = UniqueTag.NULL_VALUE;
        }
        int index = ensureIndex(key);
        this.values[index] = value;
    }

    public Object intern(Object keyArg) {
        boolean nullKey = false;
        if (keyArg == null) {
            nullKey = true;
            keyArg = UniqueTag.NULL_VALUE;
        }
        int index = ensureIndex(keyArg);
        this.values[index] = 0;
        if (nullKey) {
            return null;
        }
        return this.keys[index];
    }

    public void remove(Object key) {
        if (key == null) {
            key = UniqueTag.NULL_VALUE;
        }
        int index = findIndex(key);
        if (index >= 0) {
            this.keys[index] = DELETED;
            this.keyCount--;
        }
    }

    public void clear() {
        int i = this.keys.length;
        while (i != 0) {
            i--;
            this.keys[i] = null;
        }
        this.keyCount = 0;
        this.occupiedCount = 0;
    }

    public Iterator newIterator() {
        return new Iterator(this);
    }

    final void initIterator(Iterator i) {
        i.init(this.keys, this.values, this.keyCount);
    }

    public Object[] getKeys() {
        Object[] array = new Object[this.keyCount];
        getKeys(array, 0);
        return array;
    }

    public void getKeys(Object[] array, int offset) {
        int count = this.keyCount;
        int i = 0;
        while (count != 0) {
            Object key = this.keys[i];
            if (key != null && key != DELETED) {
                if (key == UniqueTag.NULL_VALUE) {
                    key = null;
                }
                array[offset] = key;
                offset++;
                count--;
            }
            i++;
        }
    }

    private static int tableLookupStep(int fraction, int mask, int power) {
        int shift = 32 - (power * 2);
        if (shift >= 0) {
            return ((fraction >>> shift) & mask) | 1;
        }
        return ((mask >>> (-shift)) & fraction) | 1;
    }

    /* JADX WARN: Code restructure failed: missing block: B:21:0x0052, code lost:
    
        return r2;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private int findIndex(java.lang.Object r11) {
        /*
            r10 = this;
            java.lang.Object[] r0 = r10.keys
            if (r0 == 0) goto L54
            int r0 = r11.hashCode()
            r1 = -1640531527(0xffffffff9e3779b9, float:-9.713111E-21)
            int r1 = r1 * r0
            int r2 = r10.power
            int r2 = 32 - r2
            int r2 = r1 >>> r2
            java.lang.Object[] r3 = r10.keys
            r3 = r3[r2]
            if (r3 == 0) goto L54
            int r4 = r10.power
            r5 = 1
            int r4 = r5 << r4
            if (r3 == r11) goto L53
            int[] r5 = r10.values
            int r6 = r4 + r2
            r5 = r5[r6]
            if (r5 != r0) goto L2e
            boolean r5 = r3.equals(r11)
            if (r5 == 0) goto L2e
            goto L53
        L2e:
            int r5 = r4 + (-1)
            int r6 = r10.power
            int r6 = tableLookupStep(r1, r5, r6)
            r7 = 0
        L37:
            int r8 = r2 + r6
            r2 = r8 & r5
            java.lang.Object[] r8 = r10.keys
            r3 = r8[r2]
            if (r3 != 0) goto L42
            goto L54
        L42:
            if (r3 == r11) goto L52
            int[] r8 = r10.values
            int r9 = r4 + r2
            r8 = r8[r9]
            if (r8 != r0) goto L37
            boolean r8 = r3.equals(r11)
            if (r8 == 0) goto L37
        L52:
            return r2
        L53:
            return r2
        L54:
            r0 = -1
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.ObjToIntMap.findIndex(java.lang.Object):int");
    }

    private int insertNewKey(Object key, int hash) {
        int fraction = A * hash;
        int index = fraction >>> (32 - this.power);
        int N = 1 << this.power;
        if (this.keys[index] != null) {
            int mask = N - 1;
            int step = tableLookupStep(fraction, mask, this.power);
            do {
                index = (index + step) & mask;
            } while (this.keys[index] != null);
        }
        this.keys[index] = key;
        this.values[N + index] = hash;
        this.occupiedCount++;
        this.keyCount++;
        return index;
    }

    private void rehashTable() {
        if (this.keys == null) {
            int N = 1 << this.power;
            this.keys = new Object[N];
            this.values = new int[N * 2];
            return;
        }
        if (this.keyCount * 2 >= this.occupiedCount) {
            this.power++;
        }
        int N2 = 1 << this.power;
        Object[] oldKeys = this.keys;
        int[] oldValues = this.values;
        int oldN = oldKeys.length;
        this.keys = new Object[N2];
        this.values = new int[N2 * 2];
        int remaining = this.keyCount;
        this.keyCount = 0;
        this.occupiedCount = 0;
        int i = 0;
        while (remaining != 0) {
            Object key = oldKeys[i];
            if (key != null && key != DELETED) {
                int keyHash = oldValues[oldN + i];
                int index = insertNewKey(key, keyHash);
                this.values[index] = oldValues[i];
                remaining--;
            }
            i++;
        }
    }

    private int ensureIndex(Object key) {
        int fraction;
        Object test;
        int hash = key.hashCode();
        int index = -1;
        int firstDeleted = -1;
        if (this.keys != null && (test = this.keys[(index = (fraction = A * hash) >>> (32 - this.power))]) != null) {
            int N = 1 << this.power;
            if (test == key || (this.values[N + index] == hash && test.equals(key))) {
                return index;
            }
            if (test == DELETED) {
                firstDeleted = index;
            }
            int mask = N - 1;
            int step = tableLookupStep(fraction, mask, this.power);
            while (true) {
                index = (index + step) & mask;
                Object test2 = this.keys[index];
                if (test2 == null) {
                    break;
                }
                if (test2 == key || (this.values[N + index] == hash && test2.equals(key))) {
                    break;
                }
                if (test2 == DELETED && firstDeleted < 0) {
                    firstDeleted = index;
                }
            }
            return index;
        }
        if (firstDeleted >= 0) {
            index = firstDeleted;
        } else {
            if (this.keys == null || this.occupiedCount * 4 >= (1 << this.power) * 3) {
                rehashTable();
                return insertNewKey(key, hash);
            }
            this.occupiedCount++;
        }
        this.keys[index] = key;
        this.values[(1 << this.power) + index] = hash;
        this.keyCount++;
        return index;
    }

    private void writeObject(ObjectOutputStream out) throws IOException {
        out.defaultWriteObject();
        int count = this.keyCount;
        int i = 0;
        while (count != 0) {
            Object key = this.keys[i];
            if (key != null && key != DELETED) {
                count--;
                out.writeObject(key);
                out.writeInt(this.values[i]);
            }
            i++;
        }
    }

    private void readObject(ObjectInputStream in) throws IOException, ClassNotFoundException {
        in.defaultReadObject();
        int writtenKeyCount = this.keyCount;
        if (writtenKeyCount != 0) {
            this.keyCount = 0;
            int N = 1 << this.power;
            this.keys = new Object[N];
            this.values = new int[N * 2];
            for (int i = 0; i != writtenKeyCount; i++) {
                Object key = in.readObject();
                int hash = key.hashCode();
                int index = insertNewKey(key, hash);
                this.values[index] = in.readInt();
            }
        }
    }
}
