package org.mozilla.javascript;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import org.mozilla.javascript.commonjs.module.ModuleScope;

/* loaded from: classes.dex */
public class FunctionObject extends BaseFunction {
    public static final int JAVA_BOOLEAN_TYPE = 3;
    public static final int JAVA_DOUBLE_TYPE = 4;
    public static final int JAVA_INT_TYPE = 2;
    public static final int JAVA_OBJECT_TYPE = 6;
    public static final int JAVA_SCRIPTABLE_TYPE = 5;
    public static final int JAVA_STRING_TYPE = 1;
    public static final int JAVA_UNSUPPORTED_TYPE = 0;
    private static final short VARARGS_CTOR = -2;
    private static final short VARARGS_METHOD = -1;
    private static boolean sawSecurityException = false;
    private static final long serialVersionUID = -5332312783643935019L;
    private String functionName;
    private transient boolean hasVoidReturn;
    private boolean isStatic;
    MemberBox member;
    private int parmsLength;
    private transient int returnTypeTag;
    private transient byte[] typeTags;

    public FunctionObject(String name, Member methodOrConstructor, Scriptable scope) {
        if (methodOrConstructor instanceof Constructor) {
            this.member = new MemberBox((Constructor<?>) methodOrConstructor);
            this.isStatic = true;
        } else {
            this.member = new MemberBox((Method) methodOrConstructor);
            this.isStatic = this.member.isStatic();
        }
        String methodName = this.member.getName();
        this.functionName = name;
        Class<?>[] types = this.member.argTypes;
        int arity = types.length;
        if (arity == 4 && (types[1].isArray() || types[2].isArray())) {
            if (types[1].isArray()) {
                if (!this.isStatic || types[0] != ScriptRuntime.ContextClass || types[1].getComponentType() != ScriptRuntime.ObjectClass || types[2] != ScriptRuntime.FunctionClass || types[3] != Boolean.TYPE) {
                    throw Context.reportRuntimeErrorById("msg.varargs.ctor", methodName);
                }
                this.parmsLength = -2;
            } else {
                if (!this.isStatic || types[0] != ScriptRuntime.ContextClass || types[1] != ScriptRuntime.ScriptableClass || types[2].getComponentType() != ScriptRuntime.ObjectClass || types[3] != ScriptRuntime.FunctionClass) {
                    throw Context.reportRuntimeErrorById("msg.varargs.fun", methodName);
                }
                this.parmsLength = -1;
            }
        } else {
            this.parmsLength = arity;
            if (arity > 0) {
                this.typeTags = new byte[arity];
                for (int i = 0; i != arity; i++) {
                    int tag = getTypeTag(types[i]);
                    if (tag == 0) {
                        throw Context.reportRuntimeErrorById("msg.bad.parms", types[i].getName(), methodName);
                    }
                    this.typeTags[i] = (byte) tag;
                }
            }
        }
        if (this.member.isMethod()) {
            Method method = this.member.method();
            Class<?> returnType = method.getReturnType();
            if (returnType == Void.TYPE) {
                this.hasVoidReturn = true;
            } else {
                this.returnTypeTag = getTypeTag(returnType);
            }
        } else {
            Class<?> ctorType = this.member.getDeclaringClass();
            if (!ScriptRuntime.ScriptableClass.isAssignableFrom(ctorType)) {
                throw Context.reportRuntimeErrorById("msg.bad.ctor.return", ctorType.getName());
            }
        }
        ScriptRuntime.setFunctionProtoAndParent(this, Context.getCurrentContext(), scope, false);
    }

    public static int getTypeTag(Class<?> type) {
        if (type == ScriptRuntime.StringClass) {
            return 1;
        }
        if (type == ScriptRuntime.IntegerClass || type == Integer.TYPE) {
            return 2;
        }
        if (type == ScriptRuntime.BooleanClass || type == Boolean.TYPE) {
            return 3;
        }
        if (type == ScriptRuntime.DoubleClass || type == Double.TYPE) {
            return 4;
        }
        if (ScriptRuntime.ScriptableClass.isAssignableFrom(type)) {
            return 5;
        }
        return type == ScriptRuntime.ObjectClass ? 6 : 0;
    }

    public static Object convertArg(Context cx, Scriptable scope, Object arg, int typeTag) {
        switch (typeTag) {
            case 1:
                return arg instanceof String ? arg : ScriptRuntime.toString(arg);
            case 2:
                return arg instanceof Integer ? arg : Integer.valueOf(ScriptRuntime.toInt32(arg));
            case 3:
                return arg instanceof Boolean ? arg : ScriptRuntime.toBoolean(arg) ? Boolean.TRUE : Boolean.FALSE;
            case 4:
                return arg instanceof Double ? arg : Double.valueOf(ScriptRuntime.toNumber(arg));
            case 5:
                return ScriptRuntime.toObjectOrNull(cx, arg, scope);
            case 6:
                return arg instanceof ConsString ? arg.toString() : arg;
            default:
                throw new IllegalArgumentException();
        }
    }

    @Override // org.mozilla.javascript.BaseFunction
    public int getArity() {
        if (this.parmsLength < 0) {
            return 1;
        }
        return this.parmsLength;
    }

    @Override // org.mozilla.javascript.BaseFunction
    public int getLength() {
        return getArity();
    }

    @Override // org.mozilla.javascript.BaseFunction
    public String getFunctionName() {
        return this.functionName == null ? "" : this.functionName;
    }

    public Member getMethodOrConstructor() {
        if (this.member.isMethod()) {
            return this.member.method();
        }
        return this.member.ctor();
    }

    static Method findSingleMethod(Method[] methods, String name) {
        Method found = null;
        int N = methods.length;
        for (int i = 0; i != N; i++) {
            Method method = methods[i];
            if (method != null && name.equals(method.getName())) {
                if (found != null) {
                    throw Context.reportRuntimeErrorById("msg.no.overload", name, method.getDeclaringClass().getName());
                }
                found = method;
            }
        }
        return found;
    }

    static Method[] getMethodList(Class<?> clazz) {
        Method[] methods = null;
        try {
            if (!sawSecurityException) {
                methods = clazz.getDeclaredMethods();
            }
        } catch (SecurityException e) {
            sawSecurityException = true;
        }
        if (methods == null) {
            methods = clazz.getMethods();
        }
        int count = 0;
        for (int i = 0; i < methods.length; i++) {
            if (!sawSecurityException ? !Modifier.isPublic(methods[i].getModifiers()) : methods[i].getDeclaringClass() != clazz) {
                methods[i] = null;
            } else {
                count++;
            }
        }
        Method[] result = new Method[count];
        int j = 0;
        for (Method method : methods) {
            if (method != null) {
                result[j] = method;
                j++;
            }
        }
        return result;
    }

    public void addAsConstructor(Scriptable scope, Scriptable prototype) {
        initAsConstructor(scope, prototype, 7);
        defineProperty(scope, prototype.getClassName(), this, 2);
    }

    public void addAsConstructor(Scriptable scope, Scriptable prototype, int attributes) {
        initAsConstructor(scope, prototype, attributes);
        defineProperty(scope, prototype.getClassName(), this, 2);
    }

    void initAsConstructor(Scriptable scope, Scriptable prototype, int attributes) {
        ScriptRuntime.setFunctionProtoAndParent(this, Context.getCurrentContext(), scope);
        setImmunePrototypeProperty(prototype);
        prototype.setParentScope(this);
        defineProperty(prototype, "constructor", this, attributes);
        setParentScope(scope);
    }

    @Deprecated
    public static Object convertArg(Context cx, Scriptable scope, Object arg, Class<?> desired) {
        int tag = getTypeTag(desired);
        if (tag == 0) {
            throw Context.reportRuntimeErrorById("msg.cant.convert", desired.getName());
        }
        return convertArg(cx, scope, arg, tag);
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.Function, org.mozilla.javascript.Callable
    public Object call(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object[] invokeArgs;
        Object result;
        Scriptable parentScope;
        Object invoke;
        boolean checkMethodResult = false;
        int argsLength = args.length;
        if (this.parmsLength < 0) {
            for (int i = 0; i < argsLength; i++) {
                if (args[i] instanceof ConsString) {
                    args[i] = args[i].toString();
                }
            }
            int i2 = this.parmsLength;
            if (i2 == -1) {
                result = this.member.invoke(null, new Object[]{cx, thisObj, args, this});
                checkMethodResult = true;
            } else {
                boolean inNewExpr = thisObj == null;
                Boolean b = inNewExpr ? Boolean.TRUE : Boolean.FALSE;
                Object[] invokeArgs2 = {cx, args, this, b};
                if (this.member.isCtor()) {
                    invoke = this.member.newInstance(invokeArgs2);
                } else {
                    invoke = this.member.invoke(null, invokeArgs2);
                }
                result = invoke;
            }
        } else {
            if (!this.isStatic) {
                Class<?> clazz = this.member.getDeclaringClass();
                if (thisObj instanceof Delegator) {
                    thisObj = ((Delegator) thisObj).getDelegee();
                }
                if (!clazz.isInstance(thisObj)) {
                    boolean compatible = false;
                    if ((thisObj == scope || (thisObj instanceof ModuleScope)) && scope != (parentScope = getParentScope()) && (compatible = clazz.isInstance(parentScope))) {
                        thisObj = parentScope;
                    }
                    if (!compatible) {
                        throw ScriptRuntime.typeErrorById("msg.incompat.call", this.functionName);
                    }
                }
            }
            if (this.parmsLength == argsLength) {
                invokeArgs = args;
                for (int i3 = 0; i3 != this.parmsLength; i3++) {
                    Object arg = args[i3];
                    Object converted = convertArg(cx, scope, arg, this.typeTags[i3]);
                    if (arg != converted) {
                        if (invokeArgs == args) {
                            invokeArgs = (Object[]) args.clone();
                        }
                        invokeArgs[i3] = converted;
                    }
                }
            } else if (this.parmsLength == 0) {
                invokeArgs = ScriptRuntime.emptyArgs;
            } else {
                invokeArgs = new Object[this.parmsLength];
                int i4 = 0;
                while (i4 != this.parmsLength) {
                    invokeArgs[i4] = convertArg(cx, scope, i4 < argsLength ? args[i4] : Undefined.instance, this.typeTags[i4]);
                    i4++;
                }
            }
            if (this.member.isMethod()) {
                result = this.member.invoke(thisObj, invokeArgs);
                checkMethodResult = true;
            } else {
                result = this.member.newInstance(invokeArgs);
            }
        }
        if (checkMethodResult) {
            if (this.hasVoidReturn) {
                Object result2 = Undefined.instance;
                return result2;
            }
            if (this.returnTypeTag == 0) {
                return cx.getWrapFactory().wrap(cx, scope, result, null);
            }
            return result;
        }
        return result;
    }

    @Override // org.mozilla.javascript.BaseFunction
    public Scriptable createObject(Context cx, Scriptable scope) {
        if (this.member.isCtor() || this.parmsLength == -2) {
            return null;
        }
        try {
            Scriptable result = (Scriptable) this.member.getDeclaringClass().getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
            result.setPrototype(getClassPrototype());
            result.setParentScope(getParentScope());
            return result;
        } catch (Exception ex) {
            throw Context.throwAsScriptRuntimeEx(ex);
        }
    }

    boolean isVarArgsMethod() {
        return this.parmsLength == -1;
    }

    boolean isVarArgsConstructor() {
        return this.parmsLength == -2;
    }

    private void readObject(ObjectInputStream in) throws IOException, ClassNotFoundException {
        in.defaultReadObject();
        if (this.parmsLength > 0) {
            Class<?>[] types = this.member.argTypes;
            this.typeTags = new byte[this.parmsLength];
            for (int i = 0; i != this.parmsLength; i++) {
                this.typeTags[i] = (byte) getTypeTag(types[i]);
            }
        }
        if (this.member.isMethod()) {
            Method method = this.member.method();
            Class<?> returnType = method.getReturnType();
            if (returnType == Void.TYPE) {
                this.hasVoidReturn = true;
            } else {
                this.returnTypeTag = getTypeTag(returnType);
            }
        }
    }
}
