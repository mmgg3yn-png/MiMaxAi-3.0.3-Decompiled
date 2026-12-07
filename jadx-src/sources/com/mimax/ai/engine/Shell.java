package com.mimax.ai.engine;

import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.mimax.ai.engine.Io;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/* loaded from: classes3.dex */
public final class Shell {
    static final Pattern ANSI = Pattern.compile("\u001b\\[[0-9;?]*[ -/]*[@-~]|\u001b\\][^\u0007]*\u0007");
    public File cwd;
    private volatile Process proc;
    private volatile OutputStream stdin;
    public final Map<String, String> env = new LinkedHashMap();
    public final List<String> history = new ArrayList();
    public String shell = "/system/bin/sh";

    public interface Out {
        void on(String str);
    }

    public static class Result {
        public boolean cancelled;
        public boolean clear;
        public int exit;
        public boolean exitSession;
    }

    public Shell(File cwd, File home, File toolsBin, File tmp) {
        this.cwd = cwd;
        String path = System.getenv("PATH");
        this.env.put("PATH", (toolsBin != null ? toolsBin.getAbsolutePath() + ":" : "") + (path == null ? "/system/bin:/system/xbin" : path));
        if (home != null) {
            this.env.put("HOME", home.getAbsolutePath());
        }
        if (tmp != null) {
            this.env.put("TMPDIR", tmp.getAbsolutePath());
        }
        this.env.put("TERM", "dumb");
        this.env.put("LANG", "en_US.UTF-8");
    }

    public static String strip(String s) {
        return ANSI.matcher(s).replaceAll("");
    }

    public boolean running() {
        return this.proc != null;
    }

    public void sendInput(String s) throws IOException {
        OutputStream o = this.stdin;
        if (o == null) {
            throw new IOException("لا يوجد أمر قيد التشغيل");
        }
        o.write(s.getBytes(StandardCharsets.UTF_8));
        o.flush();
    }

    public void closeInput() {
        try {
            OutputStream o = this.stdin;
            if (o != null) {
                o.close();
            }
        } catch (IOException e) {
        }
    }

    static String[] words(String cmd) {
        return cmd.trim().split("\\s+", 2);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public Result run(String cmdRaw, final Out out, Io.Cancel c) throws IOException {
        char c2;
        String cmd = cmdRaw.trim();
        Result r = new Result();
        if (cmd.isEmpty()) {
            return r;
        }
        this.history.add(cmd);
        String[] w = words(cmd);
        String arg = w.length > 1 ? w[1].trim() : "";
        String str = w[0];
        switch (str.hashCode()) {
            case -1289153612:
                if (str.equals("export")) {
                    c2 = 5;
                    break;
                }
                c2 = 65535;
                break;
            case 3169:
                if (str.equals("cd")) {
                    c2 = 0;
                    break;
                }
                c2 = 65535;
                break;
            case 111421:
                if (str.equals("pwd")) {
                    c2 = 1;
                    break;
                }
                c2 = 65535;
                break;
            case 3127582:
                if (str.equals("exit")) {
                    c2 = 3;
                    break;
                }
                c2 = 65535;
                break;
            case 94746189:
                if (str.equals("clear")) {
                    c2 = 2;
                    break;
                }
                c2 = 65535;
                break;
            case 111442729:
                if (str.equals("unset")) {
                    c2 = 6;
                    break;
                }
                c2 = 65535;
                break;
            case 926934164:
                if (str.equals("history")) {
                    c2 = 4;
                    break;
                }
                c2 = 65535;
                break;
            default:
                c2 = 65535;
                break;
        }
        switch (c2) {
            case 0:
                String a = arg.isEmpty() ? this.env.getOrDefault("HOME", "/") : arg;
                if (a.equals("-")) {
                    a = this.cwd.getParent() == null ? "/" : this.cwd.getParent();
                }
                String a2 = a.replaceFirst("^~", this.env.getOrDefault("HOME", "/"));
                File t = a2.startsWith("/") ? new File(a2) : new File(this.cwd, a2);
                try {
                    t = t.getCanonicalFile();
                } catch (IOException e) {
                }
                if (t.isDirectory()) {
                    this.cwd = t;
                } else {
                    out.on("cd: " + arg + ": لا يوجد مجلد بهذا الاسم\n");
                    r.exit = 1;
                }
                return r;
            case 1:
                out.on(this.cwd.getPath() + "\n");
                return r;
            case 2:
                r.clear = true;
                return r;
            case 3:
                if (arg.isEmpty()) {
                    r.exitSession = true;
                    return r;
                }
                break;
            case 4:
                for (int i = 0; i < this.history.size(); i++) {
                    out.on((i + 1) + "  " + this.history.get(i) + "\n");
                }
                return r;
            case 5:
                int eq = arg.indexOf(61);
                if (eq <= 0) {
                    for (Map.Entry<String, String> e2 : this.env.entrySet()) {
                        out.on("export " + e2.getKey() + "=" + e2.getValue() + "\n");
                    }
                    return r;
                }
                String v = arg.substring(eq + 1).trim();
                if (v.length() >= 2 && ((v.startsWith("\"") && v.endsWith("\"")) || (v.startsWith("'") && v.endsWith("'")))) {
                    v = v.substring(1, v.length() - 1);
                }
                this.env.put(arg.substring(0, eq).trim(), v);
                return r;
            case 6:
                this.env.remove(arg);
                return r;
        }
        ProcessBuilder pb = new ProcessBuilder(this.shell, "-c", cmd);
        pb.directory(this.cwd.isDirectory() ? this.cwd : new File("/"));
        pb.environment().putAll(this.env);
        pb.redirectErrorStream(true);
        try {
            final Process p = pb.start();
            this.proc = p;
            this.stdin = p.getOutputStream();
            Thread rd = new Thread(new Runnable() { // from class: com.mimax.ai.engine.Shell$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    Shell.lambda$run$0(p, out);
                }
            });
            rd.setDaemon(true);
            rd.start();
            while (true) {
                try {
                    try {
                        if (!p.waitFor(100L, TimeUnit.MILLISECONDS)) {
                            if (c != null && c.cancelled) {
                                p.destroy();
                                if (!p.waitFor(300L, TimeUnit.MILLISECONDS)) {
                                    p.destroyForcibly();
                                }
                                r.cancelled = true;
                                p.waitFor(2L, TimeUnit.SECONDS);
                            }
                        }
                    } catch (InterruptedException e3) {
                        p.destroyForcibly();
                        Thread.currentThread().interrupt();
                    }
                } catch (Throwable th) {
                    this.proc = null;
                    this.stdin = null;
                    throw th;
                }
            }
            rd.join(2000L);
            this.proc = null;
            this.stdin = null;
            r.exit = r.cancelled ? 130 : p.exitValue();
            return r;
        } catch (IOException e4) {
            out.on("تعذر تشغيل الأمر: " + e4.getMessage() + "\n");
            r.exit = 127;
            return r;
        }
    }

    static /* synthetic */ void lambda$run$0(Process fp, Out out) {
        try {
            Reader in = new InputStreamReader(fp.getInputStream(), StandardCharsets.UTF_8);
            try {
                char[] b = new char[ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES];
                while (true) {
                    int n = in.read(b);
                    if (n <= 0) {
                        in.close();
                        return;
                    }
                    out.on(strip(new String(b, 0, n)));
                }
            } finally {
            }
        } catch (IOException e) {
        }
    }
}
