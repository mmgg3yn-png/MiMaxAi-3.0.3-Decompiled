package org.mozilla.javascript;

/* loaded from: classes.dex */
public class ScriptRuntimeES6 {
    public static Object requireObjectCoercible(Context cx, Object val, IdFunctionObject idFuncObj) {
        if (val == null || Undefined.isUndefined(val)) {
            throw ScriptRuntime.typeErrorById("msg.called.null.or.undefined", idFuncObj.getTag(), idFuncObj.getFunctionName());
        }
        return val;
    }

    public static void addSymbolSpecies(Context cx, Scriptable scope, IdScriptableObject constructor) {
        ScriptableObject speciesDescriptor = (ScriptableObject) cx.newObject(scope);
        ScriptableObject.putProperty((Scriptable) speciesDescriptor, "enumerable", (Object) false);
        ScriptableObject.putProperty((Scriptable) speciesDescriptor, "configurable", (Object) true);
        ScriptableObject.putProperty(speciesDescriptor, "get", new LambdaFunction(scope, "get [Symbol.species]", 0, new Callable() { // from class: org.mozilla.javascript.ScriptRuntimeES6$$ExternalSyntheticLambda0
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                return ScriptRuntimeES6.lambda$addSymbolSpecies$0(context, scriptable, scriptable2, objArr);
            }
        }));
        constructor.defineOwnProperty(cx, SymbolKey.SPECIES, speciesDescriptor, false);
    }

    static /* synthetic */ Object lambda$addSymbolSpecies$0(Context lcx, Scriptable lscope, Scriptable thisObj, Object[] args) {
        return thisObj;
    }
}
