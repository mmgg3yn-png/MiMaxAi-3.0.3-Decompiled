package org.mozilla.javascript;

/* loaded from: classes.dex */
public class Synchronizer extends Delegator {
    private Object syncObject;

    public Synchronizer(Scriptable obj) {
        super(obj);
    }

    public Synchronizer(Scriptable obj, Object syncObject) {
        super(obj);
        this.syncObject = syncObject;
    }

    @Override // org.mozilla.javascript.Delegator, org.mozilla.javascript.Function, org.mozilla.javascript.Callable
    public Object call(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object call;
        Object sync = this.syncObject != null ? this.syncObject : thisObj;
        synchronized ((sync instanceof Wrapper ? ((Wrapper) sync).unwrap() : sync)) {
            call = ((Function) this.obj).call(cx, scope, thisObj, args);
        }
        return call;
    }
}
