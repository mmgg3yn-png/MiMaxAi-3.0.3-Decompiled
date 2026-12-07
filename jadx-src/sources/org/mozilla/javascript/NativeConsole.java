package org.mozilla.javascript;

import com.mimax.ai.BuildConfig;
import java.io.Serializable;
import java.math.BigInteger;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
public class NativeConsole extends IdScriptableObject {
    private static final String DEFAULT_LABEL = "default";
    private static final int Id_assert = 8;
    private static final int Id_count = 9;
    private static final int Id_countReset = 10;
    private static final int Id_debug = 3;
    private static final int Id_error = 7;
    private static final int Id_info = 5;
    private static final int Id_log = 4;
    private static final int Id_time = 11;
    private static final int Id_timeEnd = 12;
    private static final int Id_timeLog = 13;
    private static final int Id_toSource = 1;
    private static final int Id_trace = 2;
    private static final int Id_warn = 6;
    private static final int LAST_METHOD_ID = 13;
    private static final int MAX_ID = 13;
    private static final long serialVersionUID = 5694613212458273057L;
    private final ConsolePrinter printer;
    private static final Object CONSOLE_TAG = "Console";
    private static final Pattern FMT_REG = Pattern.compile("%[sfdioOc%]");
    private final Map<String, Long> timers = new ConcurrentHashMap();
    private final Map<String, AtomicInteger> counters = new ConcurrentHashMap();

    public interface ConsolePrinter extends Serializable {
        void print(Context context, Scriptable scriptable, Level level, Object[] objArr, ScriptStackElement[] scriptStackElementArr);
    }

    public enum Level {
        TRACE,
        DEBUG,
        INFO,
        WARN,
        ERROR
    }

    public static void init(Scriptable scope, boolean sealed, ConsolePrinter printer) {
        NativeConsole obj = new NativeConsole(printer);
        obj.activatePrototypeMap(13);
        obj.setPrototype(getObjectPrototype(scope));
        obj.setParentScope(scope);
        if (sealed) {
            obj.sealObject();
        }
        ScriptableObject.defineProperty(scope, "console", obj, 2);
    }

    private NativeConsole(ConsolePrinter printer) {
        this.printer = printer;
    }

    @Override // org.mozilla.javascript.ScriptableObject, org.mozilla.javascript.Scriptable
    public String getClassName() {
        return "Console";
    }

    @Override // org.mozilla.javascript.IdScriptableObject
    protected void initPrototypeId(int id) {
        int arity;
        String name;
        if (id > 13) {
            throw new IllegalStateException(String.valueOf(id));
        }
        switch (id) {
            case 1:
                arity = 0;
                name = "toSource";
                break;
            case 2:
                arity = 1;
                name = "trace";
                break;
            case 3:
                arity = 1;
                name = BuildConfig.BUILD_TYPE;
                break;
            case 4:
                arity = 1;
                name = "log";
                break;
            case 5:
                arity = 1;
                name = "info";
                break;
            case 6:
                arity = 1;
                name = "warn";
                break;
            case 7:
                arity = 1;
                name = "error";
                break;
            case 8:
                arity = 2;
                name = "assert";
                break;
            case 9:
                arity = 1;
                name = "count";
                break;
            case 10:
                arity = 1;
                name = "countReset";
                break;
            case 11:
                arity = 1;
                name = "time";
                break;
            case 12:
                arity = 1;
                name = "timeEnd";
                break;
            case 13:
                arity = 2;
                name = "timeLog";
                break;
            default:
                throw new IllegalStateException(String.valueOf(id));
        }
        initPrototypeMethod(CONSOLE_TAG, id, name, arity);
    }

    @Override // org.mozilla.javascript.IdScriptableObject, org.mozilla.javascript.IdFunctionCall
    public Object execIdCall(IdFunctionObject f, Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        if (!f.hasTag(CONSOLE_TAG)) {
            return super.execIdCall(f, cx, scope, thisObj, args);
        }
        int methodId = f.methodId();
        switch (methodId) {
            case 1:
                return "Console";
            case 2:
                ScriptStackElement[] stack = new EvaluatorException("[object Object]").getScriptStack();
                this.printer.print(cx, scope, Level.TRACE, args, stack);
                break;
            case 3:
                this.printer.print(cx, scope, Level.DEBUG, args, null);
                break;
            case 4:
            case 5:
                this.printer.print(cx, scope, Level.INFO, args, null);
                break;
            case 6:
                this.printer.print(cx, scope, Level.WARN, args, null);
                break;
            case 7:
                this.printer.print(cx, scope, Level.ERROR, args, null);
                break;
            case 8:
                jsAssert(cx, scope, args);
                break;
            case 9:
                count(cx, scope, args);
                break;
            case 10:
                countReset(cx, scope, args);
                break;
            case 11:
                time(cx, scope, args);
                break;
            case 12:
                timeEnd(cx, scope, args);
                break;
            case 13:
                timeLog(cx, scope, args);
                break;
            default:
                throw new IllegalStateException(String.valueOf(methodId));
        }
        return Undefined.instance;
    }

    private void print(Context cx, Scriptable scope, Level level, String msg) {
        this.printer.print(cx, scope, level, new String[]{msg}, null);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static String format(Context cx, Scriptable scope, Object[] args) {
        Object val;
        String replaceArg;
        String replaceArg2;
        if (args == null || args.length == 0) {
            return "";
        }
        StringBuffer buffer = new StringBuffer();
        int argIndex = 0;
        Object first = args[0];
        if ((first instanceof String) || (first instanceof ConsString)) {
            String msg = first.toString();
            Matcher matcher = FMT_REG.matcher(msg);
            argIndex = 1;
            while (matcher.find()) {
                String placeHolder = matcher.group();
                if (placeHolder.equals("%%")) {
                    replaceArg2 = "%";
                } else if (argIndex >= args.length) {
                    replaceArg2 = placeHolder;
                    argIndex++;
                } else {
                    val = args[argIndex];
                    switch (placeHolder) {
                        case "%s":
                            replaceArg = formatString(val);
                            break;
                        case "%d":
                        case "%i":
                            replaceArg = formatInt(val);
                            break;
                        case "%f":
                            replaceArg = formatFloat(val);
                            break;
                        case "%o":
                        case "%O":
                            replaceArg = formatObj(cx, scope, val);
                            break;
                        default:
                            replaceArg = "";
                            break;
                    }
                    argIndex++;
                    replaceArg2 = replaceArg;
                }
                matcher.appendReplacement(buffer, Matcher.quoteReplacement(replaceArg2));
            }
            matcher.appendTail(buffer);
        }
        for (int i = argIndex; i < args.length; i++) {
            if (buffer.length() > 0) {
                buffer.append(' ');
            }
            Object val2 = args[i];
            if (val2 instanceof String) {
                buffer.append(formatString(val2));
            } else {
                buffer.append(formatObj(cx, scope, val2));
            }
        }
        return buffer.toString();
    }

    private static String formatString(Object val) {
        if (val instanceof BigInteger) {
            return ScriptRuntime.toString(val) + "n";
        }
        if (ScriptRuntime.isSymbol(val)) {
            return val.toString();
        }
        return ScriptRuntime.toString(val);
    }

    private static String formatInt(Object val) {
        if (val instanceof BigInteger) {
            return ScriptRuntime.bigIntToString((BigInteger) val, 10) + "n";
        }
        if (ScriptRuntime.isSymbol(val)) {
            return ScriptRuntime.NaNobj.toString();
        }
        double number = ScriptRuntime.toNumber(val);
        if (Double.isInfinite(number) || Double.isNaN(number)) {
            return ScriptRuntime.toString(number);
        }
        return String.valueOf((long) number);
    }

    private static String formatFloat(Object val) {
        if ((val instanceof BigInteger) || ScriptRuntime.isSymbol(val)) {
            return ScriptRuntime.NaNobj.toString();
        }
        return ScriptRuntime.numberToString(ScriptRuntime.toNumber(val), 10);
    }

    private static String formatObj(Context cx, Scriptable scope, final Object arg) {
        if (arg == null) {
            return "null";
        }
        if (Undefined.isUndefined(arg)) {
            return Undefined.SCRIPTABLE_UNDEFINED.toString();
        }
        if (arg instanceof NativeError) {
            NativeError err = (NativeError) arg;
            String msg = err.toString();
            return (msg + "\n") + err.get("stack");
        }
        try {
            Callable replacer = new Callable() { // from class: org.mozilla.javascript.NativeConsole.1
                @Override // org.mozilla.javascript.Callable
                public Object call(Context callCx, Scriptable callScope, Scriptable callThisObj, Object[] callArgs) {
                    Object value = callArgs[1];
                    while (value instanceof Delegator) {
                        value = ((Delegator) value).getDelegee();
                    }
                    if (value instanceof BaseFunction) {
                        StringBuilder sb = new StringBuilder();
                        sb.append("function ").append(((BaseFunction) value).getFunctionName()).append("() {...}");
                        return sb.toString();
                    }
                    if (value instanceof Callable) {
                        return ScriptRuntime.toString(value);
                    }
                    if (arg instanceof NativeError) {
                        return ((NativeError) arg).toString();
                    }
                    return value;
                }
            };
            Object stringify = NativeJSON.stringify(cx, scope, arg, replacer, null);
            return ScriptRuntime.toString(stringify);
        } catch (EcmaError e) {
            if ("TypeError".equals(e.getName())) {
                return ScriptRuntime.toString(arg);
            }
            throw e;
        }
    }

    private void jsAssert(Context cx, Scriptable scope, Object[] args) {
        Object[] args2 = args;
        if (args2 == null || args2.length <= 0 || !ScriptRuntime.toBoolean(args2[0])) {
            if (args2 == null || args2.length < 2) {
                this.printer.print(cx, scope, Level.ERROR, new String[]{"Assertion failed: console.assert"}, null);
                return;
            }
            Object first = args2[1];
            if (first instanceof String) {
                args2[1] = "Assertion failed: " + first;
                Object[] newArgs = new Object[args2.length - 1];
                System.arraycopy(args2, 1, newArgs, 0, newArgs.length);
                args2 = newArgs;
            } else {
                args2[0] = "Assertion failed:";
            }
            this.printer.print(cx, scope, Level.ERROR, args2, null);
        }
    }

    private void count(Context cx, Scriptable scope, Object[] args) {
        String label = args.length > 0 ? ScriptRuntime.toString(args[0]) : DEFAULT_LABEL;
        int count = this.counters.computeIfAbsent(label, new java.util.function.Function() { // from class: org.mozilla.javascript.NativeConsole$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                return NativeConsole.lambda$count$0((String) obj);
            }
        }).incrementAndGet();
        print(cx, scope, Level.INFO, label + ": " + count);
    }

    static /* synthetic */ AtomicInteger lambda$count$0(String l) {
        return new AtomicInteger(0);
    }

    private void countReset(Context cx, Scriptable scope, Object[] args) {
        String label = args.length > 0 ? ScriptRuntime.toString(args[0]) : DEFAULT_LABEL;
        AtomicInteger counter = this.counters.remove(label);
        if (counter == null) {
            print(cx, scope, Level.WARN, "Count for '" + label + "' does not exist.");
        }
    }

    private void time(Context cx, Scriptable scope, Object[] args) {
        String label = args.length > 0 ? ScriptRuntime.toString(args[0]) : DEFAULT_LABEL;
        Long start = this.timers.get(label);
        if (start != null) {
            print(cx, scope, Level.WARN, "Timer '" + label + "' already exists.");
        } else {
            this.timers.put(label, Long.valueOf(System.nanoTime()));
        }
    }

    private void timeEnd(Context cx, Scriptable scope, Object[] args) {
        String label = args.length > 0 ? ScriptRuntime.toString(args[0]) : DEFAULT_LABEL;
        Long start = this.timers.remove(label);
        if (start == null) {
            print(cx, scope, Level.WARN, "Timer '" + label + "' does not exist.");
        } else {
            print(cx, scope, Level.INFO, label + ": " + nano2Milli(Long.valueOf(System.nanoTime() - start.longValue())) + "ms");
        }
    }

    private void timeLog(Context cx, Scriptable scope, Object[] args) {
        String label = args.length > 0 ? ScriptRuntime.toString(args[0]) : DEFAULT_LABEL;
        Long start = this.timers.get(label);
        if (start == null) {
            print(cx, scope, Level.WARN, "Timer '" + label + "' does not exist.");
            return;
        }
        StringBuilder msg = new StringBuilder(label + ": " + nano2Milli(Long.valueOf(System.nanoTime() - start.longValue())) + "ms");
        if (args.length > 1) {
            for (int i = 1; i < args.length; i++) {
                msg.append(" ").append(ScriptRuntime.toString(args[i]));
            }
        }
        print(cx, scope, Level.INFO, msg.toString());
    }

    private double nano2Milli(Long nano) {
        return nano.longValue() / 1000000.0d;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // org.mozilla.javascript.IdScriptableObject
    protected int findPrototypeId(String s) {
        char c;
        switch (s.hashCode()) {
            case -1781441930:
                if (s.equals("toSource")) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case -1408208058:
                if (s.equals("assert")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case -1313952050:
                if (s.equals("timeEnd")) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case -1313945289:
                if (s.equals("timeLog")) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case -1047581312:
                if (s.equals("countReset")) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case 107332:
                if (s.equals("log")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 3237038:
                if (s.equals("info")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3560141:
                if (s.equals("time")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 3641990:
                if (s.equals("warn")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 94851343:
                if (s.equals("count")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 95458899:
                if (s.equals(BuildConfig.BUILD_TYPE)) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 96784904:
                if (s.equals("error")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 110620997:
                if (s.equals("trace")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                return 4;
            case 1:
                return 5;
            case 2:
                return 11;
            case 3:
                return 6;
            case 4:
                return 9;
            case 5:
                return 3;
            case 6:
                return 7;
            case 7:
                return 2;
            case '\b':
                return 8;
            case '\t':
                return 12;
            case '\n':
                return 13;
            case 11:
                return 1;
            case '\f':
                return 10;
            default:
                return 0;
        }
    }
}
