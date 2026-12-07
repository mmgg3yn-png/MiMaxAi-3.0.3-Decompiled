package org.mozilla.javascript.tools.debugger;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.URL;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import org.mozilla.javascript.Callable;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.ContextAction;
import org.mozilla.javascript.ContextFactory;
import org.mozilla.javascript.ImporterTopLevel;
import org.mozilla.javascript.Kit;
import org.mozilla.javascript.NativeCall;
import org.mozilla.javascript.ObjArray;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.ScriptableObject;
import org.mozilla.javascript.SecurityUtilities;
import org.mozilla.javascript.Undefined;
import org.mozilla.javascript.debug.DebugFrame;
import org.mozilla.javascript.debug.DebuggableObject;
import org.mozilla.javascript.debug.DebuggableScript;
import org.mozilla.javascript.debug.Debugger;

/* loaded from: classes.dex */
public class Dim {
    public static final int BREAK = 4;
    public static final int EXIT = 5;
    public static final int GO = 3;
    private static final int IPROXY_COMPILE_SCRIPT = 2;
    private static final int IPROXY_DEBUG = 0;
    private static final int IPROXY_EVAL_SCRIPT = 3;
    private static final int IPROXY_LISTEN = 1;
    private static final int IPROXY_OBJECT_IDS = 7;
    private static final int IPROXY_OBJECT_PROPERTY = 6;
    private static final int IPROXY_OBJECT_TO_STRING = 5;
    private static final int IPROXY_STRING_IS_COMPILABLE = 4;
    public static final int STEP_INTO = 1;
    public static final int STEP_OUT = 2;
    public static final int STEP_OVER = 0;
    private boolean breakFlag;
    private boolean breakOnEnter;
    private boolean breakOnExceptions;
    private boolean breakOnReturn;
    private GuiCallback callback;
    private ContextFactory contextFactory;
    private StackFrame evalFrame;
    private String evalRequest;
    private String evalResult;
    private boolean insideInterruptLoop;
    private volatile ContextData interruptedContextData;
    private DimIProxy listener;
    private ScopeProvider scopeProvider;
    private SourceProvider sourceProvider;
    private int frameIndex = -1;
    private Object monitor = new Object();
    private Object eventThreadMonitor = new Object();
    private volatile int returnValue = -1;
    private final Map<String, SourceInfo> urlToSourceInfo = Collections.synchronizedMap(new HashMap());
    private final Map<String, FunctionSource> functionNames = Collections.synchronizedMap(new HashMap());
    private final Map<DebuggableScript, FunctionSource> functionToSource = Collections.synchronizedMap(new HashMap());

    public void setGuiCallback(GuiCallback callback) {
        this.callback = callback;
    }

    public void setBreak() {
        this.breakFlag = true;
    }

    public void setScopeProvider(ScopeProvider scopeProvider) {
        this.scopeProvider = scopeProvider;
    }

    public void setSourceProvider(SourceProvider sourceProvider) {
        this.sourceProvider = sourceProvider;
    }

    public void contextSwitch(int frameIndex) {
        this.frameIndex = frameIndex;
    }

    public void setBreakOnExceptions(boolean breakOnExceptions) {
        this.breakOnExceptions = breakOnExceptions;
    }

    public void setBreakOnEnter(boolean breakOnEnter) {
        this.breakOnEnter = breakOnEnter;
    }

    public void setBreakOnReturn(boolean breakOnReturn) {
        this.breakOnReturn = breakOnReturn;
    }

    public void attachTo(ContextFactory factory) {
        detach();
        this.contextFactory = factory;
        this.listener = new DimIProxy(1);
        factory.addListener(this.listener);
    }

    public void detach() {
        if (this.listener != null) {
            this.contextFactory.removeListener(this.listener);
            this.contextFactory = null;
            this.listener = null;
        }
    }

    public void dispose() {
        detach();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public FunctionSource getFunctionSource(DebuggableScript fnOrScript) {
        String source;
        FunctionSource fsource = functionSource(fnOrScript);
        if (fsource == null) {
            String url = getNormalizedUrl(fnOrScript);
            SourceInfo si = sourceInfo(url);
            if (si == null && !fnOrScript.isGeneratedScript() && (source = loadSource(url)) != null) {
                DebuggableScript top = fnOrScript;
                while (true) {
                    DebuggableScript parent = top.getParent();
                    if (parent != null) {
                        top = parent;
                    } else {
                        registerTopScript(top, source);
                        return functionSource(fnOrScript);
                    }
                }
            } else {
                return fsource;
            }
        } else {
            return fsource;
        }
    }

    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x005e -> B:8:0x00a4). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x007b -> B:8:0x00a4). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x0090 -> B:8:0x00a4). Please report as a decompilation issue!!! */
    private String loadSource(String sourceUrl) {
        InputStream is;
        String home;
        String source = null;
        int hash = sourceUrl.indexOf(35);
        if (hash >= 0) {
            sourceUrl = sourceUrl.substring(0, hash);
        }
        try {
        } catch (IOException ex) {
            System.err.println("Failed to load source from " + sourceUrl + ": " + ex);
        }
        try {
            if (sourceUrl.indexOf(58) < 0) {
                if (sourceUrl.startsWith("~/") && (home = SecurityUtilities.getSystemProperty("user.home")) != null) {
                    String pathFromHome = sourceUrl.substring(2);
                    File f = new File(new File(home), pathFromHome);
                    if (f.exists()) {
                        is = new FileInputStream(f);
                        source = Kit.readReader(new InputStreamReader(is));
                        is.close();
                        return source;
                    }
                }
                File f2 = new File(sourceUrl);
                if (f2.exists()) {
                    is = new FileInputStream(f2);
                    source = Kit.readReader(new InputStreamReader(is));
                    is.close();
                    return source;
                }
                if (sourceUrl.startsWith("//")) {
                    sourceUrl = "http:" + sourceUrl;
                } else if (sourceUrl.startsWith("/")) {
                    sourceUrl = "http://127.0.0.1" + sourceUrl;
                } else {
                    sourceUrl = "http://" + sourceUrl;
                }
            }
            source = Kit.readReader(new InputStreamReader(is));
            is.close();
            return source;
        } catch (Throwable th) {
            is.close();
            throw th;
        }
        is = new URL(sourceUrl).openStream();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void registerTopScript(DebuggableScript topScript, String source) {
        String providedSource;
        if (!topScript.isTopLevel()) {
            throw new IllegalArgumentException();
        }
        String url = getNormalizedUrl(topScript);
        DebuggableScript[] functions = getAllFunctions(topScript);
        if (this.sourceProvider == null || (providedSource = this.sourceProvider.getSource(topScript)) == null) {
            providedSource = source;
        }
        SourceInfo sourceInfo = new SourceInfo(providedSource, functions, url);
        synchronized (this.urlToSourceInfo) {
            SourceInfo old = this.urlToSourceInfo.get(url);
            if (old != null) {
                sourceInfo.copyBreakpointsFrom(old);
            }
            this.urlToSourceInfo.put(url, sourceInfo);
            for (int i = 0; i != sourceInfo.functionSourcesTop(); i++) {
                FunctionSource fsource = sourceInfo.functionSource(i);
                String name = fsource.name();
                if (name.length() != 0) {
                    this.functionNames.put(name, fsource);
                }
            }
        }
        synchronized (this.functionToSource) {
            for (int i2 = 0; i2 != functions.length; i2++) {
                this.functionToSource.put(functions[i2], sourceInfo.functionSource(i2));
            }
        }
        this.callback.updateSourceText(sourceInfo);
    }

    private FunctionSource functionSource(DebuggableScript fnOrScript) {
        return this.functionToSource.get(fnOrScript);
    }

    public String[] functionNames() {
        String[] strArr;
        synchronized (this.urlToSourceInfo) {
            strArr = (String[]) this.functionNames.keySet().toArray(new String[this.functionNames.size()]);
        }
        return strArr;
    }

    public FunctionSource functionSourceByName(String functionName) {
        return this.functionNames.get(functionName);
    }

    public SourceInfo sourceInfo(String url) {
        return this.urlToSourceInfo.get(url);
    }

    private String getNormalizedUrl(DebuggableScript fnOrScript) {
        String url = fnOrScript.getSourceName();
        if (url == null) {
            return "<stdin>";
        }
        StringBuilder sb = null;
        int urlLength = url.length();
        int cursor = 0;
        while (true) {
            int searchStart = url.indexOf(35, cursor);
            if (searchStart < 0) {
                break;
            }
            String replace = null;
            int i = searchStart + 1;
            while (i != urlLength) {
                int c = url.charAt(i);
                if (48 > c || c > 57) {
                    break;
                }
                i++;
            }
            if (i != searchStart + 1 && "(eval)".regionMatches(0, url, i, 6)) {
                cursor = i + 6;
                replace = "(eval)";
            }
            if (replace == null) {
                break;
            }
            if (sb == null) {
                sb = new StringBuilder();
                sb.append(url.substring(0, searchStart));
            }
            sb.append(replace);
        }
        if (sb != null) {
            if (cursor != urlLength) {
                sb.append(url.substring(cursor));
            }
            return sb.toString();
        }
        return url;
    }

    private static DebuggableScript[] getAllFunctions(DebuggableScript function) {
        ObjArray functions = new ObjArray();
        collectFunctions_r(function, functions);
        DebuggableScript[] result = new DebuggableScript[functions.size()];
        functions.toArray(result);
        return result;
    }

    private static void collectFunctions_r(DebuggableScript function, ObjArray array) {
        array.add(function);
        for (int i = 0; i != function.getFunctionCount(); i++) {
            collectFunctions_r(function.getFunction(i), array);
        }
    }

    public void clearAllBreakpoints() {
        for (SourceInfo si : this.urlToSourceInfo.values()) {
            si.removeAllBreakpoints();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleBreakpointHit(StackFrame frame, Context cx) {
        this.breakFlag = false;
        interrupted(cx, frame, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleExceptionThrown(Context cx, Throwable ex, StackFrame frame) {
        if (this.breakOnExceptions) {
            ContextData cd = frame.contextData();
            if (cd.lastProcessedException != ex) {
                interrupted(cx, frame, ex);
                cd.lastProcessedException = ex;
            }
        }
    }

    public ContextData currentContextData() {
        return this.interruptedContextData;
    }

    public void setReturnValue(int returnValue) {
        synchronized (this.monitor) {
            this.returnValue = returnValue;
            this.monitor.notify();
        }
    }

    public void go() {
        synchronized (this.monitor) {
            this.returnValue = 3;
            this.monitor.notifyAll();
        }
    }

    public String eval(String expr) {
        ContextData contextData;
        String result = "undefined";
        if (expr == null || (contextData = currentContextData()) == null || this.frameIndex >= contextData.frameCount()) {
            return "undefined";
        }
        StackFrame frame = contextData.getFrame(this.frameIndex);
        if (contextData.eventThreadFlag) {
            Context cx = Context.getCurrentContext();
            String result2 = do_eval(cx, frame, expr);
            return result2;
        }
        synchronized (this.monitor) {
            if (this.insideInterruptLoop) {
                this.evalRequest = expr;
                this.evalFrame = frame;
                this.monitor.notify();
                do {
                    try {
                        this.monitor.wait();
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                    }
                } while (this.evalRequest != null);
                result = this.evalResult;
            }
        }
        return result;
    }

    public void compileScript(String url, String text) {
        DimIProxy action = new DimIProxy(2);
        action.url = url;
        action.text = text;
        action.withContext();
    }

    public void evalScript(String url, String text) {
        DimIProxy action = new DimIProxy(3);
        action.url = url;
        action.text = text;
        action.withContext();
    }

    public String objectToString(Object object) {
        DimIProxy action = new DimIProxy(5);
        action.object = object;
        action.withContext();
        return action.stringResult;
    }

    public boolean stringIsCompilableUnit(String str) {
        DimIProxy action = new DimIProxy(4);
        action.text = str;
        action.withContext();
        return action.booleanResult;
    }

    public Object getObjectProperty(Object object, Object id) {
        DimIProxy action = new DimIProxy(6);
        action.object = object;
        action.id = id;
        action.withContext();
        return action.objectResult;
    }

    public Object[] getObjectIds(Object object) {
        DimIProxy action = new DimIProxy(7);
        action.object = object;
        action.withContext();
        return action.objectArrayResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Object getObjectPropertyImpl(Context cx, Object object, Object id) {
        Scriptable scriptable = (Scriptable) object;
        if (id instanceof String) {
            String name = (String) id;
            if (name.equals("this")) {
                return scriptable;
            }
            if (name.equals("__proto__")) {
                return scriptable.getPrototype();
            }
            if (name.equals("__parent__")) {
                return scriptable.getParentScope();
            }
            Object result = ScriptableObject.getProperty(scriptable, name);
            if (result == ScriptableObject.NOT_FOUND) {
                return Undefined.instance;
            }
            return result;
        }
        int index = ((Integer) id).intValue();
        Object result2 = ScriptableObject.getProperty(scriptable, index);
        if (result2 == ScriptableObject.NOT_FOUND) {
            return Undefined.instance;
        }
        return result2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Object[] getObjectIdsImpl(Context cx, Object object) {
        Object[] ids;
        if (!(object instanceof Scriptable) || object == Undefined.instance) {
            return Context.emptyArgs;
        }
        Scriptable scriptable = (Scriptable) object;
        if (scriptable instanceof DebuggableObject) {
            ids = ((DebuggableObject) scriptable).getAllIds();
        } else {
            ids = scriptable.getIds();
        }
        Scriptable proto = scriptable.getPrototype();
        Scriptable parent = scriptable.getParentScope();
        int extra = 0;
        if (proto != null) {
            extra = 0 + 1;
        }
        if (parent != null) {
            extra++;
        }
        if (extra != 0) {
            Object[] tmp = new Object[ids.length + extra];
            System.arraycopy(ids, 0, tmp, extra, ids.length);
            ids = tmp;
            int extra2 = 0;
            if (proto != null) {
                int extra3 = 0 + 1;
                ids[0] = "__proto__";
                extra2 = extra3;
            }
            if (parent != null) {
                int i = extra2 + 1;
                ids[extra2] = "__parent__";
            }
        }
        return ids;
    }

    private void interrupted(Context cx, StackFrame frame, Throwable scriptException) {
        boolean recursiveEventThreadCall;
        String alertMessage;
        ContextData contextData = frame.contextData();
        boolean eventThreadFlag = this.callback.isGuiEventThread();
        contextData.eventThreadFlag = eventThreadFlag;
        synchronized (this.eventThreadMonitor) {
            try {
                if (!eventThreadFlag) {
                    while (this.interruptedContextData != null) {
                        try {
                            this.eventThreadMonitor.wait();
                        } catch (InterruptedException e) {
                            return;
                        }
                    }
                } else if (this.interruptedContextData != null) {
                    recursiveEventThreadCall = true;
                }
                this.interruptedContextData = contextData;
                recursiveEventThreadCall = false;
            } catch (Throwable th) {
                th = th;
                while (true) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        th = th2;
                    }
                }
            }
        }
        if (recursiveEventThreadCall) {
            return;
        }
        if (this.interruptedContextData == null) {
            Kit.codeBug();
        }
        try {
            int frameCount = contextData.frameCount();
            this.frameIndex = frameCount - 1;
            String threadTitle = Thread.currentThread().toString();
            if (scriptException == null) {
                alertMessage = null;
            } else {
                String alertMessage2 = scriptException.toString();
                alertMessage = alertMessage2;
            }
            int returnValue = -1;
            try {
                if (eventThreadFlag) {
                    this.returnValue = -1;
                    this.callback.enterInterrupt(frame, threadTitle, alertMessage);
                    while (this.returnValue == -1) {
                        try {
                            this.callback.dispatchNextGuiEvent();
                        } catch (InterruptedException e2) {
                        }
                    }
                    returnValue = this.returnValue;
                } else {
                    try {
                        synchronized (this.monitor) {
                            try {
                                if (this.insideInterruptLoop) {
                                    Kit.codeBug();
                                }
                                this.insideInterruptLoop = true;
                                this.evalRequest = null;
                                this.returnValue = -1;
                                this.callback.enterInterrupt(frame, threadTitle, alertMessage);
                                while (true) {
                                    try {
                                        try {
                                            this.monitor.wait();
                                            if (this.evalRequest != null) {
                                                this.evalResult = null;
                                                try {
                                                    try {
                                                        this.evalResult = do_eval(cx, this.evalFrame, this.evalRequest);
                                                        try {
                                                            this.evalRequest = null;
                                                            this.evalFrame = null;
                                                            this.monitor.notify();
                                                        } catch (Throwable th3) {
                                                            th = th3;
                                                            this.insideInterruptLoop = false;
                                                            throw th;
                                                        }
                                                    } catch (Throwable th4) {
                                                        th = th4;
                                                        this.evalRequest = null;
                                                        this.evalFrame = null;
                                                        this.monitor.notify();
                                                        throw th;
                                                    }
                                                } catch (Throwable th5) {
                                                    th = th5;
                                                }
                                            } else if (this.returnValue != -1) {
                                                break;
                                            }
                                        } catch (InterruptedException e3) {
                                            Thread.currentThread().interrupt();
                                        }
                                    } catch (Throwable th6) {
                                        th = th6;
                                        this.insideInterruptLoop = false;
                                        throw th;
                                    }
                                }
                                int returnValue2 = this.returnValue;
                                returnValue = returnValue2;
                                this.insideInterruptLoop = false;
                            } catch (Throwable th7) {
                                th = th7;
                                throw th;
                            }
                        }
                    } catch (Throwable th8) {
                        th = th8;
                    }
                }
                switch (returnValue) {
                    case 0:
                        contextData.breakNextLine = true;
                        contextData.stopAtFrameDepth = contextData.frameCount();
                        break;
                    case 1:
                        contextData.breakNextLine = true;
                        contextData.stopAtFrameDepth = -1;
                        break;
                    case 2:
                        if (contextData.frameCount() > 1) {
                            contextData.breakNextLine = true;
                            contextData.stopAtFrameDepth = contextData.frameCount() - 1;
                            break;
                        }
                        break;
                }
                synchronized (this.eventThreadMonitor) {
                    this.interruptedContextData = null;
                    this.eventThreadMonitor.notifyAll();
                }
            } catch (Throwable th9) {
                th = th9;
                synchronized (this.eventThreadMonitor) {
                    this.interruptedContextData = null;
                    this.eventThreadMonitor.notifyAll();
                }
                throw th;
            }
        } catch (Throwable th10) {
            th = th10;
        }
    }

    private static String do_eval(Context cx, StackFrame frame, String expr) {
        String resultString = "";
        Debugger saved_debugger = cx.getDebugger();
        Object saved_data = cx.getDebuggerContextData();
        int saved_level = cx.getOptimizationLevel();
        cx.setDebugger(null, null);
        cx.setOptimizationLevel(-1);
        cx.setGeneratingDebug(false);
        try {
            try {
                Callable script = (Callable) cx.compileString(expr, "", 0, null);
                Object result = script.call(cx, frame.scope, frame.thisObj, ScriptRuntime.emptyArgs);
                if (result != Undefined.instance) {
                    resultString = ScriptRuntime.toString(result);
                }
            } catch (Exception exc) {
                resultString = exc.getMessage();
            }
            if (resultString == null) {
                return "null";
            }
            return resultString;
        } finally {
            cx.setGeneratingDebug(true);
            cx.setOptimizationLevel(saved_level);
            cx.setDebugger(saved_debugger, saved_data);
        }
    }

    private static class DimIProxy implements ContextAction, ContextFactory.Listener, Debugger {
        private boolean booleanResult;
        private Dim dim;
        private Object id;
        private Object object;
        private Object[] objectArrayResult;
        private Object objectResult;
        private String stringResult;
        private String text;
        private int type;
        private String url;

        private DimIProxy(Dim dim, int type) {
            this.dim = dim;
            this.type = type;
        }

        @Override // org.mozilla.javascript.ContextAction
        public Object run(Context cx) {
            switch (this.type) {
                case 2:
                    cx.compileString(this.text, this.url, 1, null);
                    return null;
                case 3:
                    Scriptable scope = null;
                    if (this.dim.scopeProvider != null) {
                        scope = this.dim.scopeProvider.getScope();
                    }
                    if (scope == null) {
                        scope = new ImporterTopLevel(cx);
                    }
                    cx.evaluateString(scope, this.text, this.url, 1, null);
                    return null;
                case 4:
                    this.booleanResult = cx.stringIsCompilableUnit(this.text);
                    return null;
                case 5:
                    if (this.object == Undefined.instance) {
                        this.stringResult = "undefined";
                    } else if (this.object == null) {
                        this.stringResult = "null";
                    } else if (this.object instanceof NativeCall) {
                        this.stringResult = "[object Call]";
                    } else {
                        this.stringResult = Context.toString(this.object);
                    }
                    return null;
                case 6:
                    this.objectResult = this.dim.getObjectPropertyImpl(cx, this.object, this.id);
                    return null;
                case 7:
                    this.objectArrayResult = this.dim.getObjectIdsImpl(cx, this.object);
                    return null;
                default:
                    throw Kit.codeBug();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void withContext() {
            this.dim.contextFactory.call(this);
        }

        @Override // org.mozilla.javascript.ContextFactory.Listener
        public void contextCreated(Context cx) {
            if (this.type != 1) {
                Kit.codeBug();
            }
            ContextData contextData = new ContextData();
            Debugger debugger = new DimIProxy(this.dim, 0);
            cx.setDebugger(debugger, contextData);
            cx.setGeneratingDebug(true);
            cx.setOptimizationLevel(-1);
        }

        @Override // org.mozilla.javascript.ContextFactory.Listener
        public void contextReleased(Context cx) {
            if (this.type != 1) {
                Kit.codeBug();
            }
        }

        @Override // org.mozilla.javascript.debug.Debugger
        public DebugFrame getFrame(Context cx, DebuggableScript fnOrScript) {
            if (this.type != 0) {
                Kit.codeBug();
            }
            FunctionSource item = this.dim.getFunctionSource(fnOrScript);
            if (item == null) {
                return null;
            }
            return new StackFrame(cx, this.dim, item);
        }

        @Override // org.mozilla.javascript.debug.Debugger
        public void handleCompilationDone(Context cx, DebuggableScript fnOrScript, String source) {
            if (this.type != 0) {
                Kit.codeBug();
            }
            if (fnOrScript.isTopLevel()) {
                this.dim.registerTopScript(fnOrScript, source);
            }
        }
    }

    public static class ContextData {
        private boolean breakNextLine;
        private boolean eventThreadFlag;
        private Throwable lastProcessedException;
        private ObjArray frameStack = new ObjArray();
        private int stopAtFrameDepth = -1;

        public static ContextData get(Context cx) {
            return (ContextData) cx.getDebuggerContextData();
        }

        public int frameCount() {
            return this.frameStack.size();
        }

        public StackFrame getFrame(int frameNumber) {
            int num = (this.frameStack.size() - frameNumber) - 1;
            return (StackFrame) this.frameStack.get(num);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void pushFrame(StackFrame frame) {
            this.frameStack.push(frame);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void popFrame() {
            this.frameStack.pop();
        }
    }

    public static class StackFrame implements DebugFrame {
        private boolean[] breakpoints;
        private ContextData contextData;
        private Dim dim;
        private FunctionSource fsource;
        private int lineNumber;
        private Scriptable scope;
        private Scriptable thisObj;

        private StackFrame(Context cx, Dim dim, FunctionSource fsource) {
            this.dim = dim;
            this.contextData = ContextData.get(cx);
            this.fsource = fsource;
            this.breakpoints = fsource.sourceInfo().breakpoints;
            this.lineNumber = fsource.firstLine();
        }

        @Override // org.mozilla.javascript.debug.DebugFrame
        public void onEnter(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
            this.contextData.pushFrame(this);
            this.scope = scope;
            this.thisObj = thisObj;
            if (this.dim.breakOnEnter) {
                this.dim.handleBreakpointHit(this, cx);
            }
        }

        @Override // org.mozilla.javascript.debug.DebugFrame
        public void onLineChange(Context cx, int lineno) {
            this.lineNumber = lineno;
            if (!this.breakpoints[lineno] && !this.dim.breakFlag) {
                boolean lineBreak = this.contextData.breakNextLine;
                if (lineBreak && this.contextData.stopAtFrameDepth >= 0) {
                    lineBreak = this.contextData.frameCount() <= this.contextData.stopAtFrameDepth;
                }
                if (lineBreak) {
                    this.contextData.stopAtFrameDepth = -1;
                    this.contextData.breakNextLine = false;
                } else {
                    return;
                }
            }
            this.dim.handleBreakpointHit(this, cx);
        }

        @Override // org.mozilla.javascript.debug.DebugFrame
        public void onExceptionThrown(Context cx, Throwable exception) {
            this.dim.handleExceptionThrown(cx, exception, this);
        }

        @Override // org.mozilla.javascript.debug.DebugFrame
        public void onExit(Context cx, boolean byThrow, Object resultOrException) {
            if (this.dim.breakOnReturn && !byThrow) {
                this.dim.handleBreakpointHit(this, cx);
            }
            this.contextData.popFrame();
        }

        @Override // org.mozilla.javascript.debug.DebugFrame
        public void onDebuggerStatement(Context cx) {
            this.dim.handleBreakpointHit(this, cx);
        }

        public SourceInfo sourceInfo() {
            return this.fsource.sourceInfo();
        }

        public ContextData contextData() {
            return this.contextData;
        }

        public Object scope() {
            return this.scope;
        }

        public Object thisObj() {
            return this.thisObj;
        }

        public String getUrl() {
            return this.fsource.sourceInfo().url();
        }

        public int getLineNumber() {
            return this.lineNumber;
        }

        public String getFunctionName() {
            return this.fsource.name();
        }
    }

    public static class FunctionSource {
        private int firstLine;
        private String name;
        private SourceInfo sourceInfo;

        private FunctionSource(SourceInfo sourceInfo, int firstLine, String name) {
            if (name == null) {
                throw new IllegalArgumentException();
            }
            this.sourceInfo = sourceInfo;
            this.firstLine = firstLine;
            this.name = name;
        }

        public SourceInfo sourceInfo() {
            return this.sourceInfo;
        }

        public int firstLine() {
            return this.firstLine;
        }

        public String name() {
            return this.name;
        }
    }

    public static class SourceInfo {
        private static final boolean[] EMPTY_BOOLEAN_ARRAY = new boolean[0];
        private boolean[] breakableLines;
        private boolean[] breakpoints;
        private FunctionSource[] functionSources;
        private String source;
        private String url;

        private SourceInfo(String source, DebuggableScript[] functions, String normilizedUrl) {
            this.source = source;
            this.url = normilizedUrl;
            int N = functions.length;
            int[][] lineArrays = new int[N][];
            for (int i = 0; i != N; i++) {
                lineArrays[i] = functions[i].getLineNumbers();
            }
            int minAll = 0;
            int maxAll = -1;
            int[] firstLines = new int[N];
            for (int i2 = 0; i2 != N; i2++) {
                int[] lines = lineArrays[i2];
                if (lines == null || lines.length == 0) {
                    firstLines[i2] = -1;
                } else {
                    int min = lines[0];
                    int max = min;
                    for (int j = 1; j != lines.length; j++) {
                        int line = lines[j];
                        if (line < min) {
                            min = line;
                        } else if (line > max) {
                            max = line;
                        }
                    }
                    firstLines[i2] = min;
                    if (minAll > maxAll) {
                        minAll = min;
                        maxAll = max;
                    } else {
                        minAll = min < minAll ? min : minAll;
                        if (max > maxAll) {
                            maxAll = max;
                        }
                    }
                }
            }
            if (minAll > maxAll) {
                this.breakableLines = EMPTY_BOOLEAN_ARRAY;
                this.breakpoints = EMPTY_BOOLEAN_ARRAY;
            } else {
                if (minAll < 0) {
                    throw new IllegalStateException(String.valueOf(minAll));
                }
                int linesTop = maxAll + 1;
                this.breakableLines = new boolean[linesTop];
                this.breakpoints = new boolean[linesTop];
                for (int i3 = 0; i3 != N; i3++) {
                    int[] lines2 = lineArrays[i3];
                    if (lines2 != null && lines2.length != 0) {
                        for (int j2 = 0; j2 != lines2.length; j2++) {
                            this.breakableLines[lines2[j2]] = true;
                        }
                    }
                }
            }
            this.functionSources = new FunctionSource[N];
            for (int i4 = 0; i4 != N; i4++) {
                String name = functions[i4].getFunctionName();
                if (name == null) {
                    name = "";
                }
                this.functionSources[i4] = new FunctionSource(this, firstLines[i4], name);
            }
        }

        public String source() {
            return this.source;
        }

        public String url() {
            return this.url;
        }

        public int functionSourcesTop() {
            return this.functionSources.length;
        }

        public FunctionSource functionSource(int i) {
            return this.functionSources[i];
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void copyBreakpointsFrom(SourceInfo old) {
            int end = old.breakpoints.length;
            if (end > this.breakpoints.length) {
                end = this.breakpoints.length;
            }
            for (int line = 0; line != end; line++) {
                if (old.breakpoints[line]) {
                    this.breakpoints[line] = true;
                }
            }
        }

        public boolean breakableLine(int line) {
            return line < this.breakableLines.length && this.breakableLines[line];
        }

        public boolean breakpoint(int line) {
            if (breakableLine(line)) {
                return line < this.breakpoints.length && this.breakpoints[line];
            }
            throw new IllegalArgumentException(String.valueOf(line));
        }

        public boolean breakpoint(int line, boolean value) {
            boolean changed;
            if (!breakableLine(line)) {
                throw new IllegalArgumentException(String.valueOf(line));
            }
            synchronized (this.breakpoints) {
                if (this.breakpoints[line] != value) {
                    this.breakpoints[line] = value;
                    changed = true;
                } else {
                    changed = false;
                }
            }
            return changed;
        }

        public void removeAllBreakpoints() {
            synchronized (this.breakpoints) {
                for (int line = 0; line != this.breakpoints.length; line++) {
                    this.breakpoints[line] = false;
                }
            }
        }
    }
}
