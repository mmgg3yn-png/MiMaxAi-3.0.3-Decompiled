package org.mozilla.javascript.regexp;

/* loaded from: classes.dex */
public class SubString {
    int index;
    int length;
    String str;

    public SubString() {
    }

    public SubString(String str) {
        this.str = str;
        this.index = 0;
        this.length = str.length();
    }

    public SubString(String source, int start, int len) {
        this.str = source;
        this.index = start;
        this.length = len;
    }

    public String toString() {
        return this.str == null ? "" : this.str.substring(this.index, this.index + this.length);
    }
}
