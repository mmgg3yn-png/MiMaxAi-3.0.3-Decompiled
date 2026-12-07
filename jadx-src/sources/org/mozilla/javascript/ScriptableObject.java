package org.mozilla.javascript;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.lang.annotation.Annotation;
import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.function.Consumer;
import java.util.function.Supplier;
import org.mozilla.javascript.AccessorSlot;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.TopLevel;
import org.mozilla.javascript.annotations.JSConstructor;
import org.mozilla.javascript.annotations.JSFunction;
import org.mozilla.javascript.annotations.JSGetter;
import org.mozilla.javascript.annotations.JSSetter;
import org.mozilla.javascript.annotations.JSStaticFunction;
import org.mozilla.javascript.debug.DebuggableObject;

/* loaded from: classes.dex */
public abstract class ScriptableObject implements Scriptable, SymbolScriptable, Serializable, DebuggableObject, ConstProperties {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final int CONST = 13;
    public static final int DONTENUM = 2;
    public static final int EMPTY = 0;
    private static final Method GET_ARRAY_LENGTH;
    private static final Comparator<Object> KEY_COMPARATOR;
    public static final int PERMANENT = 4;
    public static final int READONLY = 1;
    public static final int UNINITIALIZED_CONST = 8;
    private static final long serialVersionUID = 2829861078851942586L;
    private volatile Map<Object, Object> associatedValues;
    private transient ExternalArrayData externalData;
    private boolean isExtensible;
    private boolean isSealed;
    private Scriptable parentScopeObject;
    private Scriptable prototypeObject;
    private transient SlotMapContainer slotMap;

    @Override // org.mozilla.javascript.Scriptable
    public abstract String getClassName();

    static {
        try {
            GET_ARRAY_LENGTH = ScriptableObject.class.getMethod("getExternalArrayLength", new Class[0]);
            KEY_COMPARATOR = new KeyComparator();
        } catch (NoSuchMethodException nsm) {
            throw new RuntimeException(nsm);
        }
    }

    protected static ScriptableObject buildDataDescriptor(Scriptable scope, Object value, int attributes) {
        ScriptableObject desc = new NativeObject();
        ScriptRuntime.setBuiltinProtoAndParent(desc, scope, TopLevel.Builtins.Object);
        desc.defineProperty(ES6Iterator.VALUE_PROPERTY, value, 0);
        desc.setCommonDescriptorProperties(attributes, true);
        return desc;
    }

    protected void setCommonDescriptorProperties(int attributes, boolean defineWritable) {
        if (defineWritable) {
            defineProperty("writable", Boolean.valueOf((attributes & 1) == 0), 0);
        }
        defineProperty("enumerable", Boolean.valueOf((attributes & 2) == 0), 0);
        defineProperty("configurable", Boolean.valueOf((attributes & 4) == 0), 0);
    }

    static void checkValidAttributes(int attributes) {
        if ((attributes & (-16)) != 0) {
            throw new IllegalArgumentException(String.valueOf(attributes));
        }
    }

    private static SlotMapContainer createSlotMap(int initialSize) {
        Context cx = Context.getCurrentContext();
        if (cx != null && cx.hasFeature(17)) {
            return new ThreadSafeSlotMapContainer(initialSize);
        }
        return new SlotMapContainer(initialSize);
    }

    public ScriptableObject() {
        this.isExtensible = true;
        this.isSealed = false;
        this.slotMap = createSlotMap(0);
    }

    public ScriptableObject(Scriptable scope, Scriptable prototype) {
        this.isExtensible = true;
        this.isSealed = false;
        if (scope == null) {
            throw new IllegalArgumentException();
        }
        this.parentScopeObject = scope;
        this.prototypeObject = prototype;
        this.slotMap = createSlotMap(0);
    }

    public String getTypeOf() {
        return avoidObjectDetection() ? "undefined" : "object";
    }

    @Override // org.mozilla.javascript.Scriptable
    public boolean has(String name, Scriptable start) {
        return this.slotMap.query(name, 0) != null;
    }

    @Override // org.mozilla.javascript.Scriptable
    public boolean has(int index, Scriptable start) {
        return this.externalData != null ? index < this.externalData.getArrayLength() : this.slotMap.query(null, index) != null;
    }

    public boolean has(Symbol key, Scriptable start) {
        return this.slotMap.query(key, 0) != null;
    }

    @Override // org.mozilla.javascript.Scriptable
    public Object get(String name, Scriptable start) {
        Slot slot = this.slotMap.query(name, 0);
        if (slot == null) {
            return Scriptable.NOT_FOUND;
        }
        return slot.getValue(start);
    }

    @Override // org.mozilla.javascript.Scriptable
    public Object get(int index, Scriptable start) {
        if (this.externalData != null) {
            if (index < this.externalData.getArrayLength()) {
                return this.externalData.getArrayElement(index);
            }
            return Scriptable.NOT_FOUND;
        }
        Slot slot = this.slotMap.query(null, index);
        if (slot == null) {
            return Scriptable.NOT_FOUND;
        }
        return slot.getValue(start);
    }

    public Object get(Symbol key, Scriptable start) {
        Slot slot = this.slotMap.query(key, 0);
        if (slot == null) {
            return Scriptable.NOT_FOUND;
        }
        return slot.getValue(start);
    }

    @Override // org.mozilla.javascript.Scriptable
    public void put(String name, Scriptable start, Object value) {
        if (putImpl(name, 0, start, value)) {
            return;
        }
        if (start == this) {
            throw Kit.codeBug();
        }
        start.put(name, start, value);
    }

    @Override // org.mozilla.javascript.Scriptable
    public void put(int index, Scriptable start, Object value) {
        if (this.externalData != null) {
            if (index < this.externalData.getArrayLength()) {
                this.externalData.setArrayElement(index, value);
                return;
            }
            throw new JavaScriptException(ScriptRuntime.newNativeError(Context.getCurrentContext(), this, TopLevel.NativeErrors.RangeError, new Object[]{"External array index out of bounds "}), null, 0);
        }
        if (putImpl(null, index, start, value)) {
            return;
        }
        if (start == this) {
            throw Kit.codeBug();
        }
        start.put(index, start, value);
    }

    public void put(Symbol key, Scriptable start, Object value) {
        if (putImpl(key, 0, start, value)) {
            return;
        }
        if (start == this) {
            throw Kit.codeBug();
        }
        ensureSymbolScriptable(start).put(key, start, value);
    }

    @Override // org.mozilla.javascript.Scriptable
    public void delete(String name) {
        checkNotSealed(name, 0);
        this.slotMap.remove(name, 0);
    }

    @Override // org.mozilla.javascript.Scriptable
    public void delete(int index) {
        checkNotSealed(null, index);
        this.slotMap.remove(null, index);
    }

    public void delete(Symbol key) {
        checkNotSealed(key, 0);
        this.slotMap.remove(key, 0);
    }

    @Override // org.mozilla.javascript.ConstProperties
    public void putConst(String name, Scriptable start, Object value) {
        if (putConstImpl(name, 0, start, value, 1)) {
            return;
        }
        if (start == this) {
            throw Kit.codeBug();
        }
        if (start instanceof ConstProperties) {
            ((ConstProperties) start).putConst(name, start, value);
        } else {
            start.put(name, start, value);
        }
    }

    @Override // org.mozilla.javascript.ConstProperties
    public void defineConst(String name, Scriptable start) {
        if (putConstImpl(name, 0, start, Undefined.instance, 8)) {
            return;
        }
        if (start == this) {
            throw Kit.codeBug();
        }
        if (start instanceof ConstProperties) {
            ((ConstProperties) start).defineConst(name, start);
        }
    }

    @Override // org.mozilla.javascript.ConstProperties
    public boolean isConst(String name) {
        Slot slot = this.slotMap.query(name, 0);
        return slot != null && (slot.getAttributes() & 5) == 5;
    }

    @Deprecated
    public final int getAttributes(String name, Scriptable start) {
        return getAttributes(name);
    }

    @Deprecated
    public final int getAttributes(int index, Scriptable start) {
        return getAttributes(index);
    }

    @Deprecated
    public final void setAttributes(String name, Scriptable start, int attributes) {
        setAttributes(name, attributes);
    }

    @Deprecated
    public void setAttributes(int index, Scriptable start, int attributes) {
        setAttributes(index, attributes);
    }

    public int getAttributes(String name) {
        return getAttributeSlot(name, 0).getAttributes();
    }

    public int getAttributes(int index) {
        return getAttributeSlot(null, index).getAttributes();
    }

    public int getAttributes(Symbol sym) {
        return getAttributeSlot(sym).getAttributes();
    }

    public void setAttributes(String name, int attributes) {
        checkNotSealed(name, 0);
        Slot attrSlot = this.slotMap.modify(name, 0, 0);
        attrSlot.setAttributes(attributes);
    }

    public void setAttributes(int index, int attributes) {
        checkNotSealed(null, index);
        Slot attrSlot = this.slotMap.modify(null, index, 0);
        attrSlot.setAttributes(attributes);
    }

    public void setAttributes(Symbol key, int attributes) {
        checkNotSealed(key, 0);
        Slot attrSlot = this.slotMap.modify(key, 0, 0);
        attrSlot.setAttributes(attributes);
    }

    public void setGetterOrSetter(String name, int index, Callable getterOrSetter, boolean isSetter) {
        AccessorSlot aSlot;
        if (name != null && index != 0) {
            throw new IllegalArgumentException(name);
        }
        checkNotSealed(name, index);
        if (isExtensible()) {
            Slot slot = this.slotMap.modify(name, index, 0);
            if (slot instanceof AccessorSlot) {
                aSlot = (AccessorSlot) slot;
            } else {
                aSlot = new AccessorSlot(slot);
                this.slotMap.replace(slot, aSlot);
            }
        } else {
            Slot slot2 = this.slotMap.query(name, index);
            if (slot2 instanceof AccessorSlot) {
                aSlot = (AccessorSlot) slot2;
            } else {
                return;
            }
        }
        int attributes = aSlot.getAttributes();
        if ((attributes & 1) != 0) {
            throw Context.reportRuntimeErrorById("msg.modify.readonly", name);
        }
        if (isSetter) {
            if (getterOrSetter instanceof Function) {
                aSlot.setter = new AccessorSlot.FunctionSetter(getterOrSetter);
            } else {
                aSlot.setter = null;
            }
        } else if (getterOrSetter instanceof Function) {
            aSlot.getter = new AccessorSlot.FunctionGetter(getterOrSetter);
        } else {
            aSlot.getter = null;
        }
        aSlot.value = Undefined.instance;
    }

    public Object getGetterOrSetter(String name, int index, Scriptable scope, boolean isSetter) {
        Function getterOrSetter;
        if (name != null && index != 0) {
            throw new IllegalArgumentException(name);
        }
        Slot slot = this.slotMap.query(name, index);
        if (slot == null) {
            return null;
        }
        if (isSetter) {
            getterOrSetter = slot.getSetterFunction(name, scope);
        } else {
            getterOrSetter = slot.getGetterFunction(name, scope);
        }
        return getterOrSetter == null ? Undefined.instance : getterOrSetter;
    }

    @Deprecated
    public Object getGetterOrSetter(String name, int index, boolean isSetter) {
        return getGetterOrSetter(name, index, this, isSetter);
    }

    protected boolean isGetterOrSetter(String name, int index, boolean setter) {
        Slot slot = this.slotMap.query(name, index);
        return slot != null && slot.isSetterSlot();
    }

    void addLazilyInitializedValue(String name, int index, LazilyLoadedCtor init, int attributes) {
        LazyLoadSlot lslot;
        if (name != null && index != 0) {
            throw new IllegalArgumentException(name);
        }
        checkNotSealed(name, index);
        Slot slot = this.slotMap.modify(name, index, 0);
        if (slot instanceof LazyLoadSlot) {
            lslot = (LazyLoadSlot) slot;
        } else {
            lslot = new LazyLoadSlot(slot);
            this.slotMap.replace(slot, lslot);
        }
        lslot.setAttributes(attributes);
        lslot.value = init;
    }

    public void setExternalArrayData(ExternalArrayData array) {
        this.externalData = array;
        if (array == null) {
            delete("length");
        } else {
            defineProperty("length", null, GET_ARRAY_LENGTH, null, 3);
        }
    }

    public ExternalArrayData getExternalArrayData() {
        return this.externalData;
    }

    public Object getExternalArrayLength() {
        return Integer.valueOf(this.externalData == null ? 0 : this.externalData.getArrayLength());
    }

    @Override // org.mozilla.javascript.Scriptable
    public Scriptable getPrototype() {
        return this.prototypeObject;
    }

    @Override // org.mozilla.javascript.Scriptable
    public void setPrototype(Scriptable m) {
        this.prototypeObject = m;
    }

    @Override // org.mozilla.javascript.Scriptable
    public Scriptable getParentScope() {
        return this.parentScopeObject;
    }

    @Override // org.mozilla.javascript.Scriptable
    public void setParentScope(Scriptable m) {
        this.parentScopeObject = m;
    }

    @Override // org.mozilla.javascript.Scriptable
    public Object[] getIds() {
        return getIds(false, false);
    }

    @Override // org.mozilla.javascript.debug.DebuggableObject
    public Object[] getAllIds() {
        return getIds(true, false);
    }

    @Override // org.mozilla.javascript.Scriptable
    public Object getDefaultValue(Class<?> typeHint) {
        return getDefaultValue(this, typeHint);
    }

    public static Object getDefaultValue(Scriptable object, Class<?> typeHint) {
        boolean tryToString;
        String methodName;
        Context cx = null;
        int i = 0;
        while (i < 2) {
            if (typeHint == ScriptRuntime.StringClass) {
                tryToString = i == 0;
            } else {
                tryToString = i == 1;
            }
            if (tryToString) {
                methodName = "toString";
            } else {
                methodName = "valueOf";
            }
            Object v = getProperty(object, methodName);
            if (v instanceof Function) {
                Function fun = (Function) v;
                if (cx == null) {
                    cx = Context.getContext();
                }
                Object v2 = fun.call(cx, fun.getParentScope(), object, ScriptRuntime.emptyArgs);
                if (v2 == null) {
                    continue;
                } else {
                    if (!(v2 instanceof Scriptable)) {
                        return v2;
                    }
                    if (typeHint == ScriptRuntime.ScriptableClass || typeHint == ScriptRuntime.FunctionClass) {
                        return v2;
                    }
                    if (tryToString && (v2 instanceof Wrapper)) {
                        Object u = ((Wrapper) v2).unwrap();
                        if (u instanceof String) {
                            return u;
                        }
                    }
                }
            }
            i++;
        }
        String arg = typeHint == null ? "undefined" : typeHint.getName();
        throw ScriptRuntime.typeErrorById("msg.default.value", arg);
    }

    @Override // org.mozilla.javascript.Scriptable
    public boolean hasInstance(Scriptable instance) {
        return ScriptRuntime.jsDelegatesTo(instance, this);
    }

    public boolean avoidObjectDetection() {
        return false;
    }

    protected Object equivalentValues(Object value) {
        return this == value ? Boolean.TRUE : Scriptable.NOT_FOUND;
    }

    public static <T extends Scriptable> void defineClass(Scriptable scope, Class<T> clazz) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        defineClass(scope, clazz, false, false);
    }

    public static <T extends Scriptable> void defineClass(Scriptable scope, Class<T> clazz, boolean sealed) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        defineClass(scope, clazz, sealed, false);
    }

    public static <T extends Scriptable> String defineClass(Scriptable scope, Class<T> clazz, boolean sealed, boolean mapInheritance) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        BaseFunction ctor = buildClassCtor(scope, clazz, sealed, mapInheritance);
        if (ctor == null) {
            return null;
        }
        String name = ctor.getClassPrototype().getClassName();
        defineProperty(scope, name, ctor, 2);
        return name;
    }

    static <T extends Scriptable> BaseFunction buildClassCtor(Scriptable scriptable, Class<T> cls, boolean z, boolean z2) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        String str;
        String str2;
        Object obj;
        String str3;
        Scriptable scriptable2;
        String str4;
        String defineClass;
        Object prototypeProperty;
        Method[] methodList = FunctionObject.getMethodList(cls);
        for (Method method : methodList) {
            if (method.getName().equals("init")) {
                Class<?>[] parameterTypes = method.getParameterTypes();
                if (parameterTypes.length == 3 && parameterTypes[0] == ScriptRuntime.ContextClass && parameterTypes[1] == ScriptRuntime.ScriptableClass && parameterTypes[2] == Boolean.TYPE && Modifier.isStatic(method.getModifiers())) {
                    method.invoke(null, Context.getContext(), scriptable, z ? Boolean.TRUE : Boolean.FALSE);
                    return null;
                }
                if (parameterTypes.length == 1 && parameterTypes[0] == ScriptRuntime.ScriptableClass && Modifier.isStatic(method.getModifiers())) {
                    method.invoke(null, scriptable);
                    return null;
                }
            }
        }
        Constructor<?>[] constructors = cls.getConstructors();
        Constructor<?> constructor = null;
        int length = constructors.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            Constructor<?> constructor2 = constructors[i];
            if (constructor2.getParameterTypes().length != 0) {
                i++;
            } else {
                constructor = constructor2;
                break;
            }
        }
        if (constructor == null) {
            throw Context.reportRuntimeErrorById("msg.zero.arg.ctor", cls.getName());
        }
        Scriptable scriptable3 = (Scriptable) constructor.newInstance(ScriptRuntime.emptyArgs);
        String className = scriptable3.getClassName();
        Object property = getProperty(getTopLevelScope(scriptable), className);
        if ((property instanceof BaseFunction) && (prototypeProperty = ((BaseFunction) property).getPrototypeProperty()) != null && cls.equals(prototypeProperty.getClass())) {
            return (BaseFunction) property;
        }
        Scriptable scriptable4 = null;
        if (z2) {
            Class<? super T> superclass = cls.getSuperclass();
            if (ScriptRuntime.ScriptableClass.isAssignableFrom(superclass) && !Modifier.isAbstract(superclass.getModifiers()) && (defineClass = defineClass(scriptable, extendsScriptable(superclass), z, z2)) != null) {
                scriptable4 = getClassPrototype(scriptable, defineClass);
            }
        }
        if (scriptable4 == null) {
            scriptable4 = getObjectPrototype(scriptable);
        }
        scriptable3.setPrototype(scriptable4);
        String str5 = "jsStaticFunction_";
        String str6 = "jsGet_";
        Member findAnnotatedMember = findAnnotatedMember(methodList, JSConstructor.class);
        Member member = findAnnotatedMember;
        if (findAnnotatedMember == null) {
            member = findAnnotatedMember(constructors, JSConstructor.class);
        }
        String str7 = "jsConstructor";
        Member member2 = member;
        if (member == null) {
            member2 = FunctionObject.findSingleMethod(methodList, "jsConstructor");
        }
        if (member2 == null) {
            Member member3 = member2;
            if (constructors.length == 1) {
                member2 = constructors[0];
            } else {
                if (constructors.length == 2) {
                    if (constructors[0].getParameterTypes().length == 0) {
                        member2 = constructors[1];
                    } else if (constructors[1].getParameterTypes().length == 0) {
                        member2 = constructors[0];
                    }
                }
                member2 = member3;
            }
            if (member2 == null) {
                throw Context.reportRuntimeErrorById("msg.ctor.multiple.parms", cls.getName());
            }
        }
        FunctionObject functionObject = new FunctionObject(className, member2, scriptable);
        if (functionObject.isVarArgsMethod()) {
            throw Context.reportRuntimeErrorById("msg.varargs.ctor", member2.getName());
        }
        functionObject.initAsConstructor(scriptable, scriptable3, 7);
        HashSet hashSet = new HashSet();
        HashSet hashSet2 = new HashSet();
        int length2 = methodList.length;
        int i2 = 0;
        Method method2 = null;
        while (i2 < length2) {
            int i3 = length2;
            Method method3 = methodList[i2];
            if (method3 == member2) {
                str = str5;
                str3 = str7;
                str2 = className;
                obj = property;
                scriptable2 = scriptable4;
                str4 = str6;
            } else {
                str = str5;
                String name = method3.getName();
                if (!name.equals("finishInit")) {
                    str2 = className;
                    obj = property;
                } else {
                    Class<?>[] parameterTypes2 = method3.getParameterTypes();
                    str2 = className;
                    obj = property;
                    if (parameterTypes2.length == 3 && parameterTypes2[0] == ScriptRuntime.ScriptableClass && parameterTypes2[1] == FunctionObject.class && parameterTypes2[2] == ScriptRuntime.ScriptableClass && Modifier.isStatic(method3.getModifiers())) {
                        method2 = method3;
                        str3 = str7;
                        scriptable2 = scriptable4;
                        str4 = str6;
                    }
                }
                if (name.indexOf(36) != -1) {
                    str3 = str7;
                    scriptable2 = scriptable4;
                    str4 = str6;
                } else if (name.equals(str7)) {
                    str3 = str7;
                    scriptable2 = scriptable4;
                    str4 = str6;
                } else {
                    Annotation annotation = null;
                    String str8 = null;
                    if (method3.isAnnotationPresent(JSFunction.class)) {
                        annotation = method3.getAnnotation(JSFunction.class);
                    } else if (method3.isAnnotationPresent(JSStaticFunction.class)) {
                        annotation = method3.getAnnotation(JSStaticFunction.class);
                    } else if (method3.isAnnotationPresent(JSGetter.class)) {
                        annotation = method3.getAnnotation(JSGetter.class);
                    } else if (method3.isAnnotationPresent(JSSetter.class)) {
                        str3 = str7;
                        scriptable2 = scriptable4;
                        str4 = str6;
                    }
                    str3 = str7;
                    if (annotation == null) {
                        if (name.startsWith("jsFunction_")) {
                            str8 = "jsFunction_";
                        } else if (name.startsWith("jsStaticFunction_")) {
                            str8 = "jsStaticFunction_";
                        } else if (!name.startsWith("jsGet_")) {
                            scriptable2 = scriptable4;
                            str4 = str6;
                        } else {
                            str8 = "jsGet_";
                        }
                    }
                    scriptable2 = scriptable4;
                    boolean z3 = (annotation instanceof JSStaticFunction) || str8 == "jsStaticFunction_";
                    HashSet hashSet3 = z3 ? hashSet : hashSet2;
                    str4 = str6;
                    String propertyName = getPropertyName(name, str8, annotation);
                    if (hashSet3.contains(propertyName)) {
                        throw Context.reportRuntimeErrorById("duplicate.defineClass.name", name, propertyName);
                    }
                    hashSet3.add(propertyName);
                    if (!(annotation instanceof JSGetter) && str8 != "jsGet_") {
                        if (!z3 || Modifier.isStatic(method3.getModifiers())) {
                            FunctionObject functionObject2 = new FunctionObject(propertyName, method3, scriptable3);
                            if (functionObject2.isVarArgsConstructor()) {
                                throw Context.reportRuntimeErrorById("msg.varargs.fun", member2.getName());
                            }
                            defineProperty(z3 ? functionObject : scriptable3, propertyName, functionObject2, 2);
                            if (z) {
                                functionObject2.sealObject();
                            }
                        } else {
                            throw Context.reportRuntimeError("jsStaticFunction must be used with static method.");
                        }
                    }
                    if (scriptable3 instanceof ScriptableObject) {
                        Method findSetterMethod = findSetterMethod(methodList, propertyName, "jsSet_");
                        ((ScriptableObject) scriptable3).defineProperty(propertyName, null, method3, findSetterMethod, (findSetterMethod != null ? 0 : 1) | 6);
                    } else {
                        throw Context.reportRuntimeErrorById("msg.extend.scriptable", scriptable3.getClass().toString(), propertyName);
                    }
                }
            }
            i2++;
            length2 = i3;
            str5 = str;
            className = str2;
            property = obj;
            str7 = str3;
            scriptable4 = scriptable2;
            str6 = str4;
        }
        if (method2 != null) {
            method2.invoke(null, scriptable, functionObject, scriptable3);
        }
        if (z) {
            functionObject.sealObject();
            if (scriptable3 instanceof ScriptableObject) {
                ((ScriptableObject) scriptable3).sealObject();
            }
        }
        return functionObject;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static Member findAnnotatedMember(AccessibleObject[] accessibleObjectArr, Class<? extends Annotation> annotation) {
        for (Method method : accessibleObjectArr) {
            if (method.isAnnotationPresent(annotation)) {
                return method;
            }
        }
        return null;
    }

    private static Method findSetterMethod(Method[] methods, String name, String prefix) {
        String newStyleName = "set" + Character.toUpperCase(name.charAt(0)) + name.substring(1);
        for (Method method : methods) {
            JSSetter annotation = (JSSetter) method.getAnnotation(JSSetter.class);
            if (annotation != null && (name.equals(annotation.value()) || ("".equals(annotation.value()) && newStyleName.equals(method.getName())))) {
                return method;
            }
        }
        String oldStyleName = prefix + name;
        for (Method method2 : methods) {
            if (oldStyleName.equals(method2.getName())) {
                return method2;
            }
        }
        return null;
    }

    private static String getPropertyName(String methodName, String prefix, Annotation annotation) {
        if (prefix != null) {
            return methodName.substring(prefix.length());
        }
        String propName = null;
        if (annotation instanceof JSGetter) {
            propName = ((JSGetter) annotation).value();
            if ((propName == null || propName.length() == 0) && methodName.length() > 3 && methodName.startsWith("get")) {
                propName = methodName.substring(3);
                if (Character.isUpperCase(propName.charAt(0))) {
                    if (propName.length() == 1) {
                        propName = propName.toLowerCase();
                    } else if (!Character.isUpperCase(propName.charAt(1))) {
                        propName = Character.toLowerCase(propName.charAt(0)) + propName.substring(1);
                    }
                }
            }
        } else if (annotation instanceof JSFunction) {
            propName = ((JSFunction) annotation).value();
        } else if (annotation instanceof JSStaticFunction) {
            propName = ((JSStaticFunction) annotation).value();
        }
        if (propName == null || propName.length() == 0) {
            return methodName;
        }
        return propName;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static <T extends Scriptable> Class<T> extendsScriptable(Class<?> cls) {
        if (ScriptRuntime.ScriptableClass.isAssignableFrom(cls)) {
            return cls;
        }
        return null;
    }

    public void defineProperty(String propertyName, Object value, int attributes) {
        checkNotSealed(propertyName, 0);
        put(propertyName, this, value);
        setAttributes(propertyName, attributes);
    }

    public void defineProperty(Symbol key, Object value, int attributes) {
        checkNotSealed(key, 0);
        put(key, this, value);
        setAttributes(key, attributes);
    }

    public static void defineProperty(Scriptable destination, String propertyName, Object value, int attributes) {
        if (!(destination instanceof ScriptableObject)) {
            destination.put(propertyName, destination, value);
        } else {
            ScriptableObject so = (ScriptableObject) destination;
            so.defineProperty(propertyName, value, attributes);
        }
    }

    protected void defineProperty(Scriptable scope, String name, int length, Callable target, int attributes, int propertyAttributes) {
        LambdaFunction f = new LambdaFunction(scope, name, length, target);
        f.setStandardPropertyAttributes(propertyAttributes);
        defineProperty(name, f, attributes);
    }

    public static void defineConstProperty(Scriptable destination, String propertyName) {
        if (destination instanceof ConstProperties) {
            ConstProperties cp = (ConstProperties) destination;
            cp.defineConst(propertyName, destination);
        } else {
            defineProperty(destination, propertyName, Undefined.instance, 13);
        }
    }

    public void defineProperty(String propertyName, Class<?> clazz, int attributes) {
        int length = propertyName.length();
        if (length == 0) {
            throw new IllegalArgumentException();
        }
        char[] buf = new char[length + 3];
        propertyName.getChars(0, length, buf, 3);
        buf[3] = Character.toUpperCase(buf[3]);
        buf[0] = 'g';
        buf[1] = 'e';
        buf[2] = 't';
        String getterName = new String(buf);
        buf[0] = 's';
        String setterName = new String(buf);
        Method[] methods = FunctionObject.getMethodList(clazz);
        Method getter = FunctionObject.findSingleMethod(methods, getterName);
        Method setter = FunctionObject.findSingleMethod(methods, setterName);
        defineProperty(propertyName, null, getter, setter == null ? null : setter, setter == null ? attributes | 1 : attributes);
    }

    public void defineProperty(String propertyName, Object delegateTo, Method getter, Method setter, int attributes) {
        AccessorSlot aSlot;
        boolean delegatedForm;
        boolean delegatedForm2;
        MemberBox getterBox = null;
        if (getter != null) {
            getterBox = new MemberBox(getter);
            if (!Modifier.isStatic(getter.getModifiers())) {
                delegatedForm2 = delegateTo != null;
                getterBox.delegateTo = delegateTo;
            } else {
                delegatedForm2 = true;
                getterBox.delegateTo = Void.TYPE;
            }
            String errorId = null;
            Object[] parmTypes = getter.getParameterTypes();
            if (parmTypes.length != 0) {
                if (parmTypes.length == 1) {
                    Object argType = parmTypes[0];
                    if (argType != ScriptRuntime.ScriptableClass && argType != ScriptRuntime.ScriptableObjectClass) {
                        errorId = "msg.bad.getter.parms";
                    } else if (!delegatedForm2) {
                        errorId = "msg.bad.getter.parms";
                    }
                } else {
                    errorId = "msg.bad.getter.parms";
                }
            } else if (delegatedForm2) {
                errorId = "msg.obj.getter.parms";
            }
            if (errorId != null) {
                throw Context.reportRuntimeErrorById(errorId, getter.toString());
            }
        }
        MemberBox setterBox = null;
        if (setter != null) {
            if (setter.getReturnType() != Void.TYPE) {
                throw Context.reportRuntimeErrorById("msg.setter.return", setter.toString());
            }
            setterBox = new MemberBox(setter);
            if (!Modifier.isStatic(setter.getModifiers())) {
                delegatedForm = delegateTo != null;
                setterBox.delegateTo = delegateTo;
            } else {
                delegatedForm = true;
                setterBox.delegateTo = Void.TYPE;
            }
            String errorId2 = null;
            Object[] parmTypes2 = setter.getParameterTypes();
            if (parmTypes2.length == 1) {
                if (delegatedForm) {
                    errorId2 = "msg.setter2.expected";
                }
            } else if (parmTypes2.length == 2) {
                Object argType2 = parmTypes2[0];
                if (argType2 != ScriptRuntime.ScriptableClass && argType2 != ScriptRuntime.ScriptableObjectClass) {
                    errorId2 = "msg.setter2.parms";
                } else if (!delegatedForm) {
                    errorId2 = "msg.setter1.parms";
                }
            } else {
                errorId2 = "msg.setter.parms";
            }
            if (errorId2 != null) {
                throw Context.reportRuntimeErrorById(errorId2, setter.toString());
            }
        }
        Slot slot = this.slotMap.modify(propertyName, 0, 0);
        if (slot instanceof AccessorSlot) {
            aSlot = (AccessorSlot) slot;
        } else {
            aSlot = new AccessorSlot(slot);
            this.slotMap.replace(slot, aSlot);
        }
        aSlot.setAttributes(attributes);
        if (getterBox != null) {
            aSlot.getter = new AccessorSlot.MemberBoxGetter(getterBox);
        }
        if (setterBox != null) {
            aSlot.setter = new AccessorSlot.MemberBoxSetter(setterBox);
        }
    }

    public void defineOwnProperties(Context cx, ScriptableObject props) {
        Object[] ids = props.getIds(false, true);
        ScriptableObject[] descs = new ScriptableObject[ids.length];
        int len = ids.length;
        for (int i = 0; i < len; i++) {
            Object descObj = ScriptRuntime.getObjectElem((Scriptable) props, ids[i], cx);
            ScriptableObject desc = ensureScriptableObject(descObj);
            checkPropertyDefinition(desc);
            descs[i] = desc;
        }
        int len2 = ids.length;
        for (int i2 = 0; i2 < len2; i2++) {
            defineOwnProperty(cx, ids[i2], descs[i2]);
        }
    }

    public void defineOwnProperty(Context cx, Object id, ScriptableObject desc) {
        checkPropertyDefinition(desc);
        defineOwnProperty(cx, id, desc, true);
    }

    protected void defineOwnProperty(Context cx, Object id, ScriptableObject desc, boolean checkValid) {
        int attributes;
        AccessorSlot fslot;
        Object key = null;
        int index = 0;
        if (id instanceof Symbol) {
            key = id;
        } else {
            ScriptRuntime.StringIdOrIndex s = ScriptRuntime.toStringIdOrIndex(id);
            if (s.stringId == null) {
                index = s.index;
            } else {
                key = s.stringId;
            }
        }
        Slot slot = this.slotMap.query(key, index);
        boolean isNew = slot == null;
        if (checkValid) {
            ScriptableObject current = slot == null ? null : slot.getPropertyDescriptor(cx, this);
            checkPropertyChange(id, current, desc);
        }
        boolean isAccessor = isAccessorDescriptor(desc);
        if (slot == null) {
            slot = this.slotMap.modify(key, index, 0);
            attributes = applyDescriptorToAttributeBitset(7, desc);
        } else {
            int attributes2 = slot.getAttributes();
            attributes = applyDescriptorToAttributeBitset(attributes2, desc);
        }
        if (isAccessor) {
            if (slot instanceof AccessorSlot) {
                fslot = (AccessorSlot) slot;
            } else {
                fslot = new AccessorSlot(slot);
                this.slotMap.replace(slot, fslot);
            }
            Object getter = getProperty(desc, "get");
            if (getter != NOT_FOUND) {
                fslot.getter = new AccessorSlot.FunctionGetter(getter);
            }
            Object setter = getProperty(desc, "set");
            if (setter != NOT_FOUND) {
                fslot.setter = new AccessorSlot.FunctionSetter(setter);
            }
            fslot.value = Undefined.instance;
            fslot.setAttributes(attributes);
            return;
        }
        if (!slot.isValueSlot() && isDataDescriptor(desc)) {
            Slot newSlot = new Slot(slot);
            this.slotMap.replace(slot, newSlot);
            slot = newSlot;
        }
        Object value = getProperty(desc, ES6Iterator.VALUE_PROPERTY);
        if (value != NOT_FOUND) {
            slot.value = value;
        } else if (isNew) {
            slot.value = Undefined.instance;
        }
        slot.setAttributes(attributes);
    }

    public void defineProperty(String name, Supplier<Object> getter, Consumer<Object> setter, int attributes) {
        LambdaSlot lSlot;
        Slot slot = this.slotMap.modify(name, 0, attributes);
        if (slot instanceof LambdaSlot) {
            lSlot = (LambdaSlot) slot;
        } else {
            lSlot = new LambdaSlot(slot);
            this.slotMap.replace(slot, lSlot);
        }
        lSlot.getter = getter;
        lSlot.setter = setter;
        setAttributes(name, attributes);
    }

    protected void checkPropertyDefinition(ScriptableObject desc) {
        Object getter = getProperty(desc, "get");
        if (getter != NOT_FOUND && getter != Undefined.instance && !(getter instanceof Callable)) {
            throw ScriptRuntime.notFunctionError(getter);
        }
        Object setter = getProperty(desc, "set");
        if (setter != NOT_FOUND && setter != Undefined.instance && !(setter instanceof Callable)) {
            throw ScriptRuntime.notFunctionError(setter);
        }
        if (isDataDescriptor(desc) && isAccessorDescriptor(desc)) {
            throw ScriptRuntime.typeErrorById("msg.both.data.and.accessor.desc", new Object[0]);
        }
    }

    protected void checkPropertyChange(Object id, ScriptableObject current, ScriptableObject desc) {
        if (current == null) {
            if (!isExtensible()) {
                throw ScriptRuntime.typeErrorById("msg.not.extensible", new Object[0]);
            }
            return;
        }
        if (isFalse(current.get("configurable", current))) {
            if (isTrue(getProperty(desc, "configurable"))) {
                throw ScriptRuntime.typeErrorById("msg.change.configurable.false.to.true", id);
            }
            if (isTrue(current.get("enumerable", current)) != isTrue(getProperty(desc, "enumerable"))) {
                throw ScriptRuntime.typeErrorById("msg.change.enumerable.with.configurable.false", id);
            }
            boolean isData = isDataDescriptor(desc);
            boolean isAccessor = isAccessorDescriptor(desc);
            if (isData || isAccessor) {
                if (isData && isDataDescriptor(current)) {
                    if (isFalse(current.get("writable", current))) {
                        if (isTrue(getProperty(desc, "writable"))) {
                            throw ScriptRuntime.typeErrorById("msg.change.writable.false.to.true.with.configurable.false", id);
                        }
                        if (!sameValue(getProperty(desc, ES6Iterator.VALUE_PROPERTY), current.get(ES6Iterator.VALUE_PROPERTY, current))) {
                            throw ScriptRuntime.typeErrorById("msg.change.value.with.writable.false", id);
                        }
                        return;
                    }
                    return;
                }
                if (isAccessor && isAccessorDescriptor(current)) {
                    if (!sameValue(getProperty(desc, "set"), current.get("set", current))) {
                        throw ScriptRuntime.typeErrorById("msg.change.setter.with.configurable.false", id);
                    }
                    if (!sameValue(getProperty(desc, "get"), current.get("get", current))) {
                        throw ScriptRuntime.typeErrorById("msg.change.getter.with.configurable.false", id);
                    }
                    return;
                }
                if (isDataDescriptor(current)) {
                    throw ScriptRuntime.typeErrorById("msg.change.property.data.to.accessor.with.configurable.false", id);
                }
                throw ScriptRuntime.typeErrorById("msg.change.property.accessor.to.data.with.configurable.false", id);
            }
        }
    }

    protected static boolean isTrue(Object value) {
        return value != NOT_FOUND && ScriptRuntime.toBoolean(value);
    }

    protected static boolean isFalse(Object value) {
        return !isTrue(value);
    }

    protected boolean sameValue(Object newValue, Object currentValue) {
        if (newValue == NOT_FOUND) {
            return true;
        }
        if (currentValue == NOT_FOUND) {
            currentValue = Undefined.instance;
        }
        if ((currentValue instanceof Number) && (newValue instanceof Number)) {
            double d1 = ((Number) currentValue).doubleValue();
            double d2 = ((Number) newValue).doubleValue();
            if (Double.isNaN(d1) && Double.isNaN(d2)) {
                return true;
            }
            if (d1 == 0.0d && Double.doubleToLongBits(d1) != Double.doubleToLongBits(d2)) {
                return false;
            }
        }
        return ScriptRuntime.shallowEq(currentValue, newValue);
    }

    protected int applyDescriptorToAttributeBitset(int attributes, ScriptableObject desc) {
        Object enumerable = getProperty(desc, "enumerable");
        if (enumerable != NOT_FOUND) {
            attributes = ScriptRuntime.toBoolean(enumerable) ? attributes & (-3) : attributes | 2;
        }
        Object writable = getProperty(desc, "writable");
        if (writable != NOT_FOUND) {
            attributes = ScriptRuntime.toBoolean(writable) ? attributes & (-2) : attributes | 1;
        }
        Object configurable = getProperty(desc, "configurable");
        if (configurable != NOT_FOUND) {
            return ScriptRuntime.toBoolean(configurable) ? attributes & (-5) : attributes | 4;
        }
        return attributes;
    }

    protected static boolean isDataDescriptor(ScriptableObject desc) {
        return hasProperty(desc, ES6Iterator.VALUE_PROPERTY) || hasProperty(desc, "writable");
    }

    protected static boolean isAccessorDescriptor(ScriptableObject desc) {
        return hasProperty(desc, "get") || hasProperty(desc, "set");
    }

    protected boolean isGenericDescriptor(ScriptableObject desc) {
        return (isDataDescriptor(desc) || isAccessorDescriptor(desc)) ? false : true;
    }

    protected static Scriptable ensureScriptable(Object arg) {
        if (!(arg instanceof Scriptable)) {
            throw ScriptRuntime.typeErrorById("msg.arg.not.object", ScriptRuntime.typeof(arg));
        }
        return (Scriptable) arg;
    }

    protected static SymbolScriptable ensureSymbolScriptable(Object arg) {
        if (!(arg instanceof SymbolScriptable)) {
            throw ScriptRuntime.typeErrorById("msg.object.not.symbolscriptable", ScriptRuntime.typeof(arg));
        }
        return (SymbolScriptable) arg;
    }

    protected static ScriptableObject ensureScriptableObject(Object arg) {
        if (arg instanceof ScriptableObject) {
            return (ScriptableObject) arg;
        }
        if (arg instanceof Delegator) {
            return (ScriptableObject) ((Delegator) arg).getDelegee();
        }
        throw ScriptRuntime.typeErrorById("msg.arg.not.object", ScriptRuntime.typeof(arg));
    }

    public void defineFunctionProperties(String[] names, Class<?> clazz, int attributes) {
        Method[] methods = FunctionObject.getMethodList(clazz);
        for (String name : names) {
            Method m = FunctionObject.findSingleMethod(methods, name);
            if (m == null) {
                throw Context.reportRuntimeErrorById("msg.method.not.found", name, clazz.getName());
            }
            FunctionObject f = new FunctionObject(name, m, this);
            defineProperty(name, f, attributes);
        }
    }

    public static Scriptable getObjectPrototype(Scriptable scope) {
        return TopLevel.getBuiltinPrototype(getTopLevelScope(scope), TopLevel.Builtins.Object);
    }

    public static Scriptable getFunctionPrototype(Scriptable scope) {
        return TopLevel.getBuiltinPrototype(getTopLevelScope(scope), TopLevel.Builtins.Function);
    }

    public static Scriptable getGeneratorFunctionPrototype(Scriptable scope) {
        return TopLevel.getBuiltinPrototype(getTopLevelScope(scope), TopLevel.Builtins.GeneratorFunction);
    }

    public static Scriptable getArrayPrototype(Scriptable scope) {
        return TopLevel.getBuiltinPrototype(getTopLevelScope(scope), TopLevel.Builtins.Array);
    }

    public static Scriptable getClassPrototype(Scriptable scope, String className) {
        Object proto;
        Object ctor = getProperty(getTopLevelScope(scope), className);
        if (ctor instanceof BaseFunction) {
            proto = ((BaseFunction) ctor).getPrototypeProperty();
        } else {
            if (!(ctor instanceof Scriptable)) {
                return null;
            }
            Scriptable ctorObj = (Scriptable) ctor;
            proto = ctorObj.get("prototype", ctorObj);
        }
        if (proto instanceof Scriptable) {
            return (Scriptable) proto;
        }
        return null;
    }

    public static Scriptable getTopLevelScope(Scriptable obj) {
        while (true) {
            Scriptable parent = obj.getParentScope();
            if (parent == null) {
                return obj;
            }
            obj = parent;
        }
    }

    public boolean isExtensible() {
        return this.isExtensible;
    }

    public void preventExtensions() {
        this.isExtensible = false;
    }

    public void sealObject() {
        if (!this.isSealed) {
            long stamp = this.slotMap.readLock();
            try {
                Iterator<Slot> it = this.slotMap.iterator();
                while (it.hasNext()) {
                    Slot slot = it.next();
                    Object value = slot.value;
                    if (value instanceof LazilyLoadedCtor) {
                        LazilyLoadedCtor initializer = (LazilyLoadedCtor) value;
                        try {
                            initializer.init();
                            slot.value = initializer.getValue();
                        } catch (Throwable th) {
                            slot.value = initializer.getValue();
                            throw th;
                        }
                    }
                }
                this.isSealed = true;
            } finally {
                this.slotMap.unlockRead(stamp);
            }
        }
    }

    public final boolean isSealed() {
        return this.isSealed;
    }

    private void checkNotSealed(Object key, int index) {
        if (isSealed()) {
            String str = key != null ? key.toString() : Integer.toString(index);
            throw Context.reportRuntimeErrorById("msg.modify.sealed", str);
        }
    }

    public static Object getProperty(Scriptable obj, String name) {
        Object result;
        do {
            result = obj.get(name, obj);
            if (result != Scriptable.NOT_FOUND) {
                break;
            }
            obj = obj.getPrototype();
        } while (obj != null);
        return result;
    }

    public static Object getProperty(Scriptable obj, Symbol key) {
        Object result;
        do {
            result = ensureSymbolScriptable(obj).get(key, obj);
            if (result != Scriptable.NOT_FOUND) {
                break;
            }
            obj = obj.getPrototype();
        } while (obj != null);
        return result;
    }

    public static <T> T getTypedProperty(Scriptable s, int index, Class<T> type) {
        Object val = getProperty(s, index);
        if (val == Scriptable.NOT_FOUND) {
            val = null;
        }
        return type.cast(Context.jsToJava(val, type));
    }

    public static Object getProperty(Scriptable obj, int index) {
        Object result;
        do {
            result = obj.get(index, obj);
            if (result != Scriptable.NOT_FOUND) {
                break;
            }
            obj = obj.getPrototype();
        } while (obj != null);
        return result;
    }

    public static <T> T getTypedProperty(Scriptable s, String name, Class<T> type) {
        Object val = getProperty(s, name);
        if (val == Scriptable.NOT_FOUND) {
            val = null;
        }
        return type.cast(Context.jsToJava(val, type));
    }

    public static boolean hasProperty(Scriptable obj, String name) {
        return getBase(obj, name) != null;
    }

    public static void redefineProperty(Scriptable obj, String name, boolean isConst) {
        Scriptable base = getBase(obj, name);
        if (base == null) {
            return;
        }
        if (base instanceof ConstProperties) {
            ConstProperties cp = (ConstProperties) base;
            if (cp.isConst(name)) {
                throw ScriptRuntime.typeErrorById("msg.const.redecl", name);
            }
        }
        if (isConst) {
            throw ScriptRuntime.typeErrorById("msg.var.redecl", name);
        }
    }

    public static boolean hasProperty(Scriptable obj, int index) {
        return getBase(obj, index) != null;
    }

    public static boolean hasProperty(Scriptable obj, Symbol key) {
        return getBase(obj, key) != null;
    }

    public static void putProperty(Scriptable obj, String name, Object value) {
        Scriptable base = getBase(obj, name);
        if (base == null) {
            base = obj;
        }
        base.put(name, obj, value);
    }

    public static void putProperty(Scriptable obj, Symbol key, Object value) {
        Scriptable base = getBase(obj, key);
        if (base == null) {
            base = obj;
        }
        ensureSymbolScriptable(base).put(key, obj, value);
    }

    public static void putConstProperty(Scriptable obj, String name, Object value) {
        Scriptable base = getBase(obj, name);
        if (base == null) {
            base = obj;
        }
        if (base instanceof ConstProperties) {
            ((ConstProperties) base).putConst(name, obj, value);
        }
    }

    public static void putProperty(Scriptable obj, int index, Object value) {
        Scriptable base = getBase(obj, index);
        if (base == null) {
            base = obj;
        }
        base.put(index, obj, value);
    }

    public static boolean deleteProperty(Scriptable obj, String name) {
        Scriptable base = getBase(obj, name);
        if (base == null) {
            return true;
        }
        base.delete(name);
        return true ^ base.has(name, obj);
    }

    public static boolean deleteProperty(Scriptable obj, int index) {
        Scriptable base = getBase(obj, index);
        if (base == null) {
            return true;
        }
        base.delete(index);
        return true ^ base.has(index, obj);
    }

    public static Object[] getPropertyIds(Scriptable obj) {
        if (obj == null) {
            return ScriptRuntime.emptyArgs;
        }
        Object[] result = obj.getIds();
        ObjToIntMap map = null;
        while (true) {
            obj = obj.getPrototype();
            if (obj == null) {
                break;
            }
            Object[] ids = obj.getIds();
            if (ids.length != 0) {
                if (map == null) {
                    if (result.length == 0) {
                        result = ids;
                    } else {
                        map = new ObjToIntMap(result.length + ids.length);
                        for (int i = 0; i != result.length; i++) {
                            map.intern(result[i]);
                        }
                        result = null;
                    }
                }
                for (int i2 = 0; i2 != ids.length; i2++) {
                    map.intern(ids[i2]);
                }
            }
        }
        if (map != null) {
            Object[] result2 = map.getKeys();
            return result2;
        }
        return result;
    }

    public static Object callMethod(Scriptable obj, String methodName, Object[] args) {
        return callMethod(null, obj, methodName, args);
    }

    public static Object callMethod(Context cx, Scriptable obj, String methodName, Object[] args) {
        Object funObj = getProperty(obj, methodName);
        if (!(funObj instanceof Function)) {
            throw ScriptRuntime.notFunctionError(obj, methodName);
        }
        Function fun = (Function) funObj;
        Scriptable scope = getTopLevelScope(obj);
        if (cx != null) {
            return fun.call(cx, scope, obj, args);
        }
        return Context.call(null, fun, scope, obj, args);
    }

    static Scriptable getBase(Scriptable start, String name) {
        Scriptable obj = start;
        while (!obj.has(name, start) && (obj = obj.getPrototype()) != null) {
        }
        return obj;
    }

    static Scriptable getBase(Scriptable start, int index) {
        Scriptable obj = start;
        while (!obj.has(index, start) && (obj = obj.getPrototype()) != null) {
        }
        return obj;
    }

    private static Scriptable getBase(Scriptable start, Symbol key) {
        Scriptable obj = start;
        while (!ensureSymbolScriptable(obj).has(key, start) && (obj = obj.getPrototype()) != null) {
        }
        return obj;
    }

    public final Object getAssociatedValue(Object key) {
        Map<Object, Object> h = this.associatedValues;
        if (h == null) {
            return null;
        }
        return h.get(key);
    }

    public static Object getTopScopeValue(Scriptable scope, Object key) {
        Scriptable scope2 = getTopLevelScope(scope);
        do {
            if (scope2 instanceof ScriptableObject) {
                ScriptableObject so = (ScriptableObject) scope2;
                Object value = so.getAssociatedValue(key);
                if (value != null) {
                    return value;
                }
            }
            scope2 = scope2.getPrototype();
        } while (scope2 != null);
        return null;
    }

    public final synchronized Object associateValue(Object key, Object value) {
        Map<Object, Object> h;
        if (value == null) {
            throw new IllegalArgumentException();
        }
        h = this.associatedValues;
        if (h == null) {
            h = new HashMap();
            this.associatedValues = h;
        }
        return Kit.initHash(h, key, value);
    }

    private boolean putImpl(Object key, int index, Scriptable start, Object value) {
        return putImpl(key, index, start, value, Context.isCurrentContextStrict());
    }

    boolean putImpl(Object key, int index, Scriptable start, Object value, boolean isThrow) {
        Slot slot;
        if (this != start) {
            slot = this.slotMap.query(key, index);
            if (!this.isExtensible && ((slot == null || (!(slot instanceof AccessorSlot) && (1 & slot.getAttributes()) != 0)) && isThrow)) {
                throw ScriptRuntime.typeErrorById("msg.not.extensible", new Object[0]);
            }
            if (slot == null) {
                return false;
            }
        } else if (!this.isExtensible) {
            slot = this.slotMap.query(key, index);
            if ((slot == null || (!(slot instanceof AccessorSlot) && (slot.getAttributes() & 1) != 0)) && isThrow) {
                throw ScriptRuntime.typeErrorById("msg.not.extensible", new Object[0]);
            }
            if (slot == null) {
                return true;
            }
        } else {
            if (this.isSealed) {
                checkNotSealed(key, index);
            }
            slot = this.slotMap.modify(key, index, 0);
        }
        return slot.setValue(value, this, start, isThrow);
    }

    private boolean putConstImpl(String name, int index, Scriptable start, Object value, int constFlag) {
        Slot slot;
        if (constFlag == 0) {
            throw new AssertionError();
        }
        if (!this.isExtensible) {
            Context cx = Context.getContext();
            if (cx.isStrictMode()) {
                throw ScriptRuntime.typeErrorById("msg.not.extensible", new Object[0]);
            }
        }
        if (this != start) {
            slot = this.slotMap.query(name, index);
            if (slot == null) {
                return false;
            }
        } else if (!isExtensible()) {
            slot = this.slotMap.query(name, index);
            if (slot == null) {
                return true;
            }
        } else {
            checkNotSealed(name, index);
            Slot slot2 = this.slotMap.modify(name, index, 13);
            int attr = slot2.getAttributes();
            if ((attr & 1) == 0) {
                throw Context.reportRuntimeErrorById("msg.var.redecl", name);
            }
            if ((attr & 8) != 0) {
                slot2.value = value;
                if (constFlag != 8) {
                    slot2.setAttributes(attr & (-9));
                }
            }
            return true;
        }
        return slot.setValue(value, this, start);
    }

    private Slot getAttributeSlot(String name, int index) {
        Slot slot = this.slotMap.query(name, index);
        if (slot == null) {
            String str = name != null ? name : Integer.toString(index);
            throw Context.reportRuntimeErrorById("msg.prop.not.found", str);
        }
        return slot;
    }

    private Slot getAttributeSlot(Symbol key) {
        Slot slot = this.slotMap.query(key, 0);
        if (slot == null) {
            throw Context.reportRuntimeErrorById("msg.prop.not.found", key);
        }
        return slot;
    }

    Object[] getIds(boolean getNonEnumerable, boolean getSymbols) {
        Object[] a;
        Object[] result;
        int externalLen = this.externalData == null ? 0 : this.externalData.getArrayLength();
        if (externalLen == 0) {
            a = ScriptRuntime.emptyArgs;
        } else {
            a = new Object[externalLen];
            for (int i = 0; i < externalLen; i++) {
                a[i] = Integer.valueOf(i);
            }
        }
        if (this.slotMap.isEmpty()) {
            return a;
        }
        int c = externalLen;
        long stamp = this.slotMap.readLock();
        try {
            Iterator<Slot> it = this.slotMap.iterator();
            while (it.hasNext()) {
                Slot slot = it.next();
                if (getNonEnumerable || (slot.getAttributes() & 2) == 0) {
                    if (getSymbols || !(slot.name instanceof Symbol)) {
                        if (c == externalLen) {
                            Object[] oldA = a;
                            a = new Object[this.slotMap.dirtySize() + externalLen];
                            if (oldA != null) {
                                System.arraycopy(oldA, 0, a, 0, externalLen);
                            }
                        }
                        int c2 = c + 1;
                        try {
                            a[c] = slot.name != null ? slot.name : Integer.valueOf(slot.indexOrHash);
                            c = c2;
                        } catch (Throwable th) {
                            th = th;
                            this.slotMap.unlockRead(stamp);
                            throw th;
                        }
                    }
                }
            }
            this.slotMap.unlockRead(stamp);
            if (c == a.length + externalLen) {
                result = a;
            } else {
                Object[] result2 = new Object[c];
                System.arraycopy(a, 0, result2, 0, c);
                result = result2;
            }
            Context cx = Context.getCurrentContext();
            if (cx != null && cx.hasFeature(16)) {
                Arrays.sort(result, KEY_COMPARATOR);
            }
            return result;
        } catch (Throwable th2) {
            th = th2;
        }
    }

    private void writeObject(ObjectOutputStream out) throws IOException {
        out.defaultWriteObject();
        long stamp = this.slotMap.readLock();
        try {
            int objectsCount = this.slotMap.dirtySize();
            if (objectsCount == 0) {
                out.writeInt(0);
            } else {
                out.writeInt(objectsCount);
                Iterator<Slot> it = this.slotMap.iterator();
                while (it.hasNext()) {
                    Slot slot = it.next();
                    out.writeObject(slot);
                }
            }
        } finally {
            this.slotMap.unlockRead(stamp);
        }
    }

    private void readObject(ObjectInputStream in) throws IOException, ClassNotFoundException {
        in.defaultReadObject();
        int tableSize = in.readInt();
        this.slotMap = createSlotMap(tableSize);
        for (int i = 0; i < tableSize; i++) {
            Slot slot = (Slot) in.readObject();
            this.slotMap.add(slot);
        }
    }

    protected ScriptableObject getOwnPropertyDescriptor(Context cx, Object id) {
        Slot slot = querySlot(cx, id);
        if (slot == null) {
            return null;
        }
        return slot.getPropertyDescriptor(cx, this);
    }

    protected Slot querySlot(Context cx, Object id) {
        if (id instanceof Symbol) {
            return this.slotMap.query(id, 0);
        }
        ScriptRuntime.StringIdOrIndex s = ScriptRuntime.toStringIdOrIndex(id);
        if (s.stringId == null) {
            return this.slotMap.query(null, s.index);
        }
        return this.slotMap.query(s.stringId, 0);
    }

    public int size() {
        return this.slotMap.size();
    }

    public boolean isEmpty() {
        return this.slotMap.isEmpty();
    }

    public Object get(Object key) {
        Object value = null;
        if (key instanceof String) {
            value = get((String) key, this);
        } else if (key instanceof Symbol) {
            value = get((Symbol) key, this);
        } else if (key instanceof Number) {
            value = get(((Number) key).intValue(), this);
        }
        if (value == Scriptable.NOT_FOUND || value == Undefined.instance) {
            return null;
        }
        if (value instanceof Wrapper) {
            return ((Wrapper) value).unwrap();
        }
        return value;
    }

    public static final class KeyComparator implements Comparator<Object>, Serializable {
        private static final long serialVersionUID = 6411335891523988149L;

        @Override // java.util.Comparator
        public int compare(Object o1, Object o2) {
            if (o1 instanceof Integer) {
                if (o2 instanceof Integer) {
                    return ((Integer) o1).compareTo((Integer) o2);
                }
                return -1;
            }
            if (o2 instanceof Integer) {
                return 1;
            }
            return 0;
        }
    }
}
