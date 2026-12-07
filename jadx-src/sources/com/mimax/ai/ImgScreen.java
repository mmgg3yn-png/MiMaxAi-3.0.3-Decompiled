package com.mimax.ai;

import android.content.DialogInterface;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.mimax.ai.EditorScreen;
import com.mimax.ai.MainActivity;
import com.mimax.ai.engine.Detect;
import com.mimax.ai.engine.Ext4;
import com.mimax.ai.engine.Ext4Edit;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.Lp;
import com.mimax.ai.engine.Sparse;
import com.mimax.ai.engine.Vsrc;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* loaded from: classes4.dex */
class ImgScreen {
    final MainActivity a;
    File img;
    Detect.Info info;
    Lp.Meta meta;
    final Set<String> sel = new HashSet();

    interface SrcJob {
        void run(Vsrc vsrc) throws Exception;
    }

    ImgScreen(MainActivity a) {
        this.a = a;
    }

    static String base(File f) {
        String n = f.getName();
        int i = n.lastIndexOf(46);
        return i > 0 ? n.substring(0, i) : n;
    }

    File sibling(String suffix) {
        return new File(this.img.getAbsoluteFile().getParentFile(), base(this.img) + suffix);
    }

    File unique(File f) {
        if (!f.exists()) {
            return f;
        }
        String n = f.getName();
        int i = n.lastIndexOf(46);
        String b = i > 0 ? n.substring(0, i) : n;
        String e = i > 0 ? n.substring(i) : "";
        int k = 2;
        while (true) {
            File c = new File(f.getParentFile(), b + "_" + k + e);
            if (!c.exists()) {
                return c;
            }
            k++;
        }
    }

    void withSrc(File f, boolean sparse, SrcJob j) throws Exception {
        Vsrc open;
        Vsrc.FileV fv = new Vsrc.FileV(f);
        if (sparse) {
            try {
                open = Sparse.open(fv);
            } catch (Throwable th) {
                try {
                    fv.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } else {
            open = fv;
        }
        j.run(open);
        fv.close();
    }

    void open(final File f) {
        this.img = f;
        this.sel.clear();
        this.meta = null;
        final Detect.Info[] box = new Detect.Info[1];
        this.a.runBg("جارٍ تحليل الصورة…", null, new MainActivity.Job() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda19
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ImgScreen.lambda$open$0(box, f);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m210lambda$open$1$commimaxaiImgScreen(box, f);
            }
        });
    }

    static /* synthetic */ void lambda$open$0(Detect.Info[] box, File f) throws Exception {
        box[0] = Detect.detect(f);
    }

    /* renamed from: lambda$open$1$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m210lambda$open$1$commimaxaiImgScreen(Detect.Info[] box, File f) {
        this.info = box[0];
        this.a.openScreen(f.getName(), new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda39
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.render();
            }
        });
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    static String tag(String k) {
        char c;
        switch (k.hashCode()) {
            case -896177632:
                if (k.equals("sparse")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 3029746:
                if (k.equals("boot")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 3090009:
                if (k.equals("f2fs")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 3127859:
                if (k.equals("ext4")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 96781743:
                if (k.equals("erofs")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 109801339:
                if (k.equals("super")) {
                    c = 0;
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
                return "SUPER";
            case 1:
                return "EXT4";
            case 2:
                return "EROFS";
            case 3:
                return "F2FS";
            case 4:
                return "BOOT";
            case 5:
                return "SPRS";
            default:
                return "IMG";
        }
    }

    boolean ok() {
        return this.info.status.equals(Detect.VALID);
    }

    void render() {
        this.a.header(this.img.getName(), true, false);
        LinearLayout p = this.a.page();
        p.addView(this.a.row(tag(this.info.kind), this.info.label, (this.info.sparse ? "Sparse" : "Raw") + " — " + Io.human(this.info.size) + (this.info.sparse ? " ← " + Io.human(this.info.rawSize) + " بعد الفك" : "") + " — الحالة: " + this.info.statusAr(), null));
        if (!this.info.detail.isEmpty()) {
            p.addView(this.a.box(this.info.detail));
        }
        StringBuilder ev = new StringBuilder("الأدلة التقنية:");
        for (String e : this.info.evidence) {
            ev.append("\n• ").append(e);
        }
        p.addView(this.a.note(ev.toString()));
        boolean broken = this.info.kind.equals("sparse") && !ok();
        if (this.info.sparse && !broken) {
            p.addView(this.a.btn("تحويل Sparse → Raw", this.a.SF2, this.a.TX, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda23
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ImgScreen.this.m216lambda$render$2$commimaxaiImgScreen(view);
                }
            }));
        }
        if (!this.info.sparse) {
            p.addView(this.a.btn("تحويل Raw → Sparse", this.a.SF2, this.a.TX, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda24
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ImgScreen.this.m217lambda$render$3$commimaxaiImgScreen(view);
                }
            }));
        }
        if (this.info.kind.equals("super") && ok()) {
            superSection(p);
        }
        if (this.info.kind.equals("ext4") && ok()) {
            ext4Section(p);
        }
        this.a.setPage(p);
    }

    /* renamed from: lambda$render$2$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m216lambda$render$2$commimaxaiImgScreen(View v) {
        toRaw();
    }

    /* renamed from: lambda$render$3$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m217lambda$render$3$commimaxaiImgScreen(View v) {
        toSparse();
    }

    void toRaw() {
        final File out = unique(sibling(".raw.img"));
        final Io.Cancel c = new Io.Cancel();
        this.a.runBgP("تحويل Sparse → Raw", c, new MainActivity.PJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda56
            @Override // com.mimax.ai.MainActivity.PJob
            public final void run(Io.Progress progress) {
                ImgScreen.this.m233lambda$toRaw$4$commimaxaiImgScreen(out, c, progress);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda57
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m234lambda$toRaw$5$commimaxaiImgScreen(out);
            }
        });
    }

    /* renamed from: lambda$toRaw$4$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m233lambda$toRaw$4$commimaxaiImgScreen(File out, Io.Cancel c, Io.Progress p) throws Exception {
        Sparse.toRaw(this.img, out, p, c);
    }

    /* renamed from: lambda$toRaw$5$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m234lambda$toRaw$5$commimaxaiImgScreen(File out) {
        this.a.showError("تم التحويل إلى:\n" + out.getPath() + "\n(" + Io.human(out.length()) + ")");
    }

    void toSparse() {
        final File out = unique(sibling(".sparse.img"));
        final Io.Cancel c = new Io.Cancel();
        this.a.runBgP("تحويل Raw → Sparse", c, new MainActivity.PJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda51
            @Override // com.mimax.ai.MainActivity.PJob
            public final void run(Io.Progress progress) {
                ImgScreen.this.m235lambda$toSparse$6$commimaxaiImgScreen(out, c, progress);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda52
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m236lambda$toSparse$7$commimaxaiImgScreen(out);
            }
        });
    }

    /* renamed from: lambda$toSparse$6$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m235lambda$toSparse$6$commimaxaiImgScreen(File out, Io.Cancel c, Io.Progress p) throws Exception {
        Sparse.fromRaw(this.img, out, p, c);
    }

    /* renamed from: lambda$toSparse$7$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m236lambda$toSparse$7$commimaxaiImgScreen(File out) {
        this.a.showError("تم التحويل إلى:\n" + out.getPath() + "\n(" + Io.human(out.length()) + " من " + Io.human(this.img.length()) + ")");
    }

    File partsDir() {
        return sibling("_parts");
    }

    void superSection(LinearLayout p) {
        if (this.meta == null) {
            try {
                withSrc(this.img, this.info.sparse, new SrcJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda30
                    @Override // com.mimax.ai.ImgScreen.SrcJob
                    public final void run(Vsrc vsrc) {
                        ImgScreen.this.m231lambda$superSection$8$commimaxaiImgScreen(vsrc);
                    }
                });
            } catch (Exception e) {
                p.addView(this.a.box("تعذر قراءة الأقسام: " + e.getMessage()));
                return;
            }
        }
        long tot = this.meta.totalSize();
        p.addView(this.a.note(this.meta.parts.size() + " قسم — المجموع " + Io.human(tot) + " من " + Io.human(this.meta.deviceSize) + (this.meta.usedBackup ? "\nتنبيه: قُرئت Metadata من النسخة الاحتياطية." : "") + "\nاضغط على القسم لتحديده، واضغط مطولاً لاستخراجه وفتحه."));
        for (final Lp.Part pt : this.meta.parts) {
            View r = this.a.row(this.sel.contains(pt.name) ? "☑" : "☐", pt.name, pt.size == 0 ? "فارغ (حجمه صفر)" : Io.human(pt.size) + (pt.segs.size() > 1 ? " — " + pt.segs.size() + " امتدادات" : ""), new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda31
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ImgScreen.this.m232lambda$superSection$9$commimaxaiImgScreen(pt, view);
                }
            });
            r.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda32
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return ImgScreen.this.m226lambda$superSection$10$commimaxaiImgScreen(pt, view);
                }
            });
            p.addView(r);
        }
        p.addView(this.a.btn("تحديد كل الأقسام غير الفارغة", this.a.SF2, this.a.TX, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ImgScreen.this.m227lambda$superSection$11$commimaxaiImgScreen(view);
            }
        }));
        p.addView(this.a.btn("استخراج الأقسام المحددة", this.a.AC, this.a.ON, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ImgScreen.this.m228lambda$superSection$12$commimaxaiImgScreen(view);
            }
        }));
        p.addView(this.a.btn("إعادة تجميع super بالأقسام المعدَّلة", this.a.SF2, this.a.TX, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda36
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ImgScreen.this.m229lambda$superSection$13$commimaxaiImgScreen(view);
            }
        }));
        p.addView(this.a.btn("إعادة تجميع + حفظ نسخة Sparse", this.a.SF2, this.a.TX, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ImgScreen.this.m230lambda$superSection$14$commimaxaiImgScreen(view);
            }
        }));
        p.addView(this.a.note("طريقة التعديل: استخرج الأقسام ← افتح القسم (مثلاً system.img) وعدّل ملفاته فتُحفظ نسخة باسم <القسم>_edited.img بجانبه ← أعد التجميع، فتُستخدم النسخ المعدَّلة تلقائياً.\nيُكتب super جديد بجانب الأصل ولا يُلمس الأصل، والتطبيق لا يفلّش أي قسم."));
    }

    /* renamed from: lambda$superSection$8$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m231lambda$superSection$8$commimaxaiImgScreen(Vsrc s) throws Exception {
        this.meta = Lp.read(s);
    }

    /* renamed from: lambda$superSection$9$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m232lambda$superSection$9$commimaxaiImgScreen(Lp.Part pt, View v) {
        if (this.sel.contains(pt.name)) {
            this.sel.remove(pt.name);
        } else {
            this.sel.add(pt.name);
        }
        ((TextView) ((LinearLayout) v).getChildAt(0)).setText(this.sel.contains(pt.name) ? "☑" : "☐");
    }

    /* renamed from: lambda$superSection$10$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ boolean m226lambda$superSection$10$commimaxaiImgScreen(Lp.Part pt, View v) {
        partMenu(pt);
        return true;
    }

    /* renamed from: lambda$superSection$11$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m227lambda$superSection$11$commimaxaiImgScreen(View v) {
        for (Lp.Part pt : this.meta.parts) {
            if (pt.size > 0) {
                this.sel.add(pt.name);
            }
        }
        render();
    }

    /* renamed from: lambda$superSection$12$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m228lambda$superSection$12$commimaxaiImgScreen(View v) {
        extractSelected();
    }

    /* renamed from: lambda$superSection$13$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m229lambda$superSection$13$commimaxaiImgScreen(View v) {
        repack(false);
    }

    /* renamed from: lambda$superSection$14$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m230lambda$superSection$14$commimaxaiImgScreen(View v) {
        repack(true);
    }

    void partMenu(final Lp.Part pt) {
        if (pt.size == 0) {
            this.a.toast("القسم فارغ");
        } else {
            this.a.gb().setTitle(pt.name).setItems(new String[]{"استخراج هذا القسم", "استخراج وفتحه"}, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda25
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    ImgScreen.this.m213lambda$partMenu$18$commimaxaiImgScreen(pt, dialogInterface, i);
                }
            }).show();
        }
    }

    /* renamed from: lambda$partMenu$18$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m213lambda$partMenu$18$commimaxaiImgScreen(final Lp.Part pt, DialogInterface d, int w) {
        final File out = new File(partsDir(), pt.name + ".img");
        final boolean openAfter = w == 1;
        this.a.runBgP("استخراج " + pt.name, null, new MainActivity.PJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda53
            @Override // com.mimax.ai.MainActivity.PJob
            public final void run(Io.Progress progress) {
                ImgScreen.this.m211lambda$partMenu$16$commimaxaiImgScreen(pt, out, progress);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda54
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m212lambda$partMenu$17$commimaxaiImgScreen(openAfter, out);
            }
        });
    }

    /* renamed from: lambda$partMenu$16$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m211lambda$partMenu$16$commimaxaiImgScreen(final Lp.Part pt, final File out, final Io.Progress p) throws Exception {
        withSrc(this.img, this.info.sparse, new SrcJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda14
            @Override // com.mimax.ai.ImgScreen.SrcJob
            public final void run(Vsrc vsrc) {
                Lp.extract(vsrc, Lp.Part.this, out, p, null);
            }
        });
    }

    /* renamed from: lambda$partMenu$17$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m212lambda$partMenu$17$commimaxaiImgScreen(boolean openAfter, File out) {
        if (openAfter) {
            files().img.open(out);
        } else {
            this.a.showError("تم الاستخراج:\n" + out.getPath());
        }
    }

    FileScreen files() {
        return this.a.files;
    }

    void extractSelected() {
        if (this.sel.isEmpty()) {
            this.a.toast("حدّد قسماً واحداً على الأقل");
            return;
        }
        final File dir = partsDir();
        final List<Lp.Part> todo = new ArrayList<>();
        long need = 0;
        for (Lp.Part pt : this.meta.parts) {
            if (this.sel.contains(pt.name) && pt.size > 0) {
                todo.add(pt);
                need += pt.size;
            }
        }
        final long fneed = need;
        this.a.confirm("سيُستخرج " + todo.size() + " قسم (" + Io.human(need) + ") إلى:\n" + dir.getPath() + "\nالمتاح: " + Io.human(this.img.getAbsoluteFile().getParentFile().getUsableSpace()), new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda58
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m200lambda$extractSelected$23$commimaxaiImgScreen(dir, fneed, todo);
            }
        });
    }

    /* renamed from: lambda$extractSelected$23$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m200lambda$extractSelected$23$commimaxaiImgScreen(final File dir, final long fneed, final List todo) {
        final Io.Cancel c = new Io.Cancel();
        this.a.runBgP("استخراج الأقسام", c, new MainActivity.PJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda47
            @Override // com.mimax.ai.MainActivity.PJob
            public final void run(Io.Progress progress) {
                ImgScreen.this.m198lambda$extractSelected$21$commimaxaiImgScreen(dir, fneed, todo, c, progress);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m199lambda$extractSelected$22$commimaxaiImgScreen(todo, dir);
            }
        });
    }

    /* renamed from: lambda$extractSelected$21$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m198lambda$extractSelected$21$commimaxaiImgScreen(final File dir, final long fneed, final List todo, final Io.Cancel c, final Io.Progress p) throws Exception {
        Io.checkSpace(dir.exists() ? dir : dir.getParentFile(), fneed);
        withSrc(this.img, this.info.sparse, new SrcJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda4
            @Override // com.mimax.ai.ImgScreen.SrcJob
            public final void run(Vsrc vsrc) {
                ImgScreen.lambda$extractSelected$20(todo, dir, p, fneed, c, vsrc);
            }
        });
    }

    static /* synthetic */ void lambda$extractSelected$20(List todo, File dir, final Io.Progress p, final long fneed, Io.Cancel c, Vsrc s) throws Exception {
        long done = 0;
        Iterator it = todo.iterator();
        while (it.hasNext()) {
            Lp.Part pt = (Lp.Part) it.next();
            final long base = done;
            Lp.extract(s, pt, new File(dir, pt.name + ".img"), new Io.Progress() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda1
                @Override // com.mimax.ai.engine.Io.Progress
                public final void on(long j, long j2) {
                    Io.Progress.this.on(base + j, fneed);
                }
            }, c);
            done += pt.size;
        }
    }

    /* renamed from: lambda$extractSelected$22$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m199lambda$extractSelected$22$commimaxaiImgScreen(List todo, File dir) {
        this.a.showError("تم استخراج " + todo.size() + " قسم إلى:\n" + dir.getPath());
    }

    void repack(final boolean alsoSparse) {
        File dir = partsDir();
        final Map<String, File> repl = new LinkedHashMap<>();
        for (Lp.Part pt : this.meta.parts) {
            File e = new File(dir, pt.name + "_edited.img");
            if (e.isFile()) {
                repl.put(pt.name, e);
            }
        }
        if (repl.isEmpty()) {
            this.a.showError("لا توجد أقسام معدَّلة.\nضع نسخة معدّلة باسم <القسم>_edited.img داخل:\n" + dir.getPath() + "\nثم أعد المحاولة.");
            return;
        }
        final File out = unique(sibling("_new.img"));
        StringBuilder sb = new StringBuilder("سيُبنى super جديد بالأقسام المستبدلة:");
        long add = 0;
        for (Map.Entry<String, File> e2 : repl.entrySet()) {
            sb.append("\n• ").append(e2.getKey()).append(" ← ").append(Io.human(e2.getValue().length()));
            add += e2.getValue().length();
        }
        sb.append("\n\nالناتج: ").append(out.getPath()).append("\nالمطلوب نحو ").append(Io.human(this.meta.deviceSize)).append(alsoSparse ? " + نسخة Sparse" : "");
        this.a.confirm(sb.toString(), new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m225lambda$repack$27$commimaxaiImgScreen(repl, out, alsoSparse);
            }
        });
    }

    /* renamed from: lambda$repack$27$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m225lambda$repack$27$commimaxaiImgScreen(final Map repl, final File out, final boolean alsoSparse) {
        final Io.Cancel c = new Io.Cancel();
        this.a.runBgP("إعادة تجميع super", c, new MainActivity.PJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda28
            @Override // com.mimax.ai.MainActivity.PJob
            public final void run(Io.Progress progress) {
                ImgScreen.this.m223lambda$repack$25$commimaxaiImgScreen(repl, out, c, alsoSparse, progress);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m224lambda$repack$26$commimaxaiImgScreen(out, alsoSparse);
            }
        });
    }

    /* renamed from: lambda$repack$25$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m223lambda$repack$25$commimaxaiImgScreen(final Map repl, final File out, final Io.Cancel c, boolean alsoSparse, final Io.Progress p) throws Exception {
        withSrc(this.img, this.info.sparse, new SrcJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda46
            @Override // com.mimax.ai.ImgScreen.SrcJob
            public final void run(Vsrc vsrc) {
                Lp.repack(vsrc, Lp.read(vsrc), repl, out, p, c);
            }
        });
        if (alsoSparse) {
            File sp = unique(sibling("_new.sparse.img"));
            Sparse.fromRaw(out, sp, null, c);
        }
    }

    /* renamed from: lambda$repack$26$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m224lambda$repack$26$commimaxaiImgScreen(File out, boolean alsoSparse) {
        this.a.showError("تم بناء super الجديد:\n" + out.getPath() + (alsoSparse ? "\nوتمّ حفظ نسخة Sparse بجانبه." : "") + "\n\nتحقق التطبيق من قراءة الناتج ومطابقة الأقسام المستبدلة بايتاً ببايت.\nالفلاش (fastboot) مسؤوليتك، والتطبيق لا يكتب على أقسام الجهاز.");
    }

    File editedFile() {
        return sibling("_edited.img");
    }

    File work() {
        File e = editedFile();
        return e.exists() ? e : this.img;
    }

    void withWork(SrcJob j) throws Exception {
        File e = editedFile();
        if (e.exists()) {
            withSrc(e, false, j);
        } else {
            withSrc(this.img, this.info.sparse, j);
        }
    }

    void ext4Section(LinearLayout p) {
        p.addView(this.a.btn("تصفح الملفات وتعديلها", this.a.AC, this.a.ON, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ImgScreen.this.m192lambda$ext4Section$29$commimaxaiImgScreen(view);
            }
        }));
        p.addView(this.a.btn("استخراج كل الملفات", this.a.SF2, this.a.TX, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ImgScreen.this.m193lambda$ext4Section$30$commimaxaiImgScreen(view);
            }
        }));
        p.addView(this.a.note("التعديل يتم في نسخة جديدة (_edited) ولا يُلمس الأصل. المدعوم: استبدال محتوى ملف بحجم أقل أو يساوي مساحته المخصصة، وتغيير الأذونات والمالك. إضافة ملفات أو حذفها أو تكبيرها غير مدعوم بعد." + (editedFile().exists() ? "\nتوجد نسخة معدَّلة: " + editedFile().getName() : "")));
    }

    /* renamed from: lambda$ext4Section$28$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m191lambda$ext4Section$28$commimaxaiImgScreen() {
        m219lambda$renderExt$37$commimaxaiImgScreen("/");
    }

    /* renamed from: lambda$ext4Section$29$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m192lambda$ext4Section$29$commimaxaiImgScreen(View v) {
        this.a.openScreen("/", new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m191lambda$ext4Section$28$commimaxaiImgScreen();
            }
        });
    }

    /* renamed from: lambda$ext4Section$30$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m193lambda$ext4Section$30$commimaxaiImgScreen(View v) {
        extractAllExt();
    }

    void extractAllExt() {
        final File dest = sibling("_files");
        final Io.Cancel c = new Io.Cancel();
        final Ext4.Report[] r = new Ext4.Report[1];
        this.a.runBgP("استخراج ملفات ext4", c, new MainActivity.PJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda43
            @Override // com.mimax.ai.MainActivity.PJob
            public final void run(Io.Progress progress) {
                ImgScreen.this.m194lambda$extractAllExt$32$commimaxaiImgScreen(r, dest, c, progress);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda45
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m195lambda$extractAllExt$33$commimaxaiImgScreen(r, dest);
            }
        });
    }

    static /* synthetic */ void lambda$extractAllExt$31(Ext4.Report[] r, File dest, Io.Progress p, Io.Cancel c, Vsrc s) throws Exception {
        r[0] = Ext4.open(s).extractAll(dest, p, c);
    }

    /* renamed from: lambda$extractAllExt$32$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m194lambda$extractAllExt$32$commimaxaiImgScreen(final Ext4.Report[] r, final File dest, final Io.Cancel c, final Io.Progress p) throws Exception {
        withWork(new SrcJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda8
            @Override // com.mimax.ai.ImgScreen.SrcJob
            public final void run(Vsrc vsrc) {
                ImgScreen.lambda$extractAllExt$31(r, dest, p, c, vsrc);
            }
        });
    }

    /* renamed from: lambda$extractAllExt$33$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m195lambda$extractAllExt$33$commimaxaiImgScreen(Ext4.Report[] r, File dest) {
        StringBuilder sb = new StringBuilder("استُخرج " + r[0].files + " ملف و" + r[0].dirs + " مجلد (" + Io.human(r[0].bytes) + ") إلى:\n" + dest.getPath());
        if (r[0].links + r[0].symlinkManifest > 0) {
            sb.append("\nالروابط الرمزية: ").append(r[0].links + r[0].symlinkManifest).append(r[0].symlinkManifest > 0 ? " (سُجّلت في _symlinks.txt لأن المسار لا يدعمها)" : "");
        }
        if (!r[0].errors.isEmpty()) {
            sb.append("\n\nأخطاء (").append(r[0].errors.size()).append("):");
            for (int i = 0; i < Math.min(8, r[0].errors.size()); i++) {
                sb.append("\n• ").append(r[0].errors.get(i));
            }
        }
        this.a.showError(sb.toString());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: renderExt, reason: merged with bridge method [inline-methods] */
    public void m219lambda$renderExt$37$commimaxaiImgScreen(final String path) {
        this.a.header(path, true, false);
        final List<Ext4.Entry> es = new ArrayList<>();
        final Map<Long, Ext4.Node> nodes = new LinkedHashMap<>();
        final Map<Long, String> links = new LinkedHashMap<>();
        this.a.runBg("جارٍ قراءة المجلد…", null, new MainActivity.Job() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda49
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ImgScreen.this.m218lambda$renderExt$35$commimaxaiImgScreen(path, es, nodes, links);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda50
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m222lambda$renderExt$40$commimaxaiImgScreen(es, nodes, path, links);
            }
        });
    }

    /* renamed from: lambda$renderExt$35$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m218lambda$renderExt$35$commimaxaiImgScreen(final String path, final List es, final Map nodes, final Map links) throws Exception {
        withWork(new SrcJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda22
            @Override // com.mimax.ai.ImgScreen.SrcJob
            public final void run(Vsrc vsrc) {
                ImgScreen.lambda$renderExt$34(path, es, nodes, links, vsrc);
            }
        });
    }

    static /* synthetic */ void lambda$renderExt$34(String path, List es, Map nodes, Map links, Vsrc s) throws Exception {
        Ext4 e = Ext4.open(s);
        Ext4.Node d = e.lookup(path);
        es.addAll(e.list(d));
        Iterator it = es.iterator();
        while (it.hasNext()) {
            Ext4.Entry en = (Ext4.Entry) it.next();
            try {
                Ext4.Node n = e.inode(en.ino);
                nodes.put(Long.valueOf(en.ino), n);
                if (n.isLink()) {
                    links.put(Long.valueOf(en.ino), e.readLink(n));
                }
            } catch (Exception e2) {
            }
        }
    }

    /* renamed from: lambda$renderExt$40$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m222lambda$renderExt$40$commimaxaiImgScreen(List es, final Map nodes, String path, Map links) {
        Collections.sort(es, new Comparator() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda59
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ImgScreen.lambda$renderExt$36(nodes, (Ext4.Entry) obj, (Ext4.Entry) obj2);
            }
        });
        LinearLayout p = this.a.page();
        if (editedFile().exists()) {
            p.addView(this.a.note("تعرض هذه الشاشة النسخة المعدَّلة: " + editedFile().getName()));
        }
        if (es.isEmpty()) {
            p.addView(this.a.note("المجلد فارغ"));
        }
        Iterator it = es.iterator();
        while (it.hasNext()) {
            Ext4.Entry en = (Ext4.Entry) it.next();
            final Ext4.Node n = (Ext4.Node) nodes.get(Long.valueOf(en.ino));
            final String full = (path.equals("/") ? "" : path) + "/" + en.name;
            if (n == null) {
                p.addView(this.a.row("ERR", en.name, "تعذر قراءة المدخل", null));
            } else if (n.isDir()) {
                p.addView(this.a.row("DIR", en.name, "مجلد — " + Integer.toOctalString(n.mode & 4095), new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda60
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        ImgScreen.this.m220lambda$renderExt$38$commimaxaiImgScreen(full, view);
                    }
                }));
            } else if (n.isLink()) {
                p.addView(this.a.row("LINK", en.name, "→ " + ((String) links.get(Long.valueOf(en.ino))), null));
            } else if (n.isReg()) {
                p.addView(this.a.row(ZipScreen.tagOf(en.name), en.name, Io.human(n.size) + " — " + Integer.toOctalString(n.mode & 4095) + " — " + n.uid + ":" + n.gid, new View.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda61
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        ImgScreen.this.m221lambda$renderExt$39$commimaxaiImgScreen(full, n, view);
                    }
                }));
            } else {
                p.addView(this.a.row("DEV", en.name, "ملف خاص", null));
            }
        }
        this.a.setPage(p);
    }

    static /* synthetic */ int lambda$renderExt$36(Map nodes, Ext4.Entry x, Ext4.Entry y) {
        Ext4.Node nx = (Ext4.Node) nodes.get(Long.valueOf(x.ino));
        Ext4.Node ny = (Ext4.Node) nodes.get(Long.valueOf(y.ino));
        boolean dy = false;
        boolean dx = nx != null && nx.isDir();
        if (ny != null && ny.isDir()) {
            dy = true;
        }
        if (dx != dy) {
            return dx ? -1 : 1;
        }
        return x.name.compareToIgnoreCase(y.name);
    }

    /* renamed from: lambda$renderExt$38$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m220lambda$renderExt$38$commimaxaiImgScreen(final String full, View v) {
        this.a.openScreen(full, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m219lambda$renderExt$37$commimaxaiImgScreen(full);
            }
        });
    }

    /* renamed from: lambda$renderExt$39$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m221lambda$renderExt$39$commimaxaiImgScreen(String full, Ext4.Node n, View v) {
        fileMenu(full, n);
    }

    void fileMenu(final String full, final Ext4.Node n) {
        this.a.gb().setTitle(full).setItems(new String[]{"معاينة / تعديل نصي", "استخراج هذا الملف", "تغيير الأذونات", "تغيير المالك (uid:gid)", "خصائص"}, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ImgScreen.this.m209lambda$fileMenu$49$commimaxaiImgScreen(full, n, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$fileMenu$49$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m209lambda$fileMenu$49$commimaxaiImgScreen(final String full, Ext4.Node n, DialogInterface d, int w) {
        if (w != 0) {
            if (w != 1) {
                if (w != 2) {
                    if (w != 3) {
                        props(full, n);
                        return;
                    } else {
                        this.a.input("المالك uid:gid", n.uid + ":" + n.gid, new MainActivity.Txt() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda44
                            @Override // com.mimax.ai.MainActivity.Txt
                            public final void on(String str) {
                                ImgScreen.this.m208lambda$fileMenu$48$commimaxaiImgScreen(full, str);
                            }
                        });
                        return;
                    }
                }
                this.a.input("الأذونات بنظام ثماني (مثل 755)", Integer.toOctalString(n.mode & 4095), new MainActivity.Txt() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda33
                    @Override // com.mimax.ai.MainActivity.Txt
                    public final void on(String str) {
                        ImgScreen.this.m204lambda$fileMenu$44$commimaxaiImgScreen(full, str);
                    }
                });
                return;
            }
            extractFile(full);
            return;
        }
        editText(full, n);
    }

    /* renamed from: lambda$fileMenu$44$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m204lambda$fileMenu$44$commimaxaiImgScreen(final String full, final String s) {
        ensureEdited(new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda55
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m203lambda$fileMenu$43$commimaxaiImgScreen(full, s);
            }
        });
    }

    /* renamed from: lambda$fileMenu$41$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m201lambda$fileMenu$41$commimaxaiImgScreen(String full, String s) throws Exception {
        Ext4Edit.setMode(editedFile(), full, Integer.parseInt(s.trim(), 8));
    }

    /* renamed from: lambda$fileMenu$42$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m202lambda$fileMenu$42$commimaxaiImgScreen() {
        this.a.toast("تم تغيير الأذونات");
    }

    /* renamed from: lambda$fileMenu$43$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m203lambda$fileMenu$43$commimaxaiImgScreen(final String full, final String s) {
        this.a.runBg("جارٍ التعديل…", null, new MainActivity.Job() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda10
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ImgScreen.this.m201lambda$fileMenu$41$commimaxaiImgScreen(full, s);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m202lambda$fileMenu$42$commimaxaiImgScreen();
            }
        });
    }

    /* renamed from: lambda$fileMenu$48$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m208lambda$fileMenu$48$commimaxaiImgScreen(final String full, final String s) {
        ensureEdited(new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m207lambda$fileMenu$47$commimaxaiImgScreen(s, full);
            }
        });
    }

    /* renamed from: lambda$fileMenu$47$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m207lambda$fileMenu$47$commimaxaiImgScreen(final String s, final String full) {
        this.a.runBg("جارٍ التعديل…", null, new MainActivity.Job() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda15
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ImgScreen.this.m205lambda$fileMenu$45$commimaxaiImgScreen(s, full);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m206lambda$fileMenu$46$commimaxaiImgScreen();
            }
        });
    }

    /* renamed from: lambda$fileMenu$45$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m205lambda$fileMenu$45$commimaxaiImgScreen(String s, String full) throws Exception {
        String[] t = s.trim().split(":");
        Ext4Edit.setOwner(editedFile(), full, Integer.parseInt(t[0]), Integer.parseInt(t[1]));
    }

    /* renamed from: lambda$fileMenu$46$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m206lambda$fileMenu$46$commimaxaiImgScreen() {
        this.a.toast("تم تغيير المالك");
    }

    void props(final String full, final Ext4.Node n) {
        final long[] cap = {-1};
        this.a.runBg("جارٍ القراءة…", null, new MainActivity.Job() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda40
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ImgScreen.this.m214lambda$props$50$commimaxaiImgScreen(cap, full);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m215lambda$props$51$commimaxaiImgScreen(full, n, cap);
            }
        });
    }

    /* renamed from: lambda$props$50$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m214lambda$props$50$commimaxaiImgScreen(long[] cap, String full) throws Exception {
        try {
            cap[0] = Ext4Edit.capacityOf(((!work().isFile() || this.info.sparse) && !editedFile().exists()) ? tmpRaw() : work(), full);
        } catch (Exception e) {
            cap[0] = -1;
        }
    }

    /* renamed from: lambda$props$51$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m215lambda$props$51$commimaxaiImgScreen(String full, Ext4.Node n, long[] cap) {
        this.a.showError(full + "\nالحجم: " + n.size + " بايت\nالأذونات: " + Integer.toOctalString(n.mode & 4095) + "\nالمالك: " + n.uid + ":" + n.gid + (cap[0] >= 0 ? "\nأقصى حجم للتعديل: " + cap[0] + " بايت" : "\nالمساحة المخصصة: غير متاحة (صورة Sparse أو ملف متناثر)"));
    }

    File tmpRaw() {
        return this.img;
    }

    void extractFile(final String full) {
        final File dest = sibling("_files");
        this.a.runBgP("استخراج الملف", null, new MainActivity.PJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda26
            @Override // com.mimax.ai.MainActivity.PJob
            public final void run(Io.Progress progress) {
                ImgScreen.this.m196lambda$extractFile$53$commimaxaiImgScreen(full, dest, progress);
            }
        }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                ImgScreen.this.m197lambda$extractFile$54$commimaxaiImgScreen(dest);
            }
        });
    }

    static /* synthetic */ void lambda$extractFile$52(String full, File dest, Vsrc s) throws Exception {
        Ext4 e = Ext4.open(s);
        e.extractPath(full, dest, null);
    }

    /* renamed from: lambda$extractFile$53$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m196lambda$extractFile$53$commimaxaiImgScreen(final String full, final File dest, Io.Progress p) throws Exception {
        withWork(new SrcJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda11
            @Override // com.mimax.ai.ImgScreen.SrcJob
            public final void run(Vsrc vsrc) {
                ImgScreen.lambda$extractFile$52(full, dest, vsrc);
            }
        });
    }

    /* renamed from: lambda$extractFile$54$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m197lambda$extractFile$54$commimaxaiImgScreen(File dest) {
        this.a.showError("تم الاستخراج إلى:\n" + dest.getPath());
    }

    void editText(final String full, Ext4.Node n) {
        if (n.size > 2097152) {
            this.a.showError("الملف كبير (" + Io.human(n.size) + ") للتحرير النصي. يمكنك استخراجه.");
        } else {
            final byte[][] box = new byte[1][];
            this.a.runBg("جارٍ القراءة…", null, new MainActivity.Job() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda17
                @Override // com.mimax.ai.MainActivity.Job
                public final void run() {
                    ImgScreen.this.m186lambda$editText$56$commimaxaiImgScreen(full, box);
                }
            }, new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda18
                @Override // java.lang.Runnable
                public final void run() {
                    ImgScreen.this.m188lambda$editText$58$commimaxaiImgScreen(full, box);
                }
            });
        }
    }

    static /* synthetic */ void lambda$editText$55(String full, byte[][] box, Vsrc s) throws Exception {
        Ext4 e = Ext4.open(s);
        Ext4.Node nn = e.lookup(full);
        box[0] = e.content(nn).read(0L, (int) nn.size);
    }

    /* renamed from: lambda$editText$56$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m186lambda$editText$56$commimaxaiImgScreen(final String full, final byte[][] box) throws Exception {
        withWork(new SrcJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda38
            @Override // com.mimax.ai.ImgScreen.SrcJob
            public final void run(Vsrc vsrc) {
                ImgScreen.lambda$editText$55(full, box, vsrc);
            }
        });
    }

    /* renamed from: lambda$editText$58$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m188lambda$editText$58$commimaxaiImgScreen(final String full, byte[][] box) {
        EditorScreen.open(this.a, new File(full).getName(), box[0], true, new EditorScreen.Saver() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda7
            @Override // com.mimax.ai.EditorScreen.Saver
            public final void save(byte[] bArr) {
                ImgScreen.this.m187lambda$editText$57$commimaxaiImgScreen(full, bArr);
            }
        });
    }

    /* renamed from: lambda$editText$57$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m187lambda$editText$57$commimaxaiImgScreen(String full, byte[] data) throws Exception {
        ensureEditedSync();
        Ext4Edit.replaceContent(editedFile(), full, data);
    }

    void ensureEdited(final Runnable next) {
        if (editedFile().exists()) {
            next.run();
        } else if (this.info.sparse) {
            this.a.showError("هذه صورة Sparse. حوّلها إلى Raw أولاً (زر «تحويل Sparse → Raw») ثم افتح الـ Raw المحوَّل لتعديله.");
        } else {
            long size = this.img.length();
            this.a.confirm("التعديل يتم على نسخة جديدة اسمها " + editedFile().getName() + " (" + Io.human(size) + ").\nالمتاح: " + Io.human(this.img.getAbsoluteFile().getParentFile().getUsableSpace()) + "\nإنشاء النسخة؟", new Runnable() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    ImgScreen.this.m190lambda$ensureEdited$60$commimaxaiImgScreen(next);
                }
            });
        }
    }

    /* renamed from: lambda$ensureEdited$60$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m190lambda$ensureEdited$60$commimaxaiImgScreen(Runnable next) {
        final Io.Cancel c = new Io.Cancel();
        this.a.runBgP("نسخ الصورة", c, new MainActivity.PJob() { // from class: com.mimax.ai.ImgScreen$$ExternalSyntheticLambda9
            @Override // com.mimax.ai.MainActivity.PJob
            public final void run(Io.Progress progress) {
                ImgScreen.this.m189lambda$ensureEdited$59$commimaxaiImgScreen(c, progress);
            }
        }, next);
    }

    /* renamed from: lambda$ensureEdited$59$com-mimax-ai-ImgScreen, reason: not valid java name */
    /* synthetic */ void m189lambda$ensureEdited$59$commimaxaiImgScreen(Io.Cancel c, Io.Progress p) throws Exception {
        copyTo(this.img, editedFile(), p, c);
    }

    void ensureEditedSync() throws Exception {
        if (editedFile().exists()) {
            return;
        }
        if (this.info.sparse) {
            throw new Io.Unsupported("صورة Sparse: حوّلها إلى Raw أولاً ثم عدّل");
        }
        copyTo(this.img, editedFile(), null, null);
    }

    static void copyTo(File s, File d, Io.Progress p, Io.Cancel c) throws IOException {
        Io.checkSpace(d.getAbsoluteFile().getParentFile(), s.length());
        boolean ok = false;
        try {
            InputStream in = new FileInputStream(s);
            try {
                OutputStream o = new FileOutputStream(d);
                try {
                    byte[] b = new byte[1048576];
                    long done = 0;
                    while (true) {
                        int n = in.read(b);
                        if (n <= 0) {
                            break;
                        }
                        if (c != null) {
                            c.check();
                        }
                        o.write(b, 0, n);
                        done += n;
                        if (p != null) {
                            p.on(done, s.length());
                        }
                    }
                    ok = true;
                    o.close();
                    in.close();
                } finally {
                }
            } finally {
            }
        } finally {
            if (!ok) {
                d.delete();
            }
        }
    }
}
