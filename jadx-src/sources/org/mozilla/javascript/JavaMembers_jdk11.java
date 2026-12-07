package org.mozilla.javascript;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Map;
import org.mozilla.javascript.JavaMembers;

/* loaded from: classes.dex */
class JavaMembers_jdk11 extends JavaMembers {
    JavaMembers_jdk11(Scriptable scope, Class<?> cl, boolean includeProtected) {
        super(scope, cl, includeProtected);
    }

    @Override // org.mozilla.javascript.JavaMembers
    void discoverPublicMethods(Class<?> clazz, Map<JavaMembers.MethodSignature, Method> map) {
        if (isExportedClass(clazz)) {
            super.discoverPublicMethods(clazz, map);
            return;
        }
        Method[] methods = clazz.getMethods();
        for (Method method : methods) {
            registerMethod(map, findAccessibleMethod(method));
        }
    }

    private static boolean isExportedClass(Class<?> clazz) {
        String clName;
        Package pkg = clazz.getPackage();
        if (pkg == null) {
            if (!Proxy.isProxyClass(clazz)) {
                return true;
            }
            String clName2 = clazz.getName();
            clName = clName2.substring(0, clName2.lastIndexOf(46));
        } else {
            clName = pkg.getName();
        }
        Class<?> cl = clazz.getClass();
        try {
            Method getmodule = cl.getMethod("getModule", new Class[0]);
            try {
                Object module = getmodule.invoke(clazz, new Object[0]);
                Class<?> moduleClass = module.getClass();
                try {
                    Method isexported = moduleClass.getMethod("isExported", String.class);
                    boolean exported = ((Boolean) isexported.invoke(module, clName)).booleanValue();
                    return exported;
                } catch (IllegalAccessException | IllegalArgumentException | NoSuchMethodException | InvocationTargetException e) {
                    return false;
                }
            } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException e2) {
                return false;
            }
        } catch (NoSuchMethodException e3) {
            return true;
        }
    }

    private static Method findAccessibleMethod(Method method) {
        Class<?> cl = method.getDeclaringClass();
        String methodName = method.getName();
        Class<?>[] methodTypes = method.getParameterTypes();
        while (true) {
            Class<?>[] interfaces = cl.getInterfaces();
            int length = interfaces.length;
            for (int i = 0; i < length; i++) {
                Class<?> intface = interfaces[i];
                try {
                    return intface.getMethod(methodName, methodTypes);
                } catch (NoSuchMethodException e) {
                }
            }
            cl = cl.getSuperclass();
            if (cl != null) {
                if (isExportedClass(cl)) {
                    try {
                        return cl.getMethod(methodName, methodTypes);
                    } catch (NoSuchMethodException e2) {
                    }
                }
            } else {
                return method;
            }
        }
    }
}
