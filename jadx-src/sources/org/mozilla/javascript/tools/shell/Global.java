package org.mozilla.javascript.tools.shell;

import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.ObjectInputStream;
import java.io.OutputStream;
import java.io.PrintStream;
import java.io.Reader;
import java.lang.reflect.InvocationTargetException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.net.URLConnection;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.ContextAction;
import org.mozilla.javascript.ContextFactory;
import org.mozilla.javascript.Function;
import org.mozilla.javascript.ImporterTopLevel;
import org.mozilla.javascript.NativeArray;
import org.mozilla.javascript.NativeConsole;
import org.mozilla.javascript.Script;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.ScriptableObject;
import org.mozilla.javascript.Synchronizer;
import org.mozilla.javascript.Undefined;
import org.mozilla.javascript.Wrapper;
import org.mozilla.javascript.commonjs.module.Require;
import org.mozilla.javascript.commonjs.module.RequireBuilder;
import org.mozilla.javascript.commonjs.module.provider.SoftCachingModuleScriptProvider;
import org.mozilla.javascript.commonjs.module.provider.UrlModuleSourceProvider;
import org.mozilla.javascript.serialize.ScriptableInputStream;
import org.mozilla.javascript.serialize.ScriptableOutputStream;
import org.mozilla.javascript.tools.ToolErrorReporter;

/* loaded from: classes.dex */
public class Global extends ImporterTopLevel {
    static final long serialVersionUID = 4029130780977538005L;
    boolean attemptedJLineLoad;
    private ShellConsole console;
    private HashMap<String, String> doctestCanonicalizations;
    private PrintStream errStream;
    NativeArray history;
    private InputStream inStream;
    boolean initialized;
    private PrintStream outStream;
    private QuitAction quitAction;
    private boolean sealedStdLib = false;
    private String[] prompts = {"js> ", "  > "};

    public Global() {
    }

    public Global(Context cx) {
        init(cx);
    }

    public boolean isInitialized() {
        return this.initialized;
    }

    public void initQuitAction(QuitAction quitAction) {
        if (quitAction == null) {
            throw new IllegalArgumentException("quitAction is null");
        }
        if (this.quitAction != null) {
            throw new IllegalArgumentException("The method is once-call.");
        }
        this.quitAction = quitAction;
    }

    public void init(ContextFactory factory) {
        factory.call(new ContextAction() { // from class: org.mozilla.javascript.tools.shell.Global$$ExternalSyntheticLambda0
            @Override // org.mozilla.javascript.ContextAction
            public final Object run(Context context) {
                return Global.this.m453lambda$init$0$orgmozillajavascripttoolsshellGlobal(context);
            }
        });
    }

    /* renamed from: lambda$init$0$org-mozilla-javascript-tools-shell-Global, reason: not valid java name */
    /* synthetic */ Object m453lambda$init$0$orgmozillajavascripttoolsshellGlobal(Context cx) {
        init(cx);
        return null;
    }

    public void init(Context cx) {
        initStandardObjects(cx, this.sealedStdLib);
        NativeConsole.init(this, this.sealedStdLib, new ShellConsolePrinter());
        String[] names = {"defineClass", "deserialize", "doctest", "gc", "help", "load", "loadClass", "print", "quit", "readline", "readFile", "readUrl", "runCommand", "seal", "serialize", "spawn", "sync", "toint32", "version", "write"};
        defineFunctionProperties(names, Global.class, 2);
        Environment.defineClass(this);
        Environment environment = new Environment(this);
        defineProperty("environment", environment, 2);
        this.history = (NativeArray) cx.newArray(this, 0);
        defineProperty("history", this.history, 2);
        this.initialized = true;
    }

    public Require installRequire(Context cx, List<String> modulePath, boolean sandboxed) {
        RequireBuilder rb = new RequireBuilder();
        rb.setSandboxed(sandboxed);
        List<URI> uris = new ArrayList<>();
        if (modulePath != null) {
            for (String path : modulePath) {
                try {
                    URI uri = new URI(path);
                    if (!uri.isAbsolute()) {
                        uri = new File(path).toURI().resolve("");
                    }
                    if (!uri.toString().endsWith("/")) {
                        uri = new URI(uri + "/");
                    }
                    uris.add(uri);
                } catch (URISyntaxException usx) {
                    throw new RuntimeException(usx);
                }
            }
        }
        rb.setModuleScriptProvider(new SoftCachingModuleScriptProvider(new UrlModuleSourceProvider(uris, null)));
        Require require = rb.createRequire(cx, this);
        require.install(this);
        return require;
    }

    public static void help(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        PrintStream out = getInstance(funObj).getOut();
        out.println(ToolErrorReporter.getMessage("msg.help"));
    }

    public static void gc(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        System.gc();
    }

    public static Object print(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        return doPrint(args, funObj, true);
    }

    public static Object write(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        return doPrint(args, funObj, false);
    }

    private static Object doPrint(Object[] args, Function funObj, boolean newline) {
        PrintStream out = getInstance(funObj).getOut();
        for (int i = 0; i < args.length; i++) {
            if (i > 0) {
                out.print(" ");
            }
            String s = Context.toString(args[i]);
            out.print(s);
        }
        if (newline) {
            out.println();
        }
        return Context.getUndefinedValue();
    }

    public static void quit(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        Global global = getInstance(funObj);
        if (global.quitAction != null) {
            int exitCode = args.length != 0 ? ScriptRuntime.toInt32(args[0]) : 0;
            global.quitAction.quit(cx, exitCode);
        }
    }

    public static double version(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        if (args.length > 0) {
            double d = Context.toNumber(args[0]);
            cx.setLanguageVersion((int) d);
        }
        return cx.getLanguageVersion();
    }

    public static void load(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        for (Object arg : args) {
            String file = Context.toString(arg);
            try {
                Main.processFile(cx, thisObj, file);
            } catch (IOException ioex) {
                String msg = ToolErrorReporter.getMessage("msg.couldnt.read.source", file, ioex.getMessage());
                throw Context.reportRuntimeError(msg);
            } catch (VirtualMachineError ex) {
                ex.printStackTrace();
                String msg2 = ToolErrorReporter.getMessage("msg.uncaughtJSException", ex.toString());
                throw Context.reportRuntimeError(msg2);
            }
        }
    }

    public static void defineClass(Context cx, Scriptable thisObj, Object[] args, Function funObj) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Class<?> clazz = getClass(args);
        if (!Scriptable.class.isAssignableFrom(clazz)) {
            throw reportRuntimeError("msg.must.implement.Scriptable");
        }
        ScriptableObject.defineClass(thisObj, clazz);
    }

    public static void loadClass(Context cx, Scriptable thisObj, Object[] args, Function funObj) throws IllegalAccessException, InstantiationException, NoSuchMethodException, InvocationTargetException {
        Class<?> clazz = getClass(args);
        if (!Script.class.isAssignableFrom(clazz)) {
            throw reportRuntimeError("msg.must.implement.Script");
        }
        Script script = (Script) clazz.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        script.exec(cx, thisObj);
    }

    private static Class<?> getClass(Object[] args) {
        if (args.length == 0) {
            throw reportRuntimeError("msg.expected.string.arg");
        }
        Object arg0 = args[0];
        if (arg0 instanceof Wrapper) {
            Object wrapped = ((Wrapper) arg0).unwrap();
            if (wrapped instanceof Class) {
                return (Class) wrapped;
            }
        }
        String className = Context.toString(args[0]);
        try {
            return Class.forName(className);
        } catch (ClassNotFoundException e) {
            throw reportRuntimeError("msg.class.not.found", className);
        }
    }

    public static void serialize(Context cx, Scriptable thisObj, Object[] args, Function funObj) throws IOException {
        if (args.length < 2) {
            throw Context.reportRuntimeError("Expected an object to serialize and a filename to write the serialization to");
        }
        Object obj = args[0];
        String filename = Context.toString(args[1]);
        FileOutputStream fos = new FileOutputStream(filename);
        Scriptable scope = ScriptableObject.getTopLevelScope(thisObj);
        ScriptableOutputStream out = new ScriptableOutputStream(fos, scope);
        try {
            out.writeObject(obj);
            out.close();
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                try {
                    out.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
                throw th2;
            }
        }
    }

    public static Object deserialize(Context cx, Scriptable thisObj, Object[] args, Function funObj) throws IOException, ClassNotFoundException {
        if (args.length < 1) {
            throw Context.reportRuntimeError("Expected a filename to read the serialization from");
        }
        String filename = Context.toString(args[0]);
        FileInputStream fis = new FileInputStream(filename);
        try {
            Scriptable scope = ScriptableObject.getTopLevelScope(thisObj);
            ObjectInputStream in = new ScriptableInputStream(fis, scope);
            try {
                Object deserialized = in.readObject();
                Scriptable object = Context.toObject(deserialized, scope);
                in.close();
                fis.close();
                return object;
            } finally {
            }
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                try {
                    fis.close();
                } catch (Throwable th3) {
                    th.addSuppressed(th3);
                }
                throw th2;
            }
        }
    }

    public String[] getPrompts(Context cx) {
        if (ScriptableObject.hasProperty(this, "prompts")) {
            Object promptsJS = ScriptableObject.getProperty(this, "prompts");
            if (promptsJS instanceof Scriptable) {
                Scriptable s = (Scriptable) promptsJS;
                if (ScriptableObject.hasProperty(s, 0) && ScriptableObject.hasProperty(s, 1)) {
                    Object elem0 = ScriptableObject.getProperty(s, 0);
                    if (elem0 instanceof Function) {
                        elem0 = ((Function) elem0).call(cx, this, s, new Object[0]);
                    }
                    this.prompts[0] = Context.toString(elem0);
                    Object elem1 = ScriptableObject.getProperty(s, 1);
                    if (elem1 instanceof Function) {
                        elem1 = ((Function) elem1).call(cx, this, s, new Object[0]);
                    }
                    this.prompts[1] = Context.toString(elem1);
                }
            }
        }
        return this.prompts;
    }

    public static Object doctest(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        if (args.length == 0) {
            return Boolean.FALSE;
        }
        String session = Context.toString(args[0]);
        Global global = getInstance(funObj);
        return Integer.valueOf(global.runDoctest(cx, global, session, null, 0));
    }

    /* JADX WARN: Incorrect condition in loop: B:20:0x0087 */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0209 A[LOOP:1: B:9:0x003b->B:37:0x0209, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x01c8 A[SYNTHETIC] */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 8 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 9 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public int runDoctest(org.mozilla.javascript.Context r28, org.mozilla.javascript.Scriptable r29, java.lang.String r30, java.lang.String r31, int r32) {
        /*
            Method dump skipped, instructions count: 580
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.tools.shell.Global.runDoctest(org.mozilla.javascript.Context, org.mozilla.javascript.Scriptable, java.lang.String, java.lang.String, int):int");
    }

    private boolean doctestOutputMatches(String expected, String actual) {
        String expected2 = expected.trim();
        String actual2 = actual.trim().replace("\r\n", "\n");
        if (expected2.equals(actual2)) {
            return true;
        }
        for (Map.Entry<String, String> entry : this.doctestCanonicalizations.entrySet()) {
            expected2 = expected2.replace(entry.getKey(), entry.getValue());
        }
        if (expected2.equals(actual2)) {
            return true;
        }
        Pattern p = Pattern.compile("@[0-9a-fA-F]+");
        Matcher expectedMatcher = p.matcher(expected2);
        Matcher actualMatcher = p.matcher(actual2);
        while (expectedMatcher.find() && actualMatcher.find() && actualMatcher.start() == expectedMatcher.start()) {
            int start = expectedMatcher.start();
            if (!expected2.substring(0, start).equals(actual2.substring(0, start))) {
                return false;
            }
            String expectedGroup = expectedMatcher.group();
            String actualGroup = actualMatcher.group();
            String mapping = this.doctestCanonicalizations.get(expectedGroup);
            if (mapping == null) {
                this.doctestCanonicalizations.put(expectedGroup, actualGroup);
                expected2 = expected2.replace(expectedGroup, actualGroup);
            } else if (!actualGroup.equals(mapping)) {
                return false;
            }
            if (expected2.equals(actual2)) {
                return true;
            }
        }
        return false;
    }

    public static Object spawn(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        Runner runner;
        Scriptable scope = funObj.getParentScope();
        if (args.length != 0 && (args[0] instanceof Function)) {
            Object[] newArgs = null;
            if (args.length > 1 && (args[1] instanceof Scriptable)) {
                newArgs = cx.getElements((Scriptable) args[1]);
            }
            if (newArgs == null) {
                newArgs = ScriptRuntime.emptyArgs;
            }
            runner = new Runner(scope, (Function) args[0], newArgs);
        } else if (args.length != 0 && (args[0] instanceof Script)) {
            runner = new Runner(scope, (Script) args[0]);
        } else {
            throw reportRuntimeError("msg.spawn.args");
        }
        runner.factory = cx.getFactory();
        Thread thread = new Thread(runner);
        thread.start();
        return thread;
    }

    public static Object sync(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        if (args.length >= 1 && args.length <= 2 && (args[0] instanceof Function)) {
            Object syncObject = null;
            if (args.length == 2 && args[1] != Undefined.instance) {
                syncObject = args[1];
            }
            return new Synchronizer((Function) args[0], syncObject);
        }
        throw reportRuntimeError("msg.sync.args");
    }

    public static Object runCommand(Context cx, Scriptable thisObj, Object[] args, Function funObj) throws IOException {
        File wd;
        InputStream in;
        int L;
        String[] environment;
        ByteArrayOutputStream errBytes;
        Object[] addArgs;
        Object errObj;
        ByteArrayOutputStream outBytes;
        Object outObj;
        Scriptable params;
        OutputStream out;
        OutputStream err;
        File wd2;
        OutputStream out2;
        File wd3;
        String key;
        Scriptable envHash;
        Object val;
        int L2 = args.length;
        if (L2 != 0 && (L2 != 1 || !(args[0] instanceof Scriptable))) {
            OutputStream out3 = null;
            OutputStream err2 = null;
            ByteArrayOutputStream outBytes2 = null;
            ByteArrayOutputStream errBytes2 = null;
            String[] environment2 = null;
            if (args[L2 - 1] instanceof Scriptable) {
                Scriptable params2 = (Scriptable) args[L2 - 1];
                int L3 = L2 - 1;
                Object envObj = ScriptableObject.getProperty(params2, "env");
                if (envObj == Scriptable.NOT_FOUND) {
                    wd2 = null;
                    in = null;
                    out2 = null;
                } else if (envObj == null) {
                    environment2 = new String[0];
                    wd2 = null;
                    in = null;
                    out2 = null;
                } else {
                    if (!(envObj instanceof Scriptable)) {
                        throw reportRuntimeError("msg.runCommand.bad.env");
                    }
                    Scriptable envHash2 = (Scriptable) envObj;
                    wd2 = null;
                    Object[] ids = ScriptableObject.getPropertyIds(envHash2);
                    in = null;
                    environment2 = new String[ids.length];
                    int i = 0;
                    while (true) {
                        out2 = out3;
                        if (i == ids.length) {
                            break;
                        }
                        Object keyObj = ids[i];
                        Object[] ids2 = ids;
                        if (keyObj instanceof String) {
                            key = (String) keyObj;
                            envHash = envHash2;
                            val = ScriptableObject.getProperty(envHash2, key);
                        } else {
                            int ikey = ((Number) keyObj).intValue();
                            String key2 = Integer.toString(ikey);
                            Object property = ScriptableObject.getProperty(envHash2, ikey);
                            key = key2;
                            envHash = envHash2;
                            val = property;
                        }
                        if (val == ScriptableObject.NOT_FOUND) {
                            val = Undefined.instance;
                        }
                        environment2[i] = key + '=' + ScriptRuntime.toString(val);
                        i++;
                        out3 = out2;
                        ids = ids2;
                        envHash2 = envHash;
                    }
                }
                Object wdObj = ScriptableObject.getProperty(params2, "dir");
                if (wdObj == Scriptable.NOT_FOUND) {
                    wd3 = wd2;
                } else {
                    wd3 = new File(ScriptRuntime.toString(wdObj));
                }
                Object inObj = ScriptableObject.getProperty(params2, "input");
                if (inObj != Scriptable.NOT_FOUND) {
                    in = toInputStream(inObj);
                }
                Object outObj2 = ScriptableObject.getProperty(params2, "output");
                if (outObj2 == Scriptable.NOT_FOUND) {
                    out3 = out2;
                } else {
                    out3 = toOutputStream(outObj2);
                    if (out3 == null) {
                        outBytes2 = new ByteArrayOutputStream();
                        out3 = outBytes2;
                    }
                }
                Object errObj2 = ScriptableObject.getProperty(params2, "err");
                if (errObj2 != Scriptable.NOT_FOUND) {
                    OutputStream err3 = toOutputStream(errObj2);
                    if (err3 != null) {
                        err2 = err3;
                    } else {
                        errBytes2 = new ByteArrayOutputStream();
                        err2 = errBytes2;
                    }
                }
                Object addArgsObj = ScriptableObject.getProperty(params2, "args");
                wd = wd3;
                if (addArgsObj == Scriptable.NOT_FOUND) {
                    environment = environment2;
                    L = L3;
                    errBytes = errBytes2;
                    addArgs = null;
                    errObj = errObj2;
                    outBytes = outBytes2;
                    outObj = outObj2;
                    params = params2;
                } else {
                    Scriptable s = Context.toObject(addArgsObj, getTopLevelScope(thisObj));
                    Object[] addArgs2 = cx.getElements(s);
                    environment = environment2;
                    L = L3;
                    errBytes = errBytes2;
                    addArgs = addArgs2;
                    errObj = errObj2;
                    outBytes = outBytes2;
                    outObj = outObj2;
                    params = params2;
                }
            } else {
                wd = null;
                in = null;
                L = L2;
                environment = null;
                errBytes = null;
                addArgs = null;
                errObj = null;
                outBytes = null;
                outObj = null;
                params = null;
            }
            Global global = getInstance(funObj);
            if (out3 != null) {
                out = out3;
            } else {
                out = global.getOut();
            }
            if (err2 != null) {
                err = err2;
            } else {
                err = global.getErr();
            }
            String[] cmd = new String[addArgs == null ? L : addArgs.length + L];
            for (int i2 = 0; i2 != L; i2++) {
                cmd[i2] = ScriptRuntime.toString(args[i2]);
            }
            if (addArgs != null) {
                for (int i3 = 0; i3 != addArgs.length; i3++) {
                    cmd[L + i3] = ScriptRuntime.toString(addArgs[i3]);
                }
            }
            Scriptable params3 = params;
            int exitCode = runProcess(cmd, environment, wd, in, out, err);
            if (outBytes != null) {
                String s2 = ScriptRuntime.toString(outObj) + outBytes.toString();
                ScriptableObject.putProperty(params3, "output", s2);
            }
            if (errBytes != null) {
                String s3 = ScriptRuntime.toString(errObj) + errBytes.toString();
                ScriptableObject.putProperty(params3, "err", s3);
            }
            return Integer.valueOf(exitCode);
        }
        throw reportRuntimeError("msg.runCommand.bad.args");
    }

    public static void seal(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        for (int i = 0; i != args.length; i++) {
            Object arg = args[i];
            if (!(arg instanceof ScriptableObject) || arg == Undefined.instance) {
                if (!(arg instanceof Scriptable) || arg == Undefined.instance) {
                    throw reportRuntimeError("msg.shell.seal.not.object");
                }
                throw reportRuntimeError("msg.shell.seal.not.scriptable");
            }
        }
        for (int i2 = 0; i2 != args.length; i2++) {
            ((ScriptableObject) args[i2]).sealObject();
        }
    }

    public static Object readFile(Context cx, Scriptable thisObj, Object[] args, Function funObj) throws IOException {
        if (args.length == 0) {
            throw reportRuntimeError("msg.shell.readFile.bad.args");
        }
        String path = ScriptRuntime.toString(args[0]);
        String charCoding = null;
        if (args.length >= 2) {
            charCoding = ScriptRuntime.toString(args[1]);
        }
        return readUrl(path, charCoding, true);
    }

    public static Object readUrl(Context cx, Scriptable thisObj, Object[] args, Function funObj) throws IOException {
        if (args.length == 0) {
            throw reportRuntimeError("msg.shell.readUrl.bad.args");
        }
        String url = ScriptRuntime.toString(args[0]);
        String charCoding = null;
        if (args.length >= 2) {
            charCoding = ScriptRuntime.toString(args[1]);
        }
        return readUrl(url, charCoding, false);
    }

    public static Object toint32(Context cx, Scriptable thisObj, Object[] args, Function funObj) {
        Object arg = args.length != 0 ? args[0] : Undefined.instance;
        return arg instanceof Integer ? arg : ScriptRuntime.wrapInt(ScriptRuntime.toInt32(arg));
    }

    private boolean loadJLine(Charset cs) {
        if (!this.attemptedJLineLoad) {
            this.attemptedJLineLoad = true;
            this.console = ShellConsole.getConsole(this, cs);
        }
        return this.console != null;
    }

    public ShellConsole getConsole(Charset cs) {
        if (!loadJLine(cs)) {
            this.console = ShellConsole.getConsole(getIn(), getErr(), cs);
        }
        return this.console;
    }

    public InputStream getIn() {
        if (this.inStream == null && !this.attemptedJLineLoad && loadJLine(Charset.defaultCharset())) {
            this.inStream = this.console.getIn();
        }
        return this.inStream == null ? System.in : this.inStream;
    }

    public void setIn(InputStream in) {
        this.inStream = in;
    }

    public PrintStream getOut() {
        return this.outStream == null ? System.out : this.outStream;
    }

    public void setOut(PrintStream out) {
        this.outStream = out;
    }

    public PrintStream getErr() {
        return this.errStream == null ? System.err : this.errStream;
    }

    public void setErr(PrintStream err) {
        this.errStream = err;
    }

    public void setSealedStdLib(boolean value) {
        this.sealedStdLib = value;
    }

    private static Global getInstance(Function function) {
        Scriptable scope = function.getParentScope();
        if (!(scope instanceof Global)) {
            throw reportRuntimeError("msg.bad.shell.function.scope", String.valueOf(scope));
        }
        return (Global) scope;
    }

    private static int runProcess(String[] cmd, String[] environment, File wd, InputStream in, OutputStream out, OutputStream err) throws IOException {
        Process p;
        if (environment == null) {
            p = Runtime.getRuntime().exec(cmd, (String[]) null, wd);
        } else {
            p = Runtime.getRuntime().exec(cmd, environment, wd);
        }
        PipeThread inThread = null;
        try {
            if (in != null) {
                inThread = new PipeThread(false, in, p.getOutputStream());
                inThread.start();
            } else {
                p.getOutputStream().close();
            }
            PipeThread outThread = null;
            if (out != null) {
                outThread = new PipeThread(true, p.getInputStream(), out);
                outThread.start();
            } else {
                p.getInputStream().close();
            }
            PipeThread errThread = null;
            if (err != null) {
                errThread = new PipeThread(true, p.getErrorStream(), err);
                errThread.start();
            } else {
                p.getErrorStream().close();
            }
            while (true) {
                try {
                    p.waitFor();
                    if (outThread != null) {
                        outThread.join();
                    }
                    if (inThread != null) {
                        inThread.join();
                    }
                    if (errThread == null) {
                        break;
                    }
                    errThread.join();
                    break;
                } catch (InterruptedException e) {
                }
            }
            return p.exitValue();
        } finally {
            p.destroy();
        }
    }

    static void pipe(boolean fromProcess, InputStream from, OutputStream to) throws IOException {
        int n;
        try {
            byte[] buffer = new byte[ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES];
            while (true) {
                if (!fromProcess) {
                    n = from.read(buffer, 0, ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES);
                } else {
                    try {
                        n = from.read(buffer, 0, ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES);
                    } catch (IOException e) {
                    }
                }
                if (n >= 0) {
                    if (fromProcess) {
                        to.write(buffer, 0, n);
                        to.flush();
                    } else {
                        try {
                            to.write(buffer, 0, n);
                            to.flush();
                        } catch (IOException e2) {
                        }
                    }
                }
                try {
                    break;
                } catch (IOException e3) {
                    return;
                }
            }
        } finally {
            try {
                if (fromProcess) {
                    from.close();
                } else {
                    to.close();
                }
            } catch (IOException e4) {
            }
        }
    }

    private static InputStream toInputStream(Object value) throws IOException {
        InputStream is = null;
        String s = null;
        if (value instanceof Wrapper) {
            Object unwrapped = ((Wrapper) value).unwrap();
            if (unwrapped instanceof InputStream) {
                is = (InputStream) unwrapped;
            } else if (unwrapped instanceof byte[]) {
                is = new ByteArrayInputStream((byte[]) unwrapped);
            } else if (unwrapped instanceof Reader) {
                s = readReader((Reader) unwrapped);
            } else if (unwrapped instanceof char[]) {
                s = new String((char[]) unwrapped);
            }
        }
        if (is == null) {
            if (s == null) {
                s = ScriptRuntime.toString(value);
            }
            return new ByteArrayInputStream(s.getBytes());
        }
        return is;
    }

    private static OutputStream toOutputStream(Object value) {
        if (!(value instanceof Wrapper)) {
            return null;
        }
        Object unwrapped = ((Wrapper) value).unwrap();
        if (!(unwrapped instanceof OutputStream)) {
            return null;
        }
        OutputStream os = (OutputStream) unwrapped;
        return os;
    }

    private static String readUrl(String filePath, String charCoding, boolean urlIsFile) throws IOException {
        int chunkLength;
        String type;
        InputStream is = null;
        try {
            if (!urlIsFile) {
                URL urlObj = new URL(filePath);
                URLConnection uc = urlObj.openConnection();
                is = uc.getInputStream();
                chunkLength = uc.getContentLength();
                if (chunkLength <= 0) {
                    chunkLength = 1024;
                }
                if (charCoding == null && (type = uc.getContentType()) != null) {
                    charCoding = getCharCodingFromType(type);
                }
            } else {
                File f = new File(filePath);
                if (!f.exists()) {
                    throw new FileNotFoundException("File not found: " + filePath);
                }
                if (!f.canRead()) {
                    throw new IOException("Cannot read file: " + filePath);
                }
                long length = f.length();
                int chunkLength2 = (int) length;
                if (chunkLength2 != length) {
                    throw new IOException("Too big file size: " + length);
                }
                if (chunkLength2 == 0) {
                    return "";
                }
                is = new FileInputStream(f);
                chunkLength = chunkLength2;
            }
            Reader r = new InputStreamReader(is, charCoding == null ? Charset.defaultCharset().name() : charCoding);
            try {
                String readReader = readReader(r, chunkLength);
                r.close();
                if (is != null) {
                    is.close();
                }
                return readReader;
            } finally {
            }
        } finally {
            if (is != null) {
                is.close();
            }
        }
    }

    public static Object readline(Context cx, Scriptable thisObj, Object[] args, Function funObj) throws IOException {
        Global self = getInstance(funObj);
        if (args.length > 0) {
            return self.console.readLine(Context.toString(args[0]));
        }
        return self.console.readLine();
    }

    private static String getCharCodingFromType(String type) {
        int i = type.indexOf(59);
        if (i >= 0) {
            int end = type.length();
            do {
                i++;
                if (i == end) {
                    break;
                }
            } while (type.charAt(i) <= ' ');
            if ("charset".regionMatches(true, 0, type, i, "charset".length())) {
                int i2 = i + "charset".length();
                while (i2 != end && type.charAt(i2) <= ' ') {
                    i2++;
                }
                if (i2 != end && type.charAt(i2) == '=') {
                    int i3 = i2 + 1;
                    while (i3 != end && type.charAt(i3) <= ' ') {
                        i3++;
                    }
                    if (i3 != end) {
                        while (type.charAt(end - 1) <= ' ') {
                            end--;
                        }
                        return type.substring(i3, end);
                    }
                    return null;
                }
                return null;
            }
            return null;
        }
        return null;
    }

    private static String readReader(Reader reader) throws IOException {
        return readReader(reader, ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES);
    }

    private static String readReader(Reader reader, int initialBufferSize) throws IOException {
        char[] buffer = new char[initialBufferSize];
        int offset = 0;
        while (true) {
            int n = reader.read(buffer, offset, buffer.length - offset);
            if (n >= 0) {
                offset += n;
                if (offset == buffer.length) {
                    char[] tmp = new char[buffer.length * 2];
                    System.arraycopy(buffer, 0, tmp, 0, offset);
                    buffer = tmp;
                }
            } else {
                return new String(buffer, 0, offset);
            }
        }
    }

    static RuntimeException reportRuntimeError(String msgId) {
        String message = ToolErrorReporter.getMessage(msgId);
        return Context.reportRuntimeError(message);
    }

    static RuntimeException reportRuntimeError(String msgId, String msgArg) {
        String message = ToolErrorReporter.getMessage(msgId, msgArg);
        return Context.reportRuntimeError(message);
    }
}
