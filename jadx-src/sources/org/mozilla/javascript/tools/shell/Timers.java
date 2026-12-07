package org.mozilla.javascript.tools.shell;

import java.util.HashMap;
import java.util.PriorityQueue;
import org.mozilla.javascript.Callable;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.Function;
import org.mozilla.javascript.LambdaFunction;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.ScriptableObject;
import org.mozilla.javascript.Undefined;
import org.mozilla.javascript.tools.shell.Timers;

/* loaded from: classes.dex */
public class Timers {
    private int lastId = 0;
    private final HashMap<Integer, Timeout> timers = new HashMap<>();
    private final PriorityQueue<Timeout> timerQueue = new PriorityQueue<>();

    public void install(Scriptable scope) {
        LambdaFunction setTimeout = new LambdaFunction(scope, "setTimeout", 1, new Callable() { // from class: org.mozilla.javascript.tools.shell.Timers$$ExternalSyntheticLambda1
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                return Timers.this.m454lambda$install$0$orgmozillajavascripttoolsshellTimers(context, scriptable, scriptable2, objArr);
            }
        });
        ScriptableObject.defineProperty(scope, "setTimeout", setTimeout, 2);
        LambdaFunction clearTimeout = new LambdaFunction(scope, "clearTimeout", 1, new Callable() { // from class: org.mozilla.javascript.tools.shell.Timers$$ExternalSyntheticLambda2
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                return Timers.this.m455lambda$install$1$orgmozillajavascripttoolsshellTimers(context, scriptable, scriptable2, objArr);
            }
        });
        ScriptableObject.defineProperty(scope, "clearTimeout", clearTimeout, 2);
    }

    /* renamed from: lambda$install$0$org-mozilla-javascript-tools-shell-Timers, reason: not valid java name */
    /* synthetic */ Object m454lambda$install$0$orgmozillajavascripttoolsshellTimers(Context lcx, Scriptable lscope, Scriptable thisObj, Object[] args) {
        return setTimeout(args);
    }

    /* renamed from: lambda$install$1$org-mozilla-javascript-tools-shell-Timers, reason: not valid java name */
    /* synthetic */ Object m455lambda$install$1$orgmozillajavascripttoolsshellTimers(Context lcx, Scriptable lscope, Scriptable thisObj, Object[] args) {
        return clearTimeout(args);
    }

    public void runAllTimers(Context cx, Scriptable scope) throws InterruptedException {
        boolean executed;
        do {
            cx.processMicrotasks();
            executed = executeNext(cx, scope);
        } while (executed);
        cx.processMicrotasks();
    }

    private boolean executeNext(final Context cx, final Scriptable scope) throws InterruptedException {
        final Timeout t = this.timerQueue.peek();
        if (t == null) {
            return false;
        }
        long remaining = t.expiration - System.currentTimeMillis();
        if (remaining > 0) {
            Thread.sleep(remaining);
        }
        this.timerQueue.remove();
        this.timers.remove(Integer.valueOf(t.id));
        cx.enqueueMicrotask(new Runnable() { // from class: org.mozilla.javascript.tools.shell.Timers$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                r0.func.call(cx, scope, r2, Timers.Timeout.this.funcArgs);
            }
        });
        return true;
    }

    private Object setTimeout(Object[] args) {
        if (args.length == 0) {
            throw ScriptRuntime.typeError("Expected function parameter");
        }
        if (!(args[0] instanceof Function)) {
            throw ScriptRuntime.typeError("Expected first argument to be a function");
        }
        int id = this.lastId + 1;
        this.lastId = id;
        Timeout t = new Timeout();
        t.id = id;
        t.func = (Function) args[0];
        int delay = 0;
        if (args.length > 1) {
            delay = ScriptRuntime.toInt32(args[1]);
        }
        t.expiration = System.currentTimeMillis() + delay;
        if (args.length > 2) {
            t.funcArgs = new Object[args.length - 2];
            System.arraycopy(args, 2, t.funcArgs, 0, t.funcArgs.length);
        }
        this.timers.put(Integer.valueOf(id), t);
        this.timerQueue.add(t);
        return Integer.valueOf(id);
    }

    private Object clearTimeout(Object[] args) {
        if (args.length == 0) {
            throw ScriptRuntime.typeError("Expected function parameter");
        }
        int id = ScriptRuntime.toInt32(args[0]);
        Timeout t = this.timers.remove(Integer.valueOf(id));
        if (t != null) {
            this.timerQueue.remove(t);
        }
        return Undefined.instance;
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Timeout implements Comparable<Timeout> {
        static final /* synthetic */ boolean $assertionsDisabled = false;
        long expiration;
        Function func;
        Object[] funcArgs;
        int id;

        private Timeout() {
            this.funcArgs = ScriptRuntime.emptyArgs;
        }

        @Override // java.lang.Comparable
        public int compareTo(Timeout o) {
            return Long.compare(this.expiration, o.expiration);
        }

        public boolean equals(Object obj) {
            try {
                return this.expiration == ((Timeout) obj).expiration;
            } catch (ClassCastException e) {
                return false;
            }
        }

        public int hashCode() {
            throw new AssertionError();
        }
    }
}
