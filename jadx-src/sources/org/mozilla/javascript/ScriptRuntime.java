package org.mozilla.javascript;

import java.io.Serializable;
import java.lang.reflect.Constructor;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.math.MathContext;
import java.text.MessageFormat;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Locale;
import java.util.MissingResourceException;
import java.util.Optional;
import java.util.ResourceBundle;
import java.util.function.BiConsumer;
import org.mozilla.javascript.AbstractEcmaObjectOperations;
import org.mozilla.javascript.NativeIterator;
import org.mozilla.javascript.TopLevel;
import org.mozilla.javascript.typedarrays.NativeArrayBuffer;
import org.mozilla.javascript.typedarrays.NativeDataView;
import org.mozilla.javascript.v8dtoa.DoubleConversion;
import org.mozilla.javascript.v8dtoa.FastDtoa;
import org.mozilla.javascript.xml.XMLLib;
import org.mozilla.javascript.xml.XMLObject;

/* loaded from: classes.dex */
public class ScriptRuntime {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final String DEFAULT_NS_TAG = "__default_namespace__";
    public static final int ENUMERATE_ARRAY = 2;
    public static final int ENUMERATE_ARRAY_NO_ITERATOR = 5;
    public static final int ENUMERATE_KEYS = 0;
    public static final int ENUMERATE_KEYS_NO_ITERATOR = 3;
    public static final int ENUMERATE_VALUES = 1;
    public static final int ENUMERATE_VALUES_IN_ORDER = 6;
    public static final int ENUMERATE_VALUES_NO_ITERATOR = 4;
    public static final double NaN = Double.NaN;
    public static final Class<?> BooleanClass = Kit.classOrNull("java.lang.Boolean");
    public static final Class<?> ByteClass = Kit.classOrNull("java.lang.Byte");
    public static final Class<?> CharacterClass = Kit.classOrNull("java.lang.Character");
    public static final Class<?> ClassClass = Kit.classOrNull("java.lang.Class");
    public static final Class<?> DoubleClass = Kit.classOrNull("java.lang.Double");
    public static final Class<?> FloatClass = Kit.classOrNull("java.lang.Float");
    public static final Class<?> IntegerClass = Kit.classOrNull("java.lang.Integer");
    public static final Class<?> LongClass = Kit.classOrNull("java.lang.Long");
    public static final Class<?> NumberClass = Kit.classOrNull("java.lang.Number");
    public static final Class<?> ObjectClass = Kit.classOrNull("java.lang.Object");
    public static final Class<?> ShortClass = Kit.classOrNull("java.lang.Short");
    public static final Class<?> StringClass = Kit.classOrNull("java.lang.String");
    public static final Class<?> DateClass = Kit.classOrNull("java.util.Date");
    public static final Class<?> BigIntegerClass = Kit.classOrNull("java.math.BigInteger");
    public static final Class<?> ContextClass = Kit.classOrNull("org.mozilla.javascript.Context");
    public static final Class<?> ContextFactoryClass = Kit.classOrNull("org.mozilla.javascript.ContextFactory");
    public static final Class<?> FunctionClass = Kit.classOrNull("org.mozilla.javascript.Function");
    public static final Class<?> ScriptableObjectClass = Kit.classOrNull("org.mozilla.javascript.ScriptableObject");
    public static final Class<Scriptable> ScriptableClass = Scriptable.class;
    private static final Object LIBRARY_SCOPE_KEY = "LIBRARY_SCOPE";
    public static final Double NaNobj = Double.valueOf(Double.NaN);
    public static final double negativeZero = Double.longBitsToDouble(Long.MIN_VALUE);
    public static final Double zeroObj = Double.valueOf(0.0d);
    public static final Double negativeZeroObj = Double.valueOf(-0.0d);
    public static final MessageProvider messageProvider = new DefaultMessageProvider();
    public static final Object[] emptyArgs = new Object[0];
    public static final String[] emptyStrings = new String[0];

    public interface MessageProvider {
        String getMessage(String str, Object[] objArr);
    }

    protected ScriptRuntime() {
    }

    @Deprecated
    public static BaseFunction typeErrorThrower() {
        return typeErrorThrower(Context.getCurrentContext());
    }

    public static BaseFunction typeErrorThrower(Context cx) {
        if (cx.typeErrorThrower == null) {
            BaseFunction thrower = new BaseFunction() { // from class: org.mozilla.javascript.ScriptRuntime.1
                private static final long serialVersionUID = -5891740962154902286L;

                @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.Function, org.mozilla.javascript.Callable
                public Object call(Context cx2, Scriptable scope, Scriptable thisObj, Object[] args) {
                    throw ScriptRuntime.typeErrorById("msg.op.not.allowed", new Object[0]);
                }

                @Override // org.mozilla.javascript.BaseFunction
                public int getLength() {
                    return 0;
                }
            };
            setFunctionProtoAndParent(thrower, cx, cx.topCallScope, false);
            thrower.preventExtensions();
            cx.typeErrorThrower = thrower;
        }
        return cx.typeErrorThrower;
    }

    static class NoSuchMethodShim implements Callable {
        String methodName;
        Callable noSuchMethodMethod;

        NoSuchMethodShim(Callable noSuchMethodMethod, String methodName) {
            this.noSuchMethodMethod = noSuchMethodMethod;
            this.methodName = methodName;
        }

        @Override // org.mozilla.javascript.Callable
        public Object call(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
            Object[] nestedArgs = {this.methodName, ScriptRuntime.newArrayLiteral(args, null, cx, scope)};
            return this.noSuchMethodMethod.call(cx, scope, thisObj, nestedArgs);
        }
    }

    public static boolean isRhinoRuntimeType(Class<?> cl) {
        return cl.isPrimitive() ? cl != Character.TYPE : cl == StringClass || cl == BooleanClass || NumberClass.isAssignableFrom(cl) || ScriptableClass.isAssignableFrom(cl);
    }

    public static ScriptableObject initSafeStandardObjects(Context context, ScriptableObject scriptableObject, boolean z) {
        ScriptableObject scriptableObject2;
        if (scriptableObject == null) {
            scriptableObject2 = new NativeObject();
        } else {
            boolean z2 = scriptableObject instanceof TopLevel;
            scriptableObject2 = scriptableObject;
            if (z2) {
                ((TopLevel) scriptableObject).clearCache();
                scriptableObject2 = scriptableObject;
            }
        }
        scriptableObject2.associateValue(LIBRARY_SCOPE_KEY, scriptableObject2);
        new ClassCache().associate(scriptableObject2);
        BaseFunction.init(context, scriptableObject2, z);
        NativeObject.init(scriptableObject2, z);
        Scriptable objectPrototype = ScriptableObject.getObjectPrototype(scriptableObject2);
        ScriptableObject.getClassPrototype(scriptableObject2, "Function").setPrototype(objectPrototype);
        if (scriptableObject2.getPrototype() == null) {
            scriptableObject2.setPrototype(objectPrototype);
        }
        NativeError.init(scriptableObject2, z);
        NativeGlobal.init(context, scriptableObject2, z);
        NativeArray.init(context, scriptableObject2, z);
        if (context.getOptimizationLevel() > 0) {
            NativeArray.setMaximumInitialCapacity(200000);
        }
        NativeString.init(scriptableObject2, z);
        NativeBoolean.init(scriptableObject2, z);
        NativeNumber.init(scriptableObject2, z);
        NativeDate.init(scriptableObject2, z);
        NativeMath.init(scriptableObject2, z);
        NativeJSON.init(scriptableObject2, z);
        NativeWith.init(scriptableObject2, z);
        NativeCall.init(scriptableObject2, z);
        NativeScript.init(context, scriptableObject2, z);
        NativeIterator.init(context, scriptableObject2, z);
        NativeArrayIterator.init(scriptableObject2, z);
        NativeStringIterator.init(scriptableObject2, z);
        NativeJavaObject.init(scriptableObject2, z);
        NativeJavaMap.init(scriptableObject2, z);
        boolean z3 = context.hasFeature(6) && context.getE4xImplementationFactory() != null;
        ScriptableObject scriptableObject3 = scriptableObject2;
        new LazilyLoadedCtor(scriptableObject3, "RegExp", "org.mozilla.javascript.regexp.NativeRegExp", z, true);
        new LazilyLoadedCtor(scriptableObject3, "Continuation", "org.mozilla.javascript.NativeContinuation", z, true);
        if (z3) {
            String implementationClassName = context.getE4xImplementationFactory().getImplementationClassName();
            ScriptableObject scriptableObject4 = scriptableObject2;
            new LazilyLoadedCtor(scriptableObject4, "XML", implementationClassName, z, true);
            new LazilyLoadedCtor(scriptableObject4, "XMLList", implementationClassName, z, true);
            new LazilyLoadedCtor(scriptableObject4, "Namespace", implementationClassName, z, true);
            new LazilyLoadedCtor(scriptableObject4, "QName", implementationClassName, z, true);
        }
        if ((context.getLanguageVersion() >= 180 && context.hasFeature(14)) || context.getLanguageVersion() >= 200) {
            ScriptableObject scriptableObject5 = scriptableObject2;
            new LazilyLoadedCtor(scriptableObject5, NativeArrayBuffer.CLASS_NAME, "org.mozilla.javascript.typedarrays.NativeArrayBuffer", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Int8Array", "org.mozilla.javascript.typedarrays.NativeInt8Array", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Uint8Array", "org.mozilla.javascript.typedarrays.NativeUint8Array", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Uint8ClampedArray", "org.mozilla.javascript.typedarrays.NativeUint8ClampedArray", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Int16Array", "org.mozilla.javascript.typedarrays.NativeInt16Array", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Uint16Array", "org.mozilla.javascript.typedarrays.NativeUint16Array", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Int32Array", "org.mozilla.javascript.typedarrays.NativeInt32Array", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Uint32Array", "org.mozilla.javascript.typedarrays.NativeUint32Array", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Float32Array", "org.mozilla.javascript.typedarrays.NativeFloat32Array", z, true);
            new LazilyLoadedCtor(scriptableObject5, "Float64Array", "org.mozilla.javascript.typedarrays.NativeFloat64Array", z, true);
            new LazilyLoadedCtor(scriptableObject5, NativeDataView.CLASS_NAME, "org.mozilla.javascript.typedarrays.NativeDataView", z, true);
        }
        if (context.getLanguageVersion() >= 200) {
            NativeSymbol.init(context, scriptableObject2, z);
            NativeCollectionIterator.init(scriptableObject2, "Set Iterator", z);
            NativeCollectionIterator.init(scriptableObject2, "Map Iterator", z);
            NativeMap.init(context, scriptableObject2, z);
            NativePromise.init(context, scriptableObject2, z);
            NativeSet.init(context, scriptableObject2, z);
            NativeWeakMap.init(scriptableObject2, z);
            NativeWeakSet.init(scriptableObject2, z);
            NativeBigInt.init(scriptableObject2, z);
        }
        if (scriptableObject2 instanceof TopLevel) {
            ((TopLevel) scriptableObject2).cacheBuiltins(scriptableObject2, z);
        }
        return scriptableObject2;
    }

    public static ScriptableObject initStandardObjects(Context cx, ScriptableObject scope, boolean sealed) {
        ScriptableObject s = initSafeStandardObjects(cx, scope, sealed);
        new LazilyLoadedCtor(s, "Packages", "org.mozilla.javascript.NativeJavaTopPackage", sealed, true);
        new LazilyLoadedCtor(s, "getClass", "org.mozilla.javascript.NativeJavaTopPackage", sealed, true);
        new LazilyLoadedCtor(s, "JavaAdapter", "org.mozilla.javascript.JavaAdapter", sealed, true);
        new LazilyLoadedCtor(s, "JavaImporter", "org.mozilla.javascript.ImporterTopLevel", sealed, true);
        for (String packageName : getTopPackageNames()) {
            new LazilyLoadedCtor(s, packageName, "org.mozilla.javascript.NativeJavaTopPackage", sealed, true);
        }
        return s;
    }

    static String[] getTopPackageNames() {
        return "Dalvik".equals(System.getProperty("java.vm.name")) ? new String[]{"java", "javax", "org", "com", "edu", "net", "android"} : new String[]{"java", "javax", "org", "com", "edu", "net"};
    }

    public static ScriptableObject getLibraryScopeOrNull(Scriptable scope) {
        ScriptableObject libScope = (ScriptableObject) ScriptableObject.getTopScopeValue(scope, LIBRARY_SCOPE_KEY);
        return libScope;
    }

    public static boolean isJSLineTerminator(int c) {
        if ((57296 & c) != 0) {
            return false;
        }
        return c == 10 || c == 13 || c == 8232 || c == 8233;
    }

    public static boolean isJSWhitespaceOrLineTerminator(int c) {
        return isStrWhiteSpaceChar(c) || isJSLineTerminator(c);
    }

    static boolean isStrWhiteSpaceChar(int c) {
        switch (c) {
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 32:
            case 160:
            case 8232:
            case 8233:
            case 65279:
                break;
            default:
                if (Character.getType(c) == 12) {
                }
                break;
        }
        return true;
    }

    public static Boolean wrapBoolean(boolean b) {
        return Boolean.valueOf(b);
    }

    public static Integer wrapInt(int i) {
        return Integer.valueOf(i);
    }

    public static Number wrapNumber(double x) {
        if (Double.isNaN(x)) {
            return NaNobj;
        }
        return Double.valueOf(x);
    }

    public static boolean toBoolean(Object val) {
        while (!(val instanceof Boolean)) {
            if (val == null || Undefined.isUndefined(val)) {
                return false;
            }
            if (val instanceof CharSequence) {
                return ((CharSequence) val).length() != 0;
            }
            if (val instanceof BigInteger) {
                return !BigInteger.ZERO.equals(val);
            }
            if (val instanceof Number) {
                double d = ((Number) val).doubleValue();
                return (Double.isNaN(d) || d == 0.0d) ? false : true;
            }
            if (val instanceof Scriptable) {
                if ((val instanceof ScriptableObject) && ((ScriptableObject) val).avoidObjectDetection()) {
                    return false;
                }
                if (Context.getContext().isVersionECMA1()) {
                    return true;
                }
                val = ((Scriptable) val).getDefaultValue(BooleanClass);
                if ((val instanceof Scriptable) && !isSymbol(val)) {
                    throw errorWithClassName("msg.primitive.expected", val);
                }
            } else {
                warnAboutNonJSObject(val);
                return true;
            }
        }
        return ((Boolean) val).booleanValue();
    }

    public static double toNumber(Object val) {
        while (!(val instanceof BigInteger)) {
            if (val instanceof Number) {
                return ((Number) val).doubleValue();
            }
            if (val == null) {
                return 0.0d;
            }
            if (Undefined.isUndefined(val)) {
                return Double.NaN;
            }
            if (val instanceof String) {
                return toNumber((String) val);
            }
            if (val instanceof CharSequence) {
                return toNumber(val.toString());
            }
            if (val instanceof Boolean) {
                return ((Boolean) val).booleanValue() ? 1.0d : 0.0d;
            }
            if (val instanceof Symbol) {
                throw typeErrorById("msg.not.a.number", new Object[0]);
            }
            if (val instanceof Scriptable) {
                val = ((Scriptable) val).getDefaultValue(NumberClass);
                if ((val instanceof Scriptable) && !isSymbol(val)) {
                    throw errorWithClassName("msg.primitive.expected", val);
                }
            } else {
                warnAboutNonJSObject(val);
                return Double.NaN;
            }
        }
        throw typeErrorById("msg.cant.convert.to.number", "BigInt");
    }

    public static double toNumber(Object[] args, int index) {
        if (index < args.length) {
            return toNumber(args[index]);
        }
        return Double.NaN;
    }

    static double stringPrefixToNumber(String s, int start, int radix) {
        return stringToNumber(s, start, s.length() - 1, radix, true);
    }

    static double stringToNumber(String s, int start, int end, int radix) {
        return stringToNumber(s, start, end, radix, false);
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x0066 A[ADDED_TO_REGION, REMOVE, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0067  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static double stringToNumber(java.lang.String r31, int r32, int r33, int r34, boolean r35) {
        /*
            Method dump skipped, instructions count: 334
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.ScriptRuntime.stringToNumber(java.lang.String, int, int, int, boolean):double");
    }

    public static double toNumber(String s) {
        char endChar;
        char radixC;
        int radix;
        int len = s.length();
        int start = 0;
        while (start != len) {
            char startChar = s.charAt(start);
            if (isStrWhiteSpaceChar(startChar)) {
                start++;
            } else {
                int end = len - 1;
                while (true) {
                    endChar = s.charAt(end);
                    if (!isStrWhiteSpaceChar(endChar)) {
                        break;
                    }
                    end--;
                }
                Context cx = Context.getCurrentContext();
                boolean oldParsingMode = cx == null || cx.getLanguageVersion() < 200;
                if (startChar == '0') {
                    if (start + 2 <= end) {
                        char radixC2 = s.charAt(start + 1);
                        if (radixC2 == 'x' || radixC2 == 'X') {
                            radix = 16;
                        } else if (!oldParsingMode && (radixC2 == 'o' || radixC2 == 'O')) {
                            radix = 8;
                        } else if (!oldParsingMode && (radixC2 == 'b' || radixC2 == 'B')) {
                            radix = 2;
                        } else {
                            radix = -1;
                        }
                        if (radix != -1) {
                            return oldParsingMode ? stringPrefixToNumber(s, start + 2, radix) : stringToNumber(s, start + 2, end, radix);
                        }
                    }
                } else if (oldParsingMode && ((startChar == '+' || startChar == '-') && start + 3 <= end && s.charAt(start + 1) == '0' && ((radixC = s.charAt(start + 2)) == 'x' || radixC == 'X'))) {
                    double val = stringPrefixToNumber(s, start + 3, 16);
                    return startChar == '-' ? -val : val;
                }
                if (endChar != 'y') {
                    String sub = s.substring(start, end + 1);
                    for (int i = sub.length() - 1; i >= 0; i--) {
                        char c = sub.charAt(i);
                        if (('0' > c || c > '9') && c != '.' && c != 'e' && c != 'E' && c != '+' && c != '-') {
                            return Double.NaN;
                        }
                    }
                    try {
                        return Double.parseDouble(sub);
                    } catch (NumberFormatException e) {
                        return Double.NaN;
                    }
                }
                if (startChar == '+' || startChar == '-') {
                    start++;
                }
                if (start + 7 == end && s.regionMatches(start, "Infinity", 0, 8)) {
                    return startChar == '-' ? Double.NEGATIVE_INFINITY : Double.POSITIVE_INFINITY;
                }
                return Double.NaN;
            }
        }
        return 0.0d;
    }

    public static BigInteger toBigInt(Object val) {
        while (!(val instanceof BigInteger)) {
            if (val instanceof BigDecimal) {
                return ((BigDecimal) val).toBigInteger();
            }
            if (val instanceof Number) {
                if (val instanceof Long) {
                    return BigInteger.valueOf(((Long) val).longValue());
                }
                double d = ((Number) val).doubleValue();
                if (Double.isNaN(d) || Double.isInfinite(d)) {
                    throw rangeErrorById("msg.cant.convert.to.bigint.isnt.integer", toString(val));
                }
                BigDecimal bd = new BigDecimal(d, MathContext.UNLIMITED);
                try {
                    return bd.toBigIntegerExact();
                } catch (ArithmeticException e) {
                    throw rangeErrorById("msg.cant.convert.to.bigint.isnt.integer", toString(val));
                }
            }
            if (val == null || Undefined.isUndefined(val)) {
                throw typeErrorById("msg.cant.convert.to.bigint", toString(val));
            }
            if (val instanceof String) {
                return toBigInt((String) val);
            }
            if (val instanceof CharSequence) {
                return toBigInt(val.toString());
            }
            if (val instanceof Boolean) {
                return ((Boolean) val).booleanValue() ? BigInteger.ONE : BigInteger.ZERO;
            }
            if (val instanceof Symbol) {
                throw typeErrorById("msg.cant.convert.to.bigint", toString(val));
            }
            if (val instanceof Scriptable) {
                val = ((Scriptable) val).getDefaultValue(BigIntegerClass);
                if ((val instanceof Scriptable) && !isSymbol(val)) {
                    throw errorWithClassName("msg.primitive.expected", val);
                }
            } else {
                warnAboutNonJSObject(val);
                return BigInteger.ZERO;
            }
        }
        return (BigInteger) val;
    }

    public static BigInteger toBigInt(String s) {
        int len = s.length();
        for (int start = 0; start != len; start++) {
            char startChar = s.charAt(start);
            if (!isStrWhiteSpaceChar(startChar)) {
                int end = len - 1;
                while (isStrWhiteSpaceChar(s.charAt(end))) {
                    end--;
                }
                if (startChar == '0' && start + 2 <= end) {
                    char radixC = s.charAt(start + 1);
                    int radix = -1;
                    if (radixC == 'x' || radixC == 'X') {
                        radix = 16;
                    } else if (radixC == 'o' || radixC == 'O') {
                        radix = 8;
                    } else if (radixC == 'b' || radixC == 'B') {
                        radix = 2;
                    }
                    if (radix != -1) {
                        try {
                            return new BigInteger(s.substring(start + 2, end + 1), radix);
                        } catch (NumberFormatException e) {
                            throw syntaxErrorById("msg.bigint.bad.form", new Object[0]);
                        }
                    }
                }
                String sub = s.substring(start, end + 1);
                for (int i = sub.length() - 1; i >= 0; i--) {
                    char c = sub.charAt(i);
                    if ((i != 0 || (c != '+' && c != '-')) && ('0' > c || c > '9')) {
                        throw syntaxErrorById("msg.bigint.bad.form", new Object[0]);
                    }
                }
                try {
                    return new BigInteger(sub);
                } catch (NumberFormatException e2) {
                    throw syntaxErrorById("msg.bigint.bad.form", new Object[0]);
                }
            }
        }
        return BigInteger.ZERO;
    }

    public static Number toNumeric(Object val) {
        if (val instanceof Number) {
            return (Number) val;
        }
        return Double.valueOf(toNumber(val));
    }

    public static int toIndex(Object val) {
        if (Undefined.isUndefined(val)) {
            return 0;
        }
        double integerIndex = toInteger(val);
        if (integerIndex < 0.0d) {
            throw rangeError("index out of range");
        }
        double index = Math.min(integerIndex, 9.007199254740991E15d);
        if (integerIndex != index) {
            throw rangeError("index out of range");
        }
        return (int) index;
    }

    public static Object[] padArguments(Object[] args, int count) {
        if (count < args.length) {
            return args;
        }
        Object[] result = new Object[count];
        System.arraycopy(args, 0, result, 0, args.length);
        if (args.length < count) {
            Arrays.fill(result, args.length, count, Undefined.instance);
        }
        return result;
    }

    public static Object[] padAndRestArguments(Context cx, Scriptable scope, Object[] args, int argCount) {
        Object[] restValues;
        Object[] result = new Object[argCount];
        int paramCount = argCount - 1;
        if (args.length < paramCount) {
            System.arraycopy(args, 0, result, 0, args.length);
            Arrays.fill(result, args.length, paramCount, Undefined.instance);
        } else {
            System.arraycopy(args, 0, result, 0, paramCount);
        }
        if (args.length > paramCount) {
            restValues = new Object[args.length - paramCount];
            System.arraycopy(args, paramCount, restValues, 0, restValues.length);
        } else {
            restValues = emptyArgs;
        }
        result[paramCount] = cx.newArray(scope, restValues);
        return result;
    }

    public static String escapeString(String s) {
        return escapeString(s, '\"');
    }

    public static String escapeString(String s, char escapeQuote) {
        int hexSize;
        if (escapeQuote != '\"' && escapeQuote != '\'') {
            Kit.codeBug();
        }
        StringBuilder sb = null;
        int L = s.length();
        for (int i = 0; i != L; i++) {
            int c = s.charAt(i);
            if (32 <= c && c <= 126 && c != escapeQuote && c != 92) {
                if (sb != null) {
                    sb.append((char) c);
                }
            } else {
                if (sb == null) {
                    sb = new StringBuilder(L + 3);
                    sb.append(s);
                    sb.setLength(i);
                }
                int escape = -1;
                switch (c) {
                    case 8:
                        escape = 98;
                        break;
                    case 9:
                        escape = 116;
                        break;
                    case 10:
                        escape = 110;
                        break;
                    case 11:
                        escape = 118;
                        break;
                    case 12:
                        escape = 102;
                        break;
                    case 13:
                        escape = 114;
                        break;
                    case 32:
                        escape = 32;
                        break;
                    case 92:
                        escape = 92;
                        break;
                }
                if (escape >= 0) {
                    sb.append('\\');
                    sb.append((char) escape);
                } else if (c == escapeQuote) {
                    sb.append('\\');
                    sb.append(escapeQuote);
                } else {
                    if (c < 256) {
                        sb.append("\\x");
                        hexSize = 2;
                    } else {
                        sb.append("\\u");
                        hexSize = 4;
                    }
                    for (int shift = (hexSize - 1) * 4; shift >= 0; shift -= 4) {
                        int digit = (c >> shift) & 15;
                        int hc = digit < 10 ? digit + 48 : digit + 87;
                        sb.append((char) hc);
                    }
                }
            }
        }
        return sb == null ? s : sb.toString();
    }

    static boolean isValidIdentifierName(String s, Context cx, boolean isStrict) {
        int L = s.length();
        if (L == 0 || !Character.isJavaIdentifierStart(s.charAt(0))) {
            return false;
        }
        for (int i = 1; i != L; i++) {
            if (!Character.isJavaIdentifierPart(s.charAt(i))) {
                return false;
            }
        }
        return !TokenStream.isKeyword(s, cx.getLanguageVersion(), isStrict);
    }

    public static CharSequence toCharSequence(Object val) {
        if (val instanceof NativeString) {
            return ((NativeString) val).toCharSequence();
        }
        return val instanceof CharSequence ? (CharSequence) val : toString(val);
    }

    public static String toString(Object val) {
        while (val != null) {
            if (Undefined.isUndefined(val)) {
                return "undefined";
            }
            if (val instanceof String) {
                return (String) val;
            }
            if (val instanceof CharSequence) {
                return val.toString();
            }
            if (val instanceof BigInteger) {
                return val.toString();
            }
            if (val instanceof Number) {
                return numberToString(((Number) val).doubleValue(), 10);
            }
            if (val instanceof Symbol) {
                throw typeErrorById("msg.not.a.string", new Object[0]);
            }
            if (val instanceof Scriptable) {
                val = ((Scriptable) val).getDefaultValue(StringClass);
                if ((val instanceof Scriptable) && !isSymbol(val)) {
                    throw errorWithClassName("msg.primitive.expected", val);
                }
            } else {
                return val.toString();
            }
        }
        return "null";
    }

    static String defaultObjectToString(Scriptable obj) {
        return obj == null ? "[object Null]" : Undefined.isUndefined(obj) ? "[object Undefined]" : "[object " + obj.getClassName() + ']';
    }

    public static String toString(Object[] args, int index) {
        return index < args.length ? toString(args[index]) : "undefined";
    }

    public static String toString(double val) {
        return numberToString(val, 10);
    }

    public static String numberToString(double d, int base) {
        if (base < 2 || base > 36) {
            throw Context.reportRuntimeErrorById("msg.bad.radix", Integer.toString(base));
        }
        if (Double.isNaN(d)) {
            return "NaN";
        }
        if (d == Double.POSITIVE_INFINITY) {
            return "Infinity";
        }
        if (d == Double.NEGATIVE_INFINITY) {
            return "-Infinity";
        }
        if (d == 0.0d) {
            return "0";
        }
        if (base != 10) {
            return DToA.JS_dtobasestr(base, d);
        }
        String result = FastDtoa.numberToString(d);
        if (result != null) {
            return result;
        }
        StringBuilder buffer = new StringBuilder();
        DToA.JS_dtostr(buffer, 0, 0, d);
        return buffer.toString();
    }

    public static String bigIntToString(BigInteger n, int base) {
        if (base < 2 || base > 36) {
            throw rangeErrorById("msg.bad.radix", Integer.toString(base));
        }
        return n.toString(base);
    }

    static String uneval(Context cx, Scriptable scope, Object value) {
        if (value == null) {
            return "null";
        }
        if (Undefined.isUndefined(value)) {
            return "undefined";
        }
        if (value instanceof CharSequence) {
            String escaped = escapeString(value.toString());
            StringBuilder sb = new StringBuilder(escaped.length() + 2);
            sb.append('\"');
            sb.append(escaped);
            sb.append('\"');
            return sb.toString();
        }
        if (value instanceof Number) {
            double d = ((Number) value).doubleValue();
            if (d == 0.0d && 1.0d / d < 0.0d) {
                return "-0";
            }
            return toString(d);
        }
        if (value instanceof Boolean) {
            return toString(value);
        }
        if (value instanceof Scriptable) {
            Scriptable obj = (Scriptable) value;
            if (ScriptableObject.hasProperty(obj, "toSource")) {
                Object v = ScriptableObject.getProperty(obj, "toSource");
                if (v instanceof Function) {
                    Function f = (Function) v;
                    return toString(f.call(cx, scope, obj, emptyArgs));
                }
            }
            return toString(value);
        }
        warnAboutNonJSObject(value);
        return value.toString();
    }

    static String defaultObjectToSource(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        boolean toplevel;
        boolean iterating;
        Object value;
        if (cx.iterating == null) {
            toplevel = true;
            iterating = false;
            cx.iterating = new ObjToIntMap(31);
        } else {
            toplevel = false;
            iterating = cx.iterating.has(thisObj);
        }
        StringBuilder result = new StringBuilder(128);
        if (toplevel) {
            result.append("(");
        }
        result.append('{');
        if (!iterating) {
            try {
                cx.iterating.intern(thisObj);
                Object[] ids = thisObj.getIds();
                for (int i = 0; i < ids.length; i++) {
                    Object id = ids[i];
                    if (id instanceof Integer) {
                        int intId = ((Integer) id).intValue();
                        value = thisObj.get(intId, thisObj);
                        if (value != Scriptable.NOT_FOUND) {
                            if (i > 0) {
                                result.append(", ");
                            }
                            result.append(intId);
                            result.append(':');
                            result.append(uneval(cx, scope, value));
                        }
                    } else {
                        String strId = (String) id;
                        value = thisObj.get(strId, thisObj);
                        if (value != Scriptable.NOT_FOUND) {
                            if (i > 0) {
                                result.append(", ");
                            }
                            if (isValidIdentifierName(strId, cx, cx.isStrictMode())) {
                                result.append(strId);
                            } else {
                                result.append('\'');
                                result.append(escapeString(strId, '\''));
                                result.append('\'');
                            }
                            result.append(':');
                            result.append(uneval(cx, scope, value));
                        }
                    }
                }
            } finally {
                if (toplevel) {
                    cx.iterating = null;
                }
            }
        }
        result.append('}');
        if (toplevel) {
            result.append(')');
        }
        return result.toString();
    }

    public static Scriptable toObject(Scriptable scope, Object val) {
        if (val instanceof Scriptable) {
            return (Scriptable) val;
        }
        return toObject(Context.getContext(), scope, val);
    }

    @Deprecated
    public static Scriptable toObjectOrNull(Context cx, Object obj) {
        if (obj instanceof Scriptable) {
            return (Scriptable) obj;
        }
        if (obj != null && !Undefined.isUndefined(obj)) {
            return toObject(cx, getTopCallScope(cx), obj);
        }
        return null;
    }

    public static Scriptable toObjectOrNull(Context cx, Object obj, Scriptable scope) {
        if (obj instanceof Scriptable) {
            return (Scriptable) obj;
        }
        if (obj != null && !Undefined.isUndefined(obj)) {
            return toObject(cx, scope, obj);
        }
        return null;
    }

    @Deprecated
    public static Scriptable toObject(Scriptable scope, Object val, Class<?> staticClass) {
        if (val instanceof Scriptable) {
            return (Scriptable) val;
        }
        return toObject(Context.getContext(), scope, val);
    }

    public static Scriptable toObject(Context cx, Scriptable scope, Object val) {
        if (val == null) {
            throw typeErrorById("msg.null.to.object", new Object[0]);
        }
        if (Undefined.isUndefined(val)) {
            throw typeErrorById("msg.undef.to.object", new Object[0]);
        }
        if (isSymbol(val)) {
            if (val instanceof SymbolKey) {
                NativeSymbol result = new NativeSymbol((SymbolKey) val);
                setBuiltinProtoAndParent(result, scope, TopLevel.Builtins.Symbol);
                return result;
            }
            NativeSymbol result2 = new NativeSymbol((NativeSymbol) val);
            setBuiltinProtoAndParent(result2, scope, TopLevel.Builtins.Symbol);
            return result2;
        }
        if (val instanceof Scriptable) {
            return (Scriptable) val;
        }
        if (val instanceof CharSequence) {
            NativeString result3 = new NativeString((CharSequence) val);
            setBuiltinProtoAndParent(result3, scope, TopLevel.Builtins.String);
            return result3;
        }
        if (cx.getLanguageVersion() >= 200 && (val instanceof BigInteger)) {
            NativeBigInt result4 = new NativeBigInt((BigInteger) val);
            setBuiltinProtoAndParent(result4, scope, TopLevel.Builtins.BigInt);
            return result4;
        }
        if (val instanceof Number) {
            NativeNumber result5 = new NativeNumber(((Number) val).doubleValue());
            setBuiltinProtoAndParent(result5, scope, TopLevel.Builtins.Number);
            return result5;
        }
        if (val instanceof Boolean) {
            NativeBoolean result6 = new NativeBoolean(((Boolean) val).booleanValue());
            setBuiltinProtoAndParent(result6, scope, TopLevel.Builtins.Boolean);
            return result6;
        }
        Object wrapped = cx.getWrapFactory().wrap(cx, scope, val, null);
        if (wrapped instanceof Scriptable) {
            return (Scriptable) wrapped;
        }
        throw errorWithClassName("msg.invalid.type", val);
    }

    @Deprecated
    public static Scriptable toObject(Context cx, Scriptable scope, Object val, Class<?> staticClass) {
        return toObject(cx, scope, val);
    }

    @Deprecated
    public static Object call(Context cx, Object fun, Object thisArg, Object[] args, Scriptable scope) {
        if (!(fun instanceof Function)) {
            throw notFunctionError(toString(fun));
        }
        Function function = (Function) fun;
        Scriptable thisObj = toObjectOrNull(cx, thisArg, scope);
        if (thisObj == null) {
            throw undefCallError(null, "function");
        }
        return function.call(cx, scope, thisObj, args);
    }

    public static Scriptable newObject(Context cx, Scriptable scope, String constructorName, Object[] args) {
        Scriptable scope2 = ScriptableObject.getTopLevelScope(scope);
        Function ctor = getExistingCtor(cx, scope2, constructorName);
        if (args == null) {
            args = emptyArgs;
        }
        return ctor.construct(cx, scope2, args);
    }

    public static Scriptable newBuiltinObject(Context cx, Scriptable scope, TopLevel.Builtins type, Object[] args) {
        Scriptable scope2 = ScriptableObject.getTopLevelScope(scope);
        Function ctor = TopLevel.getBuiltinCtor(cx, scope2, type);
        if (args == null) {
            args = emptyArgs;
        }
        return ctor.construct(cx, scope2, args);
    }

    static Scriptable newNativeError(Context cx, Scriptable scope, TopLevel.NativeErrors type, Object[] args) {
        Scriptable scope2 = ScriptableObject.getTopLevelScope(scope);
        Function ctor = TopLevel.getNativeErrorCtor(cx, scope2, type);
        if (args == null) {
            args = emptyArgs;
        }
        return ctor.construct(cx, scope2, args);
    }

    public static double toInteger(Object val) {
        return toInteger(toNumber(val));
    }

    public static double toInteger(double d) {
        if (Double.isNaN(d)) {
            return 0.0d;
        }
        if (d == 0.0d || Double.isInfinite(d)) {
            return d;
        }
        return d > 0.0d ? Math.floor(d) : Math.ceil(d);
    }

    public static double toInteger(Object[] args, int index) {
        if (index < args.length) {
            return toInteger(args[index]);
        }
        return 0.0d;
    }

    public static long toLength(Object[] args, int index) {
        double len = toInteger(args, index);
        if (len <= 0.0d) {
            return 0L;
        }
        return (long) Math.min(len, 9.007199254740991E15d);
    }

    public static int toInt32(Object val) {
        return val instanceof Integer ? ((Integer) val).intValue() : toInt32(toNumber(val));
    }

    public static int toInt32(Object[] args, int index) {
        if (index < args.length) {
            return toInt32(args[index]);
        }
        return 0;
    }

    public static int toInt32(double d) {
        return DoubleConversion.doubleToInt32(d);
    }

    public static long toUint32(double d) {
        return DoubleConversion.doubleToInt32(d) & 4294967295L;
    }

    public static long toUint32(Object val) {
        return toUint32(toNumber(val));
    }

    public static char toUint16(Object val) {
        double d = toNumber(val);
        return (char) DoubleConversion.doubleToInt32(d);
    }

    public static Optional<Double> canonicalNumericIndexString(String arg) {
        if ("-0".equals(arg)) {
            return Optional.of(Double.valueOf(Double.NEGATIVE_INFINITY));
        }
        double num = toNumber(arg);
        if (Double.isNaN(num)) {
            return Optional.empty();
        }
        String numStr = toString(num);
        if (numStr.equals(arg)) {
            return Optional.of(Double.valueOf(num));
        }
        return Optional.empty();
    }

    public static Object setDefaultNamespace(Object namespace, Context cx) {
        Scriptable scope = cx.currentActivationCall;
        if (scope == null) {
            scope = getTopCallScope(cx);
        }
        XMLLib xmlLib = currentXMLLib(cx);
        Object ns = xmlLib.toDefaultXmlNamespace(cx, namespace);
        if (!scope.has(DEFAULT_NS_TAG, scope)) {
            ScriptableObject.defineProperty(scope, DEFAULT_NS_TAG, ns, 6);
        } else {
            scope.put(DEFAULT_NS_TAG, scope, ns);
        }
        return Undefined.instance;
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0023, code lost:
    
        return r2;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.Object searchDefaultNamespace(org.mozilla.javascript.Context r4) {
        /*
            org.mozilla.javascript.NativeCall r0 = r4.currentActivationCall
            if (r0 != 0) goto L8
            org.mozilla.javascript.Scriptable r0 = getTopCallScope(r4)
        L8:
            org.mozilla.javascript.Scriptable r1 = r0.getParentScope()
            java.lang.String r2 = "__default_namespace__"
            if (r1 != 0) goto L1a
            java.lang.Object r2 = org.mozilla.javascript.ScriptableObject.getProperty(r0, r2)
            java.lang.Object r3 = org.mozilla.javascript.Scriptable.NOT_FOUND
            if (r2 != r3) goto L23
            r3 = 0
            return r3
        L1a:
            java.lang.Object r2 = r0.get(r2, r0)
            java.lang.Object r3 = org.mozilla.javascript.Scriptable.NOT_FOUND
            if (r2 == r3) goto L24
        L23:
            return r2
        L24:
            r0 = r1
            goto L8
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.ScriptRuntime.searchDefaultNamespace(org.mozilla.javascript.Context):java.lang.Object");
    }

    public static Object getTopLevelProp(Scriptable scope, String id) {
        return ScriptableObject.getProperty(ScriptableObject.getTopLevelScope(scope), id);
    }

    static Function getExistingCtor(Context cx, Scriptable scope, String constructorName) {
        Object ctorVal = ScriptableObject.getProperty(scope, constructorName);
        if (ctorVal instanceof Function) {
            return (Function) ctorVal;
        }
        if (ctorVal == Scriptable.NOT_FOUND) {
            throw Context.reportRuntimeErrorById("msg.ctor.not.found", constructorName);
        }
        throw Context.reportRuntimeErrorById("msg.not.ctor", constructorName);
    }

    /* JADX WARN: Code restructure failed: missing block: B:34:0x005c, code lost:
    
        if (r6 <= (r5 ? 8 : 7)) goto L34;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static long indexFromString(java.lang.String r12) {
        /*
            r0 = 10
            int r1 = r12.length()
            r2 = -1
            if (r1 <= 0) goto L6b
            r4 = 0
            r5 = 0
            r6 = 0
            char r6 = r12.charAt(r6)
            r7 = 45
            r8 = 48
            r9 = 1
            if (r6 != r7) goto L23
            if (r1 <= r9) goto L23
            char r6 = r12.charAt(r9)
            if (r6 != r8) goto L21
            return r2
        L21:
            r4 = 1
            r5 = 1
        L23:
            int r6 = r6 + (-48)
            if (r6 < 0) goto L6b
            r7 = 9
            if (r6 > r7) goto L6b
            if (r5 == 0) goto L30
            r10 = 11
            goto L32
        L30:
            r10 = 10
        L32:
            if (r1 > r10) goto L6b
            int r10 = -r6
            r11 = 0
            int r4 = r4 + r9
            if (r10 == 0) goto L4d
        L39:
            if (r4 == r1) goto L4d
            char r9 = r12.charAt(r4)
            int r9 = r9 - r8
            r6 = r9
            if (r9 < 0) goto L4d
            if (r6 > r7) goto L4d
            r11 = r10
            int r9 = r10 * 10
            int r10 = r9 - r6
            int r4 = r4 + 1
            goto L39
        L4d:
            if (r4 != r1) goto L6b
            r7 = -214748364(0xfffffffff3333334, float:-1.4197688E31)
            if (r11 > r7) goto L5e
            if (r11 != r7) goto L6b
            if (r5 == 0) goto L5b
            r7 = 8
            goto L5c
        L5b:
            r7 = 7
        L5c:
            if (r6 > r7) goto L6b
        L5e:
            if (r5 == 0) goto L62
            r2 = r10
            goto L63
        L62:
            int r2 = -r10
        L63:
            long r2 = (long) r2
            r7 = 4294967295(0xffffffff, double:2.1219957905E-314)
            long r2 = r2 & r7
            return r2
        L6b:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.ScriptRuntime.indexFromString(java.lang.String):long");
    }

    public static long testUint32String(String str) {
        int len = str.length();
        if (1 <= len && len <= 10) {
            int c = str.charAt(0) - 48;
            if (c == 0) {
                if (len != 1) {
                    return -1L;
                }
                return 0L;
            }
            if (1 <= c && c <= 9) {
                long v = c;
                for (int i = 1; i != len; i++) {
                    int c2 = str.charAt(i) - '0';
                    if (c2 < 0 || c2 > 9) {
                        return -1L;
                    }
                    v = (10 * v) + c2;
                }
                if ((v >>> 32) == 0) {
                    return v;
                }
            }
        }
        return -1L;
    }

    static Object getIndexObject(String s) {
        long indexTest = indexFromString(s);
        if (indexTest >= 0 && indexTest <= 2147483647L) {
            return Integer.valueOf((int) indexTest);
        }
        return s;
    }

    static Object getIndexObject(double d) {
        int i = (int) d;
        if (i == d) {
            return Integer.valueOf(i);
        }
        return toString(d);
    }

    public static final class StringIdOrIndex {
        final int index;
        final String stringId;

        StringIdOrIndex(String stringId) {
            this.stringId = stringId;
            this.index = -1;
        }

        StringIdOrIndex(int index) {
            this.stringId = null;
            this.index = index;
        }

        public String getStringId() {
            return this.stringId;
        }

        public int getIndex() {
            return this.index;
        }
    }

    public static StringIdOrIndex toStringIdOrIndex(Object id) {
        String s;
        if (id instanceof Number) {
            double d = ((Number) id).doubleValue();
            if (d < 0.0d) {
                return new StringIdOrIndex(toString(id));
            }
            int index = (int) d;
            if (index == d) {
                return new StringIdOrIndex(index);
            }
            return new StringIdOrIndex(toString(id));
        }
        if (id instanceof String) {
            s = (String) id;
        } else {
            s = toString(id);
        }
        long indexTest = indexFromString(s);
        if (indexTest >= 0 && indexTest <= 2147483647L) {
            return new StringIdOrIndex((int) indexTest);
        }
        return new StringIdOrIndex(s);
    }

    @Deprecated
    public static Object getObjectElem(Object obj, Object elem, Context cx) {
        return getObjectElem(obj, elem, cx, getTopCallScope(cx));
    }

    public static Object getObjectElem(Object obj, Object elem, Context cx, Scriptable scope) {
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            throw undefReadError(obj, elem);
        }
        return getObjectElem(sobj, elem, cx);
    }

    public static Object getObjectElem(Scriptable obj, Object elem, Context cx) {
        Object result;
        if (obj instanceof XMLObject) {
            result = ((XMLObject) obj).get(cx, elem);
        } else if (isSymbol(elem)) {
            result = ScriptableObject.getProperty(obj, (Symbol) elem);
        } else {
            StringIdOrIndex s = toStringIdOrIndex(elem);
            if (s.stringId == null) {
                int index = s.index;
                Object result2 = ScriptableObject.getProperty(obj, index);
                result = result2;
            } else {
                result = ScriptableObject.getProperty(obj, s.stringId);
            }
        }
        if (result == Scriptable.NOT_FOUND) {
            Object result3 = Undefined.instance;
            return result3;
        }
        return result;
    }

    @Deprecated
    public static Object getObjectProp(Object obj, String property, Context cx) {
        return getObjectProp(obj, property, cx, getTopCallScope(cx));
    }

    public static Object getObjectProp(Object obj, String property, Context cx, Scriptable scope) {
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            throw undefReadError(obj, property);
        }
        return getObjectProp(sobj, property, cx);
    }

    public static Object getObjectProp(Scriptable obj, String property, Context cx) {
        Object result = ScriptableObject.getProperty(obj, property);
        if (result == Scriptable.NOT_FOUND) {
            if (cx.hasFeature(11)) {
                Context.reportWarning(getMessageById("msg.ref.undefined.prop", property));
            }
            return Undefined.instance;
        }
        return result;
    }

    @Deprecated
    public static Object getObjectPropNoWarn(Object obj, String property, Context cx) {
        return getObjectPropNoWarn(obj, property, cx, getTopCallScope(cx));
    }

    public static Object getObjectPropNoWarn(Object obj, String property, Context cx, Scriptable scope) {
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            throw undefReadError(obj, property);
        }
        Object result = ScriptableObject.getProperty(sobj, property);
        if (result == Scriptable.NOT_FOUND) {
            return Undefined.instance;
        }
        return result;
    }

    @Deprecated
    public static Object getObjectIndex(Object obj, double dblIndex, Context cx) {
        return getObjectIndex(obj, dblIndex, cx, getTopCallScope(cx));
    }

    public static Object getObjectIndex(Object obj, double dblIndex, Context cx, Scriptable scope) {
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            throw undefReadError(obj, toString(dblIndex));
        }
        int index = (int) dblIndex;
        if (index == dblIndex && index >= 0) {
            return getObjectIndex(sobj, index, cx);
        }
        String s = toString(dblIndex);
        return getObjectProp(sobj, s, cx);
    }

    public static Object getObjectIndex(Scriptable obj, int index, Context cx) {
        Object result = ScriptableObject.getProperty(obj, index);
        if (result == Scriptable.NOT_FOUND) {
            return Undefined.instance;
        }
        return result;
    }

    @Deprecated
    public static Object setObjectElem(Object obj, Object elem, Object value, Context cx) {
        return setObjectElem(obj, elem, value, cx, getTopCallScope(cx));
    }

    public static Object setObjectElem(Object obj, Object elem, Object value, Context cx, Scriptable scope) {
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            throw undefWriteError(obj, elem, value);
        }
        return setObjectElem(sobj, elem, value, cx);
    }

    public static Object setObjectElem(Scriptable obj, Object elem, Object value, Context cx) {
        if (obj instanceof XMLObject) {
            ((XMLObject) obj).put(cx, elem, value);
        } else if (isSymbol(elem)) {
            ScriptableObject.putProperty(obj, (Symbol) elem, value);
        } else {
            StringIdOrIndex s = toStringIdOrIndex(elem);
            if (s.stringId == null) {
                ScriptableObject.putProperty(obj, s.index, value);
            } else {
                ScriptableObject.putProperty(obj, s.stringId, value);
            }
        }
        return value;
    }

    @Deprecated
    public static Object setObjectProp(Object obj, String property, Object value, Context cx) {
        return setObjectProp(obj, property, value, cx, getTopCallScope(cx));
    }

    public static Object setObjectProp(Object obj, String property, Object value, Context cx, Scriptable scope) {
        if (!(obj instanceof Scriptable) && cx.isStrictMode() && cx.getLanguageVersion() >= 180) {
            throw undefWriteError(obj, property, value);
        }
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            throw undefWriteError(obj, property, value);
        }
        return setObjectProp(sobj, property, value, cx);
    }

    public static Object setObjectProp(Scriptable obj, String property, Object value, Context cx) {
        ScriptableObject.putProperty(obj, property, value);
        return value;
    }

    @Deprecated
    public static Object setObjectIndex(Object obj, double dblIndex, Object value, Context cx) {
        return setObjectIndex(obj, dblIndex, value, cx, getTopCallScope(cx));
    }

    public static Object setObjectIndex(Object obj, double dblIndex, Object value, Context cx, Scriptable scope) {
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            throw undefWriteError(obj, String.valueOf(dblIndex), value);
        }
        int index = (int) dblIndex;
        if (index == dblIndex && index >= 0) {
            return setObjectIndex(sobj, index, value, cx);
        }
        String s = toString(dblIndex);
        return setObjectProp(sobj, s, value, cx);
    }

    public static Object setObjectIndex(Scriptable obj, int index, Object value, Context cx) {
        ScriptableObject.putProperty(obj, index, value);
        return value;
    }

    public static boolean deleteObjectElem(Scriptable target, Object elem, Context cx) {
        if (isSymbol(elem)) {
            SymbolScriptable so = ScriptableObject.ensureSymbolScriptable(target);
            so.delete((Symbol) elem);
            return !so.has(r1, target);
        }
        StringIdOrIndex s = toStringIdOrIndex(elem);
        if (s.stringId == null) {
            target.delete(s.index);
            return !target.has(s.index, target);
        }
        target.delete(s.stringId);
        return !target.has(s.stringId, target);
    }

    public static boolean hasObjectElem(Scriptable target, Object elem, Context cx) {
        if (isSymbol(elem)) {
            boolean result = ScriptableObject.hasProperty(target, (Symbol) elem);
            return result;
        }
        StringIdOrIndex s = toStringIdOrIndex(elem);
        if (s.stringId == null) {
            boolean result2 = ScriptableObject.hasProperty(target, s.index);
            return result2;
        }
        boolean result3 = ScriptableObject.hasProperty(target, s.stringId);
        return result3;
    }

    public static Object refGet(Ref ref, Context cx) {
        return ref.get(cx);
    }

    @Deprecated
    public static Object refSet(Ref ref, Object value, Context cx) {
        return refSet(ref, value, cx, getTopCallScope(cx));
    }

    public static Object refSet(Ref ref, Object value, Context cx, Scriptable scope) {
        return ref.set(cx, scope, value);
    }

    public static Object refDel(Ref ref, Context cx) {
        return wrapBoolean(ref.delete(cx));
    }

    static boolean isSpecialProperty(String s) {
        return s.equals("__proto__") || s.equals("__parent__");
    }

    @Deprecated
    public static Ref specialRef(Object obj, String specialProperty, Context cx) {
        return specialRef(obj, specialProperty, cx, getTopCallScope(cx));
    }

    public static Ref specialRef(Object obj, String specialProperty, Context cx, Scriptable scope) {
        return SpecialRef.createSpecial(cx, scope, obj, specialProperty);
    }

    @Deprecated
    public static Object delete(Object obj, Object id, Context cx) {
        return delete(obj, id, cx, false);
    }

    @Deprecated
    public static Object delete(Object obj, Object id, Context cx, boolean isName) {
        return delete(obj, id, cx, getTopCallScope(cx), isName);
    }

    public static Object delete(Object obj, Object id, Context cx, Scriptable scope, boolean isName) {
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            if (isName) {
                return Boolean.TRUE;
            }
            throw undefDeleteError(obj, id);
        }
        boolean result = deleteObjectElem(sobj, id, cx);
        return wrapBoolean(result);
    }

    public static Object name(Context cx, Scriptable scope, String name) {
        Scriptable parent = scope.getParentScope();
        if (parent == null) {
            Object result = topScopeName(cx, scope, name);
            if (result == Scriptable.NOT_FOUND) {
                throw notFoundError(scope, name);
            }
            return result;
        }
        return nameOrFunction(cx, scope, parent, name, false);
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0050 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:30:? A[LOOP:0: B:2:0x0002->B:30:?, LOOP_END, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.Object nameOrFunction(org.mozilla.javascript.Context r5, org.mozilla.javascript.Scriptable r6, org.mozilla.javascript.Scriptable r7, java.lang.String r8, boolean r9) {
        /*
            r0 = r6
            r1 = 0
        L2:
            boolean r2 = r6 instanceof org.mozilla.javascript.NativeWith
            if (r2 == 0) goto L2c
            org.mozilla.javascript.Scriptable r2 = r6.getPrototype()
            boolean r3 = r2 instanceof org.mozilla.javascript.xml.XMLObject
            if (r3 == 0) goto L21
            r3 = r2
            org.mozilla.javascript.xml.XMLObject r3 = (org.mozilla.javascript.xml.XMLObject) r3
            boolean r4 = r3.has(r8, r3)
            if (r4 == 0) goto L1d
            r0 = r3
            java.lang.Object r4 = r3.get(r8, r3)
            goto L6a
        L1d:
            if (r1 != 0) goto L20
            r1 = r3
        L20:
            goto L2b
        L21:
            java.lang.Object r4 = org.mozilla.javascript.ScriptableObject.getProperty(r2, r8)
            java.lang.Object r3 = org.mozilla.javascript.Scriptable.NOT_FOUND
            if (r4 == r3) goto L2b
            r0 = r2
            goto L6a
        L2b:
            goto L49
        L2c:
            boolean r2 = r6 instanceof org.mozilla.javascript.NativeCall
            if (r2 == 0) goto L3f
            java.lang.Object r4 = r6.get(r8, r6)
            java.lang.Object r2 = org.mozilla.javascript.Scriptable.NOT_FOUND
            if (r4 == r2) goto L49
            if (r9 == 0) goto L6a
            org.mozilla.javascript.Scriptable r0 = org.mozilla.javascript.ScriptableObject.getTopLevelScope(r7)
            goto L6a
        L3f:
            java.lang.Object r4 = org.mozilla.javascript.ScriptableObject.getProperty(r6, r8)
            java.lang.Object r2 = org.mozilla.javascript.Scriptable.NOT_FOUND
            if (r4 == r2) goto L49
            r0 = r6
            goto L6a
        L49:
            r6 = r7
            org.mozilla.javascript.Scriptable r7 = r7.getParentScope()
            if (r7 != 0) goto L2
            java.lang.Object r2 = topScopeName(r5, r6, r8)
            java.lang.Object r3 = org.mozilla.javascript.Scriptable.NOT_FOUND
            if (r2 != r3) goto L67
            if (r1 == 0) goto L62
            if (r9 != 0) goto L62
            java.lang.Object r2 = r1.get(r8, r1)
            r4 = r2
            goto L68
        L62:
            java.lang.RuntimeException r3 = notFoundError(r6, r8)
            throw r3
        L67:
            r4 = r2
        L68:
            r0 = r6
        L6a:
            if (r9 == 0) goto L79
            boolean r2 = r4 instanceof org.mozilla.javascript.Callable
            if (r2 == 0) goto L74
            storeScriptable(r5, r0)
            goto L79
        L74:
            java.lang.RuntimeException r2 = notFunctionError(r4, r8)
            throw r2
        L79:
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.ScriptRuntime.nameOrFunction(org.mozilla.javascript.Context, org.mozilla.javascript.Scriptable, org.mozilla.javascript.Scriptable, java.lang.String, boolean):java.lang.Object");
    }

    private static Object topScopeName(Context cx, Scriptable scope, String name) {
        if (cx.useDynamicScope) {
            scope = checkDynamicScope(cx.topCallScope, scope);
        }
        return ScriptableObject.getProperty(scope, name);
    }

    public static Scriptable bind(Context cx, Scriptable scope, String id) {
        Scriptable withObj = null;
        Scriptable parent = scope.getParentScope();
        if (parent != null) {
            Scriptable firstXMLObject = null;
            while (true) {
                if (scope instanceof NativeWith) {
                    Scriptable withObj2 = scope.getPrototype();
                    if (withObj2 instanceof XMLObject) {
                        XMLObject xmlObject = (XMLObject) withObj2;
                        if (xmlObject.has(cx, id)) {
                            return xmlObject;
                        }
                        if (firstXMLObject == null) {
                            firstXMLObject = xmlObject;
                        }
                    } else if (ScriptableObject.hasProperty(withObj2, id)) {
                        return withObj2;
                    }
                    scope = parent;
                    parent = parent.getParentScope();
                    if (parent == null) {
                        withObj = firstXMLObject;
                        break;
                    }
                } else {
                    while (!ScriptableObject.hasProperty(scope, id)) {
                        scope = parent;
                        parent = parent.getParentScope();
                        if (parent == null) {
                            withObj = firstXMLObject;
                        }
                    }
                    return scope;
                }
            }
        }
        if (cx.useDynamicScope) {
            scope = checkDynamicScope(cx.topCallScope, scope);
        }
        if (ScriptableObject.hasProperty(scope, id)) {
            return scope;
        }
        return withObj;
    }

    public static Object setName(Scriptable bound, Object value, Context cx, Scriptable scope, String id) {
        if (bound != null) {
            ScriptableObject.putProperty(bound, id, value);
        } else {
            if (cx.hasFeature(11) || cx.hasFeature(8)) {
                Context.reportWarning(getMessageById("msg.assn.create.strict", id));
            }
            Scriptable bound2 = ScriptableObject.getTopLevelScope(scope);
            if (cx.useDynamicScope) {
                bound2 = checkDynamicScope(cx.topCallScope, bound2);
            }
            bound2.put(id, bound2, value);
        }
        return value;
    }

    public static Object strictSetName(Scriptable bound, Object value, Context cx, Scriptable scope, String id) {
        if (bound != null) {
            ScriptableObject.putProperty(bound, id, value);
            return value;
        }
        String msg = "Assignment to undefined \"" + id + "\" in strict mode";
        throw constructError("ReferenceError", msg);
    }

    public static Object setConst(Scriptable bound, Object value, Context cx, String id) {
        if (bound instanceof XMLObject) {
            bound.put(id, bound, value);
        } else {
            ScriptableObject.putConstProperty(bound, id, value);
        }
        return value;
    }

    private static class IdEnumeration implements Serializable {
        private static final long serialVersionUID = 1;
        Object currentId;
        boolean enumNumbers;
        int enumType;
        Object[] ids;
        int index;
        Scriptable iterator;
        Scriptable obj;
        ObjToIntMap used;

        private IdEnumeration() {
        }
    }

    public static Scriptable toIterator(Context cx, Scriptable scope, Scriptable obj, boolean keyOnly) {
        if (ScriptableObject.hasProperty(obj, NativeIterator.ITERATOR_PROPERTY_NAME)) {
            Object v = ScriptableObject.getProperty(obj, NativeIterator.ITERATOR_PROPERTY_NAME);
            if (!(v instanceof Callable)) {
                throw typeErrorById("msg.invalid.iterator", new Object[0]);
            }
            Callable f = (Callable) v;
            Object[] args = {keyOnly ? Boolean.TRUE : Boolean.FALSE};
            Object v2 = f.call(cx, scope, obj, args);
            if (!(v2 instanceof Scriptable)) {
                throw typeErrorById("msg.iterator.primitive", new Object[0]);
            }
            return (Scriptable) v2;
        }
        return null;
    }

    @Deprecated
    public static Object enumInit(Object obj, Context context, boolean z) {
        return enumInit(obj, context, z ? 1 : 0);
    }

    @Deprecated
    public static Object enumInit(Object value, Context cx, int enumType) {
        return enumInit(value, cx, getTopCallScope(cx), enumType);
    }

    public static Object enumInit(Object value, Context cx, Scriptable scope, int enumType) {
        IdEnumeration x = new IdEnumeration();
        x.obj = toObjectOrNull(cx, value, scope);
        if (enumType == 6) {
            x.enumType = enumType;
            x.iterator = null;
            return enumInitInOrder(cx, x);
        }
        if (x.obj == null) {
            return x;
        }
        x.enumType = enumType;
        x.iterator = null;
        if (enumType != 3 && enumType != 4 && enumType != 5) {
            x.iterator = toIterator(cx, x.obj.getParentScope(), x.obj, enumType == 0);
        }
        if (x.iterator == null) {
            enumChangeObject(x);
        }
        return x;
    }

    private static Object enumInitInOrder(Context cx, IdEnumeration x) {
        if (!(x.obj instanceof SymbolScriptable) || !ScriptableObject.hasProperty(x.obj, SymbolKey.ITERATOR)) {
            throw typeErrorById("msg.not.iterable", toString(x.obj));
        }
        Object iterator = ScriptableObject.getProperty(x.obj, SymbolKey.ITERATOR);
        if (!(iterator instanceof Callable)) {
            throw typeErrorById("msg.not.iterable", toString(x.obj));
        }
        Callable f = (Callable) iterator;
        Scriptable scope = x.obj.getParentScope();
        Object[] args = new Object[0];
        Object v = f.call(cx, scope, x.obj, args);
        if (!(v instanceof Scriptable)) {
            throw typeErrorById("msg.not.iterable", toString(x.obj));
        }
        x.iterator = (Scriptable) v;
        return x;
    }

    public static void setEnumNumbers(Object enumObj, boolean enumNumbers) {
        ((IdEnumeration) enumObj).enumNumbers = enumNumbers;
    }

    @Deprecated
    public static Boolean enumNext(Object enumObj) {
        return enumNext(enumObj, Context.getContext());
    }

    public static Boolean enumNext(Object enumObj, Context cx) {
        IdEnumeration x = (IdEnumeration) enumObj;
        if (x.iterator != null) {
            if (x.enumType == 6) {
                return enumNextInOrder(x, cx);
            }
            Object v = ScriptableObject.getProperty(x.iterator, ES6Iterator.NEXT_METHOD);
            if (!(v instanceof Callable)) {
                return Boolean.FALSE;
            }
            Callable f = (Callable) v;
            try {
                x.currentId = f.call(cx, x.iterator.getParentScope(), x.iterator, emptyArgs);
                return Boolean.TRUE;
            } catch (JavaScriptException e) {
                if (e.getValue() instanceof NativeIterator.StopIteration) {
                    return Boolean.FALSE;
                }
                throw e;
            }
        }
        while (x.obj != null) {
            if (x.index == x.ids.length) {
                x.obj = x.obj.getPrototype();
                enumChangeObject(x);
            } else {
                Object[] objArr = x.ids;
                int i = x.index;
                x.index = i + 1;
                Object id = objArr[i];
                if (x.used == null || !x.used.has(id)) {
                    if (id instanceof Symbol) {
                        continue;
                    } else if (id instanceof String) {
                        String strId = (String) id;
                        if (x.obj.has(strId, x.obj)) {
                            x.currentId = strId;
                            return Boolean.TRUE;
                        }
                    } else {
                        int intId = ((Number) id).intValue();
                        if (x.obj.has(intId, x.obj)) {
                            x.currentId = x.enumNumbers ? Integer.valueOf(intId) : String.valueOf(intId);
                            return Boolean.TRUE;
                        }
                    }
                }
            }
        }
        return Boolean.FALSE;
    }

    private static Boolean enumNextInOrder(IdEnumeration enumObj, Context cx) {
        Object v = ScriptableObject.getProperty(enumObj.iterator, ES6Iterator.NEXT_METHOD);
        if (!(v instanceof Callable)) {
            throw notFunctionError(enumObj.iterator, ES6Iterator.NEXT_METHOD);
        }
        Callable f = (Callable) v;
        Scriptable scope = enumObj.iterator.getParentScope();
        Object r = f.call(cx, scope, enumObj.iterator, emptyArgs);
        Scriptable iteratorResult = toObject(cx, scope, r);
        Object done = ScriptableObject.getProperty(iteratorResult, ES6Iterator.DONE_PROPERTY);
        if (done != Scriptable.NOT_FOUND && toBoolean(done)) {
            return Boolean.FALSE;
        }
        enumObj.currentId = ScriptableObject.getProperty(iteratorResult, ES6Iterator.VALUE_PROPERTY);
        return Boolean.TRUE;
    }

    public static Object enumId(Object enumObj, Context cx) {
        IdEnumeration x = (IdEnumeration) enumObj;
        if (x.iterator != null) {
            return x.currentId;
        }
        switch (x.enumType) {
            case 0:
            case 3:
                return x.currentId;
            case 1:
            case 4:
                return enumValue(enumObj, cx);
            case 2:
            case 5:
                Object[] elements = {x.currentId, enumValue(enumObj, cx)};
                return cx.newArray(ScriptableObject.getTopLevelScope(x.obj), elements);
            default:
                throw Kit.codeBug();
        }
    }

    public static Object enumValue(Object enumObj, Context cx) {
        IdEnumeration x = (IdEnumeration) enumObj;
        if (isSymbol(x.currentId)) {
            SymbolScriptable so = ScriptableObject.ensureSymbolScriptable(x.obj);
            Object result = so.get((Symbol) x.currentId, x.obj);
            return result;
        }
        Object result2 = x.currentId;
        StringIdOrIndex s = toStringIdOrIndex(result2);
        if (s.stringId == null) {
            Object result3 = x.obj.get(s.index, x.obj);
            return result3;
        }
        Object result4 = x.obj.get(s.stringId, x.obj);
        return result4;
    }

    private static void enumChangeObject(IdEnumeration x) {
        Object[] ids = null;
        while (x.obj != null) {
            ids = x.obj.getIds();
            if (ids.length != 0) {
                break;
            } else {
                x.obj = x.obj.getPrototype();
            }
        }
        if (x.obj != null && x.ids != null) {
            Object[] previous = x.ids;
            int L = previous.length;
            if (x.used == null) {
                x.used = new ObjToIntMap(L);
            }
            for (int i = 0; i != L; i++) {
                x.used.intern(previous[i]);
            }
        }
        x.ids = ids;
        x.index = 0;
    }

    public static boolean loadFromIterable(Context cx, Scriptable scope, Object arg1, BiConsumer<Object, Object> setter) {
        if (arg1 == null || Undefined.isUndefined(arg1)) {
            return false;
        }
        Object ito = callIterator(arg1, cx, scope);
        if (Undefined.isUndefined(ito)) {
            return false;
        }
        IteratorLikeIterable it = new IteratorLikeIterable(cx, scope, ito);
        try {
            Iterator<Object> it2 = it.iterator();
            while (it2.hasNext()) {
                Object val = it2.next();
                Scriptable sVal = ScriptableObject.ensureScriptable(val);
                if (sVal instanceof Symbol) {
                    throw typeErrorById("msg.arg.not.object", typeof(sVal));
                }
                Object finalKey = sVal.get(0, sVal);
                if (finalKey == Scriptable.NOT_FOUND) {
                    finalKey = Undefined.instance;
                }
                Object finalVal = sVal.get(1, sVal);
                if (finalVal == Scriptable.NOT_FOUND) {
                    finalVal = Undefined.instance;
                }
                setter.accept(finalKey, finalVal);
            }
            it.close();
            return true;
        } finally {
        }
    }

    public static Callable getNameFunctionAndThis(String name, Context cx, Scriptable scope) {
        Scriptable parent = scope.getParentScope();
        if (parent == null) {
            Object result = topScopeName(cx, scope, name);
            if (!(result instanceof Callable)) {
                if (result == Scriptable.NOT_FOUND) {
                    throw notFoundError(scope, name);
                }
                throw notFunctionError(result, name);
            }
            storeScriptable(cx, scope);
            return (Callable) result;
        }
        return (Callable) nameOrFunction(cx, scope, parent, name, true);
    }

    @Deprecated
    public static Callable getElemFunctionAndThis(Object obj, Object elem, Context cx) {
        return getElemFunctionAndThis(obj, elem, cx, getTopCallScope(cx));
    }

    public static Callable getElemFunctionAndThis(Object obj, Object elem, Context cx, Scriptable scope) {
        Scriptable thisObj;
        Object value;
        if (isSymbol(elem)) {
            thisObj = toObjectOrNull(cx, obj, scope);
            if (thisObj == null) {
                Object value2 = String.valueOf(elem);
                throw undefCallError(obj, value2);
            }
            value = ScriptableObject.getProperty(thisObj, (Symbol) elem);
        } else {
            StringIdOrIndex s = toStringIdOrIndex(elem);
            if (s.stringId != null) {
                return getPropFunctionAndThis(obj, s.stringId, cx, scope);
            }
            Scriptable thisObj2 = toObjectOrNull(cx, obj, scope);
            if (thisObj2 == null) {
                throw undefCallError(obj, String.valueOf(elem));
            }
            Object property = ScriptableObject.getProperty(thisObj2, s.index);
            thisObj = thisObj2;
            value = property;
        }
        if (!(value instanceof Callable)) {
            throw notFunctionError(value, elem);
        }
        storeScriptable(cx, thisObj);
        return (Callable) value;
    }

    @Deprecated
    public static Callable getPropFunctionAndThis(Object obj, String property, Context cx) {
        return getPropFunctionAndThis(obj, property, cx, getTopCallScope(cx));
    }

    public static Callable getPropFunctionAndThis(Object obj, String property, Context cx, Scriptable scope) {
        Scriptable thisObj = toObjectOrNull(cx, obj, scope);
        return getPropFunctionAndThisHelper(obj, property, cx, thisObj);
    }

    private static Callable getPropFunctionAndThisHelper(Object obj, String property, Context cx, Scriptable thisObj) {
        if (thisObj == null) {
            throw undefCallError(obj, property);
        }
        Object value = ScriptableObject.getProperty(thisObj, property);
        if (!(value instanceof Callable)) {
            Object noSuchMethod = ScriptableObject.getProperty(thisObj, "__noSuchMethod__");
            if (noSuchMethod instanceof Callable) {
                value = new NoSuchMethodShim((Callable) noSuchMethod, property);
            }
        }
        if (!(value instanceof Callable)) {
            throw notFunctionError(thisObj, value, property);
        }
        storeScriptable(cx, thisObj);
        return (Callable) value;
    }

    public static Callable getValueFunctionAndThis(Object value, Context cx) {
        if (!(value instanceof Callable)) {
            throw notFunctionError(value);
        }
        Callable f = (Callable) value;
        Scriptable thisObj = null;
        if (f instanceof Scriptable) {
            thisObj = ((Scriptable) f).getParentScope();
        }
        if (thisObj == null) {
            if (cx.topCallScope == null) {
                throw new IllegalStateException();
            }
            thisObj = cx.topCallScope;
        }
        if (thisObj.getParentScope() != null && !(thisObj instanceof NativeWith) && (thisObj instanceof NativeCall)) {
            thisObj = ScriptableObject.getTopLevelScope(thisObj);
        }
        storeScriptable(cx, thisObj);
        return f;
    }

    public static Object callIterator(Object obj, Context cx, Scriptable scope) {
        Callable getIterator = getElemFunctionAndThis(obj, SymbolKey.ITERATOR, cx, scope);
        Scriptable iterable = lastStoredScriptable(cx);
        return getIterator.call(cx, scope, iterable, emptyArgs);
    }

    public static boolean isIteratorDone(Context cx, Object result) {
        if (!(result instanceof Scriptable)) {
            return false;
        }
        Object prop = getObjectProp((Scriptable) result, ES6Iterator.DONE_PROPERTY, cx);
        return toBoolean(prop);
    }

    public static Ref callRef(Callable function, Scriptable thisObj, Object[] args, Context cx) {
        if (function instanceof RefCallable) {
            RefCallable rfunction = (RefCallable) function;
            Ref ref = rfunction.refCall(cx, thisObj, args);
            if (ref == null) {
                throw new IllegalStateException(rfunction.getClass().getName() + ".refCall() returned null");
            }
            return ref;
        }
        String msg = getMessageById("msg.no.ref.from.function", toString(function));
        throw constructError("ReferenceError", msg);
    }

    public static Scriptable newObject(Object fun, Context cx, Scriptable scope, Object[] args) {
        if (!(fun instanceof Function)) {
            throw notFunctionError(fun);
        }
        Function function = (Function) fun;
        return function.construct(cx, scope, args);
    }

    public static Object callSpecial(Context cx, Callable fun, Scriptable thisObj, Object[] args, Scriptable scope, Scriptable callerThis, int callType, String filename, int lineNumber) {
        if (callType == 1) {
            if (thisObj.getParentScope() == null && NativeGlobal.isEvalFunction(fun)) {
                return evalSpecial(cx, scope, callerThis, args, filename, lineNumber);
            }
        } else if (callType == 2) {
            if (NativeWith.isWithFunction(fun)) {
                throw Context.reportRuntimeErrorById("msg.only.from.new", "With");
            }
        } else {
            throw Kit.codeBug();
        }
        return fun.call(cx, scope, thisObj, args);
    }

    public static Object newSpecial(Context cx, Object fun, Object[] args, Scriptable scope, int callType) {
        if (callType == 1) {
            if (NativeGlobal.isEvalFunction(fun)) {
                throw typeErrorById("msg.not.ctor", "eval");
            }
        } else if (callType == 2) {
            if (NativeWith.isWithFunction(fun)) {
                return NativeWith.newWithSpecial(cx, scope, args);
            }
        } else {
            throw Kit.codeBug();
        }
        return newObject(fun, cx, scope, args);
    }

    public static Object applyOrCall(boolean isApply, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        Object[] callArgs;
        int L = args.length;
        Callable function = getCallable(thisObj);
        Scriptable callThis = null;
        if (L != 0) {
            if (cx.hasFeature(15)) {
                callThis = toObjectOrNull(cx, args[0], scope);
            } else {
                callThis = args[0] == Undefined.instance ? Undefined.SCRIPTABLE_UNDEFINED : toObjectOrNull(cx, args[0], scope);
            }
        }
        if (callThis == null && cx.hasFeature(15)) {
            callThis = getTopCallScope(cx);
        }
        if (isApply) {
            callArgs = L <= 1 ? emptyArgs : getApplyArguments(cx, args[1]);
        } else if (L <= 1) {
            callArgs = emptyArgs;
        } else {
            Object[] callArgs2 = new Object[L - 1];
            System.arraycopy(args, 1, callArgs2, 0, L - 1);
            callArgs = callArgs2;
        }
        return function.call(cx, scope, callThis, callArgs);
    }

    private static boolean isArrayLike(Scriptable obj) {
        return obj != null && ((obj instanceof NativeArray) || (obj instanceof Arguments) || ScriptableObject.hasProperty(obj, "length"));
    }

    static Object[] getApplyArguments(Context cx, Object arg1) {
        if (arg1 == null || Undefined.isUndefined(arg1)) {
            return emptyArgs;
        }
        if ((arg1 instanceof Scriptable) && isArrayLike((Scriptable) arg1)) {
            return cx.getElements((Scriptable) arg1);
        }
        if (arg1 instanceof ScriptableObject) {
            return emptyArgs;
        }
        throw typeErrorById("msg.arg.isnt.array", new Object[0]);
    }

    static Callable getCallable(Scriptable thisObj) {
        if (thisObj instanceof Callable) {
            Callable function = (Callable) thisObj;
            return function;
        }
        if (thisObj == null) {
            throw notFunctionError(null, null);
        }
        Object value = thisObj.getDefaultValue(FunctionClass);
        if (!(value instanceof Callable)) {
            throw notFunctionError(value, thisObj);
        }
        Callable function2 = (Callable) value;
        return function2;
    }

    public static Object evalSpecial(Context cx, Scriptable scope, Object thisArg, Object[] args, String filename, int lineNumber) {
        String filename2;
        int lineNumber2;
        if (args.length < 1) {
            return Undefined.instance;
        }
        Object x = args[0];
        if (!(x instanceof CharSequence)) {
            if (cx.hasFeature(11) || cx.hasFeature(9)) {
                throw Context.reportRuntimeErrorById("msg.eval.nonstring.strict", new Object[0]);
            }
            String message = getMessageById("msg.eval.nonstring", new Object[0]);
            Context.reportWarning(message);
            return x;
        }
        if (filename != null) {
            filename2 = filename;
            lineNumber2 = lineNumber;
        } else {
            int[] linep = new int[1];
            String filename3 = Context.getSourcePositionFromStack(linep);
            if (filename3 != null) {
                lineNumber2 = linep[0];
                filename2 = filename3;
            } else {
                lineNumber2 = lineNumber;
                filename2 = "";
            }
        }
        String sourceName = makeUrlForGeneratedScript(true, filename2, lineNumber2);
        ErrorReporter reporter = DefaultErrorReporter.forEval(cx.getErrorReporter());
        Evaluator evaluator = Context.createInterpreter();
        if (evaluator == null) {
            throw new JavaScriptException("Interpreter not present", filename2, lineNumber2);
        }
        Script script = cx.compileString(x.toString(), evaluator, reporter, sourceName, 1, null);
        evaluator.setEvalScriptFlag(script);
        Callable c = (Callable) script;
        return c.call(cx, scope, (Scriptable) thisArg, emptyArgs);
    }

    public static String typeof(Object value) {
        if (value == null) {
            return "object";
        }
        if (value == Undefined.instance) {
            return "undefined";
        }
        if (value instanceof Delegator) {
            return typeof(((Delegator) value).getDelegee());
        }
        if (value instanceof ScriptableObject) {
            return ((ScriptableObject) value).getTypeOf();
        }
        if (value instanceof Scriptable) {
            return value instanceof Callable ? "function" : "object";
        }
        if (value instanceof CharSequence) {
            return "string";
        }
        if (value instanceof BigInteger) {
            return "bigint";
        }
        if (value instanceof Number) {
            return "number";
        }
        if (value instanceof Boolean) {
            return "boolean";
        }
        if (isSymbol(value)) {
            return NativeSymbol.TYPE_NAME;
        }
        throw errorWithClassName("msg.invalid.type", value);
    }

    public static String typeofName(Scriptable scope, String id) {
        Context cx = Context.getContext();
        Scriptable val = bind(cx, scope, id);
        return val == null ? "undefined" : typeof(getObjectProp(val, id, cx));
    }

    public static boolean isObject(Object value) {
        if (value == null || Undefined.isUndefined(value)) {
            return false;
        }
        if (value instanceof ScriptableObject) {
            String type = ((ScriptableObject) value).getTypeOf();
            return "object".equals(type) || "function".equals(type);
        }
        if (!(value instanceof Scriptable)) {
            return false;
        }
        return !(value instanceof Callable);
    }

    public static Object add(Object val1, Object val2, Context cx) {
        Object test;
        Object test2;
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            return ((BigInteger) val1).add((BigInteger) val2);
        }
        if (((val1 instanceof Number) && (val2 instanceof BigInteger)) || ((val1 instanceof BigInteger) && (val2 instanceof Number))) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        if ((val1 instanceof Number) && (val2 instanceof Number)) {
            return wrapNumber(((Number) val1).doubleValue() + ((Number) val2).doubleValue());
        }
        if ((val1 instanceof CharSequence) && (val2 instanceof CharSequence)) {
            return new ConsString((CharSequence) val1, (CharSequence) val2);
        }
        if ((val1 instanceof XMLObject) && (test2 = ((XMLObject) val1).addValues(cx, true, val2)) != Scriptable.NOT_FOUND) {
            return test2;
        }
        if ((val2 instanceof XMLObject) && (test = ((XMLObject) val2).addValues(cx, false, val1)) != Scriptable.NOT_FOUND) {
            return test;
        }
        if ((val1 instanceof Symbol) || (val2 instanceof Symbol)) {
            throw typeErrorById("msg.not.a.number", new Object[0]);
        }
        if (val1 instanceof Scriptable) {
            val1 = ((Scriptable) val1).getDefaultValue(null);
        }
        if (val2 instanceof Scriptable) {
            val2 = ((Scriptable) val2).getDefaultValue(null);
        }
        if (!(val1 instanceof CharSequence) && !(val2 instanceof CharSequence)) {
            Number num1 = val1 instanceof Number ? (Number) val1 : toNumeric(val1);
            Number num2 = val2 instanceof Number ? (Number) val2 : toNumeric(val2);
            if ((num1 instanceof BigInteger) && (num2 instanceof BigInteger)) {
                return ((BigInteger) num1).add((BigInteger) num2);
            }
            if ((num1 instanceof BigInteger) || (num2 instanceof BigInteger)) {
                throw typeErrorById("msg.cant.convert.to.number", "BigInt");
            }
            return Double.valueOf(num1.doubleValue() + num2.doubleValue());
        }
        return new ConsString(toCharSequence(val1), toCharSequence(val2));
    }

    @Deprecated
    public static CharSequence add(CharSequence val1, Object val2) {
        return new ConsString(val1, toCharSequence(val2));
    }

    @Deprecated
    public static CharSequence add(Object val1, CharSequence val2) {
        return new ConsString(toCharSequence(val1), val2);
    }

    public static Number subtract(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            return ((BigInteger) val1).subtract((BigInteger) val2);
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        return Double.valueOf(val1.doubleValue() - val2.doubleValue());
    }

    public static Number multiply(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            return ((BigInteger) val1).multiply((BigInteger) val2);
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        return Double.valueOf(val1.doubleValue() * val2.doubleValue());
    }

    public static Number divide(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            if (val2.equals(BigInteger.ZERO)) {
                throw rangeErrorById("msg.division.zero", new Object[0]);
            }
            return ((BigInteger) val1).divide((BigInteger) val2);
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        return Double.valueOf(val1.doubleValue() / val2.doubleValue());
    }

    public static Number remainder(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            if (val2.equals(BigInteger.ZERO)) {
                throw rangeErrorById("msg.division.zero", new Object[0]);
            }
            return ((BigInteger) val1).remainder((BigInteger) val2);
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        return Double.valueOf(val1.doubleValue() % val2.doubleValue());
    }

    public static Number exponentiate(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            if (((BigInteger) val2).signum() == -1) {
                throw rangeErrorById("msg.bigint.negative.exponent", new Object[0]);
            }
            try {
                int intVal2 = ((BigInteger) val2).intValueExact();
                return ((BigInteger) val1).pow(intVal2);
            } catch (ArithmeticException e) {
                throw rangeErrorById("msg.bigint.out.of.range.arithmetic", new Object[0]);
            }
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        return Double.valueOf(Math.pow(val1.doubleValue(), val2.doubleValue()));
    }

    public static Number bitwiseAND(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            return ((BigInteger) val1).and((BigInteger) val2);
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        int result = toInt32(val1.doubleValue()) & toInt32(val2.doubleValue());
        return Double.valueOf(result);
    }

    public static Number bitwiseOR(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            return ((BigInteger) val1).or((BigInteger) val2);
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        int result = toInt32(val1.doubleValue()) | toInt32(val2.doubleValue());
        return Double.valueOf(result);
    }

    public static Number bitwiseXOR(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            return ((BigInteger) val1).xor((BigInteger) val2);
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        int result = toInt32(val1.doubleValue()) ^ toInt32(val2.doubleValue());
        return Double.valueOf(result);
    }

    public static Number leftShift(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            try {
                int intVal2 = ((BigInteger) val2).intValueExact();
                return ((BigInteger) val1).shiftLeft(intVal2);
            } catch (ArithmeticException e) {
                throw rangeErrorById("msg.bigint.out.of.range.arithmetic", new Object[0]);
            }
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        int result = toInt32(val1.doubleValue()) << toInt32(val2.doubleValue());
        return Double.valueOf(result);
    }

    public static Number signedRightShift(Number val1, Number val2) {
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            try {
                int intVal2 = ((BigInteger) val2).intValueExact();
                return ((BigInteger) val1).shiftRight(intVal2);
            } catch (ArithmeticException e) {
                throw rangeErrorById("msg.bigint.out.of.range.arithmetic", new Object[0]);
            }
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            throw typeErrorById("msg.cant.convert.to.number", "BigInt");
        }
        int result = toInt32(val1.doubleValue()) >> toInt32(val2.doubleValue());
        return Double.valueOf(result);
    }

    public static Number bitwiseNOT(Number val) {
        if (val instanceof BigInteger) {
            return ((BigInteger) val).not();
        }
        int result = ~toInt32(val.doubleValue());
        return Double.valueOf(result);
    }

    @Deprecated
    public static Object nameIncrDecr(Scriptable scopeChain, String id, int incrDecrMask) {
        return nameIncrDecr(scopeChain, id, Context.getContext(), incrDecrMask);
    }

    public static Object nameIncrDecr(Scriptable scopeChain, String id, Context cx, int incrDecrMask) {
        do {
            if (cx.useDynamicScope && scopeChain.getParentScope() == null) {
                scopeChain = checkDynamicScope(cx.topCallScope, scopeChain);
            }
            Scriptable target = scopeChain;
            do {
                if ((target instanceof NativeWith) && (target.getPrototype() instanceof XMLObject)) {
                    break;
                }
                Object value = target.get(id, scopeChain);
                if (value == Scriptable.NOT_FOUND) {
                    target = target.getPrototype();
                } else {
                    return doScriptableIncrDecr(target, id, scopeChain, value, incrDecrMask);
                }
            } while (target != null);
            scopeChain = scopeChain.getParentScope();
        } while (scopeChain != null);
        throw notFoundError(null, id);
    }

    @Deprecated
    public static Object propIncrDecr(Object obj, String id, Context cx, int incrDecrMask) {
        return propIncrDecr(obj, id, cx, getTopCallScope(cx), incrDecrMask);
    }

    public static Object propIncrDecr(Object obj, String id, Context cx, Scriptable scope, int incrDecrMask) {
        Scriptable start = toObjectOrNull(cx, obj, scope);
        if (start == null) {
            throw undefReadError(obj, id);
        }
        Scriptable target = start;
        do {
            Object value = target.get(id, start);
            if (value == Scriptable.NOT_FOUND) {
                target = target.getPrototype();
            } else {
                return doScriptableIncrDecr(target, id, start, value, incrDecrMask);
            }
        } while (target != null);
        start.put(id, start, NaNobj);
        return NaNobj;
    }

    private static Object doScriptableIncrDecr(Scriptable target, String id, Scriptable protoChainStart, Object value, int incrDecrMask) {
        Number number;
        Number result;
        boolean post = (incrDecrMask & 2) != 0;
        if (value instanceof Number) {
            number = (Number) value;
        } else {
            number = toNumeric(value);
        }
        if (number instanceof BigInteger) {
            if ((incrDecrMask & 1) == 0) {
                result = ((BigInteger) number).add(BigInteger.ONE);
            } else {
                Number result2 = number;
                result = ((BigInteger) result2).subtract(BigInteger.ONE);
            }
        } else if ((incrDecrMask & 1) == 0) {
            result = Double.valueOf(number.doubleValue() + 1.0d);
        } else {
            result = Double.valueOf(number.doubleValue() - 1.0d);
        }
        target.put(id, protoChainStart, result);
        if (post) {
            return number;
        }
        return result;
    }

    @Deprecated
    public static Object elemIncrDecr(Object obj, Object index, Context cx, int incrDecrMask) {
        return elemIncrDecr(obj, index, cx, getTopCallScope(cx), incrDecrMask);
    }

    public static Object elemIncrDecr(Object obj, Object index, Context cx, Scriptable scope, int incrDecrMask) {
        Number number;
        Number result;
        Object value = getObjectElem(obj, index, cx, scope);
        boolean post = (incrDecrMask & 2) != 0;
        if (value instanceof Number) {
            number = (Number) value;
        } else {
            number = toNumeric(value);
        }
        if (number instanceof BigInteger) {
            if ((incrDecrMask & 1) == 0) {
                result = ((BigInteger) number).add(BigInteger.ONE);
            } else {
                Number result2 = number;
                result = ((BigInteger) result2).subtract(BigInteger.ONE);
            }
        } else if ((incrDecrMask & 1) == 0) {
            result = Double.valueOf(number.doubleValue() + 1.0d);
        } else {
            result = Double.valueOf(number.doubleValue() - 1.0d);
        }
        setObjectElem(obj, index, result, cx, scope);
        if (post) {
            return number;
        }
        return result;
    }

    @Deprecated
    public static Object refIncrDecr(Ref ref, Context cx, int incrDecrMask) {
        return refIncrDecr(ref, cx, getTopCallScope(cx), incrDecrMask);
    }

    public static Object refIncrDecr(Ref ref, Context cx, Scriptable scope, int incrDecrMask) {
        Number number;
        Number result;
        Object value = ref.get(cx);
        boolean post = (incrDecrMask & 2) != 0;
        if (value instanceof Number) {
            number = (Number) value;
        } else {
            number = toNumeric(value);
        }
        if (number instanceof BigInteger) {
            if ((incrDecrMask & 1) == 0) {
                result = ((BigInteger) number).add(BigInteger.ONE);
            } else {
                Number result2 = number;
                result = ((BigInteger) result2).subtract(BigInteger.ONE);
            }
        } else if ((incrDecrMask & 1) == 0) {
            result = Double.valueOf(number.doubleValue() + 1.0d);
        } else {
            result = Double.valueOf(number.doubleValue() - 1.0d);
        }
        ref.set(cx, scope, result);
        if (post) {
            return number;
        }
        return result;
    }

    public static Number negate(Number val) {
        if (val instanceof BigInteger) {
            return ((BigInteger) val).negate();
        }
        return Double.valueOf(-val.doubleValue());
    }

    public static Object toPrimitive(Object val) {
        return toPrimitive(val, null);
    }

    public static Object toPrimitive(Object val, Class<?> typeHint) {
        if (!(val instanceof Scriptable)) {
            return val;
        }
        Scriptable s = (Scriptable) val;
        Object result = s.getDefaultValue(typeHint);
        if ((result instanceof Scriptable) && !isSymbol(result)) {
            throw typeErrorById("msg.bad.default.value", new Object[0]);
        }
        return result;
    }

    public static boolean eq(Object x, Object y) {
        Object test;
        Object test2;
        Object test3;
        Object test4;
        Object test5;
        if (x == null || Undefined.isUndefined(x)) {
            if (y == null || Undefined.isUndefined(y)) {
                return true;
            }
            if (!(y instanceof ScriptableObject) || (test = ((ScriptableObject) y).equivalentValues(x)) == Scriptable.NOT_FOUND) {
                return false;
            }
            return ((Boolean) test).booleanValue();
        }
        if (x instanceof BigInteger) {
            return eqBigInt((BigInteger) x, y);
        }
        if (x instanceof Number) {
            return eqNumber(((Number) x).doubleValue(), y);
        }
        if (x == y) {
            return true;
        }
        if (x instanceof CharSequence) {
            return eqString((CharSequence) x, y);
        }
        if (x instanceof Boolean) {
            boolean b = ((Boolean) x).booleanValue();
            if (y instanceof Boolean) {
                return b == ((Boolean) y).booleanValue();
            }
            if (!(y instanceof ScriptableObject) || (test5 = ((ScriptableObject) y).equivalentValues(x)) == Scriptable.NOT_FOUND) {
                return eqNumber(b ? 1.0d : 0.0d, y);
            }
            return ((Boolean) test5).booleanValue();
        }
        if (x instanceof Scriptable) {
            if (x instanceof Delegator) {
                x = ((Delegator) x).getDelegee();
                if (y instanceof Delegator) {
                    return eq(x, ((Delegator) y).getDelegee());
                }
                if (x == y) {
                    return true;
                }
            }
            if ((y instanceof Delegator) && ((Delegator) y).getDelegee() == x) {
                return true;
            }
            if (y instanceof Scriptable) {
                if ((x instanceof ScriptableObject) && (test4 = ((ScriptableObject) x).equivalentValues(y)) != Scriptable.NOT_FOUND) {
                    return ((Boolean) test4).booleanValue();
                }
                if ((y instanceof ScriptableObject) && (test3 = ((ScriptableObject) y).equivalentValues(x)) != Scriptable.NOT_FOUND) {
                    return ((Boolean) test3).booleanValue();
                }
                if (!(x instanceof Wrapper) || !(y instanceof Wrapper)) {
                    return false;
                }
                Object unwrappedX = ((Wrapper) x).unwrap();
                Object unwrappedY = ((Wrapper) y).unwrap();
                return unwrappedX == unwrappedY || (isPrimitive(unwrappedX) && isPrimitive(unwrappedY) && eq(unwrappedX, unwrappedY));
            }
            if (y instanceof Boolean) {
                if ((x instanceof ScriptableObject) && (test2 = ((ScriptableObject) x).equivalentValues(y)) != Scriptable.NOT_FOUND) {
                    return ((Boolean) test2).booleanValue();
                }
                double d = ((Boolean) y).booleanValue() ? 1.0d : 0.0d;
                return eqNumber(d, x);
            }
            if (y instanceof BigInteger) {
                return eqBigInt((BigInteger) y, x);
            }
            if (y instanceof Number) {
                return eqNumber(((Number) y).doubleValue(), x);
            }
            if (!(y instanceof CharSequence)) {
                return false;
            }
            return eqString((CharSequence) y, x);
        }
        warnAboutNonJSObject(x);
        return x == y;
    }

    public static boolean same(Object x, Object y) {
        if (!typeof(x).equals(typeof(y))) {
            return false;
        }
        if (x instanceof Number) {
            if (isNaN(x) && isNaN(y)) {
                return true;
            }
            return x.equals(y);
        }
        return eq(x, y);
    }

    public static boolean sameZero(Object x, Object y) {
        if (!typeof(x).equals(typeof(y))) {
            return false;
        }
        if (x instanceof BigInteger) {
            return x.equals(y);
        }
        if (x instanceof Number) {
            if (isNaN(x) && isNaN(y)) {
                return true;
            }
            double dx = ((Number) x).doubleValue();
            if (y instanceof Number) {
                double dy = ((Number) y).doubleValue();
                if ((dx == negativeZero && dy == 0.0d) || (dx == 0.0d && dy == negativeZero)) {
                    return true;
                }
            }
            return eqNumber(dx, y);
        }
        return eq(x, y);
    }

    public static boolean isNaN(Object n) {
        if (n instanceof Double) {
            return ((Double) n).isNaN();
        }
        if (n instanceof Float) {
            return ((Float) n).isNaN();
        }
        return false;
    }

    public static boolean isPrimitive(Object obj) {
        return obj == null || Undefined.isUndefined(obj) || (obj instanceof Number) || (obj instanceof String) || (obj instanceof Boolean);
    }

    static boolean eqNumber(double x, Object y) {
        while (y != null && !Undefined.isUndefined(y)) {
            if (y instanceof BigInteger) {
                return eqBigInt((BigInteger) y, x);
            }
            if (y instanceof Number) {
                return x == ((Number) y).doubleValue();
            }
            if (y instanceof CharSequence) {
                return x == toNumber(y);
            }
            if (y instanceof Boolean) {
                return x == (((Boolean) y).booleanValue() ? 1.0d : 0.0d);
            }
            if (isSymbol(y)) {
                return false;
            }
            if (y instanceof Scriptable) {
                if (y instanceof ScriptableObject) {
                    Object xval = wrapNumber(x);
                    Object test = ((ScriptableObject) y).equivalentValues(xval);
                    if (test != Scriptable.NOT_FOUND) {
                        return ((Boolean) test).booleanValue();
                    }
                }
                y = toPrimitive(y);
            } else {
                warnAboutNonJSObject(y);
                return false;
            }
        }
        return false;
    }

    static boolean eqBigInt(BigInteger x, Object y) {
        Object test;
        while (y != null && !Undefined.isUndefined(y)) {
            if (y instanceof BigInteger) {
                return x.equals(y);
            }
            if (y instanceof Number) {
                return eqBigInt(x, ((Number) y).doubleValue());
            }
            if (y instanceof CharSequence) {
                try {
                    BigInteger biy = toBigInt(y);
                    return x.equals(biy);
                } catch (EcmaError e) {
                    return false;
                }
            }
            if (y instanceof Boolean) {
                BigInteger biy2 = ((Boolean) y).booleanValue() ? BigInteger.ONE : BigInteger.ZERO;
                return x.equals(biy2);
            }
            if (isSymbol(y)) {
                return false;
            }
            if (y instanceof Scriptable) {
                if ((y instanceof ScriptableObject) && (test = ((ScriptableObject) y).equivalentValues(x)) != Scriptable.NOT_FOUND) {
                    return ((Boolean) test).booleanValue();
                }
                y = toPrimitive(y);
            } else {
                warnAboutNonJSObject(y);
                return false;
            }
        }
        return false;
    }

    private static boolean eqBigInt(BigInteger x, double y) {
        if (Double.isNaN(y) || Double.isInfinite(y)) {
            return false;
        }
        double d = Math.ceil(y);
        if (d != y) {
            return false;
        }
        BigDecimal bdx = new BigDecimal(x);
        BigDecimal bdy = new BigDecimal(d, MathContext.UNLIMITED);
        return bdx.compareTo(bdy) == 0;
    }

    private static boolean eqString(CharSequence x, Object y) {
        Object test;
        while (y != null && !Undefined.isUndefined(y)) {
            if (y instanceof CharSequence) {
                CharSequence c = (CharSequence) y;
                return x.length() == c.length() && x.toString().equals(c.toString());
            }
            if (y instanceof BigInteger) {
                try {
                    BigInteger bix = toBigInt(x);
                    return bix.equals(y);
                } catch (EcmaError e) {
                    return false;
                }
            }
            if (y instanceof Number) {
                return toNumber(x.toString()) == ((Number) y).doubleValue();
            }
            if (y instanceof Boolean) {
                return toNumber(x.toString()) == (((Boolean) y).booleanValue() ? 1.0d : 0.0d);
            }
            if (isSymbol(y)) {
                return false;
            }
            if (y instanceof Scriptable) {
                if ((y instanceof ScriptableObject) && (test = ((ScriptableObject) y).equivalentValues(x.toString())) != Scriptable.NOT_FOUND) {
                    return ((Boolean) test).booleanValue();
                }
                y = toPrimitive(y);
            } else {
                warnAboutNonJSObject(y);
                return false;
            }
        }
        return false;
    }

    public static boolean shallowEq(Object x, Object y) {
        if (x == y) {
            if (!(x instanceof Number)) {
                return true;
            }
            double d = ((Number) x).doubleValue();
            return true ^ Double.isNaN(d);
        }
        if (x == null || x == Undefined.instance || x == Undefined.SCRIPTABLE_UNDEFINED) {
            if ((x == Undefined.instance && y == Undefined.SCRIPTABLE_UNDEFINED) || (x == Undefined.SCRIPTABLE_UNDEFINED && y == Undefined.instance)) {
                return true;
            }
            return false;
        }
        if (x instanceof BigInteger) {
            if (y instanceof BigInteger) {
                return x.equals(y);
            }
        } else {
            if ((x instanceof Number) && !(x instanceof BigInteger)) {
                if ((y instanceof Number) && !(y instanceof BigInteger) && ((Number) x).doubleValue() == ((Number) y).doubleValue()) {
                    return true;
                }
                return false;
            }
            if (x instanceof CharSequence) {
                if (y instanceof CharSequence) {
                    return x.toString().equals(y.toString());
                }
            } else if (x instanceof Boolean) {
                if (y instanceof Boolean) {
                    return x.equals(y);
                }
            } else if (x instanceof Scriptable) {
                if ((x instanceof Wrapper) && (y instanceof Wrapper)) {
                    if (((Wrapper) x).unwrap() == ((Wrapper) y).unwrap()) {
                        return true;
                    }
                    return false;
                }
                if (x instanceof Delegator) {
                    x = ((Delegator) x).getDelegee();
                    if (y instanceof Delegator) {
                        return shallowEq(x, ((Delegator) y).getDelegee());
                    }
                    if (x == y) {
                        return true;
                    }
                }
                if ((y instanceof Delegator) && ((Delegator) y).getDelegee() == x) {
                    return true;
                }
            } else {
                warnAboutNonJSObject(x);
                if (x == y) {
                    return true;
                }
                return false;
            }
        }
        return false;
    }

    public static boolean instanceOf(Object a, Object b, Context cx) {
        if (!(b instanceof Scriptable)) {
            throw typeErrorById("msg.instanceof.not.object", new Object[0]);
        }
        if (a instanceof Scriptable) {
            return ((Scriptable) b).hasInstance((Scriptable) a);
        }
        return false;
    }

    public static boolean jsDelegatesTo(Scriptable lhs, Scriptable rhs) {
        for (Scriptable proto = lhs.getPrototype(); proto != null; proto = proto.getPrototype()) {
            if (proto.equals(rhs)) {
                return true;
            }
        }
        return false;
    }

    public static boolean in(Object a, Object b, Context cx) {
        if (!(b instanceof Scriptable)) {
            throw typeErrorById("msg.in.not.object", new Object[0]);
        }
        return hasObjectElem((Scriptable) b, a, cx);
    }

    public static boolean compare(Object val1, Object val2, int op) {
        if (op != 17 && op != 15 && op != 16 && op != 14) {
            throw new AssertionError();
        }
        if ((val1 instanceof Number) && (val2 instanceof Number)) {
            return compare((Number) val1, (Number) val2, op);
        }
        if ((val1 instanceof Symbol) || (val2 instanceof Symbol)) {
            throw typeErrorById("msg.compare.symbol", new Object[0]);
        }
        if (val1 instanceof Scriptable) {
            val1 = ((Scriptable) val1).getDefaultValue(NumberClass);
        }
        if (val2 instanceof Scriptable) {
            val2 = ((Scriptable) val2).getDefaultValue(NumberClass);
        }
        if ((val1 instanceof CharSequence) && (val2 instanceof CharSequence)) {
            return compareTo(val1.toString(), val2.toString(), op);
        }
        return compare(toNumeric(val1), toNumeric(val2), op);
    }

    public static boolean compare(Number val1, Number val2, int op) {
        BigDecimal bd1;
        BigDecimal bd2;
        if (op != 17 && op != 15 && op != 16 && op != 14) {
            throw new AssertionError();
        }
        if ((val1 instanceof BigInteger) && (val2 instanceof BigInteger)) {
            return compareTo((BigInteger) val1, (BigInteger) val2, op);
        }
        if ((val1 instanceof BigInteger) || (val2 instanceof BigInteger)) {
            if (val1 instanceof BigInteger) {
                bd1 = new BigDecimal((BigInteger) val1);
            } else {
                double d = val1.doubleValue();
                if (Double.isNaN(d)) {
                    return false;
                }
                if (d == Double.POSITIVE_INFINITY) {
                    return op == 17 || op == 16;
                }
                if (d == Double.NEGATIVE_INFINITY) {
                    return op == 15 || op == 14;
                }
                bd1 = new BigDecimal(d, MathContext.UNLIMITED);
            }
            if (val2 instanceof BigInteger) {
                bd2 = new BigDecimal((BigInteger) val2);
            } else {
                double d2 = val2.doubleValue();
                if (Double.isNaN(d2)) {
                    return false;
                }
                if (d2 == Double.POSITIVE_INFINITY) {
                    return op == 15 || op == 14;
                }
                if (d2 == Double.NEGATIVE_INFINITY) {
                    return op == 17 || op == 16;
                }
                bd2 = new BigDecimal(d2, MathContext.UNLIMITED);
            }
            return compareTo(bd1, bd2, op);
        }
        return compareTo(val1.doubleValue(), val2.doubleValue(), op);
    }

    private static <T> boolean compareTo(Comparable<T> val1, T val2, int op) {
        switch (op) {
            case 14:
                return val1.compareTo(val2) < 0;
            case 15:
                return val1.compareTo(val2) <= 0;
            case 16:
                return val1.compareTo(val2) > 0;
            case 17:
                return val1.compareTo(val2) >= 0;
            default:
                throw Kit.codeBug();
        }
    }

    private static <T> boolean compareTo(double d1, double d2, int op) {
        switch (op) {
            case 14:
                return d1 < d2;
            case 15:
                return d1 <= d2;
            case 16:
                return d1 > d2;
            case 17:
                return d1 >= d2;
            default:
                throw Kit.codeBug();
        }
    }

    public static ScriptableObject getGlobal(Context cx) {
        Class<?> globalClass = Kit.classOrNull("org.mozilla.javascript.tools.shell.Global");
        if (globalClass != null) {
            try {
                Class<?>[] parm = {ContextClass};
                Constructor<?> globalClassCtor = globalClass.getConstructor(parm);
                Object[] arg = {cx};
                return (ScriptableObject) globalClassCtor.newInstance(arg);
            } catch (RuntimeException e) {
                throw e;
            } catch (Exception e2) {
            }
        }
        return new ImporterTopLevel(cx);
    }

    public static boolean hasTopCall(Context cx) {
        return cx.topCallScope != null;
    }

    public static Scriptable getTopCallScope(Context cx) {
        Scriptable scope = cx.topCallScope;
        if (scope == null) {
            throw new IllegalStateException();
        }
        return scope;
    }

    @Deprecated
    public static Object doTopCall(Callable callable, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        return doTopCall(callable, cx, scope, thisObj, args, cx.isTopLevelStrict);
    }

    public static Object doTopCall(Callable callable, Context cx, Scriptable scope, Scriptable thisObj, Object[] args, boolean isTopLevelStrict) {
        if (scope == null) {
            throw new IllegalArgumentException();
        }
        if (cx.topCallScope != null) {
            throw new IllegalStateException();
        }
        cx.topCallScope = ScriptableObject.getTopLevelScope(scope);
        cx.useDynamicScope = cx.hasFeature(7);
        boolean previousTopLevelStrict = cx.isTopLevelStrict;
        cx.isTopLevelStrict = isTopLevelStrict;
        ContextFactory f = cx.getFactory();
        try {
            Object result = f.doTopCall(callable, cx, scope, thisObj, args);
            cx.topCallScope = null;
            cx.cachedXMLLib = null;
            cx.isTopLevelStrict = previousTopLevelStrict;
            if (cx.currentActivationCall != null) {
                throw new IllegalStateException();
            }
            return result;
        } catch (Throwable th) {
            cx.topCallScope = null;
            cx.cachedXMLLib = null;
            cx.isTopLevelStrict = previousTopLevelStrict;
            if (cx.currentActivationCall != null) {
                throw new IllegalStateException();
            }
            throw th;
        }
    }

    static Scriptable checkDynamicScope(Scriptable possibleDynamicScope, Scriptable staticTopScope) {
        if (possibleDynamicScope == staticTopScope) {
            return possibleDynamicScope;
        }
        Scriptable proto = possibleDynamicScope;
        do {
            proto = proto.getPrototype();
            if (proto == staticTopScope) {
                return possibleDynamicScope;
            }
        } while (proto != null);
        return staticTopScope;
    }

    public static void addInstructionCount(Context cx, int instructionsToAdd) {
        cx.instructionCount += instructionsToAdd;
        if (cx.instructionCount > cx.instructionThreshold) {
            cx.observeInstructionCount(cx.instructionCount);
            cx.instructionCount = 0;
        }
    }

    public static void initScript(NativeFunction funObj, Scriptable thisObj, Context cx, Scriptable scope, boolean evalScript) {
        if (cx.topCallScope == null) {
            throw new IllegalStateException();
        }
        int varCount = funObj.getParamAndVarCount();
        if (varCount != 0) {
            Scriptable varScope = scope;
            while (varScope instanceof NativeWith) {
                varScope = varScope.getParentScope();
            }
            int i = varCount;
            while (true) {
                int i2 = i - 1;
                if (i != 0) {
                    String name = funObj.getParamOrVarName(i2);
                    boolean isConst = funObj.getParamOrVarConst(i2);
                    if (!ScriptableObject.hasProperty(scope, name)) {
                        if (isConst) {
                            ScriptableObject.defineConstProperty(varScope, name);
                        } else if (!evalScript) {
                            if (!(funObj instanceof InterpretedFunction) || ((InterpretedFunction) funObj).hasFunctionNamed(name)) {
                                ScriptableObject.defineProperty(varScope, name, Undefined.instance, 4);
                            }
                        } else {
                            varScope.put(name, varScope, Undefined.instance);
                        }
                    } else {
                        ScriptableObject.redefineProperty(scope, name, isConst);
                    }
                    i = i2;
                } else {
                    return;
                }
            }
        }
    }

    @Deprecated
    public static Scriptable createFunctionActivation(NativeFunction funObj, Scriptable scope, Object[] args) {
        return createFunctionActivation(funObj, Context.getCurrentContext(), scope, args, false, false);
    }

    @Deprecated
    public static Scriptable createFunctionActivation(NativeFunction funObj, Scriptable scope, Object[] args, boolean isStrict) {
        return new NativeCall(funObj, Context.getCurrentContext(), scope, args, false, isStrict, false);
    }

    public static Scriptable createFunctionActivation(NativeFunction funObj, Context cx, Scriptable scope, Object[] args, boolean isStrict, boolean argsHasRest) {
        return new NativeCall(funObj, cx, scope, args, false, isStrict, argsHasRest);
    }

    @Deprecated
    public static Scriptable createArrowFunctionActivation(NativeFunction funObj, Scriptable scope, Object[] args, boolean isStrict) {
        return new NativeCall(funObj, Context.getCurrentContext(), scope, args, true, isStrict, false);
    }

    public static Scriptable createArrowFunctionActivation(NativeFunction funObj, Context cx, Scriptable scope, Object[] args, boolean isStrict, boolean argsHasRest) {
        return new NativeCall(funObj, cx, scope, args, true, isStrict, argsHasRest);
    }

    public static void enterActivationFunction(Context cx, Scriptable scope) {
        if (cx.topCallScope == null) {
            throw new IllegalStateException();
        }
        NativeCall call = (NativeCall) scope;
        call.parentActivationCall = cx.currentActivationCall;
        cx.currentActivationCall = call;
        call.defineAttributesForArguments();
    }

    public static void exitActivationFunction(Context cx) {
        NativeCall call = cx.currentActivationCall;
        cx.currentActivationCall = call.parentActivationCall;
        call.parentActivationCall = null;
    }

    static NativeCall findFunctionActivation(Context cx, Function f) {
        for (NativeCall call = cx.currentActivationCall; call != null; call = call.parentActivationCall) {
            if (call.function == f) {
                return call;
            }
        }
        return null;
    }

    public static Scriptable newCatchScope(Throwable t, Scriptable lastCatchScope, String exceptionName, Context cx, Scriptable scope) {
        boolean cacheObj;
        RhinoException re;
        TopLevel.NativeErrors type;
        String errorMsg;
        Object[] args;
        Object obj;
        if (t instanceof JavaScriptException) {
            cacheObj = false;
            obj = ((JavaScriptException) t).getValue();
        } else {
            cacheObj = true;
            if (lastCatchScope != null) {
                NativeObject last = (NativeObject) lastCatchScope;
                Object obj2 = last.getAssociatedValue(t);
                if (obj2 == null) {
                    Kit.codeBug();
                }
                obj = obj2;
            } else {
                Throwable javaException = null;
                if (!(t instanceof EcmaError)) {
                    if (!(t instanceof WrappedException)) {
                        if (t instanceof EvaluatorException) {
                            RhinoException ee = (EvaluatorException) t;
                            re = ee;
                            type = TopLevel.NativeErrors.InternalError;
                            errorMsg = ee.getMessage();
                        } else if (cx.hasFeature(13)) {
                            re = new WrappedException(t);
                            type = TopLevel.NativeErrors.JavaException;
                            errorMsg = t.toString();
                        } else {
                            throw Kit.codeBug();
                        }
                    } else {
                        WrappedException we = (WrappedException) t;
                        re = we;
                        javaException = we.getWrappedException();
                        if (!isVisible(cx, javaException)) {
                            type = TopLevel.NativeErrors.InternalError;
                            errorMsg = javaException.getMessage();
                        } else {
                            type = TopLevel.NativeErrors.JavaException;
                            errorMsg = javaException.getClass().getName() + ": " + javaException.getMessage();
                        }
                    }
                } else {
                    EcmaError ee2 = (EcmaError) t;
                    re = ee2;
                    type = TopLevel.NativeErrors.valueOf(ee2.getName());
                    errorMsg = ee2.getErrorMessage();
                }
                String sourceUri = re.sourceName();
                if (sourceUri == null) {
                    sourceUri = "";
                }
                int line = re.lineNumber();
                if (line > 0) {
                    args = new Object[]{errorMsg, sourceUri, Integer.valueOf(line)};
                } else {
                    args = new Object[]{errorMsg, sourceUri};
                }
                Scriptable errorObject = newNativeError(cx, scope, type, args);
                if (errorObject instanceof NativeError) {
                    ((NativeError) errorObject).setStackProvider(re);
                }
                if (javaException != null && isVisible(cx, javaException)) {
                    Object wrap = cx.getWrapFactory().wrap(cx, scope, javaException, null);
                    ScriptableObject.defineProperty(errorObject, "javaException", wrap, 7);
                }
                if (isVisible(cx, re)) {
                    Object wrap2 = cx.getWrapFactory().wrap(cx, scope, re, null);
                    ScriptableObject.defineProperty(errorObject, "rhinoException", wrap2, 7);
                }
                obj = errorObject;
            }
        }
        NativeObject catchScopeObject = new NativeObject();
        if (exceptionName != null) {
            catchScopeObject.defineProperty(exceptionName, obj, 4);
        }
        if (isVisible(cx, t)) {
            catchScopeObject.defineProperty("__exception__", Context.javaToJS(t, scope), 6);
        }
        if (cacheObj) {
            catchScopeObject.associateValue(t, obj);
        }
        return catchScopeObject;
    }

    public static Scriptable wrapException(Throwable t, Scriptable scope, Context cx) {
        RhinoException re;
        String errorName;
        String errorMsg;
        Object[] args;
        Throwable javaException = null;
        if (t instanceof EcmaError) {
            EcmaError ee = (EcmaError) t;
            re = ee;
            errorName = ee.getName();
            errorMsg = ee.getErrorMessage();
        } else if (t instanceof WrappedException) {
            WrappedException we = (WrappedException) t;
            re = we;
            javaException = we.getWrappedException();
            errorName = "JavaException";
            errorMsg = javaException.getClass().getName() + ": " + javaException.getMessage();
        } else if (t instanceof EvaluatorException) {
            RhinoException ee2 = (EvaluatorException) t;
            re = ee2;
            errorName = "InternalError";
            errorMsg = ee2.getMessage();
        } else if (cx.hasFeature(13)) {
            re = new WrappedException(t);
            errorName = "JavaException";
            errorMsg = t.toString();
        } else {
            throw Kit.codeBug();
        }
        String sourceUri = re.sourceName();
        if (sourceUri == null) {
            sourceUri = "";
        }
        int line = re.lineNumber();
        if (line > 0) {
            args = new Object[]{errorMsg, sourceUri, Integer.valueOf(line)};
        } else {
            args = new Object[]{errorMsg, sourceUri};
        }
        Scriptable errorObject = cx.newObject(scope, errorName, args);
        ScriptableObject.putProperty(errorObject, "name", errorName);
        if (errorObject instanceof NativeError) {
            ((NativeError) errorObject).setStackProvider(re);
        }
        if (javaException != null && isVisible(cx, javaException)) {
            Object wrap = cx.getWrapFactory().wrap(cx, scope, javaException, null);
            ScriptableObject.defineProperty(errorObject, "javaException", wrap, 7);
        }
        if (isVisible(cx, re)) {
            Object wrap2 = cx.getWrapFactory().wrap(cx, scope, re, null);
            ScriptableObject.defineProperty(errorObject, "rhinoException", wrap2, 7);
        }
        return errorObject;
    }

    private static boolean isVisible(Context cx, Object obj) {
        ClassShutter shutter = cx.getClassShutter();
        return shutter == null || shutter.visibleToScripts(obj.getClass().getName());
    }

    public static Scriptable enterWith(Object obj, Context cx, Scriptable scope) {
        Scriptable sobj = toObjectOrNull(cx, obj, scope);
        if (sobj == null) {
            throw typeErrorById("msg.undef.with", toString(obj));
        }
        if (sobj instanceof XMLObject) {
            XMLObject xmlObject = (XMLObject) sobj;
            return xmlObject.enterWith(scope);
        }
        return new NativeWith(scope, sobj);
    }

    public static Scriptable leaveWith(Scriptable scope) {
        NativeWith nw = (NativeWith) scope;
        return nw.getParentScope();
    }

    public static Scriptable enterDotQuery(Object value, Scriptable scope) {
        if (!(value instanceof XMLObject)) {
            throw notXmlError(value);
        }
        XMLObject object = (XMLObject) value;
        return object.enterDotQuery(scope);
    }

    public static Object updateDotQuery(boolean value, Scriptable scope) {
        NativeWith nw = (NativeWith) scope;
        return nw.updateDotQuery(value);
    }

    public static Scriptable leaveDotQuery(Scriptable scope) {
        NativeWith nw = (NativeWith) scope;
        return nw.getParentScope();
    }

    @Deprecated
    public static void setFunctionProtoAndParent(BaseFunction fn, Scriptable scope) {
        setFunctionProtoAndParent(fn, Context.getCurrentContext(), scope, false);
    }

    public static void setFunctionProtoAndParent(BaseFunction fn, Context cx, Scriptable scope) {
        setFunctionProtoAndParent(fn, cx, scope, false);
    }

    @Deprecated
    public static void setFunctionProtoAndParent(BaseFunction fn, Scriptable scope, boolean es6GeneratorFunction) {
        setFunctionProtoAndParent(fn, Context.getCurrentContext(), scope, es6GeneratorFunction);
    }

    public static void setFunctionProtoAndParent(BaseFunction fn, Context cx, Scriptable scope, boolean es6GeneratorFunction) {
        fn.setParentScope(scope);
        if (es6GeneratorFunction) {
            fn.setPrototype(ScriptableObject.getGeneratorFunctionPrototype(scope));
        } else {
            fn.setPrototype(ScriptableObject.getFunctionPrototype(scope));
        }
        if (cx != null && cx.getLanguageVersion() >= 200) {
            fn.setStandardPropertyAttributes(3);
        }
    }

    public static void setObjectProtoAndParent(ScriptableObject object, Scriptable scope) {
        Scriptable scope2 = ScriptableObject.getTopLevelScope(scope);
        object.setParentScope(scope2);
        Scriptable proto = ScriptableObject.getClassPrototype(scope2, object.getClassName());
        object.setPrototype(proto);
    }

    public static void setBuiltinProtoAndParent(ScriptableObject object, Scriptable scope, TopLevel.Builtins type) {
        Scriptable scope2 = ScriptableObject.getTopLevelScope(scope);
        object.setParentScope(scope2);
        object.setPrototype(TopLevel.getBuiltinPrototype(scope2, type));
    }

    public static void initFunction(Context cx, Scriptable scope, NativeFunction function, int type, boolean fromEvalCode) {
        if (type == 1) {
            String name = function.getFunctionName();
            if (name != null && name.length() != 0) {
                if (!fromEvalCode) {
                    ScriptableObject.defineProperty(scope, name, function, 4);
                    return;
                } else {
                    scope.put(name, scope, function);
                    return;
                }
            }
            return;
        }
        if (type == 3) {
            String name2 = function.getFunctionName();
            if (name2 != null && name2.length() != 0) {
                while (scope instanceof NativeWith) {
                    scope = scope.getParentScope();
                }
                scope.put(name2, scope, function);
                return;
            }
            return;
        }
        throw Kit.codeBug();
    }

    public static Scriptable newArrayLiteral(Object[] objects, int[] skipIndices, Context cx, Scriptable scope) {
        Object[] sparse;
        int count = objects.length;
        int skipCount = 0;
        if (skipIndices != null) {
            skipCount = skipIndices.length;
        }
        int length = count + skipCount;
        if (length > 1 && skipCount * 2 < length) {
            if (skipCount == 0) {
                sparse = objects;
            } else {
                sparse = new Object[length];
                int skip = 0;
                int j = 0;
                for (int i = 0; i != length; i++) {
                    if (skip != skipCount && skipIndices[skip] == i) {
                        sparse[i] = Scriptable.NOT_FOUND;
                        skip++;
                    } else {
                        sparse[i] = objects[j];
                        j++;
                    }
                }
            }
            return cx.newArray(scope, sparse);
        }
        Scriptable array = cx.newArray(scope, length);
        int skip2 = 0;
        int j2 = 0;
        for (int i2 = 0; i2 != length; i2++) {
            if (skip2 != skipCount && skipIndices[skip2] == i2) {
                skip2++;
            } else {
                array.put(i2, array, objects[j2]);
                j2++;
            }
        }
        return array;
    }

    @Deprecated
    public static Scriptable newObjectLiteral(Object[] propertyIds, Object[] propertyValues, Context cx, Scriptable scope) {
        return newObjectLiteral(propertyIds, propertyValues, null, cx, scope);
    }

    public static Scriptable newObjectLiteral(Object[] propertyIds, Object[] propertyValues, int[] getterSetters, Context cx, Scriptable scope) {
        int end;
        Scriptable object = cx.newObject(scope);
        if (propertyIds != null) {
            end = propertyIds.length;
        } else {
            end = 0;
        }
        for (int i = 0; i != end; i++) {
            Object id = propertyIds[i];
            int getterSetter = getterSetters == null ? 0 : getterSetters[i];
            Object value = propertyValues[i];
            if (getterSetter == 0) {
                if (id instanceof Symbol) {
                    Symbol sym = (Symbol) id;
                    SymbolScriptable so = (SymbolScriptable) object;
                    so.put(sym, object, value);
                } else if (id instanceof Integer) {
                    int index = ((Integer) id).intValue();
                    object.put(index, object, value);
                } else {
                    String stringId = toString(id);
                    if (isSpecialProperty(stringId)) {
                        Ref ref = specialRef(object, stringId, cx, scope);
                        ref.set(cx, scope, value);
                    } else {
                        object.put(stringId, object, value);
                    }
                }
            } else {
                ScriptableObject so2 = (ScriptableObject) object;
                Callable getterOrSetter = (Callable) value;
                boolean isSetter = true;
                if (getterSetter != 1) {
                    isSetter = false;
                }
                String key = id instanceof String ? (String) id : null;
                int index2 = key == null ? ((Integer) id).intValue() : 0;
                so2.setGetterOrSetter(key, index2, getterOrSetter, isSetter);
            }
        }
        return object;
    }

    public static boolean isArrayObject(Object obj) {
        return (obj instanceof NativeArray) || (obj instanceof Arguments);
    }

    public static Object[] getArrayElements(Scriptable object) {
        Context cx = Context.getContext();
        long longLen = NativeArray.getLengthProperty(cx, object);
        if (longLen > 2147483647L) {
            throw new IllegalArgumentException();
        }
        int len = (int) longLen;
        if (len == 0) {
            return emptyArgs;
        }
        Object[] result = new Object[len];
        for (int i = 0; i < len; i++) {
            Object elem = ScriptableObject.getProperty(object, i);
            result[i] = elem == Scriptable.NOT_FOUND ? Undefined.instance : elem;
        }
        return result;
    }

    static void checkDeprecated(Context cx, String name) {
        int version = cx.getLanguageVersion();
        if (version >= 140 || version == 0) {
            String msg = getMessageById("msg.deprec.ctor", name);
            if (version != 0) {
                throw Context.reportRuntimeError(msg);
            }
            Context.reportWarning(msg);
        }
    }

    @Deprecated
    public static String getMessage0(String messageId) {
        return getMessage(messageId, null);
    }

    @Deprecated
    public static String getMessage1(String messageId, Object arg1) {
        Object[] arguments = {arg1};
        return getMessage(messageId, arguments);
    }

    @Deprecated
    public static String getMessage2(String messageId, Object arg1, Object arg2) {
        Object[] arguments = {arg1, arg2};
        return getMessage(messageId, arguments);
    }

    @Deprecated
    public static String getMessage3(String messageId, Object arg1, Object arg2, Object arg3) {
        Object[] arguments = {arg1, arg2, arg3};
        return getMessage(messageId, arguments);
    }

    @Deprecated
    public static String getMessage4(String messageId, Object arg1, Object arg2, Object arg3, Object arg4) {
        Object[] arguments = {arg1, arg2, arg3, arg4};
        return getMessage(messageId, arguments);
    }

    @Deprecated
    public static String getMessage(String messageId, Object[] arguments) {
        return messageProvider.getMessage(messageId, arguments);
    }

    public static String getMessageById(String messageId, Object... args) {
        return messageProvider.getMessage(messageId, args);
    }

    private static class DefaultMessageProvider implements MessageProvider {
        private DefaultMessageProvider() {
        }

        @Override // org.mozilla.javascript.ScriptRuntime.MessageProvider
        public String getMessage(String messageId, Object[] arguments) {
            Context cx = Context.getCurrentContext();
            Locale locale = cx != null ? cx.getLocale() : Locale.getDefault();
            ResourceBundle rb = ResourceBundle.getBundle("org.mozilla.javascript.resources.Messages", locale);
            try {
                String formatString = rb.getString(messageId);
                MessageFormat formatter = new MessageFormat(formatString);
                return formatter.format(arguments);
            } catch (MissingResourceException e) {
                throw new RuntimeException("no message resource found for message property " + messageId);
            }
        }
    }

    public static EcmaError constructError(String error, String message) {
        int[] linep = new int[1];
        String filename = Context.getSourcePositionFromStack(linep);
        return constructError(error, message, filename, linep[0], null, 0);
    }

    public static EcmaError constructError(String error, String message, int lineNumberDelta) {
        int[] linep = new int[1];
        String filename = Context.getSourcePositionFromStack(linep);
        if (linep[0] != 0) {
            linep[0] = linep[0] + lineNumberDelta;
        }
        return constructError(error, message, filename, linep[0], null, 0);
    }

    public static EcmaError constructError(String error, String message, String sourceName, int lineNumber, String lineSource, int columnNumber) {
        return new EcmaError(error, message, sourceName, lineNumber, lineSource, columnNumber);
    }

    public static EcmaError rangeError(String message) {
        return constructError("RangeError", message);
    }

    public static EcmaError rangeErrorById(String messageId, Object... args) {
        String msg = getMessageById(messageId, args);
        return rangeError(msg);
    }

    public static EcmaError typeError(String message) {
        return constructError("TypeError", message);
    }

    public static EcmaError typeErrorById(String messageId, Object... args) {
        String msg = getMessageById(messageId, args);
        return typeError(msg);
    }

    @Deprecated
    public static EcmaError typeError0(String messageId) {
        String msg = getMessage0(messageId);
        return typeError(msg);
    }

    @Deprecated
    public static EcmaError typeError1(String messageId, Object arg1) {
        String msg = getMessage1(messageId, arg1);
        return typeError(msg);
    }

    @Deprecated
    public static EcmaError typeError2(String messageId, Object arg1, Object arg2) {
        String msg = getMessage2(messageId, arg1, arg2);
        return typeError(msg);
    }

    @Deprecated
    public static EcmaError typeError3(String messageId, String arg1, String arg2, String arg3) {
        String msg = getMessage3(messageId, arg1, arg2, arg3);
        return typeError(msg);
    }

    public static RuntimeException undefReadError(Object object, Object id) {
        return typeErrorById("msg.undef.prop.read", toString(object), toString(id));
    }

    public static RuntimeException undefCallError(Object object, Object id) {
        return typeErrorById("msg.undef.method.call", toString(object), toString(id));
    }

    public static RuntimeException undefWriteError(Object object, Object id, Object value) {
        return typeErrorById("msg.undef.prop.write", toString(object), toString(id), toString(value));
    }

    private static RuntimeException undefDeleteError(Object object, Object id) {
        throw typeErrorById("msg.undef.prop.delete", toString(object), toString(id));
    }

    public static RuntimeException notFoundError(Scriptable object, String property) {
        String msg = getMessageById("msg.is.not.defined", property);
        throw constructError("ReferenceError", msg);
    }

    public static RuntimeException notFunctionError(Object value) {
        return notFunctionError(value, value);
    }

    public static RuntimeException notFunctionError(Object value, Object messageHelper) {
        String msg = messageHelper == null ? "null" : messageHelper.toString();
        if (value == Scriptable.NOT_FOUND) {
            return typeErrorById("msg.function.not.found", msg);
        }
        return typeErrorById("msg.isnt.function", msg, typeof(value));
    }

    public static RuntimeException notFunctionError(Object obj, Object value, String propertyName) {
        String objString = toString(obj);
        if (obj instanceof NativeFunction) {
            int paren = objString.indexOf(41);
            int curly = objString.indexOf(123, paren);
            if (curly > -1) {
                objString = objString.substring(0, curly + 1) + "...}";
            }
        }
        if (value == Scriptable.NOT_FOUND) {
            return typeErrorById("msg.function.not.found.in", propertyName, objString);
        }
        return typeErrorById("msg.isnt.function.in", propertyName, objString, typeof(value));
    }

    private static RuntimeException notXmlError(Object value) {
        throw typeErrorById("msg.isnt.xml.object", toString(value));
    }

    public static EcmaError syntaxError(String message) {
        return constructError("SyntaxError", message);
    }

    public static EcmaError syntaxErrorById(String messageId, Object... args) {
        String msg = getMessageById(messageId, args);
        return syntaxError(msg);
    }

    private static void warnAboutNonJSObject(Object nonJSObject) {
        String omitParam = getMessageById("params.omit.non.js.object.warning", new Object[0]);
        if (!"true".equals(omitParam)) {
            String message = getMessageById("msg.non.js.object.warning", nonJSObject, nonJSObject.getClass().getName());
            Context.reportWarning(message);
            System.err.println(message);
        }
    }

    public static RegExpProxy getRegExpProxy(Context cx) {
        return cx.getRegExpProxy();
    }

    public static void setRegExpProxy(Context cx, RegExpProxy proxy) {
        if (proxy == null) {
            throw new IllegalArgumentException();
        }
        cx.regExpProxy = proxy;
    }

    public static RegExpProxy checkRegExpProxy(Context cx) {
        RegExpProxy result = getRegExpProxy(cx);
        if (result == null) {
            throw Context.reportRuntimeErrorById("msg.no.regexp", new Object[0]);
        }
        return result;
    }

    public static Scriptable wrapRegExp(Context cx, Scriptable scope, Object compiled) {
        return cx.getRegExpProxy().wrapRegExp(cx, scope, compiled);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static Scriptable getTemplateLiteralCallSite(Context cx, Scriptable scope, Object[] objArr, int index) {
        Object[] objArr2 = objArr[index];
        if (objArr2 instanceof Scriptable) {
            return (Scriptable) objArr2;
        }
        if (!(objArr2 instanceof String[])) {
            throw new AssertionError();
        }
        Object[] objArr3 = (String[]) objArr2;
        if ((objArr3.length & 1) != 0) {
            throw new AssertionError();
        }
        ScriptableObject scriptableObject = (ScriptableObject) cx.newArray(scope, objArr3.length >>> 1);
        ScriptableObject rawObj = (ScriptableObject) cx.newArray(scope, objArr3.length >>> 1);
        scriptableObject.put("raw", scriptableObject, rawObj);
        scriptableObject.setAttributes("raw", 2);
        int n = objArr3.length;
        for (int i = 0; i < n; i += 2) {
            int idx = i >>> 1;
            scriptableObject.put(idx, scriptableObject, objArr3[i] == null ? Undefined.instance : objArr3[i]);
            rawObj.put(idx, rawObj, objArr3[i + 1]);
        }
        AbstractEcmaObjectOperations.setIntegrityLevel(cx, rawObj, AbstractEcmaObjectOperations.INTEGRITY_LEVEL.FROZEN);
        AbstractEcmaObjectOperations.setIntegrityLevel(cx, scriptableObject, AbstractEcmaObjectOperations.INTEGRITY_LEVEL.FROZEN);
        objArr[index] = scriptableObject;
        return scriptableObject;
    }

    private static XMLLib currentXMLLib(Context cx) {
        if (cx.topCallScope == null) {
            throw new IllegalStateException();
        }
        XMLLib xmlLib = cx.cachedXMLLib;
        if (xmlLib == null) {
            xmlLib = XMLLib.extractFromScope(cx.topCallScope);
            if (xmlLib == null) {
                throw new IllegalStateException();
            }
            cx.cachedXMLLib = xmlLib;
        }
        return xmlLib;
    }

    public static String escapeAttributeValue(Object value, Context cx) {
        XMLLib xmlLib = currentXMLLib(cx);
        return xmlLib.escapeAttributeValue(value);
    }

    public static String escapeTextValue(Object value, Context cx) {
        XMLLib xmlLib = currentXMLLib(cx);
        return xmlLib.escapeTextValue(value);
    }

    public static Ref memberRef(Object obj, Object elem, Context cx, int memberTypeFlags) {
        if (!(obj instanceof XMLObject)) {
            throw notXmlError(obj);
        }
        XMLObject xmlObject = (XMLObject) obj;
        return xmlObject.memberRef(cx, elem, memberTypeFlags);
    }

    public static Ref memberRef(Object obj, Object namespace, Object elem, Context cx, int memberTypeFlags) {
        if (!(obj instanceof XMLObject)) {
            throw notXmlError(obj);
        }
        XMLObject xmlObject = (XMLObject) obj;
        return xmlObject.memberRef(cx, namespace, elem, memberTypeFlags);
    }

    public static Ref nameRef(Object name, Context cx, Scriptable scope, int memberTypeFlags) {
        XMLLib xmlLib = currentXMLLib(cx);
        return xmlLib.nameRef(cx, name, scope, memberTypeFlags);
    }

    public static Ref nameRef(Object namespace, Object name, Context cx, Scriptable scope, int memberTypeFlags) {
        XMLLib xmlLib = currentXMLLib(cx);
        return xmlLib.nameRef(cx, namespace, name, scope, memberTypeFlags);
    }

    public static void storeUint32Result(Context cx, long value) {
        if ((value >>> 32) != 0) {
            throw new IllegalArgumentException();
        }
        cx.scratchUint32 = value;
    }

    public static long lastUint32Result(Context cx) {
        long value = cx.scratchUint32;
        if ((value >>> 32) != 0) {
            throw new IllegalStateException();
        }
        return value;
    }

    private static void storeScriptable(Context cx, Scriptable value) {
        if (cx.scratchScriptable != null) {
            throw new IllegalStateException();
        }
        cx.scratchScriptable = value;
    }

    public static Scriptable lastStoredScriptable(Context cx) {
        Scriptable result = cx.scratchScriptable;
        cx.scratchScriptable = null;
        return result;
    }

    static String makeUrlForGeneratedScript(boolean isEval, String masterScriptUrl, int masterScriptLine) {
        return isEval ? masterScriptUrl + '#' + masterScriptLine + "(eval)" : masterScriptUrl + '#' + masterScriptLine + "(Function)";
    }

    static boolean isGeneratedScript(String sourceUrl) {
        return sourceUrl.indexOf("(eval)") >= 0 || sourceUrl.indexOf("(Function)") >= 0;
    }

    static boolean isSymbol(Object obj) {
        return ((obj instanceof NativeSymbol) && ((NativeSymbol) obj).isSymbol()) || (obj instanceof SymbolKey);
    }

    private static RuntimeException errorWithClassName(String msg, Object val) {
        return Context.reportRuntimeErrorById(msg, val.getClass().getName());
    }

    public static JavaScriptException throwError(Context cx, Scriptable scope, String message) {
        int[] linep = {0};
        String filename = Context.getSourcePositionFromStack(linep);
        Scriptable error = newBuiltinObject(cx, scope, TopLevel.Builtins.Error, new Object[]{message, filename, Integer.valueOf(linep[0])});
        return new JavaScriptException(error, filename, linep[0]);
    }

    public static JavaScriptException throwCustomError(Context cx, Scriptable scope, String constructorName, String message) {
        int[] linep = {0};
        String filename = Context.getSourcePositionFromStack(linep);
        Scriptable error = cx.newObject(scope, constructorName, new Object[]{message, filename, Integer.valueOf(linep[0])});
        return new JavaScriptException(error, filename, linep[0]);
    }
}
