package com.mimax.ai;

import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import com.mimax.ai.MainActivity;
import com.mimax.ai.engine.Archives;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.mozilla.javascript.Parser;

/* loaded from: classes4.dex */
class ApkInstaller {
    static final String ACTION = "com.mimax.ai.INSTALL_DONE";
    final MainActivity a;
    final BroadcastReceiver rcv = new BroadcastReceiver() { // from class: com.mimax.ai.ApkInstaller.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context c, Intent i) {
            int st = i.getIntExtra("android.content.pm.extra.STATUS", -1);
            String msg = i.getStringExtra("android.content.pm.extra.STATUS_MESSAGE");
            if (st != -1) {
                if (st == 0) {
                    ApkInstaller.this.a.toast("تم تثبيت التطبيق");
                    return;
                } else {
                    ApkInstaller.this.a.showError("لم يكتمل التثبيت (" + st + ")" + (msg == null ? "" : ":\n" + msg));
                    return;
                }
            }
            Intent confirm = (Intent) i.getParcelableExtra("android.intent.extra.INTENT");
            if (confirm != null) {
                confirm.addFlags(268435456);
                ApkInstaller.this.a.startActivity(confirm);
            }
        }
    };
    boolean registered;

    ApkInstaller(MainActivity a) {
        this.a = a;
    }

    void register() {
        IntentFilter f = new IntentFilter(ACTION);
        if (Build.VERSION.SDK_INT >= 33) {
            this.a.registerReceiver(this.rcv, f, 4);
        } else {
            this.a.registerReceiver(this.rcv, f);
        }
        this.registered = true;
    }

    void unregister() {
        if (this.registered) {
            try {
                this.a.unregisterReceiver(this.rcv);
            } catch (Exception e) {
            }
            this.registered = false;
        }
    }

    static boolean isInstallable(String name) {
        return name.toLowerCase().matches(".*\\.(apk|apks|xapk)$");
    }

    void install(File f) {
        if (!this.a.getPackageManager().canRequestPackageInstalls()) {
            this.a.confirm("لتثبيت التطبيقات يجب السماح لهذا التطبيق بـ «تثبيت تطبيقات غير معروفة». فتح الإعدادات الآن؟ (ارجع بعد السماح وأعد المحاولة)", new Runnable() { // from class: com.mimax.ai.ApkInstaller$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    ApkInstaller.this.m19lambda$install$0$commimaxaiApkInstaller();
                }
            });
        } else if (!f.getName().toLowerCase().endsWith(".apk")) {
            prepareBundle(f);
        } else {
            m21lambda$prepareBundle$2$commimaxaiApkInstaller(Collections.singletonList(f));
        }
    }

    /* renamed from: lambda$install$0$com-mimax-ai-ApkInstaller, reason: not valid java name */
    /* synthetic */ void m19lambda$install$0$commimaxaiApkInstaller() {
        this.a.startActivity(new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + this.a.getPackageName())));
    }

    static boolean abiOk(String ln) {
        Matcher m = Pattern.compile("config[._-](armeabi[_-]v7a|arm64[_-]v8a|x86_64|x86)(?![a-z0-9_])").matcher(ln);
        if (!m.find()) {
            return true;
        }
        String abi = m.group(1).replace('-', '_');
        for (String s : Build.SUPPORTED_ABIS) {
            if (s.replace('-', '_').equals(abi)) {
                return true;
            }
        }
        return false;
    }

    void prepareBundle(final File f) {
        final List<File> out = new ArrayList<>();
        this.a.runBg("جارٍ تجهيز الحزمة…", null, new MainActivity.Job() { // from class: com.mimax.ai.ApkInstaller$$ExternalSyntheticLambda0
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ApkInstaller.this.m20lambda$prepareBundle$1$commimaxaiApkInstaller(f, out);
            }
        }, new Runnable() { // from class: com.mimax.ai.ApkInstaller$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ApkInstaller.this.m21lambda$prepareBundle$2$commimaxaiApkInstaller(out);
            }
        });
    }

    /* renamed from: lambda$prepareBundle$1$com-mimax-ai-ApkInstaller, reason: not valid java name */
    /* synthetic */ void m20lambda$prepareBundle$1$commimaxaiApkInstaller(File f, List out) throws Exception {
        File dir = new File(this.a.getCacheDir(), "apkinstall");
        BootScreen.delRec(dir);
        dir.mkdirs();
        List<String> pick = new ArrayList<>();
        Iterator<Archives.Item> it = Archives.list(f).iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Archives.Item it2 = it.next();
            String ln = it2.name.toLowerCase();
            if (!it2.dir && ln.endsWith(".apk") && !ln.contains("standalones/")) {
                if (ln.endsWith("universal.apk")) {
                    pick.clear();
                    pick.add(it2.name);
                    break;
                } else if (abiOk(ln)) {
                    pick.add(it2.name);
                }
            }
        }
        if (pick.isEmpty()) {
            throw new IOException("لم أجد ملفات APK صالحة داخل الحزمة");
        }
        int i = 0;
        for (String nm : pick) {
            File o = new File(dir, i + "_" + new File(nm).getName());
            Archives.extractOne(f, nm, o);
            out.add(o);
            i++;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: confirmAndGo, reason: merged with bridge method [inline-methods] */
    public void m21lambda$prepareBundle$2$commimaxaiApkInstaller(final List<File> apks) {
        PackageManager pm = this.a.getPackageManager();
        File base = apks.get(0);
        Iterator<File> it = apks.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            File x = it.next();
            if (x.getName().toLowerCase().contains("base")) {
                base = x;
                break;
            }
        }
        String info = "";
        try {
            PackageInfo pi = pm.getPackageArchiveInfo(base.getPath(), 0);
            if (pi != null) {
                pi.applicationInfo.sourceDir = base.getPath();
                pi.applicationInfo.publicSourceDir = base.getPath();
                info = ((Object) pi.applicationInfo.loadLabel(pm)) + "\n" + pi.packageName + "\nالإصدار " + pi.versionName + "\n";
            }
        } catch (Exception e) {
        }
        this.a.confirm("تثبيت هذا التطبيق؟\n\n" + info + "عدد الملفات: " + apks.size() + (apks.size() > 1 ? " (حزمة مقسّمة)" : "") + "\n\nيمرّ التثبيت عبر نافذة نظام Android الرسمية، وتؤكد أنت فيها.", new Runnable() { // from class: com.mimax.ai.ApkInstaller$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                ApkInstaller.this.m18lambda$confirmAndGo$3$commimaxaiApkInstaller(apks);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: commit, reason: merged with bridge method [inline-methods] */
    public void m18lambda$confirmAndGo$3$commimaxaiApkInstaller(final List<File> apks) {
        this.a.runBg("جارٍ تجهيز التثبيت…", null, new MainActivity.Job() { // from class: com.mimax.ai.ApkInstaller$$ExternalSyntheticLambda3
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ApkInstaller.this.m17lambda$commit$4$commimaxaiApkInstaller(apks);
            }
        }, null);
    }

    /* renamed from: lambda$commit$4$com-mimax-ai-ApkInstaller, reason: not valid java name */
    /* synthetic */ void m17lambda$commit$4$commimaxaiApkInstaller(List apks) throws Exception {
        Throwable th;
        PackageInstaller pi = this.a.getPackageManager().getPackageInstaller();
        PackageInstaller.SessionParams sp = new PackageInstaller.SessionParams(1);
        int id = pi.createSession(sp);
        PackageInstaller.Session s = pi.openSession(id);
        try {
            try {
                Iterator it = apks.iterator();
                int k = 0;
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    File f = (File) it.next();
                    InputStream in = new FileInputStream(f);
                    try {
                        int k2 = k + 1;
                        try {
                            OutputStream o = s.openWrite(k + "_" + f.getName(), 0L, f.length());
                            try {
                                byte[] b = new byte[Parser.ARGC_LIMIT];
                                while (true) {
                                    int n = in.read(b);
                                    if (n <= 0) {
                                        break;
                                    } else {
                                        o.write(b, 0, n);
                                    }
                                }
                                s.fsync(o);
                                if (o != null) {
                                    o.close();
                                }
                                in.close();
                                k = k2;
                            } catch (Throwable th2) {
                                if (o == null) {
                                    throw th2;
                                }
                                try {
                                    o.close();
                                    throw th2;
                                } catch (Throwable th3) {
                                    th2.addSuppressed(th3);
                                    throw th2;
                                }
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            try {
                                in.close();
                                throw th;
                            } catch (Throwable th5) {
                                th.addSuppressed(th5);
                                throw th;
                            }
                        }
                    } catch (Throwable th6) {
                        th = th6;
                    }
                }
                Intent i = new Intent(ACTION).setPackage(this.a.getPackageName());
                int fl = 134217728 | (Build.VERSION.SDK_INT >= 31 ? 33554432 : 0);
                PendingIntent pe = PendingIntent.getBroadcast(this.a, id, i, fl);
                s.commit(pe.getIntentSender());
            } catch (Exception e) {
                s.abandon();
                throw e;
            }
        } finally {
            s.close();
        }
    }
}
