package org.mozilla.javascript;

import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.security.AccessControlContext;
import java.security.AllPermission;
import java.security.Permission;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.mozilla.javascript.ClassCache;

/* loaded from: classes.dex */
class JavaMembers {
    private static final boolean STRICT_REFLECTIVE_ACCESS = isModularJava();
    private static final Permission allPermission = new AllPermission();
    private Class<?> cl;
    NativeJavaMethod ctors;
    private Map<String, FieldAndMethods> fieldAndMethods;
    private Map<String, Object> members;
    private Map<String, FieldAndMethods> staticFieldAndMethods;
    private Map<String, Object> staticMembers;

    JavaMembers(Scriptable scope, Class<?> cl) {
        this(scope, cl, false);
    }

    JavaMembers(Scriptable scope, Class<?> cl, boolean includeProtected) {
        Context cx = ContextFactory.getGlobal().enterContext();
        try {
            ClassShutter shutter = cx.getClassShutter();
            if (shutter != null && !shutter.visibleToScripts(cl.getName())) {
                throw Context.reportRuntimeErrorById("msg.access.prohibited", cl.getName());
            }
            this.members = new HashMap();
            this.staticMembers = new HashMap();
            this.cl = cl;
            boolean includePrivate = cx.hasFeature(13);
            reflect(cx, scope, includeProtected, includePrivate);
            if (cx != null) {
                cx.close();
            }
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                if (cx != null) {
                    try {
                        cx.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                }
                throw th2;
            }
        }
    }

    private static boolean isModularJava() {
        try {
            Class.class.getMethod("getModule", new Class[0]);
            return true;
        } catch (NoSuchMethodException e) {
            return false;
        }
    }

    boolean has(String name, boolean isStatic) {
        Map<String, Object> ht = isStatic ? this.staticMembers : this.members;
        Object obj = ht.get(name);
        return (obj == null && findExplicitFunction(name, isStatic) == null) ? false : true;
    }

    Object get(Scriptable scope, String name, Object javaObject, boolean isStatic) {
        Object rval;
        Class<?> type;
        Map<String, Object> ht = isStatic ? this.staticMembers : this.members;
        Object member = ht.get(name);
        if (!isStatic && member == null) {
            member = this.staticMembers.get(name);
        }
        if (member == null && (member = getExplicitFunction(scope, name, javaObject, isStatic)) == null) {
            return Scriptable.NOT_FOUND;
        }
        if (member instanceof Scriptable) {
            return member;
        }
        Context cx = Context.getContext();
        try {
            if (member instanceof BeanProperty) {
                BeanProperty bp = (BeanProperty) member;
                if (bp.getter == null) {
                    return Scriptable.NOT_FOUND;
                }
                rval = bp.getter.invoke(javaObject, Context.emptyArgs);
                type = bp.getter.method().getReturnType();
            } else {
                Field field = (Field) member;
                rval = field.get(isStatic ? null : javaObject);
                type = field.getType();
            }
            return cx.getWrapFactory().wrap(cx, ScriptableObject.getTopLevelScope(scope), rval, type);
        } catch (Exception ex) {
            throw Context.throwAsScriptRuntimeEx(ex);
        }
    }

    void put(Scriptable scope, String name, Object javaObject, Object value, boolean isStatic) {
        Map<String, Object> ht = isStatic ? this.staticMembers : this.members;
        Object member = ht.get(name);
        if (!isStatic && member == null) {
            member = this.staticMembers.get(name);
        }
        if (member == null) {
            throw reportMemberNotFound(name);
        }
        if (member instanceof FieldAndMethods) {
            FieldAndMethods fam = (FieldAndMethods) ht.get(name);
            member = fam.field;
        }
        if (member instanceof BeanProperty) {
            BeanProperty bp = (BeanProperty) member;
            if (bp.setter == null) {
                throw reportMemberNotFound(name);
            }
            if (bp.setters == null || value == null) {
                Class<?> setType = bp.setter.argTypes[0];
                Object[] args = {Context.jsToJava(value, setType)};
                try {
                    bp.setter.invoke(javaObject, args);
                    return;
                } catch (Exception ex) {
                    throw Context.throwAsScriptRuntimeEx(ex);
                }
            }
            Object[] args2 = {value};
            bp.setters.call(Context.getContext(), ScriptableObject.getTopLevelScope(scope), scope, args2);
            return;
        }
        if (!(member instanceof Field)) {
            String str = member == null ? "msg.java.internal.private" : "msg.java.method.assign";
            throw Context.reportRuntimeErrorById(str, name);
        }
        Field field = (Field) member;
        Object javaValue = Context.jsToJava(value, field.getType());
        try {
            field.set(javaObject, javaValue);
        } catch (IllegalAccessException accessEx) {
            if ((field.getModifiers() & 16) != 0) {
            } else {
                throw Context.throwAsScriptRuntimeEx(accessEx);
            }
        } catch (IllegalArgumentException e) {
            throw Context.reportRuntimeErrorById("msg.java.internal.field.type", value.getClass().getName(), field, javaObject.getClass().getName());
        }
    }

    Object[] getIds(boolean isStatic) {
        Map<String, Object> map = isStatic ? this.staticMembers : this.members;
        return map.keySet().toArray(new Object[0]);
    }

    static String javaSignature(Class<?> type) {
        if (!type.isArray()) {
            return type.getName();
        }
        int arrayDimension = 0;
        do {
            arrayDimension++;
            type = type.getComponentType();
        } while (type.isArray());
        String name = type.getName();
        if (arrayDimension != 1) {
            int length = name.length() + ("[]".length() * arrayDimension);
            StringBuilder sb = new StringBuilder(length);
            sb.append(name);
            while (arrayDimension != 0) {
                arrayDimension--;
                sb.append("[]");
            }
            return sb.toString();
        }
        return name.concat("[]");
    }

    static String liveConnectSignature(Class<?>[] argTypes) {
        int N = argTypes.length;
        if (N == 0) {
            return "()";
        }
        StringBuilder sb = new StringBuilder();
        sb.append('(');
        for (int i = 0; i != N; i++) {
            if (i != 0) {
                sb.append(',');
            }
            sb.append(javaSignature(argTypes[i]));
        }
        sb.append(')');
        return sb.toString();
    }

    private MemberBox findExplicitFunction(String name, boolean isStatic) {
        int sigStart = name.indexOf(40);
        if (sigStart < 0) {
            return null;
        }
        Map<String, Object> ht = isStatic ? this.staticMembers : this.members;
        MemberBox[] methodsOrCtors = null;
        boolean isCtor = isStatic && sigStart == 0;
        if (isCtor) {
            methodsOrCtors = this.ctors.methods;
        } else {
            String trueName = name.substring(0, sigStart);
            Object obj = ht.get(trueName);
            if (!isStatic && obj == null) {
                obj = this.staticMembers.get(trueName);
            }
            if (obj instanceof NativeJavaMethod) {
                NativeJavaMethod njm = (NativeJavaMethod) obj;
                methodsOrCtors = njm.methods;
            }
        }
        if (methodsOrCtors != null) {
            for (MemberBox methodsOrCtor : methodsOrCtors) {
                Class<?>[] type = methodsOrCtor.argTypes;
                String sig = liveConnectSignature(type);
                if (sig.length() + sigStart == name.length() && name.regionMatches(sigStart, sig, 0, sig.length())) {
                    return methodsOrCtor;
                }
            }
        }
        return null;
    }

    private Object getExplicitFunction(Scriptable scope, String name, Object javaObject, boolean isStatic) {
        Map<String, Object> ht = isStatic ? this.staticMembers : this.members;
        MemberBox methodOrCtor = findExplicitFunction(name, isStatic);
        if (methodOrCtor == null) {
            return null;
        }
        Scriptable prototype = ScriptableObject.getFunctionPrototype(scope);
        if (methodOrCtor.isCtor()) {
            NativeJavaConstructor fun = new NativeJavaConstructor(methodOrCtor);
            fun.setPrototype(prototype);
            ht.put(name, fun);
            return fun;
        }
        String trueName = methodOrCtor.getName();
        Object member = ht.get(trueName);
        if ((member instanceof NativeJavaMethod) && ((NativeJavaMethod) member).methods.length > 1) {
            NativeJavaMethod fun2 = new NativeJavaMethod(methodOrCtor, name);
            fun2.setPrototype(prototype);
            ht.put(name, fun2);
            return fun2;
        }
        return member;
    }

    private Method[] discoverAccessibleMethods(Class<?> clazz, boolean includeProtected, boolean includePrivate) {
        Map<MethodSignature, Method> map = new HashMap<>();
        discoverAccessibleMethods(clazz, map, includeProtected, includePrivate);
        return (Method[]) map.values().toArray(new Method[0]);
    }

    private void discoverAccessibleMethods(Class<?> clazz, Map<MethodSignature, Method> map, boolean includeProtected, boolean includePrivate) {
        if (Modifier.isPublic(clazz.getModifiers()) || includePrivate) {
            try {
                if (includeProtected || includePrivate) {
                    while (clazz != null) {
                        try {
                            Method[] methods = clazz.getDeclaredMethods();
                            for (Method method : methods) {
                                int mods = method.getModifiers();
                                if (Modifier.isPublic(mods) || Modifier.isProtected(mods) || includePrivate) {
                                    MethodSignature sig = new MethodSignature(method);
                                    if (!map.containsKey(sig)) {
                                        if (includePrivate && !method.isAccessible()) {
                                            method.setAccessible(true);
                                        }
                                        map.put(sig, method);
                                    }
                                }
                            }
                            Class<?>[] interfaces = clazz.getInterfaces();
                            for (Class<?> intface : interfaces) {
                                discoverAccessibleMethods(intface, map, includeProtected, includePrivate);
                            }
                            clazz = clazz.getSuperclass();
                        } catch (SecurityException e) {
                            Method[] methods2 = clazz.getMethods();
                            for (Method method2 : methods2) {
                                MethodSignature sig2 = new MethodSignature(method2);
                                if (!map.containsKey(sig2)) {
                                    map.put(sig2, method2);
                                }
                            }
                            return;
                        }
                    }
                    return;
                }
                discoverPublicMethods(clazz, map);
                return;
            } catch (SecurityException e2) {
                Context.reportWarning("Could not discover accessible methods of class " + clazz.getName() + " due to lack of privileges, attemping superclasses/interfaces.");
            }
        }
        Class<?>[] interfaces2 = clazz.getInterfaces();
        for (Class<?> intface2 : interfaces2) {
            discoverAccessibleMethods(intface2, map, includeProtected, includePrivate);
        }
        Class<?> superclass = clazz.getSuperclass();
        if (superclass != null) {
            discoverAccessibleMethods(superclass, map, includeProtected, includePrivate);
        }
    }

    void discoverPublicMethods(Class<?> clazz, Map<MethodSignature, Method> map) {
        Method[] methods = clazz.getMethods();
        for (Method method : methods) {
            registerMethod(map, method);
        }
    }

    static void registerMethod(Map<MethodSignature, Method> map, Method method) {
        MethodSignature sig = new MethodSignature(method);
        if (!map.containsKey(sig)) {
            map.put(sig, method);
        }
    }

    static final class MethodSignature {
        private final Class<?>[] args;
        private final String name;

        private MethodSignature(String name, Class<?>[] args) {
            this.name = name;
            this.args = args;
        }

        MethodSignature(Method method) {
            this(method.getName(), method.getParameterTypes());
        }

        public boolean equals(Object o) {
            if (!(o instanceof MethodSignature)) {
                return false;
            }
            MethodSignature ms = (MethodSignature) o;
            return ms.name.equals(this.name) && Arrays.equals(this.args, ms.args);
        }

        public int hashCode() {
            return this.name.hashCode() ^ this.args.length;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:129:0x0243 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:132:0x024e A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r6v18 */
    /* JADX WARN: Type inference failed for: r6v25 */
    /* JADX WARN: Type inference failed for: r6v27 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void reflect(org.mozilla.javascript.Context r28, org.mozilla.javascript.Scriptable r29, boolean r30, boolean r31) {
        /*
            Method dump skipped, instructions count: 808
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.JavaMembers.reflect(org.mozilla.javascript.Context, org.mozilla.javascript.Scriptable, boolean, boolean):void");
    }

    private Constructor<?>[] getAccessibleConstructors(boolean includePrivate) {
        if (includePrivate && this.cl != ScriptRuntime.ClassClass) {
            try {
                Constructor<?>[] cons = this.cl.getDeclaredConstructors();
                AccessibleObject.setAccessible(cons, true);
                return cons;
            } catch (SecurityException e) {
                Context.reportWarning("Could not access constructor  of class " + this.cl.getName() + " due to lack of privileges.");
            }
        }
        return this.cl.getConstructors();
    }

    private Field[] getAccessibleFields(boolean includeProtected, boolean includePrivate) {
        if (includePrivate || includeProtected) {
            try {
                List<Field> fieldsList = new ArrayList<>();
                Class<?> currentClass = this.cl;
                while (true) {
                    if (currentClass != null) {
                        Field[] declared = currentClass.getDeclaredFields();
                        for (Field field : declared) {
                            int mod = field.getModifiers();
                            if (includePrivate || Modifier.isPublic(mod) || Modifier.isProtected(mod)) {
                                if (!field.isAccessible()) {
                                    field.setAccessible(true);
                                }
                                fieldsList.add(field);
                            }
                        }
                        currentClass = currentClass.getSuperclass();
                    } else {
                        return (Field[]) fieldsList.toArray(new Field[0]);
                    }
                }
            } catch (SecurityException e) {
            }
        }
        return this.cl.getFields();
    }

    private static MemberBox findGetter(boolean isStatic, Map<String, Object> ht, String prefix, String propertyName) {
        String getterName = prefix.concat(propertyName);
        if (ht.containsKey(getterName)) {
            Object member = ht.get(getterName);
            if (member instanceof NativeJavaMethod) {
                NativeJavaMethod njmGet = (NativeJavaMethod) member;
                return extractGetMethod(njmGet.methods, isStatic);
            }
            return null;
        }
        return null;
    }

    private static MemberBox extractGetMethod(MemberBox[] methods, boolean isStatic) {
        for (MemberBox method : methods) {
            if (method.argTypes.length == 0 && (!isStatic || method.isStatic())) {
                Class<?> type = method.method().getReturnType();
                if (type != Void.TYPE) {
                    return method;
                }
                return null;
            }
        }
        return null;
    }

    private static MemberBox extractSetMethod(Class<?> type, MemberBox[] methods, boolean isStatic) {
        for (int pass = 1; pass <= 2; pass++) {
            for (MemberBox method : methods) {
                if (!isStatic || method.isStatic()) {
                    Class<?>[] params = method.argTypes;
                    if (params.length != 1) {
                        continue;
                    } else if (pass == 1) {
                        if (params[0] == type) {
                            return method;
                        }
                    } else {
                        if (pass != 2) {
                            Kit.codeBug();
                        }
                        if (params[0].isAssignableFrom(type)) {
                            return method;
                        }
                    }
                }
            }
        }
        return null;
    }

    private static MemberBox extractSetMethod(MemberBox[] methods, boolean isStatic) {
        for (MemberBox method : methods) {
            if ((!isStatic || method.isStatic()) && method.method().getReturnType() == Void.TYPE && method.argTypes.length == 1) {
                return method;
            }
        }
        return null;
    }

    Map<String, FieldAndMethods> getFieldAndMethodsObjects(Scriptable scope, Object javaObject, boolean isStatic) {
        Map<String, FieldAndMethods> ht = isStatic ? this.staticFieldAndMethods : this.fieldAndMethods;
        if (ht == null) {
            return null;
        }
        int len = ht.size();
        Map<String, FieldAndMethods> result = new HashMap<>(len);
        for (FieldAndMethods fam : ht.values()) {
            FieldAndMethods famNew = new FieldAndMethods(scope, fam.methods, fam.field);
            famNew.javaObject = javaObject;
            result.put(fam.field.getName(), famNew);
        }
        return result;
    }

    static JavaMembers lookupClass(Scriptable scope, Class<?> dynamicType, Class<?> staticType, boolean includeProtected) {
        ClassCache cache = ClassCache.get(scope);
        Map<ClassCache.CacheKey, JavaMembers> ct = cache.getClassCacheMap();
        Class<?> cl = dynamicType;
        Object secCtx = getSecurityContext();
        while (true) {
            JavaMembers members = ct.get(new ClassCache.CacheKey(cl, secCtx));
            if (members != null) {
                if (cl != dynamicType) {
                    ct.put(new ClassCache.CacheKey(dynamicType, secCtx), members);
                }
                return members;
            }
            try {
                JavaMembers members2 = createJavaMembers(cache.getAssociatedScope(), cl, includeProtected);
                if (cache.isCachingEnabled()) {
                    ct.put(new ClassCache.CacheKey(cl, secCtx), members2);
                    if (cl != dynamicType) {
                        ct.put(new ClassCache.CacheKey(dynamicType, secCtx), members2);
                    }
                }
                return members2;
            } catch (SecurityException e) {
                if (staticType != null && staticType.isInterface()) {
                    cl = staticType;
                    staticType = null;
                } else {
                    Class<?> parent = cl.getSuperclass();
                    if (parent == null) {
                        if (cl.isInterface()) {
                            parent = ScriptRuntime.ObjectClass;
                        } else {
                            throw e;
                        }
                    }
                    cl = parent;
                }
            }
        }
    }

    private static JavaMembers createJavaMembers(Scriptable associatedScope, Class<?> cl, boolean includeProtected) {
        if (STRICT_REFLECTIVE_ACCESS) {
            return new JavaMembers_jdk11(associatedScope, cl, includeProtected);
        }
        return new JavaMembers(associatedScope, cl, includeProtected);
    }

    private static Object getSecurityContext() {
        Object sec = null;
        SecurityManager sm = System.getSecurityManager();
        if (sm != null) {
            sec = sm.getSecurityContext();
            if (sec instanceof AccessControlContext) {
                try {
                    ((AccessControlContext) sec).checkPermission(allPermission);
                    return null;
                } catch (SecurityException e) {
                }
            }
        }
        return sec;
    }

    RuntimeException reportMemberNotFound(String memberName) {
        return Context.reportRuntimeErrorById("msg.java.member.not.found", this.cl.getName(), memberName);
    }
}
