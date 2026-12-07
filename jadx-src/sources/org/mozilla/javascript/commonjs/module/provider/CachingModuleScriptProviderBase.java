package org.mozilla.javascript.commonjs.module.provider;

import java.io.Serializable;
import org.mozilla.javascript.commonjs.module.ModuleScript;
import org.mozilla.javascript.commonjs.module.ModuleScriptProvider;

/* loaded from: classes.dex */
public abstract class CachingModuleScriptProviderBase implements ModuleScriptProvider, Serializable {
    private static final int loadConcurrencyLevel = Runtime.getRuntime().availableProcessors() * 8;
    private static final int loadLockCount;
    private static final int loadLockMask;
    private static final int loadLockShift;
    private static final long serialVersionUID = -1;
    private final Object[] loadLocks = new Object[loadLockCount];
    private final ModuleSourceProvider moduleSourceProvider;

    protected abstract CachedModuleScript getLoadedModule(String str);

    protected abstract void putLoadedModule(String str, ModuleScript moduleScript, Object obj);

    static {
        int sshift = 0;
        int ssize = 1;
        while (ssize < loadConcurrencyLevel) {
            sshift++;
            ssize <<= 1;
        }
        loadLockShift = 32 - sshift;
        loadLockMask = ssize - 1;
        loadLockCount = ssize;
    }

    protected CachingModuleScriptProviderBase(ModuleSourceProvider moduleSourceProvider) {
        for (int i = 0; i < this.loadLocks.length; i++) {
            this.loadLocks[i] = new Object();
        }
        this.moduleSourceProvider = moduleSourceProvider;
    }

    /* JADX WARN: Code restructure failed: missing block: B:23:0x005d, code lost:
    
        if (r9 == null) goto L24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x005f, code lost:
    
        r9.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x0062, code lost:
    
        return r12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x008a, code lost:
    
        if (r9 == null) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x008c, code lost:
    
        r9.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x008f, code lost:
    
        return r13;
     */
    @Override // org.mozilla.javascript.commonjs.module.ModuleScriptProvider
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public org.mozilla.javascript.commonjs.module.ModuleScript getModuleScript(org.mozilla.javascript.Context r18, java.lang.String r19, java.net.URI r20, java.net.URI r21, org.mozilla.javascript.Scriptable r22) throws java.lang.Exception {
        /*
            r17 = this;
            r1 = r17
            r2 = r19
            r3 = r20
            org.mozilla.javascript.commonjs.module.provider.CachingModuleScriptProviderBase$CachedModuleScript r4 = r1.getLoadedModule(r2)
            java.lang.Object r5 = getValidator(r4)
            if (r3 != 0) goto L1b
            org.mozilla.javascript.commonjs.module.provider.ModuleSourceProvider r0 = r1.moduleSourceProvider
            r6 = r22
            org.mozilla.javascript.commonjs.module.provider.ModuleSource r0 = r0.loadSource(r2, r6, r5)
            r7 = r21
            goto L25
        L1b:
            r6 = r22
            org.mozilla.javascript.commonjs.module.provider.ModuleSourceProvider r0 = r1.moduleSourceProvider
            r7 = r21
            org.mozilla.javascript.commonjs.module.provider.ModuleSource r0 = r0.loadSource(r3, r7, r5)
        L25:
            r8 = r0
            org.mozilla.javascript.commonjs.module.provider.ModuleSource r0 = org.mozilla.javascript.commonjs.module.provider.ModuleSourceProvider.NOT_MODIFIED
            if (r8 != r0) goto L2f
            org.mozilla.javascript.commonjs.module.ModuleScript r0 = r4.getModule()
            return r0
        L2f:
            if (r8 != 0) goto L33
            r0 = 0
            return r0
        L33:
            java.io.Reader r9 = r8.getReader()
            int r0 = r19.hashCode()     // Catch: java.lang.Throwable -> L99
            r10 = r0
            java.lang.Object[] r0 = r1.loadLocks     // Catch: java.lang.Throwable -> L99
            int r11 = org.mozilla.javascript.commonjs.module.provider.CachingModuleScriptProviderBase.loadLockShift     // Catch: java.lang.Throwable -> L99
            int r11 = r10 >>> r11
            int r12 = org.mozilla.javascript.commonjs.module.provider.CachingModuleScriptProviderBase.loadLockMask     // Catch: java.lang.Throwable -> L99
            r11 = r11 & r12
            r11 = r0[r11]     // Catch: java.lang.Throwable -> L99
            monitor-enter(r11)     // Catch: java.lang.Throwable -> L99
            org.mozilla.javascript.commonjs.module.provider.CachingModuleScriptProviderBase$CachedModuleScript r0 = r1.getLoadedModule(r2)     // Catch: java.lang.Throwable -> L90
            if (r0 == 0) goto L63
            java.lang.Object r12 = getValidator(r0)     // Catch: java.lang.Throwable -> L90
            boolean r12 = equal(r5, r12)     // Catch: java.lang.Throwable -> L90
            if (r12 != 0) goto L63
            org.mozilla.javascript.commonjs.module.ModuleScript r12 = r0.getModule()     // Catch: java.lang.Throwable -> L90
            monitor-exit(r11)     // Catch: java.lang.Throwable -> L90
            if (r9 == 0) goto L62
            r9.close()
        L62:
            return r12
        L63:
            java.net.URI r12 = r8.getUri()     // Catch: java.lang.Throwable -> L90
            org.mozilla.javascript.commonjs.module.ModuleScript r13 = new org.mozilla.javascript.commonjs.module.ModuleScript     // Catch: java.lang.Throwable -> L90
            java.lang.String r14 = r12.toString()     // Catch: java.lang.Throwable -> L90
            java.lang.Object r15 = r8.getSecurityDomain()     // Catch: java.lang.Throwable -> L90
            r16 = r0
            r0 = 1
            r3 = r18
            org.mozilla.javascript.Script r0 = r3.compileReader(r9, r14, r0, r15)     // Catch: java.lang.Throwable -> L97
            java.net.URI r14 = r8.getBase()     // Catch: java.lang.Throwable -> L97
            r13.<init>(r0, r12, r14)     // Catch: java.lang.Throwable -> L97
            r0 = r13
            java.lang.Object r13 = r8.getValidator()     // Catch: java.lang.Throwable -> L97
            r1.putLoadedModule(r2, r0, r13)     // Catch: java.lang.Throwable -> L97
            monitor-exit(r11)     // Catch: java.lang.Throwable -> L97
            if (r9 == 0) goto L8f
            r9.close()
        L8f:
            return r0
        L90:
            r0 = move-exception
            r3 = r18
        L93:
            monitor-exit(r11)     // Catch: java.lang.Throwable -> L97
            throw r0     // Catch: java.lang.Throwable -> L95
        L95:
            r0 = move-exception
            goto L9c
        L97:
            r0 = move-exception
            goto L93
        L99:
            r0 = move-exception
            r3 = r18
        L9c:
            r10 = r0
            throw r10     // Catch: java.lang.Throwable -> L9e
        L9e:
            r0 = move-exception
            r11 = r0
            if (r9 == 0) goto Lab
            r9.close()     // Catch: java.lang.Throwable -> La6
            goto Lab
        La6:
            r0 = move-exception
            r12 = r0
            r10.addSuppressed(r12)
        Lab:
            throw r11
        */
        throw new UnsupportedOperationException("Method not decompiled: org.mozilla.javascript.commonjs.module.provider.CachingModuleScriptProviderBase.getModuleScript(org.mozilla.javascript.Context, java.lang.String, java.net.URI, java.net.URI, org.mozilla.javascript.Scriptable):org.mozilla.javascript.commonjs.module.ModuleScript");
    }

    public static class CachedModuleScript {
        private final ModuleScript moduleScript;
        private final Object validator;

        public CachedModuleScript(ModuleScript moduleScript, Object validator) {
            this.moduleScript = moduleScript;
            this.validator = validator;
        }

        ModuleScript getModule() {
            return this.moduleScript;
        }

        Object getValidator() {
            return this.validator;
        }
    }

    private static Object getValidator(CachedModuleScript cachedModule) {
        if (cachedModule == null) {
            return null;
        }
        return cachedModule.getValidator();
    }

    private static boolean equal(Object o1, Object o2) {
        return o1 == null ? o2 == null : o1.equals(o2);
    }

    protected static int getConcurrencyLevel() {
        return loadLockCount;
    }
}
