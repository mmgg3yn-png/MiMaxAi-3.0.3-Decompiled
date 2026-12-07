package org.mozilla.javascript;

/* loaded from: classes.dex */
final class NativeMath extends ScriptableObject {
    private static final Double Double32 = Double.valueOf(32.0d);
    private static final double LOG2E = 1.4426950408889634d;
    private static final String MATH_TAG = "Math";
    private static final long serialVersionUID = -8838847185801131569L;

    static void init(Scriptable scope, boolean sealed) {
        NativeMath math = new NativeMath();
        math.setPrototype(getObjectPrototype(scope));
        math.setParentScope(scope);
        math.defineProperty("toSource", MATH_TAG, 7);
        math.defineProperty(scope, "abs", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda0
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object abs;
                abs = NativeMath.abs(context, scriptable, scriptable2, objArr);
                return abs;
            }
        }, 2, 3);
        math.defineProperty(scope, "acos", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda2
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object acos;
                acos = NativeMath.acos(context, scriptable, scriptable2, objArr);
                return acos;
            }
        }, 2, 3);
        math.defineProperty(scope, "acosh", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda14
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object acosh;
                acosh = NativeMath.acosh(context, scriptable, scriptable2, objArr);
                return acosh;
            }
        }, 2, 3);
        math.defineProperty(scope, "asin", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda20
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object asin;
                asin = NativeMath.asin(context, scriptable, scriptable2, objArr);
                return asin;
            }
        }, 2, 3);
        math.defineProperty(scope, "asinh", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda21
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object asinh;
                asinh = NativeMath.asinh(context, scriptable, scriptable2, objArr);
                return asinh;
            }
        }, 2, 3);
        math.defineProperty(scope, "atan", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda23
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object atan;
                atan = NativeMath.atan(context, scriptable, scriptable2, objArr);
                return atan;
            }
        }, 2, 3);
        math.defineProperty(scope, "atanh", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda24
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object atanh;
                atanh = NativeMath.atanh(context, scriptable, scriptable2, objArr);
                return atanh;
            }
        }, 2, 3);
        math.defineProperty(scope, "atan2", 2, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda25
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object atan2;
                atan2 = NativeMath.atan2(context, scriptable, scriptable2, objArr);
                return atan2;
            }
        }, 2, 3);
        math.defineProperty(scope, "cbrt", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda26
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object cbrt;
                cbrt = NativeMath.cbrt(context, scriptable, scriptable2, objArr);
                return cbrt;
            }
        }, 2, 3);
        math.defineProperty(scope, "ceil", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda27
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object ceil;
                ceil = NativeMath.ceil(context, scriptable, scriptable2, objArr);
                return ceil;
            }
        }, 2, 3);
        math.defineProperty(scope, "clz32", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda11
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object clz32;
                clz32 = NativeMath.clz32(context, scriptable, scriptable2, objArr);
                return clz32;
            }
        }, 2, 3);
        math.defineProperty(scope, "cos", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda22
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object cos;
                cos = NativeMath.cos(context, scriptable, scriptable2, objArr);
                return cos;
            }
        }, 2, 3);
        math.defineProperty(scope, "cosh", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda28
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object cosh;
                cosh = NativeMath.cosh(context, scriptable, scriptable2, objArr);
                return cosh;
            }
        }, 2, 3);
        math.defineProperty(scope, "exp", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda29
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object exp;
                exp = NativeMath.exp(context, scriptable, scriptable2, objArr);
                return exp;
            }
        }, 2, 3);
        math.defineProperty(scope, "expm1", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda30
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object expm1;
                expm1 = NativeMath.expm1(context, scriptable, scriptable2, objArr);
                return expm1;
            }
        }, 2, 3);
        math.defineProperty(scope, "floor", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda31
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object floor;
                floor = NativeMath.floor(context, scriptable, scriptable2, objArr);
                return floor;
            }
        }, 2, 3);
        math.defineProperty(scope, "fround", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda32
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object fround;
                fround = NativeMath.fround(context, scriptable, scriptable2, objArr);
                return fround;
            }
        }, 2, 3);
        math.defineProperty(scope, "hypot", 2, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda33
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object hypot;
                hypot = NativeMath.hypot(context, scriptable, scriptable2, objArr);
                return hypot;
            }
        }, 2, 3);
        math.defineProperty(scope, "imul", 2, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda34
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object imul;
                imul = NativeMath.imul(context, scriptable, scriptable2, objArr);
                return imul;
            }
        }, 2, 3);
        math.defineProperty(scope, "log", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda1
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object log;
                log = NativeMath.log(context, scriptable, scriptable2, objArr);
                return log;
            }
        }, 2, 3);
        math.defineProperty(scope, "log1p", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda3
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object log1p;
                log1p = NativeMath.log1p(context, scriptable, scriptable2, objArr);
                return log1p;
            }
        }, 2, 3);
        math.defineProperty(scope, "log10", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda4
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object log10;
                log10 = NativeMath.log10(context, scriptable, scriptable2, objArr);
                return log10;
            }
        }, 2, 3);
        math.defineProperty(scope, "log2", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda5
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object log2;
                log2 = NativeMath.log2(context, scriptable, scriptable2, objArr);
                return log2;
            }
        }, 2, 3);
        math.defineProperty(scope, "max", 2, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda6
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object max;
                max = NativeMath.max(context, scriptable, scriptable2, objArr);
                return max;
            }
        }, 2, 3);
        math.defineProperty(scope, "min", 2, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda7
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object min;
                min = NativeMath.min(context, scriptable, scriptable2, objArr);
                return min;
            }
        }, 2, 3);
        math.defineProperty(scope, "pow", 2, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda8
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object pow;
                pow = NativeMath.pow(context, scriptable, scriptable2, objArr);
                return pow;
            }
        }, 2, 3);
        math.defineProperty(scope, "random", 0, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda9
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object random;
                random = NativeMath.random(context, scriptable, scriptable2, objArr);
                return random;
            }
        }, 2, 3);
        math.defineProperty(scope, "round", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda10
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object round;
                round = NativeMath.round(context, scriptable, scriptable2, objArr);
                return round;
            }
        }, 2, 3);
        math.defineProperty(scope, "sign", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda12
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object sign;
                sign = NativeMath.sign(context, scriptable, scriptable2, objArr);
                return sign;
            }
        }, 2, 3);
        math.defineProperty(scope, "sin", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda13
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object sin;
                sin = NativeMath.sin(context, scriptable, scriptable2, objArr);
                return sin;
            }
        }, 2, 3);
        math.defineProperty(scope, "sinh", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda15
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object sinh;
                sinh = NativeMath.sinh(context, scriptable, scriptable2, objArr);
                return sinh;
            }
        }, 2, 3);
        math.defineProperty(scope, "sqrt", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda16
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object sqrt;
                sqrt = NativeMath.sqrt(context, scriptable, scriptable2, objArr);
                return sqrt;
            }
        }, 2, 3);
        math.defineProperty(scope, "tan", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda17
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object tan;
                tan = NativeMath.tan(context, scriptable, scriptable2, objArr);
                return tan;
            }
        }, 2, 3);
        math.defineProperty(scope, "tanh", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda18
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object tanh;
                tanh = NativeMath.tanh(context, scriptable, scriptable2, objArr);
                return tanh;
            }
        }, 2, 3);
        math.defineProperty(scope, "trunc", 1, new Callable() { // from class: org.mozilla.javascript.NativeMath$$ExternalSyntheticLambda19
            @Override // org.mozilla.javascript.Callable
            public final Object call(Context context, Scriptable scriptable, Scriptable scriptable2, Object[] objArr) {
                Object trunc;
                trunc = NativeMath.trunc(context, scriptable, scriptable2, objArr);
                return trunc;
            }
        }, 2, 3);
        math.defineProperty("E", Double.valueOf(2.718281828459045d), 7);
        math.defineProperty("PI", Double.valueOf(3.141592653589793d), 7);
        math.defineProperty("LN10", Double.valueOf(2.302585092994046d), 7);
        math.defineProperty("LN2", Double.valueOf(0.6931471805599453d), 7);
        math.defineProperty("LOG2E", Double.valueOf(LOG2E), 7);
        math.defineProperty("LOG10E", Double.valueOf(0.4342944819032518d), 7);
        math.defineProperty("SQRT1_2", Double.valueOf(0.7071067811865476d), 7);
        math.defineProperty("SQRT2", Double.valueOf(1.4142135623730951d), 7);
        math.defineProperty(SymbolKey.TO_STRING_TAG, MATH_TAG, 3);
        ScriptableObject.defineProperty(scope, MATH_TAG, math, 2);
        if (sealed) {
            math.sealObject();
        }
    }

    private NativeMath() {
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return MATH_TAG;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object abs(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        double x2 = 0.0d;
        if (x != 0.0d) {
            x2 = x < 0.0d ? -x : x;
        }
        return ScriptRuntime.wrapNumber(x2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object acos(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x;
        double x2 = ScriptRuntime.toNumber(args, 0);
        if (!Double.isNaN(x2) && -1.0d <= x2 && x2 <= 1.0d) {
            x = Math.acos(x2);
        } else {
            x = Double.NaN;
        }
        return ScriptRuntime.wrapNumber(x);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object acosh(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        if (!Double.isNaN(x)) {
            return Double.valueOf(Math.log(Math.sqrt((x * x) - 1.0d) + x));
        }
        return ScriptRuntime.NaNobj;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object asin(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x;
        double x2 = ScriptRuntime.toNumber(args, 0);
        if (!Double.isNaN(x2) && -1.0d <= x2 && x2 <= 1.0d) {
            x = Math.asin(x2);
        } else {
            x = Double.NaN;
        }
        return ScriptRuntime.wrapNumber(x);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object asinh(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        if (Double.isInfinite(x)) {
            return Double.valueOf(x);
        }
        if (Double.isNaN(x)) {
            return ScriptRuntime.NaNobj;
        }
        if (x != 0.0d) {
            return Double.valueOf(Math.log(Math.sqrt((x * x) + 1.0d) + x));
        }
        if (1.0d / x > 0.0d) {
            return ScriptRuntime.zeroObj;
        }
        return ScriptRuntime.negativeZeroObj;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object atan(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.atan(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object atanh(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        if (Double.isNaN(x) || -1.0d > x || x > 1.0d) {
            return ScriptRuntime.NaNobj;
        }
        if (x != 0.0d) {
            return Double.valueOf(Math.log((x + 1.0d) / (1.0d - x)) * 0.5d);
        }
        if (1.0d / x > 0.0d) {
            return ScriptRuntime.zeroObj;
        }
        return ScriptRuntime.negativeZeroObj;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object atan2(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.atan2(x, ScriptRuntime.toNumber(args, 1)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object cbrt(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.cbrt(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object ceil(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.ceil(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object clz32(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        if (x == 0.0d || Double.isNaN(x) || Double.isInfinite(x)) {
            return Double32;
        }
        long n = ScriptRuntime.toUint32(x);
        if (n == 0) {
            return Double32;
        }
        int place = 0;
        if (((-65536) & n) != 0) {
            place = 0 + 16;
            n >>>= 16;
        }
        if ((65280 & n) != 0) {
            place += 8;
            n >>>= 8;
        }
        if ((240 & n) != 0) {
            place += 4;
            n >>>= 4;
        }
        if ((12 & n) != 0) {
            place += 2;
            n >>>= 2;
        }
        if ((2 & n) != 0) {
            place++;
            n >>>= 1;
        }
        if ((1 & n) != 0) {
            place++;
        }
        return Double.valueOf(32 - place);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object cos(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Double.isInfinite(x) ? Double.NaN : Math.cos(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object cosh(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.cosh(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object exp(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x;
        double x2 = ScriptRuntime.toNumber(args, 0);
        if (x2 == Double.POSITIVE_INFINITY) {
            x = x2;
        } else {
            x = x2 == Double.NEGATIVE_INFINITY ? 0.0d : Math.exp(x2);
        }
        return ScriptRuntime.wrapNumber(x);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object expm1(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.expm1(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object floor(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.floor(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object fround(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber((float) x);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object hypot(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (args == null) {
            return Double.valueOf(0.0d);
        }
        double y = 0.0d;
        boolean hasNaN = false;
        boolean hasInfinity = false;
        for (Object o : args) {
            double d = ScriptRuntime.toNumber(o);
            if (Double.isNaN(d)) {
                hasNaN = true;
            } else if (Double.isInfinite(d)) {
                hasInfinity = true;
            } else {
                y += d * d;
            }
        }
        if (hasInfinity) {
            return Double.valueOf(Double.POSITIVE_INFINITY);
        }
        if (hasNaN) {
            return Double.valueOf(Double.NaN);
        }
        return Double.valueOf(Math.sqrt(y));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object imul(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (args == null) {
            return 0;
        }
        int x = ScriptRuntime.toInt32(args, 0);
        int y = ScriptRuntime.toInt32(args, 1);
        return ScriptRuntime.wrapNumber(x * y);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object log(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(x < 0.0d ? Double.NaN : Math.log(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object log1p(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.log1p(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object log10(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.log10(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object log2(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(x < 0.0d ? Double.NaN : Math.log(x) * LOG2E);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object max(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = Double.NEGATIVE_INFINITY;
        for (int i = 0; i != args.length; i++) {
            double d = ScriptRuntime.toNumber(args[i]);
            x = Math.max(x, d);
        }
        return ScriptRuntime.wrapNumber(x);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object min(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = Double.POSITIVE_INFINITY;
        for (int i = 0; i != args.length; i++) {
            double d = ScriptRuntime.toNumber(args[i]);
            x = Math.min(x, d);
        }
        return ScriptRuntime.wrapNumber(x);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object pow(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double result;
        double x = ScriptRuntime.toNumber(args, 0);
        double y = ScriptRuntime.toNumber(args, 1);
        if (Double.isNaN(y)) {
            result = y;
        } else {
            result = 0.0d;
            if (y == 0.0d) {
                result = 1.0d;
            } else if (x != 0.0d) {
                double result2 = Math.pow(x, y);
                if (Double.isNaN(result2)) {
                    if (y == Double.POSITIVE_INFINITY) {
                        if (x < -1.0d || 1.0d < x) {
                            result = Double.POSITIVE_INFINITY;
                        } else if (-1.0d < x && x < 1.0d) {
                            result = 0.0d;
                        }
                    } else if (y == Double.NEGATIVE_INFINITY) {
                        if (x < -1.0d || 1.0d < x) {
                            result = 0.0d;
                        } else if (-1.0d < x && x < 1.0d) {
                            result = Double.POSITIVE_INFINITY;
                        }
                    } else if (x == Double.POSITIVE_INFINITY) {
                        if (y > 0.0d) {
                            result = Double.POSITIVE_INFINITY;
                        }
                    } else if (x == Double.NEGATIVE_INFINITY) {
                        long y_long = (long) y;
                        if (y_long != y || (y_long & 1) == 0) {
                            result = 0.0d;
                            if (y > 0.0d) {
                                result = Double.POSITIVE_INFINITY;
                            }
                        } else {
                            result = y > 0.0d ? Double.NEGATIVE_INFINITY : -0.0d;
                        }
                    }
                }
                result = result2;
            } else if (1.0d / x <= 0.0d) {
                long y_long2 = (long) y;
                if (y_long2 == y && (1 & y_long2) != 0) {
                    result = y > 0.0d ? -0.0d : Double.NEGATIVE_INFINITY;
                } else if (y <= 0.0d) {
                    result = Double.POSITIVE_INFINITY;
                }
            } else if (y <= 0.0d) {
                result = Double.POSITIVE_INFINITY;
            }
        }
        return ScriptRuntime.wrapNumber(result);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object random(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        return ScriptRuntime.wrapNumber(Math.random());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object round(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        if (!Double.isNaN(x) && !Double.isInfinite(x)) {
            long l = Math.round(x);
            if (l != 0) {
                x = l;
            } else if (x < 0.0d) {
                x = ScriptRuntime.negativeZero;
            } else if (x != 0.0d) {
                x = 0.0d;
            }
        }
        return ScriptRuntime.wrapNumber(x);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object sign(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        if (Double.isNaN(x)) {
            return ScriptRuntime.NaNobj;
        }
        if (x != 0.0d) {
            return Double.valueOf(Math.signum(x));
        }
        if (1.0d / x > 0.0d) {
            return ScriptRuntime.zeroObj;
        }
        return ScriptRuntime.negativeZeroObj;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object sin(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Double.isInfinite(x) ? Double.NaN : Math.sin(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object sinh(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.sinh(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object sqrt(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.sqrt(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object tan(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.tan(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object tanh(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(Math.tanh(x));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Object trunc(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        double x = ScriptRuntime.toNumber(args, 0);
        return ScriptRuntime.wrapNumber(x < 0.0d ? Math.ceil(x) : Math.floor(x));
    }
}
