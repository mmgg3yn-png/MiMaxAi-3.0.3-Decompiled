package org.mozilla.javascript;

import java.lang.reflect.Array;
import java.lang.reflect.Method;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;

/* loaded from: classes.dex */
public class NativeJavaMethod extends BaseFunction {
    private static final int PREFERENCE_AMBIGUOUS = 3;
    private static final int PREFERENCE_EQUAL = 0;
    private static final int PREFERENCE_FIRST_ARG = 1;
    private static final int PREFERENCE_SECOND_ARG = 2;
    private static final boolean debug = false;
    private static final long serialVersionUID = -3440381785576412928L;
    private String functionName;
    MemberBox[] methods;
    private final transient CopyOnWriteArrayList<ResolvedOverload> overloadCache;

    NativeJavaMethod(MemberBox[] methods) {
        this.overloadCache = new CopyOnWriteArrayList<>();
        this.functionName = methods[0].getName();
        this.methods = methods;
    }

    NativeJavaMethod(MemberBox[] methods, String name) {
        this.overloadCache = new CopyOnWriteArrayList<>();
        this.functionName = name;
        this.methods = methods;
    }

    NativeJavaMethod(MemberBox method, String name) {
        this.overloadCache = new CopyOnWriteArrayList<>();
        this.functionName = name;
        this.methods = new MemberBox[]{method};
    }

    public NativeJavaMethod(Method method, String name) {
        this(new MemberBox(method), name);
    }

    @Override // org.mozilla.javascript.BaseFunction
    public String getFunctionName() {
        return this.functionName;
    }

    static String scriptSignature(Object[] values) {
        String s;
        StringBuilder sig = new StringBuilder();
        for (int i = 0; i != values.length; i++) {
            Object value = values[i];
            if (value == null) {
                s = "null";
            } else if (value instanceof Boolean) {
                s = "boolean";
            } else if (value instanceof String) {
                s = "string";
            } else if (value instanceof Number) {
                s = "number";
            } else if (value instanceof Scriptable) {
                if (value instanceof Undefined) {
                    s = "undefined";
                } else if (value instanceof Wrapper) {
                    Object wrapped = ((Wrapper) value).unwrap();
                    s = wrapped.getClass().getName();
                } else if (value instanceof Function) {
                    s = "function";
                } else {
                    s = "object";
                }
            } else {
                s = JavaMembers.javaSignature(value.getClass());
            }
            if (i != 0) {
                sig.append(',');
            }
            sig.append(s);
        }
        return sig.toString();
    }

    @Override // org.mozilla.javascript.BaseFunction
    String decompile(int indent, int flags) {
        StringBuilder sb = new StringBuilder();
        boolean justbody = (flags & 1) != 0;
        if (!justbody) {
            sb.append("function ");
            sb.append(getFunctionName());
            sb.append("() {");
        }
        sb.append("/*\n");
        sb.append(toString());
        sb.append(justbody ? "*/\n" : "*/}\n");
        return sb.toString();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        int N = this.methods.length;
        for (int i = 0; i != N; i++) {
            if (this.methods[i].isMethod()) {
                Method method = this.methods[i].method();
                sb.append(JavaMembers.javaSignature(method.getReturnType()));
                sb.append(' ');
                sb.append(method.getName());
            } else {
                sb.append(this.methods[i].getName());
            }
            sb.append(JavaMembers.liveConnectSignature(this.methods[i].argTypes));
            sb.append('\n');
        }
        return sb.toString();
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.Function, org.mozilla.javascript.Callable
    public Object call(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object javaObject;
        Object varArgs;
        if (this.methods.length == 0) {
            throw new RuntimeException("No methods defined for call");
        }
        int index = findCachedFunction(cx, args);
        if (index < 0) {
            String sig = this.methods[0].method().getDeclaringClass().getName() + '.' + getFunctionName() + '(' + scriptSignature(args) + ')';
            throw Context.reportRuntimeErrorById("msg.java.no_such_method", sig);
        }
        MemberBox meth = this.methods[index];
        Class<?>[] argTypes = meth.argTypes;
        if (meth.vararg) {
            Object[] newArgs = new Object[argTypes.length];
            for (int i = 0; i < argTypes.length - 1; i++) {
                newArgs[i] = Context.jsToJava(args[i], argTypes[i]);
            }
            int i2 = args.length;
            if (i2 == argTypes.length && (args[args.length - 1] == null || (args[args.length - 1] instanceof NativeArray) || (args[args.length - 1] instanceof NativeJavaArray))) {
                varArgs = Context.jsToJava(args[args.length - 1], argTypes[argTypes.length - 1]);
            } else {
                Class<?> componentType = argTypes[argTypes.length - 1].getComponentType();
                Object varArgs2 = Array.newInstance(componentType, (args.length - argTypes.length) + 1);
                for (int i3 = 0; i3 < Array.getLength(varArgs2); i3++) {
                    Object value = Context.jsToJava(args[(argTypes.length - 1) + i3], componentType);
                    Array.set(varArgs2, i3, value);
                }
                varArgs = varArgs2;
            }
            newArgs[argTypes.length - 1] = varArgs;
            args = newArgs;
        } else {
            for (int i4 = 0; i4 < args.length; i4++) {
                Object arg = args[i4];
                Object coerced = Context.jsToJava(arg, argTypes[i4]);
                if (coerced != arg) {
                    if (args == args) {
                        args = (Object[]) args.clone();
                    }
                    args[i4] = coerced;
                }
            }
        }
        if (meth.isStatic()) {
            javaObject = null;
        } else {
            Class<?> c = meth.getDeclaringClass();
            for (Scriptable o = thisObj; o != null; o = o.getPrototype()) {
                if (o instanceof Wrapper) {
                    Object javaObject2 = ((Wrapper) o).unwrap();
                    if (c.isInstance(javaObject2)) {
                        javaObject = javaObject2;
                    }
                }
            }
            throw Context.reportRuntimeErrorById("msg.nonjava.method", getFunctionName(), ScriptRuntime.toString(thisObj), c.getName());
        }
        Object retval = meth.invoke(javaObject, args);
        Class<?> staticType = meth.method().getReturnType();
        Object wrapped = cx.getWrapFactory().wrap(cx, scope, retval, staticType);
        if (wrapped == null && staticType == Void.TYPE) {
            return Undefined.instance;
        }
        return wrapped;
    }

    int findCachedFunction(Context cx, Object[] args) {
        if (this.methods.length > 1) {
            Iterator<ResolvedOverload> it = this.overloadCache.iterator();
            while (it.hasNext()) {
                ResolvedOverload ovl = it.next();
                if (ovl.matches(args)) {
                    return ovl.index;
                }
            }
            int index = findFunction(cx, this.methods, args);
            if (this.overloadCache.size() < this.methods.length * 2) {
                this.overloadCache.addIfAbsent(new ResolvedOverload(args, index));
            }
            return index;
        }
        return findFunction(cx, this.methods, args);
    }

    static int findFunction(Context cx, MemberBox[] methodsOrCtors, Object[] args) {
        int bestFitIndex;
        boolean z;
        int bestFitIndex2;
        int alength;
        int i = -1;
        if (methodsOrCtors.length == 0) {
            return -1;
        }
        boolean z2 = true;
        if (methodsOrCtors.length == 1) {
            MemberBox member = methodsOrCtors[0];
            Class<?>[] argTypes = member.argTypes;
            int alength2 = argTypes.length;
            if (member.vararg) {
                alength2--;
                if (alength2 > args.length) {
                    return -1;
                }
            } else if (alength2 != args.length) {
                return -1;
            }
            for (int j = 0; j != alength2; j++) {
                if (!NativeJavaObject.canConvert(args[j], argTypes[j])) {
                    return -1;
                }
            }
            return 0;
        }
        int firstBestFit = -1;
        int[] extraBestFits = null;
        int extraBestFitsCount = 0;
        int i2 = 0;
        while (i2 < methodsOrCtors.length) {
            MemberBox member2 = methodsOrCtors[i2];
            Class<?>[] argTypes2 = member2.argTypes;
            int alength3 = argTypes2.length;
            if (!member2.vararg ? alength3 == args.length : alength3 - 1 <= args.length) {
                int j2 = 0;
                while (true) {
                    if (j2 < alength3) {
                        if (!NativeJavaObject.canConvert(args[j2], argTypes2[j2])) {
                            break;
                        }
                        j2++;
                    } else if (firstBestFit < 0) {
                        firstBestFit = i2;
                        z = z2;
                    } else {
                        int betterCount = 0;
                        int worseCount = 0;
                        int j3 = -1;
                        while (j3 != extraBestFitsCount) {
                            if (j3 == i) {
                                bestFitIndex2 = firstBestFit;
                            } else {
                                bestFitIndex2 = extraBestFits[j3];
                            }
                            MemberBox bestFit = methodsOrCtors[bestFitIndex2];
                            if (cx.hasFeature(13) && bestFit.isPublic() != member2.isPublic()) {
                                if (bestFit.isPublic()) {
                                    worseCount++;
                                    alength = alength3;
                                } else {
                                    betterCount++;
                                    alength = alength3;
                                }
                            } else {
                                alength = alength3;
                                int preference = preferSignature(args, argTypes2, member2.vararg, bestFit.argTypes, bestFit.vararg);
                                if (preference == 3) {
                                    break;
                                }
                                if (preference == 1) {
                                    betterCount++;
                                } else if (preference == 2) {
                                    worseCount++;
                                } else {
                                    if (preference != 0) {
                                        Kit.codeBug();
                                    }
                                    if (bestFit.isStatic() && bestFit.getDeclaringClass().isAssignableFrom(member2.getDeclaringClass())) {
                                        if (j3 == -1) {
                                            firstBestFit = i2;
                                            z = true;
                                        } else {
                                            extraBestFits[j3] = i2;
                                        }
                                    }
                                }
                            }
                            j3++;
                            alength3 = alength;
                            i = -1;
                        }
                        if (betterCount == extraBestFitsCount + 1) {
                            firstBestFit = i2;
                            extraBestFitsCount = 0;
                            z = true;
                        } else if (worseCount != extraBestFitsCount + 1) {
                            if (extraBestFits != null) {
                                z = true;
                            } else {
                                z = true;
                                extraBestFits = new int[methodsOrCtors.length - 1];
                            }
                            extraBestFits[extraBestFitsCount] = i2;
                            extraBestFitsCount++;
                        }
                    }
                }
            }
            z = true;
            i2++;
            z2 = z;
            i = -1;
        }
        if (firstBestFit < 0) {
            return -1;
        }
        if (extraBestFitsCount == 0) {
            return firstBestFit;
        }
        StringBuilder buf = new StringBuilder();
        for (int j4 = -1; j4 != extraBestFitsCount; j4++) {
            if (j4 == -1) {
                bestFitIndex = firstBestFit;
            } else {
                bestFitIndex = extraBestFits[j4];
            }
            buf.append("\n    ");
            buf.append(methodsOrCtors[bestFitIndex].toJavaDeclaration());
        }
        MemberBox firstFitMember = methodsOrCtors[firstBestFit];
        String memberName = firstFitMember.getName();
        String memberClass = firstFitMember.getDeclaringClass().getName();
        if (methodsOrCtors[0].isCtor()) {
            throw Context.reportRuntimeErrorById("msg.constructor.ambiguous", memberName, scriptSignature(args), buf.toString());
        }
        throw Context.reportRuntimeErrorById("msg.method.ambiguous", memberClass, memberName, scriptSignature(args), buf.toString());
    }

    private static int preferSignature(Object[] args, Class<?>[] sig1, boolean vararg1, Class<?>[] sig2, boolean vararg2) {
        int preference;
        int totalPreference = 0;
        int j = 0;
        while (j < args.length) {
            Class<?> type1 = (!vararg1 || j < sig1.length) ? sig1[j] : sig1[sig1.length - 1];
            Class<?> type2 = (!vararg2 || j < sig2.length) ? sig2[j] : sig2[sig2.length - 1];
            if (type1 != type2) {
                Object arg = args[j];
                int rank1 = NativeJavaObject.getConversionWeight(arg, type1);
                int rank2 = NativeJavaObject.getConversionWeight(arg, type2);
                if (rank1 < rank2) {
                    preference = 1;
                } else if (rank1 > rank2) {
                    preference = 2;
                } else if (rank1 == 0) {
                    if (type1.isAssignableFrom(type2)) {
                        preference = 2;
                    } else if (type2.isAssignableFrom(type1)) {
                        preference = 1;
                    } else {
                        preference = 3;
                    }
                } else {
                    preference = 3;
                }
                totalPreference |= preference;
                if (totalPreference == 3) {
                    break;
                }
            }
            j++;
        }
        return totalPreference;
    }

    private static void printDebug(String msg, MemberBox member, Object[] args) {
    }
}
