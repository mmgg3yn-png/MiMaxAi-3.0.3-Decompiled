package org.mozilla.javascript.commonjs.module;

import java.io.File;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.mozilla.javascript.BaseFunction;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.Script;
import org.mozilla.javascript.ScriptRuntime;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.ScriptableObject;

/* loaded from: classes.dex */
public class Require extends BaseFunction {
    private static final ThreadLocal<Map<String, Scriptable>> loadingModuleInterfaces = new ThreadLocal<>();
    private static final long serialVersionUID = 1;
    private Scriptable mainExports;
    private final ModuleScriptProvider moduleScriptProvider;
    private final Scriptable nativeScope;
    private final Scriptable paths;
    private final Script postExec;
    private final Script preExec;
    private final boolean sandboxed;
    private String mainModuleId = null;
    private final Map<String, Scriptable> exportedModuleInterfaces = new ConcurrentHashMap();
    private final Object loadLock = new Object();

    public Require(Context cx, Scriptable nativeScope, ModuleScriptProvider moduleScriptProvider, Script preExec, Script postExec, boolean sandboxed) {
        this.moduleScriptProvider = moduleScriptProvider;
        this.nativeScope = nativeScope;
        this.sandboxed = sandboxed;
        this.preExec = preExec;
        this.postExec = postExec;
        setPrototype(ScriptableObject.getFunctionPrototype(nativeScope));
        if (!sandboxed) {
            this.paths = cx.newArray(nativeScope, 0);
            defineReadOnlyProperty(this, "paths", this.paths);
        } else {
            this.paths = null;
        }
    }

    public Scriptable requireMain(Context cx, String mainModuleId) {
        if (this.mainModuleId != null) {
            if (!this.mainModuleId.equals(mainModuleId)) {
                throw new IllegalStateException("Main module already set to " + this.mainModuleId);
            }
            return this.mainExports;
        }
        try {
            ModuleScript moduleScript = this.moduleScriptProvider.getModuleScript(cx, mainModuleId, null, null, this.paths);
            if (moduleScript != null) {
                this.mainExports = getExportedModuleInterface(cx, mainModuleId, null, null, true);
            } else if (!this.sandboxed) {
                URI mainUri = null;
                try {
                    mainUri = new URI(mainModuleId);
                } catch (URISyntaxException e) {
                }
                if (mainUri == null || !mainUri.isAbsolute()) {
                    File file = new File(mainModuleId);
                    if (!file.isFile()) {
                        throw ScriptRuntime.throwError(cx, this.nativeScope, "Module \"" + mainModuleId + "\" not found.");
                    }
                    mainUri = file.toURI();
                }
                this.mainExports = getExportedModuleInterface(cx, mainUri.toString(), mainUri, null, true);
            }
            this.mainModuleId = mainModuleId;
            return this.mainExports;
        } catch (RuntimeException x) {
            throw x;
        } catch (Exception x2) {
            throw new RuntimeException(x2);
        }
    }

    public void install(Scriptable scope) {
        ScriptableObject.putProperty(scope, "require", this);
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.Function, org.mozilla.javascript.Callable
    public Object call(Context cx, Scriptable scope, Scriptable thisObj, Object[] args) {
        String id;
        URI uri;
        URI base;
        if (args == null || args.length < 1) {
            throw ScriptRuntime.throwError(cx, scope, "require() needs one argument");
        }
        String id2 = (String) Context.jsToJava(args[0], String.class);
        if (!id2.startsWith("./") && !id2.startsWith("../")) {
            id = id2;
            uri = null;
            base = null;
        } else {
            if (!(thisObj instanceof ModuleScope)) {
                throw ScriptRuntime.throwError(cx, scope, "Can't resolve relative module ID \"" + id2 + "\" when require() is used outside of a module");
            }
            ModuleScope moduleScope = (ModuleScope) thisObj;
            URI base2 = moduleScope.getBase();
            URI current = moduleScope.getUri();
            URI uri2 = current.resolve(id2);
            if (base2 == null) {
                id = uri2.toString();
                uri = uri2;
                base = base2;
            } else {
                String id3 = base2.relativize(current).resolve(id2).toString();
                if (id3.charAt(0) != '.') {
                    id = id3;
                    uri = uri2;
                    base = base2;
                } else {
                    if (this.sandboxed) {
                        throw ScriptRuntime.throwError(cx, scope, "Module \"" + id3 + "\" is not contained in sandbox.");
                    }
                    id = uri2.toString();
                    uri = uri2;
                    base = base2;
                }
            }
        }
        return getExportedModuleInterface(cx, id, uri, base, false);
    }

    @Override // org.mozilla.javascript.BaseFunction, org.mozilla.javascript.Function, org.mozilla.javascript.Constructable
    public Scriptable construct(Context cx, Scriptable scope, Object[] args) {
        throw ScriptRuntime.throwError(cx, scope, "require() can not be invoked as a constructor");
    }

    private Scriptable getExportedModuleInterface(Context cx, String id, URI uri, URI base, boolean isMain) {
        Map<String, Scriptable> threadLoadingModules;
        Scriptable exports;
        Scriptable exports2;
        Scriptable exports3 = this.exportedModuleInterfaces.get(id);
        if (exports3 != null) {
            if (isMain) {
                throw new IllegalStateException("Attempt to set main module after it was loaded");
            }
            return exports3;
        }
        Map<String, Scriptable> threadLoadingModules2 = loadingModuleInterfaces.get();
        if (threadLoadingModules2 != null && (exports2 = threadLoadingModules2.get(id)) != null) {
            return exports2;
        }
        synchronized (this.loadLock) {
            try {
                Scriptable exports4 = this.exportedModuleInterfaces.get(id);
                if (exports4 != null) {
                    return exports4;
                }
                ModuleScript moduleScript = getModule(cx, id, uri, base);
                if (this.sandboxed && !moduleScript.isSandboxed()) {
                    throw ScriptRuntime.throwError(cx, this.nativeScope, "Module \"" + id + "\" is not contained in sandbox.");
                }
                Scriptable exports5 = cx.newObject(this.nativeScope);
                boolean outermostLocked = threadLoadingModules2 == null;
                if (outermostLocked) {
                    try {
                        Map<String, Scriptable> threadLoadingModules3 = new HashMap<>();
                        loadingModuleInterfaces.set(threadLoadingModules3);
                        threadLoadingModules = threadLoadingModules3;
                    } catch (Throwable th) {
                        th = th;
                        throw th;
                    }
                } else {
                    threadLoadingModules = threadLoadingModules2;
                }
                try {
                    threadLoadingModules.put(id, exports5);
                    try {
                        try {
                            Scriptable newExports = executeModuleScript(cx, id, exports5, moduleScript, isMain);
                            if (exports5 != newExports) {
                                threadLoadingModules.put(id, newExports);
                                exports = newExports;
                            } else {
                                exports = exports5;
                            }
                            if (outermostLocked) {
                                try {
                                    this.exportedModuleInterfaces.putAll(threadLoadingModules);
                                    loadingModuleInterfaces.set(null);
                                } catch (Throwable th2) {
                                    th = th2;
                                    throw th;
                                }
                            }
                            return exports;
                        } catch (Throwable th3) {
                            if (outermostLocked) {
                                this.exportedModuleInterfaces.putAll(threadLoadingModules);
                                loadingModuleInterfaces.set(null);
                            }
                            throw th3;
                        }
                    } catch (RuntimeException e) {
                        threadLoadingModules.remove(id);
                        throw e;
                    }
                } catch (Throwable th4) {
                    th = th4;
                }
            } catch (Throwable th5) {
                th = th5;
            }
        }
    }

    private Scriptable executeModuleScript(Context cx, String id, Scriptable exports, ModuleScript moduleScript, boolean isMain) {
        ScriptableObject scriptableObject = (ScriptableObject) cx.newObject(this.nativeScope);
        URI uri = moduleScript.getUri();
        URI base = moduleScript.getBase();
        defineReadOnlyProperty(scriptableObject, "id", id);
        if (!this.sandboxed) {
            defineReadOnlyProperty(scriptableObject, "uri", uri.toString());
        }
        Scriptable moduleScope = new ModuleScope(this.nativeScope, uri, base);
        moduleScope.put("exports", moduleScope, exports);
        moduleScope.put("module", moduleScope, scriptableObject);
        scriptableObject.put("exports", scriptableObject, exports);
        install(moduleScope);
        if (isMain) {
            defineReadOnlyProperty(this, "main", scriptableObject);
        }
        executeOptionalScript(this.preExec, cx, moduleScope);
        moduleScript.getScript().exec(cx, moduleScope);
        executeOptionalScript(this.postExec, cx, moduleScope);
        return ScriptRuntime.toObject(cx, this.nativeScope, ScriptableObject.getProperty(scriptableObject, "exports"));
    }

    private static void executeOptionalScript(Script script, Context cx, Scriptable executionScope) {
        if (script != null) {
            script.exec(cx, executionScope);
        }
    }

    private static void defineReadOnlyProperty(ScriptableObject obj, String name, Object value) {
        ScriptableObject.putProperty(obj, name, value);
        obj.setAttributes(name, 5);
    }

    private ModuleScript getModule(Context cx, String id, URI uri, URI base) {
        try {
            ModuleScript moduleScript = this.moduleScriptProvider.getModuleScript(cx, id, uri, base, this.paths);
            if (moduleScript == null) {
                throw ScriptRuntime.throwError(cx, this.nativeScope, "Module \"" + id + "\" not found.");
            }
            return moduleScript;
        } catch (RuntimeException e) {
            throw e;
        } catch (Exception e2) {
            throw Context.throwAsScriptRuntimeEx(e2);
        }
    }

    @Override // org.mozilla.javascript.BaseFunction
    public String getFunctionName() {
        return "require";
    }

    @Override // org.mozilla.javascript.BaseFunction
    public int getArity() {
        return 1;
    }

    @Override // org.mozilla.javascript.BaseFunction
    public int getLength() {
        return 1;
    }
}
