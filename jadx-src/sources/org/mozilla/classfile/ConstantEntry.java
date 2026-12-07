package org.mozilla.classfile;

/* loaded from: classes.dex */
final class ConstantEntry {
    private int hashcode;
    private int intval;
    private long longval;
    private String str1;
    private String str2;
    private int type;

    ConstantEntry(int type, int intval, String str1, String str2) {
        this.type = type;
        this.intval = intval;
        this.str1 = str1;
        this.str2 = str2;
        this.hashcode = ((str1.hashCode() * str2.hashCode()) + intval) ^ type;
    }

    public int hashCode() {
        return this.hashcode;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof ConstantEntry)) {
            return false;
        }
        ConstantEntry entry = (ConstantEntry) obj;
        if (this.type != entry.type) {
            return false;
        }
        switch (this.type) {
            case 3:
            case 4:
                return this.intval == entry.intval;
            case 5:
            case 6:
                return this.longval == entry.longval;
            case 12:
                return this.str1.equals(entry.str1) && this.str2.equals(entry.str2);
            case 18:
                return this.intval == entry.intval && this.str1.equals(entry.str1) && this.str2.equals(entry.str2);
            default:
                throw new RuntimeException("unsupported constant type");
        }
    }
}
