package org.mozilla.javascript;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.lang.reflect.Array;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.math.BigInteger;
import java.util.Date;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;
import org.mozilla.javascript.TopLevel;

/* loaded from: classes.dex */
public class NativeJavaObject implements Scriptable, SymbolScriptable, Wrapper, Serializable {
    static final byte CONVERSION_NONE = 99;
    static final byte CONVERSION_NONTRIVIAL = 0;
    static final byte CONVERSION_TRIVIAL = 1;
    private static final int JSTYPE_BIGINT = 9;
    private static final int JSTYPE_BOOLEAN = 2;
    private static final int JSTYPE_JAVA_ARRAY = 7;
    private static final int JSTYPE_JAVA_CLASS = 5;
    private static final int JSTYPE_JAVA_OBJECT = 6;
    private static final int JSTYPE_NULL = 1;
    private static final int JSTYPE_NUMBER = 3;
    private static final int JSTYPE_OBJECT = 8;
    private static final int JSTYPE_STRING = 4;
    private static final int JSTYPE_UNDEFINED = 0;
    private static Method adapter_readAdapterObject = null;
    private static Method adapter_writeAdapterObject = null;
    private static final long serialVersionUID = -6948590651130498591L;
    private transient Map<String, FieldAndMethods> fieldAndMethods;
    protected transient boolean isAdapter;
    protected transient Object javaObject;
    protected transient JavaMembers members;
    protected Scriptable parent;
    protected Scriptable prototype;
    protected transient Class<?> staticType;
    private static Callable symbol_iterator = new Callable() { // from class: org.mozilla.javascript.NativeJavaObject$$ExternalSyntheticLambda0
        @Override // org.mozilla.javascript.Callable
        public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
            return NativeJavaObject.lambda$static$0(context, scriptable, scriptable2, objArr);
        }
    };
    private static final Object COERCED_INTERFACE_KEY = "Coerced Interface";

    static void init(ScriptableObject scope, boolean sealed) {
        JavaIterableIterator.init(scope, sealed);
    }

    public NativeJavaObject() {
    }

    public NativeJavaObject(Scriptable scope, Object javaObject, Class<?> staticType) {
        this(scope, javaObject, staticType, false);
    }

    public NativeJavaObject(Scriptable scope, Object javaObject, Class<?> staticType, boolean isAdapter) {
        this.parent = scope;
        this.javaObject = javaObject;
        this.staticType = staticType;
        this.isAdapter = isAdapter;
        initMembers();
    }

    protected void initMembers() {
        Class<?> dynamicType;
        if (this.javaObject != null) {
            dynamicType = this.javaObject.getClass();
        } else {
            dynamicType = this.staticType;
        }
        this.members = JavaMembers.lookupClass(this.parent, dynamicType, this.staticType, this.isAdapter);
        this.fieldAndMethods = this.members.getFieldAndMethodsObjects(this, this.javaObject, false);
    }

    @Override // org.mozilla.javascript.Scriptable
    public boolean has(String name, Scriptable start) {
        return this.members.has(name, false);
    }

    @Override // org.mozilla.javascript.Scriptable
    public boolean has(int index, Scriptable start) {
        return false;
    }

    public boolean has(Symbol key, Scriptable start) {
        if (SymbolKey.ITERATOR.equals(key) && (this.javaObject instanceof Iterable)) {
            return true;
        }
        return false;
    }

    @Override // org.mozilla.javascript.Scriptable
    public Object get(String name, Scriptable start) {
        Object result;
        if (this.fieldAndMethods != null && (result = this.fieldAndMethods.get(name)) != null) {
            return result;
        }
        return this.members.get(this, name, this.javaObject, false);
    }

    public Object get(Symbol key, Scriptable start) {
        if (SymbolKey.ITERATOR.equals(key) && (this.javaObject instanceof Iterable)) {
            return symbol_iterator;
        }
        return Scriptable.NOT_FOUND;
    }

    @Override // org.mozilla.javascript.Scriptable
    public Object get(int index, Scriptable start) {
        throw this.members.reportMemberNotFound(Integer.toString(index));
    }

    @Override // org.mozilla.javascript.Scriptable
    public void put(String name, Scriptable start, Object value) {
        if (this.prototype == null || this.members.has(name, false)) {
            this.members.put(this, name, this.javaObject, value, false);
        } else {
            this.prototype.put(name, this.prototype, value);
        }
    }

    @Override // org.mozilla.javascript.SymbolScriptable
    public void put(Symbol symbol, Scriptable start, Object value) {
        String name = symbol.toString();
        if (this.prototype == null || this.members.has(name, false)) {
            this.members.put(this, name, this.javaObject, value, false);
        } else if (this.prototype instanceof SymbolScriptable) {
            ((SymbolScriptable) this.prototype).put(symbol, this.prototype, value);
        }
    }

    @Override // org.mozilla.javascript.Scriptable
    public void put(int index, Scriptable start, Object value) {
        throw this.members.reportMemberNotFound(Integer.toString(index));
    }

    @Override // org.mozilla.javascript.Scriptable
    public boolean hasInstance(Scriptable value) {
        return false;
    }

    @Override // org.mozilla.javascript.Scriptable
    public void delete(String name) {
    }

    public void delete(Symbol key) {
    }

    @Override // org.mozilla.javascript.Scriptable
    public void delete(int index) {
    }

    @Override // org.mozilla.javascript.Scriptable
    public Scriptable getPrototype() {
        if (this.prototype == null && (this.javaObject instanceof String)) {
            return TopLevel.getBuiltinPrototype(ScriptableObject.getTopLevelScope(this.parent), TopLevel.Builtins.String);
        }
        return this.prototype;
    }

    @Override // org.mozilla.javascript.Scriptable
    public void setPrototype(Scriptable m) {
        this.prototype = m;
    }

    @Override // org.mozilla.javascript.Scriptable
    public Scriptable getParentScope() {
        return this.parent;
    }

    @Override // org.mozilla.javascript.Scriptable
    public void setParentScope(Scriptable m) {
        this.parent = m;
    }

    @Override // org.mozilla.javascript.Scriptable
    public Object[] getIds() {
        return this.members.getIds(false);
    }

    @Deprecated
    public static Object wrap(Scriptable scope, Object obj, Class<?> staticType) {
        Context cx = Context.getContext();
        return cx.getWrapFactory().wrap(cx, scope, obj, staticType);
    }

    public Object unwrap() {
        return this.javaObject;
    }

    @Override // org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "JavaObject";
    }

    @Override // org.mozilla.javascript.Scriptable
    public Object getDefaultValue(Class<?> hint) {
        String converterName;
        if (hint == null) {
            if (this.javaObject instanceof Boolean) {
                hint = ScriptRuntime.BooleanClass;
            }
            if (this.javaObject instanceof Number) {
                hint = ScriptRuntime.NumberClass;
            }
        }
        if (hint == null || hint == ScriptRuntime.StringClass) {
            Object value = this.javaObject.toString();
            return value;
        }
        if (hint == ScriptRuntime.BooleanClass) {
            converterName = "booleanValue";
        } else if (hint == ScriptRuntime.NumberClass) {
            converterName = "doubleValue";
        } else {
            throw Context.reportRuntimeErrorById("msg.default.value", new Object[0]);
        }
        Object converterObject = get(converterName, this);
        if (converterObject instanceof Function) {
            Function f = (Function) converterObject;
            Object value2 = f.call(Context.getContext(), f.getParentScope(), this, ScriptRuntime.emptyArgs);
            return value2;
        }
        Object value3 = ScriptRuntime.NumberClass;
        if (hint == value3 && (this.javaObject instanceof Boolean)) {
            boolean b = ((Boolean) this.javaObject).booleanValue();
            Object value4 = b ? ScriptRuntime.wrapNumber(1.0d) : ScriptRuntime.zeroObj;
            return value4;
        }
        Object value5 = this.javaObject;
        return value5.toString();
    }

    public static boolean canConvert(Object fromObj, Class<?> to) {
        int weight = getConversionWeight(fromObj, to);
        return weight < 99;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:122:0x010a A[ADDED_TO_REGION, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:122:0x010a A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static int getConversionWeight(java.lang.Object r7, java.lang.Class<?> r8) {
        /*
            Method dump skipped, instructions count: 292
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.NativeJavaObject.getConversionWeight(java.lang.Object, java.lang.Class):int");
    }

    static int getSizeRank(Class<?> aType) {
        if (aType == Double.TYPE) {
            return 1;
        }
        if (aType == Float.TYPE) {
            return 2;
        }
        if (aType == Long.TYPE) {
            return 3;
        }
        if (aType == Integer.TYPE) {
            return 4;
        }
        if (aType == Short.TYPE) {
            return 5;
        }
        if (aType == Character.TYPE) {
            return 6;
        }
        if (aType == Byte.TYPE) {
            return 7;
        }
        if (aType == Boolean.TYPE) {
            return 99;
        }
        return 8;
    }

    private static int getJSTypeCode(Object value) {
        if (value == null) {
            return 1;
        }
        if (value == Undefined.instance) {
            return 0;
        }
        if (value instanceof CharSequence) {
            return 4;
        }
        if (value instanceof BigInteger) {
            return 9;
        }
        if (value instanceof Number) {
            return 3;
        }
        if (value instanceof Boolean) {
            return 2;
        }
        if (value instanceof Scriptable) {
            if (value instanceof NativeJavaClass) {
                return 5;
            }
            if (value instanceof NativeJavaArray) {
                return 7;
            }
            return value instanceof Wrapper ? 6 : 8;
        }
        if (value instanceof Class) {
            return 5;
        }
        Class<?> valueClass = value.getClass();
        return valueClass.isArray() ? 7 : 6;
    }

    @Deprecated
    public static Object coerceType(Class<?> type, Object value) {
        return coerceTypeImpl(type, value);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    static Object coerceTypeImpl(Class<?> type, Object value) {
        if (value != null && value.getClass() == type) {
            return value;
        }
        int jsTypeCode = getJSTypeCode(value);
        switch (jsTypeCode) {
            case 0:
                if (type == ScriptRuntime.StringClass || type == ScriptRuntime.ObjectClass) {
                    return "undefined";
                }
                reportConversionError("undefined", type);
                return value;
            case 1:
                if (type.isPrimitive()) {
                    reportConversionError(value, type);
                    return null;
                }
                return null;
            case 2:
                if (type == Boolean.TYPE || type == ScriptRuntime.BooleanClass || type == ScriptRuntime.ObjectClass) {
                    return value;
                }
                if (type == ScriptRuntime.StringClass) {
                    return value.toString();
                }
                reportConversionError(value, type);
                return value;
            case 3:
            case 9:
                if (type == ScriptRuntime.StringClass) {
                    return ScriptRuntime.toString(value);
                }
                if (type == ScriptRuntime.ObjectClass) {
                    Context context = Context.getCurrentContext();
                    if (context != null && context.hasFeature(18)) {
                        long roundedValue = Math.round(toDouble(value));
                        if (roundedValue == toDouble(value)) {
                            return coerceToNumber(Long.TYPE, value);
                        }
                    }
                    return coerceToNumber(jsTypeCode == 9 ? BigInteger.class : Double.TYPE, value);
                }
                if ((type.isPrimitive() && type != Boolean.TYPE) || ScriptRuntime.NumberClass.isAssignableFrom(type)) {
                    return coerceToNumber(type, value);
                }
                reportConversionError(value, type);
                return value;
            case 4:
                if (type == ScriptRuntime.StringClass || type.isInstance(value)) {
                    return value.toString();
                }
                if (type == Character.TYPE || type == ScriptRuntime.CharacterClass) {
                    if (((CharSequence) value).length() == 1) {
                        return Character.valueOf(((CharSequence) value).charAt(0));
                    }
                    return coerceToNumber(type, value);
                }
                if ((type.isPrimitive() && type != Boolean.TYPE) || ScriptRuntime.NumberClass.isAssignableFrom(type)) {
                    return coerceToNumber(type, value);
                }
                reportConversionError(value, type);
                return value;
            case 5:
                if (value instanceof Wrapper) {
                    value = ((Wrapper) value).unwrap();
                }
                if (type == ScriptRuntime.ClassClass || type == ScriptRuntime.ObjectClass) {
                    return value;
                }
                if (type == ScriptRuntime.StringClass) {
                    return value.toString();
                }
                reportConversionError(value, type);
                return value;
            case 6:
            case 7:
                if (value instanceof Wrapper) {
                    value = ((Wrapper) value).unwrap();
                }
                if (type.isPrimitive()) {
                    if (type == Boolean.TYPE) {
                        reportConversionError(value, type);
                    }
                    return coerceToNumber(type, value);
                }
                if (type == ScriptRuntime.StringClass) {
                    return value.toString();
                }
                if (type.isInstance(value)) {
                    return value;
                }
                reportConversionError(value, type);
                return value;
            case 8:
                if (type == ScriptRuntime.StringClass) {
                    return ScriptRuntime.toString(value);
                }
                if (type.isPrimitive()) {
                    if (type == Boolean.TYPE) {
                        reportConversionError(value, type);
                    }
                    return coerceToNumber(type, value);
                }
                if (type.isInstance(value)) {
                    return value;
                }
                if (type == ScriptRuntime.DateClass && (value instanceof NativeDate)) {
                    double time = ((NativeDate) value).getJSTimeValue();
                    return new Date((long) time);
                }
                if (type.isArray() && (value instanceof NativeArray)) {
                    NativeArray nativeArray = (NativeArray) value;
                    long length = nativeArray.getLength();
                    Class<?> arrayType = type.getComponentType();
                    Object Result = Array.newInstance(arrayType, (int) length);
                    for (int i = 0; i < length; i++) {
                        try {
                            Array.set(Result, i, coerceTypeImpl(arrayType, nativeArray.get(i, nativeArray)));
                        } catch (EvaluatorException e) {
                            reportConversionError(value, type);
                        }
                    }
                    return Result;
                }
                if (value instanceof Wrapper) {
                    value = ((Wrapper) value).unwrap();
                    if (type.isInstance(value)) {
                        return value;
                    }
                    reportConversionError(value, type);
                } else {
                    if (type.isInterface() && ((value instanceof NativeObject) || ((value instanceof Callable) && (value instanceof ScriptableObject)))) {
                        return createInterfaceAdapter(type, (ScriptableObject) value);
                    }
                    reportConversionError(value, type);
                }
                return value;
            default:
                return value;
        }
    }

    protected static Object createInterfaceAdapter(Class<?> type, ScriptableObject so) {
        Object key = Kit.makeHashKeyFromPair(COERCED_INTERFACE_KEY, type);
        Object old = so.getAssociatedValue(key);
        if (old != null) {
            return old;
        }
        Context cx = Context.getContext();
        Object glue = InterfaceAdapter.create(cx, type, so);
        return so.associateValue(key, glue);
    }

    private static Object coerceToNumber(Class<?> type, Object value) {
        Class<?> valueClass = value.getClass();
        if (type == Character.TYPE || type == ScriptRuntime.CharacterClass) {
            if (valueClass == ScriptRuntime.CharacterClass) {
                return value;
            }
            return Character.valueOf((char) toInteger(value, ScriptRuntime.CharacterClass, 0.0d, 65535.0d));
        }
        if (type == ScriptRuntime.ObjectClass || type == ScriptRuntime.DoubleClass || type == Double.TYPE) {
            if (valueClass == ScriptRuntime.DoubleClass) {
                return value;
            }
            return Double.valueOf(toDouble(value));
        }
        if (type == ScriptRuntime.BigIntegerClass) {
            if (valueClass == ScriptRuntime.BigIntegerClass) {
                return value;
            }
            return ScriptRuntime.toBigInt(value);
        }
        if (type == ScriptRuntime.FloatClass || type == Float.TYPE) {
            if (valueClass == ScriptRuntime.FloatClass) {
                return value;
            }
            double number = toDouble(value);
            if (Double.isInfinite(number) || Double.isNaN(number) || number == 0.0d) {
                return Float.valueOf((float) number);
            }
            double absNumber = Math.abs(number);
            if (absNumber < 1.401298464324817E-45d) {
                return Float.valueOf(number > 0.0d ? 0.0f : -0.0f);
            }
            if (absNumber > 3.4028234663852886E38d) {
                return Float.valueOf(number > 0.0d ? Float.POSITIVE_INFINITY : Float.NEGATIVE_INFINITY);
            }
            return Float.valueOf((float) number);
        }
        if (type == ScriptRuntime.IntegerClass || type == Integer.TYPE) {
            if (valueClass == ScriptRuntime.IntegerClass) {
                return value;
            }
            return Integer.valueOf((int) toInteger(value, ScriptRuntime.IntegerClass, -2.147483648E9d, 2.147483647E9d));
        }
        if (type == ScriptRuntime.LongClass || type == Long.TYPE) {
            if (valueClass == ScriptRuntime.LongClass) {
                return value;
            }
            double max = Double.longBitsToDouble(4890909195324358655L);
            double min = Double.longBitsToDouble(-4332462841530417152L);
            return Long.valueOf(toInteger(value, ScriptRuntime.LongClass, min, max));
        }
        if (type == ScriptRuntime.ShortClass || type == Short.TYPE) {
            if (valueClass == ScriptRuntime.ShortClass) {
                return value;
            }
            return Short.valueOf((short) toInteger(value, ScriptRuntime.ShortClass, -32768.0d, 32767.0d));
        }
        if (type == ScriptRuntime.ByteClass || type == Byte.TYPE) {
            if (valueClass == ScriptRuntime.ByteClass) {
                return value;
            }
            return Byte.valueOf((byte) toInteger(value, ScriptRuntime.ByteClass, -128.0d, 127.0d));
        }
        return Double.valueOf(toDouble(value));
    }

    private static double toDouble(Object value) {
        Method meth;
        if (value instanceof Number) {
            return ((Number) value).doubleValue();
        }
        if (value instanceof String) {
            return ScriptRuntime.toNumber((String) value);
        }
        if (value instanceof Scriptable) {
            if (value instanceof Wrapper) {
                return toDouble(((Wrapper) value).unwrap());
            }
            return ScriptRuntime.toNumber(value);
        }
        try {
            meth = value.getClass().getMethod("doubleValue", null);
        } catch (NoSuchMethodException e) {
            meth = null;
        } catch (SecurityException e2) {
            meth = null;
        }
        if (meth != null) {
            try {
                return ((Number) meth.invoke(value, null)).doubleValue();
            } catch (IllegalAccessException e3) {
                reportConversionError(value, Double.TYPE);
            } catch (InvocationTargetException e4) {
                reportConversionError(value, Double.TYPE);
            }
        }
        return ScriptRuntime.toNumber(value.toString());
    }

    private static long toInteger(Object value, Class<?> type, double min, double max) {
        double d;
        double d2 = toDouble(value);
        if (Double.isInfinite(d2) || Double.isNaN(d2)) {
            reportConversionError(ScriptRuntime.toString(value), type);
        }
        if (d2 > 0.0d) {
            d = Math.floor(d2);
        } else {
            d = Math.ceil(d2);
        }
        if (d < min || d > max) {
            reportConversionError(ScriptRuntime.toString(value), type);
        }
        return (long) d;
    }

    static void reportConversionError(Object value, Class<?> type) {
        throw Context.reportRuntimeErrorById("msg.conversion.not.allowed", String.valueOf(value), JavaMembers.javaSignature(type));
    }

    private void writeObject(ObjectOutputStream out) throws IOException {
        out.defaultWriteObject();
        out.writeBoolean(this.isAdapter);
        if (this.isAdapter) {
            if (adapter_writeAdapterObject == null) {
                throw new IOException();
            }
            Object[] args = {this.javaObject, out};
            try {
                adapter_writeAdapterObject.invoke(null, args);
            } catch (Exception e) {
                throw new IOException();
            }
        } else {
            out.writeObject(this.javaObject);
        }
        if (this.staticType != null) {
            out.writeObject(this.staticType.getName());
        } else {
            out.writeObject(null);
        }
    }

    private void readObject(ObjectInputStream in) throws IOException, ClassNotFoundException {
        in.defaultReadObject();
        this.isAdapter = in.readBoolean();
        if (this.isAdapter) {
            if (adapter_readAdapterObject == null) {
                throw new ClassNotFoundException();
            }
            Object[] args = {this, in};
            try {
                this.javaObject = adapter_readAdapterObject.invoke(null, args);
            } catch (Exception e) {
                throw new IOException();
            }
        } else {
            this.javaObject = in.readObject();
        }
        String className = (String) in.readObject();
        if (className != null) {
            this.staticType = Class.forName(className);
        } else {
            this.staticType = null;
        }
        initMembers();
    }

    static {
        Class<?>[] sig2 = new Class[2];
        Class<?> cl = Kit.classOrNull("org.mozilla.javascript.JavaAdapter");
        if (cl != null) {
            try {
                sig2[0] = ScriptRuntime.ObjectClass;
                sig2[1] = Kit.classOrNull("java.io.ObjectOutputStream");
                adapter_writeAdapterObject = cl.getMethod("writeAdapterObject", sig2);
                sig2[0] = ScriptRuntime.ScriptableClass;
                sig2[1] = Kit.classOrNull("java.io.ObjectInputStream");
                adapter_readAdapterObject = cl.getMethod("readAdapterObject", sig2);
            } catch (NoSuchMethodException e) {
                adapter_writeAdapterObject = null;
                adapter_readAdapterObject = null;
            }
        }
    }

    static /* synthetic */ Object lambda$static$0(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!(thisObj instanceof NativeJavaObject)) {
            throw ScriptRuntime.typeErrorById("msg.incompat.call", SymbolKey.ITERATOR);
        }
        Object javaObject = ((NativeJavaObject) thisObj).javaObject;
        if (!(javaObject instanceof Iterable)) {
            throw ScriptRuntime.typeErrorById("msg.incompat.call", SymbolKey.ITERATOR);
        }
        return new JavaIterableIterator(scope, (Iterable) javaObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class JavaIterableIterator extends ES6Iterator {
        private static final String ITERATOR_TAG = "JavaIterableIterator";
        private static final long serialVersionUID = 1;
        private Iterator iterator;

        static void init(ScriptableObject scope, boolean sealed) {
            ES6Iterator.init(scope, sealed, new JavaIterableIterator(), ITERATOR_TAG);
        }

        private JavaIterableIterator() {
        }

        JavaIterableIterator(Scriptable scope, Iterable iterable) {
            super(scope, ITERATOR_TAG);
            this.iterator = iterable.iterator();
        }

        @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
        public String getClassName() {
            return "Java Iterable Iterator";
        }

        @Override // org.mozilla.javascript.ES6Iterator
        protected boolean isDone(Context cx, Scriptable scope) {
            return !this.iterator.hasNext();
        }

        @Override // org.mozilla.javascript.ES6Iterator
        protected Object nextValue(Context cx, Scriptable scope) {
            if (!this.iterator.hasNext()) {
                return Undefined.instance;
            }
            Object obj = this.iterator.next();
            return cx.getWrapFactory().wrap(cx, this, obj, obj == null ? null : obj.getClass());
        }

        @Override // org.mozilla.javascript.ES6Iterator
        protected String getTag() {
            return ITERATOR_TAG;
        }
    }

    public boolean equals(Object obj) {
        return obj != null && obj.getClass().equals(getClass()) && Objects.equals(((NativeJavaObject) obj).javaObject, this.javaObject);
    }

    public int hashCode() {
        if (this.javaObject == null) {
            return 0;
        }
        return this.javaObject.hashCode();
    }
}
