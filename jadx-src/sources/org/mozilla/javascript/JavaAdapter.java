package org.mozilla.javascript;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.security.CodeSource;
import java.security.ProtectionDomain;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Map;
import org.mozilla.classfile.ByteCode;
import org.mozilla.classfile.ClassFileWriter;
import org.mozilla.javascript.ObjToIntMap;

/* loaded from: classes.dex */
public final class JavaAdapter implements IdFunctionCall {
    private static final Object FTAG = "JavaAdapter";
    private static final int Id_JavaAdapter = 1;

    static class JavaAdapterSignature {
        Class<?>[] interfaces;
        ObjToIntMap names;
        Class<?> superClass;

        JavaAdapterSignature(Class<?> superClass, Class<?>[] interfaces, ObjToIntMap names) {
            this.superClass = superClass;
            this.interfaces = interfaces;
            this.names = names;
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof JavaAdapterSignature)) {
                return false;
            }
            JavaAdapterSignature sig = (JavaAdapterSignature) obj;
            if (this.superClass != sig.superClass) {
                return false;
            }
            if (this.interfaces != sig.interfaces) {
                if (this.interfaces.length != sig.interfaces.length) {
                    return false;
                }
                for (int i = 0; i < this.interfaces.length; i++) {
                    if (this.interfaces[i] != sig.interfaces[i]) {
                        return false;
                    }
                }
            }
            if (this.names.size() != sig.names.size()) {
                return false;
            }
            ObjToIntMap.Iterator iter = new ObjToIntMap.Iterator(this.names);
            iter.start();
            while (!iter.done()) {
                String name = (String) iter.getKey();
                int arity = iter.getValue();
                if (arity != sig.names.get(name, arity + 1)) {
                    return false;
                }
                iter.next();
            }
            return true;
        }

        public int hashCode() {
            return (this.superClass.hashCode() + Arrays.hashCode(this.interfaces)) ^ this.names.size();
        }
    }

    public static void init(Context cx, Scriptable scope, boolean sealed) {
        JavaAdapter obj = new JavaAdapter();
        IdFunctionObject ctor = new IdFunctionObject(obj, FTAG, 1, "JavaAdapter", 1, scope);
        ctor.markAsConstructor(null);
        if (sealed) {
            ctor.sealObject();
        }
        ctor.exportAsScopeProperty();
    }

    @Override // org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (f.hasTag(FTAG) && f.methodId() == 1) {
            return js_createAdapter(cx, scope, args);
        }
        throw f.unknown();
    }

    public static Object convertResult(Object result, Class<?> c) {
        if (result == Undefined.instance && c != ScriptRuntime.ObjectClass && c != ScriptRuntime.StringClass) {
            return null;
        }
        return Context.jsToJava(result, c);
    }

    public static Scriptable createAdapterWrapper(Scriptable obj, Object adapter) {
        Scriptable scope = ScriptableObject.getTopLevelScope(obj);
        NativeJavaObject res = new NativeJavaObject(scope, adapter, null, true);
        res.setPrototype(obj);
        return res;
    }

    public static Object getAdapterSelf(Class<?> adapterClass, Object adapter) throws NoSuchFieldException, IllegalAccessException {
        Field self = adapterClass.getDeclaredField("self");
        return self.get(adapter);
    }

    static Object js_createAdapter(Context cx, Scriptable scope, Object[] args) {
        Object adapter;
        Object[] ctorArgs;
        NativeJavaMethod ctors;
        int N = args.length;
        if (N == 0) {
            throw ScriptRuntime.typeErrorById("msg.adapter.zero.args", new Object[0]);
        }
        int classCount = 0;
        while (classCount < N - 1) {
            Object arg = args[classCount];
            if (arg instanceof NativeObject) {
                break;
            }
            if (arg instanceof NativeJavaClass) {
                classCount++;
            } else {
                throw ScriptRuntime.typeErrorById("msg.not.java.class.arg", String.valueOf(classCount), ScriptRuntime.toString(arg));
            }
        }
        Class<?> superClass = null;
        Class<?>[] intfs = new Class[classCount];
        int interfaceCount = 0;
        for (int i = 0; i < classCount; i++) {
            Class<?> c = ((NativeJavaClass) args[i]).getClassObject();
            if (!c.isInterface()) {
                if (superClass != null) {
                    throw ScriptRuntime.typeErrorById("msg.only.one.super", superClass.getName(), c.getName());
                }
                superClass = c;
            } else {
                intfs[interfaceCount] = c;
                interfaceCount++;
            }
        }
        if (superClass == null) {
            superClass = ScriptRuntime.ObjectClass;
        }
        Class<?>[] interfaces = new Class[interfaceCount];
        System.arraycopy(intfs, 0, interfaces, 0, interfaceCount);
        Scriptable obj = ScriptableObject.ensureScriptable(args[classCount]);
        Class<?> adapterClass = getAdapterClass(scope, superClass, interfaces, obj);
        int argsCount = (N - classCount) - 1;
        try {
            if (argsCount <= 0) {
                Class<?>[] ctorParms = {ScriptRuntime.ScriptableClass, ScriptRuntime.ContextFactoryClass};
                adapter = adapterClass.getConstructor(ctorParms).newInstance(obj, cx.getFactory());
            } else {
                try {
                    ctorArgs = new Object[argsCount + 2];
                    ctorArgs[0] = obj;
                    ctorArgs[1] = cx.getFactory();
                    System.arraycopy(args, classCount + 1, ctorArgs, 2, argsCount);
                    NativeJavaClass classWrapper = new NativeJavaClass(scope, adapterClass, true);
                    ctors = classWrapper.members.ctors;
                } catch (Exception e) {
                    ex = e;
                }
                try {
                    int index = ctors.findCachedFunction(cx, ctorArgs);
                    if (index < 0) {
                        String sig = NativeJavaMethod.scriptSignature(args);
                        throw Context.reportRuntimeErrorById("msg.no.java.ctor", adapterClass.getName(), sig);
                    }
                    try {
                        adapter = NativeJavaClass.constructInternal(ctorArgs, ctors.methods[index]);
                    } catch (Exception e2) {
                        ex = e2;
                        throw Context.throwAsScriptRuntimeEx(ex);
                    }
                } catch (Exception e3) {
                    ex = e3;
                    throw Context.throwAsScriptRuntimeEx(ex);
                }
            }
            Object self = getAdapterSelf(adapterClass, adapter);
            if (self instanceof Wrapper) {
                Object unwrapped = ((Wrapper) self).unwrap();
                if (unwrapped instanceof Scriptable) {
                    if (unwrapped instanceof ScriptableObject) {
                        ScriptRuntime.setObjectProtoAndParent((ScriptableObject) unwrapped, scope);
                    }
                    return unwrapped;
                }
            }
            return self;
        } catch (Exception e4) {
            ex = e4;
        }
    }

    public static void writeAdapterObject(Object javaObject, ObjectOutputStream out) throws IOException {
        Class<?> cl = javaObject.getClass();
        out.writeObject(cl.getSuperclass().getName());
        Class<?>[] interfaces = cl.getInterfaces();
        String[] interfaceNames = new String[interfaces.length];
        for (int i = 0; i < interfaces.length; i++) {
            interfaceNames[i] = interfaces[i].getName();
        }
        out.writeObject(interfaceNames);
        try {
            Object delegee = cl.getField("delegee").get(javaObject);
            out.writeObject(delegee);
        } catch (IllegalAccessException | NoSuchFieldException e) {
            throw new IOException();
        }
    }

    public static Object readAdapterObject(Scriptable self, ObjectInputStream in) throws IOException, ClassNotFoundException {
        ContextFactory factory;
        Context cx = Context.getCurrentContext();
        if (cx != null) {
            factory = cx.getFactory();
        } else {
            factory = null;
        }
        Class<?> superClass = Class.forName((String) in.readObject());
        String[] interfaceNames = (String[]) in.readObject();
        Class<?>[] interfaces = new Class[interfaceNames.length];
        for (int i = 0; i < interfaceNames.length; i++) {
            interfaces[i] = Class.forName(interfaceNames[i]);
        }
        Scriptable delegee = (Scriptable) in.readObject();
        Class<?> adapterClass = getAdapterClass(self, superClass, interfaces, delegee);
        Class<?>[] ctorParms = {ScriptRuntime.ContextFactoryClass, ScriptRuntime.ScriptableClass, ScriptRuntime.ScriptableClass};
        Object[] ctorArgs = {factory, delegee, self};
        try {
            return adapterClass.getConstructor(ctorParms).newInstance(ctorArgs);
        } catch (IllegalAccessException | InstantiationException | NoSuchMethodException | InvocationTargetException e) {
            throw new ClassNotFoundException("adapter");
        }
    }

    private static ObjToIntMap getObjectFunctionNames(Scriptable obj) {
        Object[] ids = ScriptableObject.getPropertyIds(obj);
        ObjToIntMap map = new ObjToIntMap(ids.length);
        for (int i = 0; i != ids.length; i++) {
            if (ids[i] instanceof String) {
                String id = (String) ids[i];
                Object value = ScriptableObject.getProperty(obj, id);
                if (value instanceof Function) {
                    Function f = (Function) value;
                    int length = ScriptRuntime.toInt32(ScriptableObject.getProperty(f, "length"));
                    if (length < 0) {
                        length = 0;
                    }
                    map.put(id, length);
                }
            }
        }
        return map;
    }

    private static Class<?> getAdapterClass(Scriptable scope, Class<?> superClass, Class<?>[] interfaces, Scriptable obj) {
        ClassCache cache = ClassCache.get(scope);
        Map<JavaAdapterSignature, Class<?>> generated = cache.getInterfaceAdapterCacheMap();
        ObjToIntMap names = getObjectFunctionNames(obj);
        JavaAdapterSignature sig = new JavaAdapterSignature(superClass, interfaces, names);
        Class<?> adapterClass = generated.get(sig);
        if (adapterClass == null) {
            String adapterName = "adapter" + cache.newClassSerialNumber();
            byte[] code = createAdapterCode(names, adapterName, superClass, interfaces, null);
            adapterClass = loadAdapterClass(adapterName, code);
            if (cache.isCachingEnabled()) {
                generated.put(sig, adapterClass);
            }
        }
        return adapterClass;
    }

    public static byte[] createAdapterCode(ObjToIntMap functionNames, String adapterName, Class<?> superClass, Class<?>[] interfaces, String scriptClassName) {
        Method[] methods;
        int i;
        int i2;
        int i3;
        Method[] methods2;
        int i4;
        ObjToIntMap generatedMethods;
        ObjToIntMap generatedOverrides;
        Constructor<?>[] ctors;
        Class<?>[] clsArr = interfaces;
        ClassFileWriter cfw = new ClassFileWriter(adapterName, superClass.getName(), "<adapter>");
        cfw.addField("factory", "Lorg/mozilla/javascript/ContextFactory;", (short) 17);
        cfw.addField("delegee", "Lorg/mozilla/javascript/Scriptable;", (short) 17);
        cfw.addField("self", "Lorg/mozilla/javascript/Scriptable;", (short) 17);
        int interfacesCount = clsArr == null ? 0 : clsArr.length;
        for (int i5 = 0; i5 < interfacesCount; i5++) {
            if (clsArr[i5] != null) {
                cfw.addInterface(clsArr[i5].getName());
            }
        }
        String superName = superClass.getName().replace('.', '/');
        Constructor<?>[] ctors2 = superClass.getDeclaredConstructors();
        for (Constructor<?> ctor : ctors2) {
            int mod = ctor.getModifiers();
            if (Modifier.isPublic(mod) || Modifier.isProtected(mod)) {
                generateCtor(cfw, adapterName, superName, ctor);
            }
        }
        generateSerialCtor(cfw, adapterName, superName);
        if (scriptClassName != null) {
            generateEmptyCtor(cfw, adapterName, superName, scriptClassName);
        }
        ObjToIntMap generatedOverrides2 = new ObjToIntMap();
        ObjToIntMap generatedMethods2 = new ObjToIntMap();
        int i6 = 0;
        while (i6 < interfacesCount) {
            Method[] methods3 = clsArr[i6].getMethods();
            int length = methods3.length;
            int i7 = 0;
            while (i7 < length) {
                Method method = methods3[i7];
                int mods = method.getModifiers();
                if (Modifier.isStatic(mods) || Modifier.isFinal(mods)) {
                    i2 = i7;
                    i3 = length;
                    methods2 = methods3;
                    i4 = i6;
                    generatedMethods = generatedMethods2;
                    generatedOverrides = generatedOverrides2;
                    ctors = ctors2;
                } else if (method.isDefault()) {
                    i2 = i7;
                    i3 = length;
                    methods2 = methods3;
                    i4 = i6;
                    generatedMethods = generatedMethods2;
                    generatedOverrides = generatedOverrides2;
                    ctors = ctors2;
                } else {
                    ctors = ctors2;
                    String methodName = method.getName();
                    Class<?>[] argTypes = method.getParameterTypes();
                    if (!functionNames.has(methodName)) {
                        try {
                            superClass.getMethod(methodName, argTypes);
                            i2 = i7;
                            i3 = length;
                            methods2 = methods3;
                            i4 = i6;
                            generatedMethods = generatedMethods2;
                            generatedOverrides = generatedOverrides2;
                        } catch (NoSuchMethodException e) {
                        }
                    }
                    i2 = i7;
                    String methodKey = methodName + getMethodSignature(method, argTypes);
                    if (generatedOverrides2.has(methodKey)) {
                        i3 = length;
                        methods2 = methods3;
                        i4 = i6;
                        generatedOverrides = generatedOverrides2;
                        generatedMethods = generatedMethods2;
                    } else {
                        i3 = length;
                        methods2 = methods3;
                        i4 = i6;
                        generatedMethods = generatedMethods2;
                        generatedOverrides = generatedOverrides2;
                        generateMethod(cfw, adapterName, methodName, argTypes, method.getReturnType(), true);
                        generatedOverrides.put(methodKey, 0);
                        generatedMethods.put(methodName, 0);
                    }
                }
                i7 = i2 + 1;
                generatedMethods2 = generatedMethods;
                generatedOverrides2 = generatedOverrides;
                ctors2 = ctors;
                length = i3;
                methods3 = methods2;
                i6 = i4;
            }
            i6++;
            clsArr = interfaces;
        }
        ObjToIntMap generatedMethods3 = generatedMethods2;
        ObjToIntMap generatedOverrides3 = generatedOverrides2;
        Method[] methods4 = getOverridableMethods(superClass);
        int length2 = methods4.length;
        int i8 = 0;
        while (i8 < length2) {
            Method method2 = methods4[i8];
            boolean isAbstractMethod = Modifier.isAbstract(method2.getModifiers());
            String methodName2 = method2.getName();
            if (isAbstractMethod || functionNames.has(methodName2)) {
                Class<?>[] argTypes2 = method2.getParameterTypes();
                String methodSignature = getMethodSignature(method2, argTypes2);
                String methodKey2 = methodName2 + methodSignature;
                if (generatedOverrides3.has(methodKey2)) {
                    methods = methods4;
                    i = i8;
                } else {
                    methods = methods4;
                    generateMethod(cfw, adapterName, methodName2, argTypes2, method2.getReturnType(), true);
                    generatedOverrides3.put(methodKey2, 0);
                    generatedMethods3.put(methodName2, 0);
                    if (isAbstractMethod) {
                        i = i8;
                    } else {
                        i = i8;
                        generateSuper(cfw, adapterName, superName, methodName2, methodSignature, argTypes2, method2.getReturnType());
                    }
                }
            } else {
                methods = methods4;
                i = i8;
            }
            i8 = i + 1;
            methods4 = methods;
        }
        ObjToIntMap.Iterator iter = new ObjToIntMap.Iterator(functionNames);
        iter.start();
        while (!iter.done()) {
            String functionName = (String) iter.getKey();
            if (!generatedMethods3.has(functionName)) {
                int length3 = iter.getValue();
                Class<?>[] parms = new Class[length3];
                for (int k = 0; k < length3; k++) {
                    parms[k] = ScriptRuntime.ObjectClass;
                }
                generateMethod(cfw, adapterName, functionName, parms, ScriptRuntime.ObjectClass, false);
            }
            iter.next();
        }
        return cfw.toByteArray();
    }

    static Method[] getOverridableMethods(Class<?> clazz) {
        ArrayList<Method> list = new ArrayList<>();
        HashSet<String> skip = new HashSet<>();
        for (Class<?> c = clazz; c != null; c = c.getSuperclass()) {
            appendOverridableMethods(c, list, skip);
        }
        Class<?> c2 = clazz;
        while (true) {
            if (c2 != null) {
                for (Class<?> intf : c2.getInterfaces()) {
                    appendOverridableMethods(intf, list, skip);
                }
                c2 = c2.getSuperclass();
            } else {
                return (Method[]) list.toArray(new Method[0]);
            }
        }
    }

    private static void appendOverridableMethods(Class<?> c, ArrayList<Method> list, HashSet<String> skip) {
        Method[] methods = c.isInterface() ? c.getMethods() : c.getDeclaredMethods();
        for (Method method : methods) {
            String methodKey = method.getName() + getMethodSignature(method, method.getParameterTypes());
            if (!skip.contains(methodKey)) {
                int mods = method.getModifiers();
                if (!Modifier.isStatic(mods)) {
                    if (Modifier.isFinal(mods)) {
                        skip.add(methodKey);
                    } else if (Modifier.isPublic(mods) || Modifier.isProtected(mods)) {
                        list.add(method);
                        skip.add(methodKey);
                    }
                }
            }
        }
    }

    static Class<?> loadAdapterClass(String className, byte[] classBytes) {
        ProtectionDomain protectionDomain;
        Class<?> domainClass = SecurityController.getStaticSecurityDomainClass();
        if (domainClass == CodeSource.class || domainClass == ProtectionDomain.class) {
            protectionDomain = SecurityUtilities.getScriptProtectionDomain();
            if (protectionDomain == null) {
                protectionDomain = JavaAdapter.class.getProtectionDomain();
            }
            if (domainClass == CodeSource.class) {
                protectionDomain = protectionDomain == null ? null : protectionDomain.getCodeSource();
            }
        } else {
            protectionDomain = null;
        }
        GeneratedClassLoader loader = SecurityController.createLoader(null, protectionDomain);
        Class<?> result = loader.defineClass(className, classBytes);
        loader.linkClass(result);
        return result;
    }

    public static Function getFunction(Scriptable obj, String functionName) {
        Object x = ScriptableObject.getProperty(obj, functionName);
        if (x == Scriptable.NOT_FOUND) {
            return null;
        }
        if (!(x instanceof Function)) {
            throw ScriptRuntime.notFunctionError(x, functionName);
        }
        return (Function) x;
    }

    public static Object callMethod(ContextFactory factory, final Scriptable thisObj, final Function f, final Object[] args, final long argsToWrap) {
        if (f == null) {
            return null;
        }
        if (factory == null) {
            factory = ContextFactory.getGlobal();
        }
        final Scriptable scope = f.getParentScope();
        if (argsToWrap == 0) {
            return Context.call(factory, f, scope, thisObj, args);
        }
        Context cx = Context.getCurrentContext();
        if (cx != null) {
            return doCall(cx, scope, thisObj, f, args, argsToWrap);
        }
        return factory.call(new ContextAction() { // from class: org.mozilla.javascript.JavaAdapter$$ExternalSyntheticLambda0
            @Override // org.mozilla.javascript.ContextAction
            public final Object run(Context context) {
                Object doCall;
                doCall = JavaAdapter.doCall(context, Scriptable.this, thisObj, f, args, argsToWrap);
                return doCall;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object doCall(Context cx, Scriptable scope, Scriptable thisObj, Function f, Object[] args, long argsToWrap) {
        for (int i = 0; i != args.length; i++) {
            if (0 != ((1 << i) & argsToWrap)) {
                Object arg = args[i];
                if (!(arg instanceof Scriptable)) {
                    args[i] = cx.getWrapFactory().wrap(cx, scope, arg, null);
                }
            }
        }
        return f.call(cx, scope, thisObj, args);
    }

    public static Scriptable runScript(final Script script) {
        return (Scriptable) ContextFactory.getGlobal().call(new ContextAction() { // from class: org.mozilla.javascript.JavaAdapter$$ExternalSyntheticLambda1
            @Override // org.mozilla.javascript.ContextAction
            public final Object run(Context context) {
                return JavaAdapter.lambda$runScript$1(Script.this, context);
            }
        });
    }

    static /* synthetic */ ScriptableObject lambda$runScript$1(Script script, Context cx) {
        ScriptableObject global = ScriptRuntime.getGlobal(cx);
        script.exec(cx, global);
        return global;
    }

    private static void generateCtor(ClassFileWriter cfw, String adapterName, String superName, Constructor<?> superCtor) {
        short locals = 3;
        Class<?>[] parameters = superCtor.getParameterTypes();
        if (parameters.length == 0) {
            cfw.startMethod("<init>", "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/ContextFactory;)V", (short) 1);
            cfw.add(42);
            cfw.addInvoke(ByteCode.INVOKESPECIAL, superName, "<init>", "()V");
        } else {
            StringBuilder sig = new StringBuilder("(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/ContextFactory;");
            int marker = sig.length();
            for (Class<?> c : parameters) {
                appendTypeString(sig, c);
            }
            sig.append(")V");
            cfw.startMethod("<init>", sig.toString(), (short) 1);
            cfw.add(42);
            short paramOffset = 3;
            for (Class<?> parameter : parameters) {
                paramOffset = (short) (generatePushParam(cfw, paramOffset, parameter) + paramOffset);
            }
            locals = paramOffset;
            sig.delete(1, marker);
            cfw.addInvoke(ByteCode.INVOKESPECIAL, superName, "<init>", sig.toString());
        }
        cfw.add(42);
        cfw.add(43);
        cfw.add(ByteCode.PUTFIELD, adapterName, "delegee", "Lorg/mozilla/javascript/Scriptable;");
        cfw.add(42);
        cfw.add(44);
        cfw.add(ByteCode.PUTFIELD, adapterName, "factory", "Lorg/mozilla/javascript/ContextFactory;");
        cfw.add(42);
        cfw.add(43);
        cfw.add(42);
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/JavaAdapter", "createAdapterWrapper", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;");
        cfw.add(ByteCode.PUTFIELD, adapterName, "self", "Lorg/mozilla/javascript/Scriptable;");
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod(locals);
    }

    private static void generateSerialCtor(ClassFileWriter cfw, String adapterName, String superName) {
        cfw.startMethod("<init>", "(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V", (short) 1);
        cfw.add(42);
        cfw.addInvoke(ByteCode.INVOKESPECIAL, superName, "<init>", "()V");
        cfw.add(42);
        cfw.add(43);
        cfw.add(ByteCode.PUTFIELD, adapterName, "factory", "Lorg/mozilla/javascript/ContextFactory;");
        cfw.add(42);
        cfw.add(44);
        cfw.add(ByteCode.PUTFIELD, adapterName, "delegee", "Lorg/mozilla/javascript/Scriptable;");
        cfw.add(42);
        cfw.add(45);
        cfw.add(ByteCode.PUTFIELD, adapterName, "self", "Lorg/mozilla/javascript/Scriptable;");
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod((short) 4);
    }

    private static void generateEmptyCtor(ClassFileWriter cfw, String adapterName, String superName, String scriptClassName) {
        cfw.startMethod("<init>", "()V", (short) 1);
        cfw.add(42);
        cfw.addInvoke(ByteCode.INVOKESPECIAL, superName, "<init>", "()V");
        cfw.add(42);
        cfw.add(1);
        cfw.add(ByteCode.PUTFIELD, adapterName, "factory", "Lorg/mozilla/javascript/ContextFactory;");
        cfw.add(ByteCode.NEW, scriptClassName);
        cfw.add(89);
        cfw.addInvoke(ByteCode.INVOKESPECIAL, scriptClassName, "<init>", "()V");
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/JavaAdapter", "runScript", "(Lorg/mozilla/javascript/Script;)Lorg/mozilla/javascript/Scriptable;");
        cfw.add(76);
        cfw.add(42);
        cfw.add(43);
        cfw.add(ByteCode.PUTFIELD, adapterName, "delegee", "Lorg/mozilla/javascript/Scriptable;");
        cfw.add(42);
        cfw.add(43);
        cfw.add(42);
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/JavaAdapter", "createAdapterWrapper", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;");
        cfw.add(ByteCode.PUTFIELD, adapterName, "self", "Lorg/mozilla/javascript/Scriptable;");
        cfw.add(ByteCode.RETURN);
        cfw.stopMethod((short) 2);
    }

    static void generatePushWrappedArgs(ClassFileWriter cfw, Class<?>[] argTypes, int arrayLength) {
        cfw.addPush(arrayLength);
        cfw.add(ByteCode.ANEWARRAY, "java/lang/Object");
        int paramOffset = 1;
        for (int i = 0; i != argTypes.length; i++) {
            cfw.add(89);
            cfw.addPush(i);
            paramOffset += generateWrapArg(cfw, paramOffset, argTypes[i]);
            cfw.add(83);
        }
    }

    private static int generateWrapArg(ClassFileWriter cfw, int paramOffset, Class<?> argType) {
        int size = 1;
        if (!argType.isPrimitive()) {
            cfw.add(25, paramOffset);
        } else if (argType == Boolean.TYPE) {
            cfw.add(ByteCode.NEW, "java/lang/Boolean");
            cfw.add(89);
            cfw.add(21, paramOffset);
            cfw.addInvoke(ByteCode.INVOKESPECIAL, "java/lang/Boolean", "<init>", "(Z)V");
        } else if (argType == Character.TYPE) {
            cfw.add(21, paramOffset);
            cfw.addInvoke(ByteCode.INVOKESTATIC, "java/lang/String", "valueOf", "(C)Ljava/lang/String;");
        } else {
            cfw.add(ByteCode.NEW, "java/lang/Double");
            cfw.add(89);
            String typeName = argType.getName();
            switch (typeName.charAt(0)) {
                case 'b':
                case 'i':
                case 's':
                    cfw.add(21, paramOffset);
                    cfw.add(135);
                    break;
                case 'd':
                    cfw.add(24, paramOffset);
                    size = 2;
                    break;
                case 'f':
                    cfw.add(23, paramOffset);
                    cfw.add(141);
                    break;
                case 'l':
                    cfw.add(22, paramOffset);
                    cfw.add(138);
                    size = 2;
                    break;
            }
            cfw.addInvoke(ByteCode.INVOKESPECIAL, "java/lang/Double", "<init>", "(D)V");
        }
        return size;
    }

    static void generateReturnResult(ClassFileWriter cfw, Class<?> retType, boolean callConvertResult) {
        if (retType == Void.TYPE) {
            cfw.add(87);
            cfw.add(ByteCode.RETURN);
            return;
        }
        if (retType == Boolean.TYPE) {
            cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/Context", "toBoolean", "(Ljava/lang/Object;)Z");
            cfw.add(172);
            return;
        }
        if (retType == Character.TYPE) {
            cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/Context", "toString", "(Ljava/lang/Object;)Ljava/lang/String;");
            cfw.add(3);
            cfw.addInvoke(ByteCode.INVOKEVIRTUAL, "java/lang/String", "charAt", "(I)C");
            cfw.add(172);
            return;
        }
        if (retType.isPrimitive()) {
            cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/Context", "toNumber", "(Ljava/lang/Object;)D");
            String typeName = retType.getName();
            switch (typeName.charAt(0)) {
                case 'b':
                case 'i':
                case 's':
                    cfw.add(142);
                    cfw.add(172);
                    return;
                case 'd':
                    cfw.add(ByteCode.DRETURN);
                    return;
                case 'f':
                    cfw.add(144);
                    cfw.add(174);
                    return;
                case 'l':
                    cfw.add(143);
                    cfw.add(173);
                    return;
                default:
                    throw new RuntimeException("Unexpected return type " + retType);
            }
        }
        String retTypeStr = retType.getName();
        if (callConvertResult) {
            cfw.addLoadConstant(retTypeStr);
            cfw.addInvoke(ByteCode.INVOKESTATIC, "java/lang/Class", "forName", "(Ljava/lang/String;)Ljava/lang/Class;");
            cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/JavaAdapter", "convertResult", "(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;");
        }
        cfw.add(ByteCode.CHECKCAST, retTypeStr);
        cfw.add(ByteCode.ARETURN);
    }

    private static void generateMethod(ClassFileWriter cfw, String genName, String methodName, Class<?>[] parms, Class<?> returnType, boolean convertResult) {
        StringBuilder sb = new StringBuilder();
        int paramsEnd = appendMethodSignature(parms, returnType, sb);
        String methodSignature = sb.toString();
        cfw.startMethod(methodName, methodSignature, (short) 1);
        cfw.add(42);
        cfw.add(180, genName, "factory", "Lorg/mozilla/javascript/ContextFactory;");
        cfw.add(42);
        cfw.add(180, genName, "self", "Lorg/mozilla/javascript/Scriptable;");
        cfw.add(42);
        cfw.add(180, genName, "delegee", "Lorg/mozilla/javascript/Scriptable;");
        cfw.addPush(methodName);
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/JavaAdapter", "getFunction", "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;");
        generatePushWrappedArgs(cfw, parms, parms.length);
        if (parms.length > 64) {
            throw Context.reportRuntimeErrorById("JavaAdapter can not subclass methods with more then 64 arguments.", new Object[0]);
        }
        long convertionMask = 0;
        for (int i = 0; i != parms.length; i++) {
            if (!parms[i].isPrimitive()) {
                convertionMask |= 1 << i;
            }
        }
        cfw.addPush(convertionMask);
        cfw.addInvoke(ByteCode.INVOKESTATIC, "org/mozilla/javascript/JavaAdapter", "callMethod", "(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;");
        generateReturnResult(cfw, returnType, convertResult);
        cfw.stopMethod((short) paramsEnd);
    }

    private static int generatePushParam(ClassFileWriter cfw, int paramOffset, Class<?> paramType) {
        if (!paramType.isPrimitive()) {
            cfw.addALoad(paramOffset);
            return 1;
        }
        String typeName = paramType.getName();
        switch (typeName.charAt(0)) {
            case 'b':
            case 'c':
            case 'i':
            case 's':
            case 'z':
                cfw.addILoad(paramOffset);
                return 1;
            case 'd':
                cfw.addDLoad(paramOffset);
                return 2;
            case 'f':
                cfw.addFLoad(paramOffset);
                return 1;
            case 'l':
                cfw.addLLoad(paramOffset);
                return 2;
            default:
                throw Kit.codeBug();
        }
    }

    private static void generatePopResult(ClassFileWriter cfw, Class<?> retType) {
        if (retType.isPrimitive()) {
            String typeName = retType.getName();
            switch (typeName.charAt(0)) {
                case 'b':
                case 'c':
                case 'i':
                case 's':
                case 'z':
                    cfw.add(172);
                    break;
                case 'd':
                    cfw.add(ByteCode.DRETURN);
                    break;
                case 'f':
                    cfw.add(174);
                    break;
                case 'l':
                    cfw.add(173);
                    break;
            }
        }
        cfw.add(ByteCode.ARETURN);
    }

    private static void generateSuper(ClassFileWriter cfw, String genName, String superName, String methodName, String methodSignature, Class<?>[] parms, Class<?> returnType) {
        cfw.startMethod("super$" + methodName, methodSignature, (short) 1);
        cfw.add(25, 0);
        int paramOffset = 1;
        for (Class<?> parm : parms) {
            paramOffset += generatePushParam(cfw, paramOffset, parm);
        }
        cfw.addInvoke(ByteCode.INVOKESPECIAL, superName, methodName, methodSignature);
        if (!returnType.equals(Void.TYPE)) {
            generatePopResult(cfw, returnType);
        } else {
            cfw.add(ByteCode.RETURN);
        }
        cfw.stopMethod((short) (paramOffset + 1));
    }

    private static String getMethodSignature(Method method, Class<?>[] argTypes) {
        StringBuilder sb = new StringBuilder();
        appendMethodSignature(argTypes, method.getReturnType(), sb);
        return sb.toString();
    }

    static int appendMethodSignature(Class<?>[] argTypes, Class<?> returnType, StringBuilder sb) {
        sb.append('(');
        int firstLocal = argTypes.length + 1;
        for (Class<?> type : argTypes) {
            appendTypeString(sb, type);
            if (type == Long.TYPE || type == Double.TYPE) {
                firstLocal++;
            }
        }
        sb.append(')');
        appendTypeString(sb, returnType);
        return firstLocal;
    }

    private static StringBuilder appendTypeString(StringBuilder sb, Class<?> type) {
        char typeLetter;
        while (type.isArray()) {
            sb.append('[');
            type = type.getComponentType();
        }
        if (type.isPrimitive()) {
            if (type == Boolean.TYPE) {
                typeLetter = 'Z';
            } else if (type == Long.TYPE) {
                typeLetter = 'J';
            } else {
                String typeName = type.getName();
                typeLetter = Character.toUpperCase(typeName.charAt(0));
            }
            sb.append(typeLetter);
        } else {
            sb.append('L');
            sb.append(type.getName().replace('.', '/'));
            sb.append(';');
        }
        return sb;
    }

    static int[] getArgsToConvert(Class<?>[] argTypes) {
        int count = 0;
        for (int i = 0; i != argTypes.length; i++) {
            if (!argTypes[i].isPrimitive()) {
                count++;
            }
        }
        if (count == 0) {
            return null;
        }
        int[] array = new int[count];
        int count2 = 0;
        for (int i2 = 0; i2 != argTypes.length; i2++) {
            if (!argTypes[i2].isPrimitive()) {
                array[count2] = i2;
                count2++;
            }
        }
        return array;
    }
}
