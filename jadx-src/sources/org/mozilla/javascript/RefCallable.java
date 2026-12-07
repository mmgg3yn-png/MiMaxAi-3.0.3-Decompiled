package org.mozilla.javascript;

/* loaded from: classes.dex */
public interface RefCallable extends Callable {
    Ref refCall(Context context, Scriptable scriptable, Object[] objArr);
}
