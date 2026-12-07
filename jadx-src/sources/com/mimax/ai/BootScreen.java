package com.mimax.ai;

import android.view.View;
import android.widget.LinearLayout;
import com.mimax.ai.EditorScreen;
import com.mimax.ai.MainActivity;
import com.mimax.ai.engine.Archives;
import com.mimax.ai.engine.BootImg;
import com.mimax.ai.engine.Cpio;
import com.mimax.ai.engine.Io;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes4.dex */
class BootScreen {
    final MainActivity a;
    File cache;
    File cpio;
    File img;
    BootImg.Info info;
    List<Cpio.Entry> idx = new ArrayList();
    String rdName = "";
    String rdComp = "";
    final Map<String, byte[]> pending = new LinkedHashMap();

    BootScreen(MainActivity a) {
        this.a = a;
    }

    void open(File f) {
        this.img = f;
        this.pending.clear();
        try {
            this.info = BootImg.parse(f);
            this.cache = new File(this.a.getCacheDir(), "boot");
            delRec(this.cache);
            this.cache.mkdirs();
            this.a.openScreen(f.getName(), new Runnable() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    BootScreen.this.render();
                }
            });
        } catch (IOException e) {
            this.a.showError("تعذر قراءة صورة الإقلاع:\n" + e.getMessage());
        }
    }

    static void delRec(File f) {
        File[] l = f.listFiles();
        if (l != null) {
            for (File x : l) {
                delRec(x);
            }
        }
        f.delete();
    }

    boolean canEditRamdisk() {
        return (this.info.kind.equals("vendor_boot") && this.info.version == 4) ? false : true;
    }

    File newOut() {
        File dir = this.img.getAbsoluteFile().getParentFile();
        String n = this.img.getName();
        int i = n.lastIndexOf(46);
        String base = i > 0 ? n.substring(0, i) : n;
        String ext = i > 0 ? n.substring(i) : ".img";
        File o = new File(dir, base + "_edited" + ext);
        int k = 2;
        while (o.exists()) {
            o = new File(dir, base + "_edited" + k + ext);
            k++;
        }
        return o;
    }

    void render() {
        this.a.header(this.img.getName(), true, false);
        LinearLayout p = this.a.page();
        p.addView(this.a.row(this.info.kind.equals("boot") ? "BOOT" : "VBOOT", this.img.getName(), (this.info.kind.equals("boot") ? "صورة إقلاع" : "vendor_boot") + " — ترويسة v" + this.info.version + " — " + Io.human(this.info.size), null));
        p.addView(this.a.row("PAGE", "حجم الصفحة", String.valueOf(this.info.pageSize), null));
        if (!this.info.osVersion.isEmpty()) {
            p.addView(this.a.row("OS", "إصدار النظام", this.info.osVersion, null));
        }
        if (!this.info.name.isEmpty()) {
            p.addView(this.a.row("NAME", "الاسم", this.info.name, null));
        }
        p.addView(this.a.row("CMD", "سطر أوامر النواة (اضغط للتعديل)", this.info.cmdline.isEmpty() ? "(فارغ)" : this.info.cmdline, new View.OnClickListener() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BootScreen.this.m39lambda$render$0$commimaxaiBootScreen(view);
            }
        }));
        p.addView(this.a.note("المكونات (اضغط على ramdisk لمعاينة ملفاته وتعديلها):"));
        for (final BootImg.Comp c : this.info.comps) {
            String sub = Io.human(c.len) + " — الإزاحة " + c.off + (c.truncated ? " — " + c.note : "");
            boolean rd = c.name.contains("ramdisk") && !c.truncated;
            p.addView(this.a.row((c.name.length() > 5 ? c.name.substring(0, 5) : c.name).toUpperCase(), c.name, sub, rd ? new View.OnClickListener() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    BootScreen.this.m40lambda$render$1$commimaxaiBootScreen(c, view);
                }
            } : null));
        }
        p.addView(this.a.btn("استخراج كل المكونات وفرد ramdisk", this.a.SF2, this.a.TX, new View.OnClickListener() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BootScreen.this.m41lambda$render$2$commimaxaiBootScreen(view);
            }
        }));
        p.addView(this.a.note("لا يُكتب فوق الصورة الأصلية أبداً: التعديلات تُحفظ في ملف جديد بجانبها (_edited). الصورة المعدّلة تحتاج bootloader مفتوحاً وتعطيل التحقق (vbmeta) كي تُقلع، والتطبيق لا يفلّش أي قسم."));
        this.a.setPage(p);
    }

    /* renamed from: lambda$render$0$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m39lambda$render$0$commimaxaiBootScreen(View v) {
        editCmdline();
    }

    /* renamed from: lambda$render$1$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m40lambda$render$1$commimaxaiBootScreen(BootImg.Comp c, View v) {
        openRamdisk(c.name);
    }

    /* renamed from: lambda$render$2$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m41lambda$render$2$commimaxaiBootScreen(View v) {
        extractAll();
    }

    void editCmdline() {
        this.a.input("سطر أوامر النواة", this.info.cmdline, new MainActivity.Txt() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda5
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str) {
                BootScreen.this.m31lambda$editCmdline$5$commimaxaiBootScreen(str);
            }
        });
    }

    /* renamed from: lambda$editCmdline$5$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m31lambda$editCmdline$5$commimaxaiBootScreen(String s) {
        final String cmd = s.trim();
        final File out = newOut();
        this.a.runBg("جارٍ إنشاء نسخة جديدة…", null, new MainActivity.Job() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda13
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                BootScreen.this.m29lambda$editCmdline$3$commimaxaiBootScreen(out, cmd);
            }
        }, new Runnable() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                BootScreen.this.m30lambda$editCmdline$4$commimaxaiBootScreen(out);
            }
        });
    }

    /* renamed from: lambda$editCmdline$3$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m29lambda$editCmdline$3$commimaxaiBootScreen(File out, String cmd) throws Exception {
        BootImg.setCmdline(this.img, out, cmd);
    }

    /* renamed from: lambda$editCmdline$4$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m30lambda$editCmdline$4$commimaxaiBootScreen(File out) {
        this.a.showError("تم حفظ نسخة بالسطر الجديد:\n" + out.getPath() + "\n\nالأصل لم يتغير.");
    }

    void extractAll() {
        final File dest = new File(this.img.getAbsoluteFile().getParentFile(), ZipScreen.baseName(this.img.getName()) + "_unpacked");
        final Io.Cancel c = new Io.Cancel();
        final BootImg.Result[] r = new BootImg.Result[1];
        this.a.runBg("جارٍ الاستخراج…", c, new MainActivity.Job() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda7
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                BootScreen.this.m32lambda$extractAll$6$commimaxaiBootScreen(r, dest, c);
            }
        }, new Runnable() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                BootScreen.this.m33lambda$extractAll$7$commimaxaiBootScreen(r, dest);
            }
        });
    }

    /* renamed from: lambda$extractAll$6$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m32lambda$extractAll$6$commimaxaiBootScreen(BootImg.Result[] r, File dest, Io.Cancel c) throws Exception {
        r[0] = BootImg.extract(this.img, this.info, dest, true, c);
    }

    /* renamed from: lambda$extractAll$7$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m33lambda$extractAll$7$commimaxaiBootScreen(BootImg.Result[] r, File dest) {
        StringBuilder sb;
        String str;
        if (r[0].ok) {
            sb = new StringBuilder();
            str = "تم الاستخراج إلى:\n";
        } else {
            sb = new StringBuilder();
            str = "اكتمل مع أخطاء. المجلد:\n";
        }
        StringBuilder sb2 = new StringBuilder(sb.append(str).append(dest.getPath()).toString());
        for (String l : r[0].lines) {
            sb2.append("\n").append(l);
        }
        this.a.showError(sb2.toString());
    }

    void openRamdisk(final String name) {
        if (!name.equals(this.rdName)) {
            this.pending.clear();
        }
        final Object[][] box = new Object[1][];
        final Io.Cancel c = new Io.Cancel();
        this.a.runBg("جارٍ فك ضغط ramdisk…", c, new MainActivity.Job() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda3
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                BootScreen.this.m37lambda$openRamdisk$8$commimaxaiBootScreen(box, name, c);
            }
        }, new Runnable() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                BootScreen.this.m38lambda$openRamdisk$9$commimaxaiBootScreen();
            }
        });
    }

    /* renamed from: lambda$openRamdisk$8$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m37lambda$openRamdisk$8$commimaxaiBootScreen(Object[][] box, String name, Io.Cancel c) throws Exception {
        box[0] = BootImg.ramdiskCpio(this.img, this.info, name, this.cache, c);
        this.cpio = (File) box[0][0];
        this.rdComp = (String) box[0][1];
        this.idx = Cpio.index(this.cpio);
        this.rdName = name;
    }

    /* renamed from: lambda$openRamdisk$9$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m38lambda$openRamdisk$9$commimaxaiBootScreen() {
        this.a.openScreen("ramdisk", new Runnable() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                BootScreen.this.renderRamdisk();
            }
        });
    }

    void renderRamdisk() {
        this.a.header(this.rdName, true, false);
        LinearLayout p = this.a.page();
        boolean ed = canEditRamdisk();
        MainActivity mainActivity = this.a;
        String str = "";
        StringBuilder append = new StringBuilder().append(this.idx.size()).append(" مدخل — ضغط ramdisk: ").append(this.rdComp).append(ed ? "" : "\nتعديل ramdisk في vendor_boot v4 غير مدعوم (معاينة فقط).");
        if (ed && !this.rdComp.equals("gzip") && !this.rdComp.equals("cpio")) {
            str = "\nعند الحفظ سيُضغط ramdisk بـ gzip (تقبله النواة).";
        }
        p.addView(mainActivity.note(append.append(str).toString()));
        if (!this.pending.isEmpty() && ed) {
            p.addView(this.a.btn("حفظ صورة جديدة بالتعديلات (" + this.pending.size() + ")", this.a.AC, this.a.ON, new View.OnClickListener() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    BootScreen.this.m42lambda$renderRamdisk$10$commimaxaiBootScreen(view);
                }
            }));
        }
        for (final Cpio.Entry e : this.idx) {
            String tag = e.isDir() ? "DIR" : e.isLink() ? "LINK" : "FILE";
            String sub = e.isDir() ? "مجلد" : e.isLink() ? "رابط" : Io.human(e.size);
            if (this.pending.containsKey(e.name)) {
                sub = sub + " • معدَّل";
            }
            p.addView(this.a.row(tag, e.name, sub, e.isReg() ? new View.OnClickListener() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    BootScreen.this.m43lambda$renderRamdisk$11$commimaxaiBootScreen(e, view);
                }
            } : null));
        }
        this.a.setPage(p);
    }

    /* renamed from: lambda$renderRamdisk$10$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m42lambda$renderRamdisk$10$commimaxaiBootScreen(View v) {
        applyPending();
    }

    /* renamed from: lambda$renderRamdisk$11$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m43lambda$renderRamdisk$11$commimaxaiBootScreen(Cpio.Entry e, View v) {
        openEntry(e);
    }

    void openEntry(final Cpio.Entry e) {
        final byte[][] box = new byte[1][];
        this.a.runBg("جارٍ القراءة…", null, new MainActivity.Job() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda17
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                BootScreen.this.m34lambda$openEntry$12$commimaxaiBootScreen(e, box);
            }
        }, new Runnable() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                BootScreen.this.m36lambda$openEntry$14$commimaxaiBootScreen(e, box);
            }
        });
    }

    /* renamed from: lambda$openEntry$12$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m34lambda$openEntry$12$commimaxaiBootScreen(Cpio.Entry e, byte[][] box) throws Exception {
        byte[] pend = this.pending.get(e.name);
        box[0] = pend != null ? pend : Cpio.read(this.cpio, e, 2097152L);
    }

    /* renamed from: lambda$openEntry$13$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m35lambda$openEntry$13$commimaxaiBootScreen(Cpio.Entry e, byte[] data) throws Exception {
        this.pending.put(e.name, data);
    }

    /* renamed from: lambda$openEntry$14$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m36lambda$openEntry$14$commimaxaiBootScreen(final Cpio.Entry e, byte[][] box) {
        EditorScreen.open(this.a, e.name, box[0], canEditRamdisk(), new EditorScreen.Saver() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda9
            @Override // com.mimax.ai.EditorScreen.Saver
            public final void save(byte[] bArr) {
                BootScreen.this.m35lambda$openEntry$13$commimaxaiBootScreen(e, bArr);
            }
        });
    }

    void applyPending() {
        final File out = newOut();
        Io.Cancel c = new Io.Cancel();
        this.a.runBg("جارٍ بناء الصورة الجديدة…", c, new MainActivity.Job() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda15
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                BootScreen.this.m27lambda$applyPending$15$commimaxaiBootScreen(out);
            }
        }, new Runnable() { // from class: com.mimax.ai.BootScreen$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                BootScreen.this.m28lambda$applyPending$16$commimaxaiBootScreen(out);
            }
        });
    }

    /* renamed from: lambda$applyPending$15$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m27lambda$applyPending$15$commimaxaiBootScreen(File out) throws Exception {
        File c2 = new File(this.cache, "new.cpio");
        File gz = new File(this.cache, "new.cpio.gz");
        Cpio.rewrite(this.cpio, this.idx, this.pending, null, c2);
        Archives.gzip(c2, gz);
        BootImg.replaceRamdisk(this.img, out, gz);
    }

    /* renamed from: lambda$applyPending$16$com-mimax-ai-BootScreen, reason: not valid java name */
    /* synthetic */ void m28lambda$applyPending$16$commimaxaiBootScreen(File out) {
        this.pending.clear();
        this.a.showError("تم حفظ الصورة الجديدة:\n" + out.getPath() + "\n\nالأصل لم يتغير. تحتاج bootloader مفتوحاً وتعطيل vbmeta لتجربتها، والتطبيق لا يفلّش شيئاً.");
        this.a.screens.pop();
        this.a.screens.peek().build.run();
    }
}
