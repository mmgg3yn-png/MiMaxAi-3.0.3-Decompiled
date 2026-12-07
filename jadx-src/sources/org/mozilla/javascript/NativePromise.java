package org.mozilla.javascript;

import java.util.ArrayList;
import java.util.Iterator;
import org.mozilla.javascript.IteratorLikeIterable;
import org.mozilla.javascript.NativePromise;
import org.mozilla.javascript.TopLevel;

/* loaded from: classes.dex */
public class NativePromise extends ScriptableObject {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private State state = State.PENDING;
    private Object result = null;
    private boolean handled = false;
    private ArrayList<Reaction> fulfillReactions = new ArrayList<>();
    private ArrayList<Reaction> rejectReactions = new ArrayList<>();

    enum ReactionType {
        FULFILL,
        REJECT
    }

    enum State {
        PENDING,
        FULFILLED,
        REJECTED
    }

    public static void init(Context cx, Scriptable scope, boolean sealed) {
        final LambdaConstructor constructor = new LambdaConstructor(scope, "Promise", 1, 2, new Constructable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda10
            @Override // org.mozilla.javascript.Constructable
            public final Scriptable construct(Context context, Scriptable scriptable, Object[] objArr) {
                Scriptable constructor2;
                constructor2 = NativePromise.constructor(context, scriptable, objArr);
                return constructor2;
            }
        });
        constructor.setPrototypePropertyAttributes(7);
        constructor.defineConstructorMethod(scope, "resolve", 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda11
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object resolve;
                resolve = NativePromise.resolve(context, scriptable, scriptable2, objArr);
                return resolve;
            }
        }, 2, 3);
        constructor.defineConstructorMethod(scope, "reject", 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda12
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object reject;
                reject = NativePromise.reject(context, scriptable, scriptable2, objArr);
                return reject;
            }
        }, 2, 3);
        constructor.defineConstructorMethod(scope, "all", 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda13
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object all;
                all = NativePromise.all(context, scriptable, scriptable2, objArr);
                return all;
            }
        }, 2, 3);
        constructor.defineConstructorMethod(scope, "allSettled", 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda14
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object allSettled;
                allSettled = NativePromise.allSettled(context, scriptable, scriptable2, objArr);
                return allSettled;
            }
        }, 2, 3);
        constructor.defineConstructorMethod(scope, "race", 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda15
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object race;
                race = NativePromise.race(context, scriptable, scriptable2, objArr);
                return race;
            }
        }, 2, 3);
        ScriptRuntimeES6.addSymbolSpecies(cx, scope, constructor);
        constructor.definePrototypeMethod(scope, "then", 2, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda16
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                return NativePromise.lambda$init$0(LambdaConstructor.this, context, scriptable, scriptable2, objArr);
            }
        }, 2, 3);
        constructor.definePrototypeMethod(scope, "catch", 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda1
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object doCatch;
                doCatch = NativePromise.doCatch(context, scriptable, scriptable2, objArr);
                return doCatch;
            }
        }, 2, 3);
        constructor.definePrototypeMethod(scope, "finally", 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda2
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object doFinally;
                doFinally = NativePromise.doFinally(context, scriptable, scriptable2, LambdaConstructor.this, objArr);
                return doFinally;
            }
        }, 2, 3);
        constructor.definePrototypeProperty(SymbolKey.TO_STRING_TAG, "Promise", 3);
        ScriptableObject.defineProperty(scope, "Promise", constructor, 2);
        if (sealed) {
            constructor.sealObject();
        }
    }

    static /* synthetic */ Object lambda$init$0(LambdaConstructor constructor, Context lcx, Scriptable lscope, Scriptable thisObj, Object[] args) {
        NativePromise self = (NativePromise) LambdaConstructor.convertThisObject(thisObj, NativePromise.class);
        return self.then(lcx, lscope, constructor, args);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Scriptable constructor(Context cx, Scriptable scope, Object[] args) {
        Scriptable tcs;
        if (args.length < 1 || !(args[0] instanceof Callable)) {
            throw ScriptRuntime.typeErrorById("msg.function.expected", new Object[0]);
        }
        Callable executor = (Callable) args[0];
        NativePromise promise = new NativePromise();
        ResolvingFunctions resolving = new ResolvingFunctions(scope, promise);
        Scriptable thisObj = Undefined.SCRIPTABLE_UNDEFINED;
        if (!cx.isStrictMode() && (tcs = cx.topCallScope) != null) {
            thisObj = tcs;
        }
        try {
            executor.call(cx, scope, thisObj, new Object[]{resolving.resolve, resolving.reject});
        } catch (RhinoException re) {
            resolving.reject.call(cx, scope, thisObj, new Object[]{getErrorObject(cx, scope, re)});
        }
        return promise;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Promise";
    }

    Object getResult() {
        return this.result;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object resolve(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!ScriptRuntime.isObject(thisObj)) {
            Object arg = ScriptRuntime.typeof(thisObj);
            throw ScriptRuntime.typeErrorById("msg.arg.not.object", arg);
        }
        Object arg2 = args.length > 0 ? args[0] : Undefined.instance;
        return resolveInternal(cx, scope, thisObj, arg2);
    }

    private static Object resolveInternal(Context cx, Scriptable scope, Object constructor, Object arg) {
        if (arg instanceof NativePromise) {
            Object argConstructor = ScriptRuntime.getObjectProp(arg, "constructor", cx, scope);
            if (argConstructor == constructor) {
                return arg;
            }
        }
        Capability cap = new Capability(cx, scope, constructor);
        cap.resolve.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{arg});
        return cap.promise;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object reject(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!ScriptRuntime.isObject(thisObj)) {
            Object arg = ScriptRuntime.typeof(thisObj);
            throw ScriptRuntime.typeErrorById("msg.arg.not.object", arg);
        }
        Object arg2 = args.length > 0 ? args[0] : Undefined.instance;
        Capability cap = new Capability(cx, scope, thisObj);
        cap.reject.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{arg2});
        return cap.promise;
    }

    /* JADX WARN: Type inference failed for: r3v3, types: [org.mozilla.javascript.IteratorLikeIterable$Itr] */
    private static Object doAll(Context cx, Scriptable scope, Scriptable thisObj, Object[] args, boolean failFast) {
        Capability cap = new Capability(cx, scope, thisObj);
        Object arg = args.length > 0 ? args[0] : Undefined.instance;
        try {
            Object maybeIterable = ScriptRuntime.callIterator(arg, cx, scope);
            IteratorLikeIterable iterable = new IteratorLikeIterable(cx, scope, maybeIterable);
            ?? it = iterable.iterator();
            try {
                PromiseAllResolver resolver = new PromiseAllResolver(it, thisObj, cap, failFast);
                try {
                    return resolver.resolve(cx, scope);
                } finally {
                    if (!it.isDone()) {
                        iterable.close();
                    }
                }
            } catch (RhinoException re) {
                cap.reject.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{getErrorObject(cx, scope, re)});
                return cap.promise;
            }
        } catch (RhinoException re2) {
            cap.reject.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{getErrorObject(cx, scope, re2)});
            return cap.promise;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object all(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        return doAll(cx, scope, thisObj, args, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object allSettled(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        return doAll(cx, scope, thisObj, args, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r3v3, types: [org.mozilla.javascript.IteratorLikeIterable$Itr] */
    public static Object race(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Capability cap = new Capability(cx, scope, thisObj);
        Object arg = args.length > 0 ? args[0] : Undefined.instance;
        try {
            Object maybeIterable = ScriptRuntime.callIterator(arg, cx, scope);
            IteratorLikeIterable iterable = new IteratorLikeIterable(cx, scope, maybeIterable);
            ?? it = iterable.iterator();
            try {
                try {
                    return performRace(cx, scope, it, thisObj, cap);
                } catch (RhinoException re) {
                    cap.reject.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{getErrorObject(cx, scope, re)});
                    return cap.promise;
                }
            } finally {
                if (!it.isDone()) {
                    iterable.close();
                }
            }
        } catch (RhinoException re2) {
            cap.reject.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{getErrorObject(cx, scope, re2)});
            return cap.promise;
        }
    }

    private static Object performRace(Context cx, Scriptable scope, IteratorLikeIterable.Itr iterator, Scriptable thisObj, Capability cap) {
        Callable resolve = ScriptRuntime.getPropFunctionAndThis(thisObj, "resolve", cx, scope);
        Scriptable localThis = ScriptRuntime.lastStoredScriptable(cx);
        while (true) {
            Object nextVal = Undefined.instance;
            boolean nextOk = false;
            try {
                boolean hasNext = iterator.hasNext();
                if (hasNext) {
                    nextVal = iterator.next();
                }
                nextOk = true;
                if (!hasNext) {
                    return cap.promise;
                }
                Object nextPromise = resolve.call(cx, scope, localThis, new Object[]{nextVal});
                Callable thenFunc = ScriptRuntime.getPropFunctionAndThis(nextPromise, "then", cx, scope);
                thenFunc.call(cx, scope, ScriptRuntime.lastStoredScriptable(cx), new Object[]{cap.resolve, cap.reject});
            } finally {
                if (!nextOk) {
                    iterator.setDone(true);
                }
            }
        }
    }

    private Object then(final Context cx, final Scriptable scope, LambdaConstructor defaultConstructor, Object[] args) {
        Constructable constructable = AbstractEcmaObjectOperations.speciesConstructor(cx, this, defaultConstructor);
        Capability capability = new Capability(cx, scope, constructable);
        Callable onFulfilled = null;
        if (args.length >= 1 && (args[0] instanceof Callable)) {
            onFulfilled = (Callable) args[0];
        }
        Callable onRejected = null;
        if (args.length >= 2 && (args[1] instanceof Callable)) {
            onRejected = (Callable) args[1];
        }
        final Reaction fulfillReaction = new Reaction(capability, ReactionType.FULFILL, onFulfilled);
        final Reaction rejectReaction = new Reaction(capability, ReactionType.REJECT, onRejected);
        if (this.state == State.PENDING) {
            this.fulfillReactions.add(fulfillReaction);
            this.rejectReactions.add(rejectReaction);
        } else if (this.state == State.FULFILLED) {
            cx.enqueueMicrotask(new Runnable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    NativePromise.this.m446lambda$then$2$orgmozillajavascriptNativePromise(fulfillReaction, cx, scope);
                }
            });
        } else {
            if (this.state != State.REJECTED) {
                throw new AssertionError();
            }
            markHandled(cx);
            cx.enqueueMicrotask(new Runnable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    NativePromise.this.m447lambda$then$3$orgmozillajavascriptNativePromise(rejectReaction, cx, scope);
                }
            });
        }
        return capability.promise;
    }

    /* renamed from: lambda$then$2$org-mozilla-javascript-NativePromise, reason: not valid java name */
    /* synthetic */ void m446lambda$then$2$orgmozillajavascriptNativePromise(Reaction fulfillReaction, Context cx, Scriptable scope) {
        fulfillReaction.invoke(cx, scope, this.result);
    }

    /* renamed from: lambda$then$3$org-mozilla-javascript-NativePromise, reason: not valid java name */
    /* synthetic */ void m447lambda$then$3$orgmozillajavascriptNativePromise(Reaction rejectReaction, Context cx, Scriptable scope) {
        rejectReaction.invoke(cx, scope, this.result);
    }

    private void markHandled(Context cx) {
        if (!this.handled) {
            cx.getUnhandledPromiseTracker().promiseHandled(this);
            this.handled = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object doCatch(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object arg = args.length > 0 ? args[0] : Undefined.instance;
        Scriptable coercedThis = ScriptRuntime.toObject(cx, scope, thisObj);
        Callable thenFunc = ScriptRuntime.getPropFunctionAndThis(coercedThis, "then", cx, scope);
        return thenFunc.call(cx, scope, ScriptRuntime.lastStoredScriptable(cx), new Object[]{Undefined.instance, arg});
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object doFinally(Context cx, Scriptable scope, Scriptable thisObj, LambdaConstructor defaultConstructor, Object[] args) {
        if (!ScriptRuntime.isObject(thisObj)) {
            throw ScriptRuntime.typeErrorById("msg.arg.not.object", ScriptRuntime.typeof(thisObj));
        }
        Object onFinally = args.length > 0 ? args[0] : Undefined.SCRIPTABLE_UNDEFINED;
        Object thenFinally = onFinally;
        Object catchFinally = onFinally;
        Constructable constructor = AbstractEcmaObjectOperations.speciesConstructor(cx, thisObj, defaultConstructor);
        if (onFinally instanceof Callable) {
            Callable callableOnFinally = (Callable) thenFinally;
            thenFinally = makeThenFinally(scope, constructor, callableOnFinally);
            catchFinally = makeCatchFinally(scope, constructor, callableOnFinally);
        }
        Callable thenFunc = ScriptRuntime.getPropFunctionAndThis(thisObj, "then", cx, scope);
        Scriptable to = ScriptRuntime.lastStoredScriptable(cx);
        return thenFunc.call(cx, scope, to, new Object[]{thenFinally, catchFinally});
    }

    private static Callable makeThenFinally(final Scriptable scope, final Object constructor, final Callable onFinally) {
        return new LambdaFunction(scope, 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda5
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                return NativePromise.lambda$makeThenFinally$5(Scriptable.this, onFinally, constructor, context, scriptable, scriptable2, objArr);
            }
        });
    }

    static /* synthetic */ Object lambda$makeThenFinally$5(Scriptable scope, Callable onFinally, Object constructor, Context cx, Scriptable ls, Scriptable thisObj, Object[] args) {
        final Object value = args.length > 0 ? args[0] : Undefined.instance;
        LambdaFunction valueThunk = new LambdaFunction(scope, 0, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda3
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                return NativePromise.lambda$null$4(value, context, scriptable, scriptable2, objArr);
            }
        });
        Object result = onFinally.call(cx, ls, Undefined.SCRIPTABLE_UNDEFINED, ScriptRuntime.emptyArgs);
        Object promise = resolveInternal(cx, scope, constructor, result);
        Callable thenFunc = ScriptRuntime.getPropFunctionAndThis(promise, "then", cx, scope);
        return thenFunc.call(cx, scope, ScriptRuntime.lastStoredScriptable(cx), new Object[]{valueThunk});
    }

    static /* synthetic */ Object lambda$null$4(Object value, Context vc, Scriptable vs, Scriptable vt, Object[] va) {
        return value;
    }

    private static Callable makeCatchFinally(final Scriptable scope, final Object constructor, final Callable onFinally) {
        return new LambdaFunction(scope, 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda7
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                return NativePromise.lambda$makeCatchFinally$7(Scriptable.this, onFinally, constructor, context, scriptable, scriptable2, objArr);
            }
        });
    }

    static /* synthetic */ Object lambda$makeCatchFinally$7(Scriptable scope, Callable onFinally, Object constructor, Context cx, Scriptable ls, Scriptable thisObj, Object[] args) {
        final Object reason = args.length > 0 ? args[0] : Undefined.instance;
        LambdaFunction reasonThrower = new LambdaFunction(scope, 0, new Callable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda6
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                return NativePromise.lambda$null$6(reason, context, scriptable, scriptable2, objArr);
            }
        });
        Object result = onFinally.call(cx, ls, Undefined.SCRIPTABLE_UNDEFINED, ScriptRuntime.emptyArgs);
        Object promise = resolveInternal(cx, scope, constructor, result);
        Callable thenFunc = ScriptRuntime.getPropFunctionAndThis(promise, "then", cx, scope);
        return thenFunc.call(cx, scope, ScriptRuntime.lastStoredScriptable(cx), new Object[]{reasonThrower});
    }

    static /* synthetic */ Object lambda$null$6(Object reason, Context vc, Scriptable vs, Scriptable vt, Object[] va) {
        throw new JavaScriptException(reason, null, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Object fulfillPromise(final Context cx, final Scriptable scope, final Object value) {
        if (this.state != State.PENDING) {
            throw new AssertionError();
        }
        this.result = value;
        ArrayList<Reaction> reactions = this.fulfillReactions;
        this.fulfillReactions = new ArrayList<>();
        if (!this.rejectReactions.isEmpty()) {
            this.rejectReactions = new ArrayList<>();
        }
        this.state = State.FULFILLED;
        Iterator<Reaction> it = reactions.iterator();
        while (it.hasNext()) {
            final Reaction r = it.next();
            cx.enqueueMicrotask(new Runnable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    NativePromise.Reaction.this.invoke(cx, scope, value);
                }
            });
        }
        return Undefined.instance;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Object rejectPromise(final Context cx, final Scriptable scope, final Object reason) {
        if (this.state != State.PENDING) {
            throw new AssertionError();
        }
        this.result = reason;
        ArrayList<Reaction> reactions = this.rejectReactions;
        this.rejectReactions = new ArrayList<>();
        if (!this.fulfillReactions.isEmpty()) {
            this.fulfillReactions = new ArrayList<>();
        }
        this.state = State.REJECTED;
        cx.getUnhandledPromiseTracker().promiseRejected(this);
        Iterator<Reaction> it = reactions.iterator();
        while (it.hasNext()) {
            final Reaction r = it.next();
            cx.enqueueMicrotask(new Runnable() { // from class: org.mozilla.javascript.NativePromise$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    NativePromise.Reaction.this.invoke(cx, scope, reason);
                }
            });
        }
        if (!reactions.isEmpty()) {
            markHandled(cx);
        }
        return Undefined.instance;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void callThenable(Context cx, Scriptable scope, Object resolution, Callable thenFunc) {
        ResolvingFunctions resolving = new ResolvingFunctions(scope, this);
        Scriptable thisObj = resolution instanceof Scriptable ? (Scriptable) resolution : Undefined.SCRIPTABLE_UNDEFINED;
        try {
            thenFunc.call(cx, scope, thisObj, new Object[]{resolving.resolve, resolving.reject});
        } catch (RhinoException re) {
            resolving.reject.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{getErrorObject(cx, scope, re)});
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static Object getErrorObject(Context cx, Scriptable scope, RhinoException re) {
        char c;
        if (re instanceof JavaScriptException) {
            return ((JavaScriptException) re).getValue();
        }
        TopLevel.NativeErrors constructor = TopLevel.NativeErrors.Error;
        if (re instanceof EcmaError) {
            EcmaError ee = (EcmaError) re;
            String name = ee.getName();
            switch (name.hashCode()) {
                case -1795692850:
                    if (name.equals("TypeError")) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                case -1693386453:
                    if (name.equals("InternalError")) {
                        c = 6;
                        break;
                    }
                    c = 65535;
                    break;
                case -1614392660:
                    if (name.equals("EvalError")) {
                        c = 0;
                        break;
                    }
                    c = 65535;
                    break;
                case -584074195:
                    if (name.equals("JavaException")) {
                        c = 7;
                        break;
                    }
                    c = 65535;
                    break;
                case -266958820:
                    if (name.equals("URIError")) {
                        c = 5;
                        break;
                    }
                    c = 65535;
                    break;
                case 154321643:
                    if (name.equals("RangeError")) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                case 1368933789:
                    if (name.equals("ReferenceError")) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case 1615877061:
                    if (name.equals("SyntaxError")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                default:
                    c = 65535;
                    break;
            }
            switch (c) {
                case 0:
                    constructor = TopLevel.NativeErrors.EvalError;
                    break;
                case 1:
                    constructor = TopLevel.NativeErrors.RangeError;
                    break;
                case 2:
                    constructor = TopLevel.NativeErrors.ReferenceError;
                    break;
                case 3:
                    constructor = TopLevel.NativeErrors.SyntaxError;
                    break;
                case 4:
                    constructor = TopLevel.NativeErrors.TypeError;
                    break;
                case 5:
                    constructor = TopLevel.NativeErrors.URIError;
                    break;
                case 6:
                    constructor = TopLevel.NativeErrors.InternalError;
                    break;
                case 7:
                    constructor = TopLevel.NativeErrors.JavaException;
                    break;
            }
        }
        return ScriptRuntime.newNativeError(cx, scope, constructor, new Object[]{re.getMessage()});
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class ResolvingFunctions {
        private boolean alreadyResolved = false;
        LambdaFunction reject;
        LambdaFunction resolve;

        ResolvingFunctions(Scriptable topScope, final NativePromise promise) {
            this.resolve = new LambdaFunction(topScope, 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$ResolvingFunctions$$ExternalSyntheticLambda0
                @Override // org.mozilla.javascript.Callable
                public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                    return NativePromise.ResolvingFunctions.this.m451xc2c271d7(promise, context, scriptable, scriptable2, objArr);
                }
            });
            this.reject = new LambdaFunction(topScope, 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$ResolvingFunctions$$ExternalSyntheticLambda1
                @Override // org.mozilla.javascript.Callable
                public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                    return NativePromise.ResolvingFunctions.this.m452xe8567ad8(promise, context, scriptable, scriptable2, objArr);
                }
            });
        }

        /* renamed from: lambda$new$0$org-mozilla-javascript-NativePromise$ResolvingFunctions, reason: not valid java name */
        /* synthetic */ Object m451xc2c271d7(NativePromise promise, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
            return resolve(cx, scope, promise, args.length > 0 ? args[0] : Undefined.instance);
        }

        /* renamed from: lambda$new$1$org-mozilla-javascript-NativePromise$ResolvingFunctions, reason: not valid java name */
        /* synthetic */ Object m452xe8567ad8(NativePromise promise, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
            return reject(cx, scope, promise, args.length > 0 ? args[0] : Undefined.instance);
        }

        private Object reject(Context cx, Scriptable scope, NativePromise promise, Object reason) {
            if (this.alreadyResolved) {
                return Undefined.instance;
            }
            this.alreadyResolved = true;
            return promise.rejectPromise(cx, scope, reason);
        }

        private Object resolve(final Context cx, final Scriptable scope, final NativePromise promise, final Object resolution) {
            if (this.alreadyResolved) {
                return Undefined.instance;
            }
            this.alreadyResolved = true;
            if (resolution == promise) {
                Object err = ScriptRuntime.newNativeError(cx, scope, TopLevel.NativeErrors.TypeError, new Object[]{"No promise self-resolution"});
                return promise.rejectPromise(cx, scope, err);
            }
            if (!ScriptRuntime.isObject(resolution)) {
                return promise.fulfillPromise(cx, scope, resolution);
            }
            Scriptable sresolution = ScriptableObject.ensureScriptable(resolution);
            final Object thenObj = ScriptableObject.getProperty(sresolution, "then");
            if (!(thenObj instanceof Callable)) {
                return promise.fulfillPromise(cx, scope, resolution);
            }
            cx.enqueueMicrotask(new Runnable() { // from class: org.mozilla.javascript.NativePromise$ResolvingFunctions$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    NativePromise.this.callThenable(cx, scope, resolution, (Callable) thenObj);
                }
            });
            return Undefined.instance;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class Reaction {
        Capability capability;
        Callable handler;
        ReactionType reaction;

        Reaction(Capability cap, ReactionType type, Callable handler) {
            this.reaction = ReactionType.REJECT;
            this.capability = cap;
            this.reaction = type;
            this.handler = handler;
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public void invoke(Context cx, Scriptable scope, Object arg) {
            Object result = null;
            try {
                if (this.handler == null) {
                    switch (this.reaction) {
                        case FULFILL:
                            result = arg;
                            break;
                        case REJECT:
                            this.capability.reject.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{arg});
                            return;
                    }
                } else {
                    result = this.handler.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{arg});
                }
                this.capability.resolve.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{result});
            } catch (RhinoException re) {
                this.capability.reject.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{NativePromise.getErrorObject(cx, scope, re)});
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class Capability {
        Object promise;
        Callable reject;
        Callable resolve;
        private Object rawResolve = Undefined.instance;
        private Object rawReject = Undefined.instance;

        Capability(Context topCx, Scriptable topScope, Object pc) {
            if (!(pc instanceof Constructable)) {
                throw ScriptRuntime.typeErrorById("msg.constructor.expected", new Object[0]);
            }
            Constructable promiseConstructor = (Constructable) pc;
            LambdaFunction executorFunc = new LambdaFunction(topScope, 2, new Callable() { // from class: org.mozilla.javascript.NativePromise$Capability$$ExternalSyntheticLambda0
                @Override // org.mozilla.javascript.Callable
                public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                    return NativePromise.Capability.this.m448lambda$new$0$orgmozillajavascriptNativePromise$Capability(context, scriptable, scriptable2, objArr);
                }
            });
            this.promise = promiseConstructor.construct(topCx, topScope, new Object[]{executorFunc});
            if (!(this.rawResolve instanceof Callable)) {
                throw ScriptRuntime.typeErrorById("msg.function.expected", new Object[0]);
            }
            this.resolve = (Callable) this.rawResolve;
            if (!(this.rawReject instanceof Callable)) {
                throw ScriptRuntime.typeErrorById("msg.function.expected", new Object[0]);
            }
            this.reject = (Callable) this.rawReject;
        }

        /* renamed from: lambda$new$0$org-mozilla-javascript-NativePromise$Capability, reason: not valid java name */
        /* synthetic */ Object m448lambda$new$0$orgmozillajavascriptNativePromise$Capability(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
            return executor(args);
        }

        private Object executor(Object[] args) {
            if (!Undefined.isUndefined(this.rawResolve) || !Undefined.isUndefined(this.rawReject)) {
                throw ScriptRuntime.typeErrorById("msg.promise.capability.state", new Object[0]);
            }
            if (args.length > 0) {
                this.rawResolve = args[0];
            }
            if (args.length > 1) {
                this.rawReject = args[1];
            }
            return Undefined.instance;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class PromiseAllResolver {
        private static final int MAX_PROMISES = 2097152;
        Capability capability;
        boolean failFast;
        IteratorLikeIterable.Itr iterator;
        Scriptable thisObj;
        final ArrayList<Object> values = new ArrayList<>();
        int remainingElements = 1;

        PromiseAllResolver(IteratorLikeIterable.Itr iter, Scriptable thisObj, Capability cap, boolean failFast) {
            this.iterator = iter;
            this.thisObj = thisObj;
            this.capability = cap;
            this.failFast = failFast;
        }

        Object resolve(Context topCx, Scriptable topScope) {
            Callable resolve = ScriptRuntime.getPropFunctionAndThis(this.thisObj, "resolve", topCx, topScope);
            Scriptable storedThis = ScriptRuntime.lastStoredScriptable(topCx);
            for (int index = 0; index != MAX_PROMISES; index++) {
                Object nextVal = Undefined.instance;
                boolean nextOk = false;
                try {
                    boolean hasNext = this.iterator.hasNext();
                    if (hasNext) {
                        nextVal = this.iterator.next();
                    }
                    nextOk = true;
                    if (!hasNext) {
                        int i = this.remainingElements - 1;
                        this.remainingElements = i;
                        if (i == 0) {
                            finalResolution(topCx, topScope);
                        }
                        return this.capability.promise;
                    }
                    this.values.add(Undefined.instance);
                    Object nextPromise = resolve.call(topCx, topScope, storedThis, new Object[]{nextVal});
                    final PromiseElementResolver eltResolver = new PromiseElementResolver(index);
                    LambdaFunction resolveFunc = new LambdaFunction(topScope, 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$PromiseAllResolver$$ExternalSyntheticLambda0
                        @Override // org.mozilla.javascript.Callable
                        public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                            return NativePromise.PromiseAllResolver.this.m449x5502305d(eltResolver, context, scriptable, scriptable2, objArr);
                        }
                    });
                    Callable rejectFunc = this.capability.reject;
                    if (!this.failFast) {
                        LambdaFunction resolveSettledRejection = new LambdaFunction(topScope, 1, new Callable() { // from class: org.mozilla.javascript.NativePromise$PromiseAllResolver$$ExternalSyntheticLambda1
                            @Override // org.mozilla.javascript.Callable
                            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                                return NativePromise.PromiseAllResolver.this.m450x7a96395e(eltResolver, context, scriptable, scriptable2, objArr);
                            }
                        });
                        resolveSettledRejection.setStandardPropertyAttributes(3);
                        rejectFunc = resolveSettledRejection;
                    }
                    this.remainingElements++;
                    Callable thenFunc = ScriptRuntime.getPropFunctionAndThis(nextPromise, "then", topCx, topScope);
                    thenFunc.call(topCx, topScope, ScriptRuntime.lastStoredScriptable(topCx), new Object[]{resolveFunc, rejectFunc});
                } finally {
                    if (!nextOk) {
                        this.iterator.setDone(true);
                    }
                }
            }
            throw ScriptRuntime.rangeErrorById("msg.promise.all.toobig", new Object[0]);
        }

        /* renamed from: lambda$resolve$0$org-mozilla-javascript-NativePromise$PromiseAllResolver, reason: not valid java name */
        /* synthetic */ Object m449x5502305d(PromiseElementResolver eltResolver, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
            Object value = args.length > 0 ? args[0] : Undefined.instance;
            if (!this.failFast) {
                Scriptable elementResult = cx.newObject(scope);
                elementResult.put("status", elementResult, "fulfilled");
                elementResult.put(ES6Iterator.VALUE_PROPERTY, elementResult, value);
                value = elementResult;
            }
            return eltResolver.resolve(cx, scope, value, this);
        }

        /* renamed from: lambda$resolve$1$org-mozilla-javascript-NativePromise$PromiseAllResolver, reason: not valid java name */
        /* synthetic */ Object m450x7a96395e(PromiseElementResolver eltResolver, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
            Scriptable result = cx.newObject(scope);
            result.put("status", result, " rejected");
            result.put("reason", result, args.length > 0 ? args[0] : Undefined.instance);
            return eltResolver.resolve(cx, scope, result, this);
        }

        void finalResolution(Context cx, Scriptable scope) {
            Scriptable newArray = cx.newArray(scope, this.values.toArray());
            this.capability.resolve.call(cx, scope, Undefined.SCRIPTABLE_UNDEFINED, new Object[]{newArray});
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class PromiseElementResolver {
        private boolean alreadyCalled = false;
        private final int index;

        PromiseElementResolver(int ix) {
            this.index = ix;
        }

        Object resolve(Context cx, Scriptable scope, Object result, PromiseAllResolver resolver) {
            if (this.alreadyCalled) {
                return Undefined.instance;
            }
            this.alreadyCalled = true;
            resolver.values.set(this.index, result);
            int i = resolver.remainingElements - 1;
            resolver.remainingElements = i;
            if (i == 0) {
                resolver.finalResolution(cx, scope);
            }
            return Undefined.instance;
        }
    }
}
