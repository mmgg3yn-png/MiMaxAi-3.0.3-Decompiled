package org.mozilla.javascript;

/* loaded from: classes.dex */
public interface ExternalArrayData {
    Object getArrayElement(int i);

    int getArrayLength();

    void setArrayElement(int i, Object obj);
}
