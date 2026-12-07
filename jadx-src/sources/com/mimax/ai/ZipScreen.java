package com.mimax.ai;

import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.mimax.ai.EditorScreen;
import com.mimax.ai.MainActivity;
import com.mimax.ai.engine.Archives;
import com.mimax.ai.engine.Io;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import org.mozilla.javascript.Parser;

/* loaded from: classes4.dex */
class ZipScreen {
    final MainActivity a;
    List<Archives.Item> items = new ArrayList();
    File zip;

    interface Act {
        void go();
    }

    ZipScreen(MainActivity a) {
        this.a = a;
    }

    static boolean zipLikeName(String n) {
        return n.toLowerCase().matches(".*\\.(zip|apk|jar|apks|xapk|aar|zipx)$");
    }

    void open(File f) {
        this.zip = f;
        try {
            this.items = Archives.list(f);
            this.a.openScreen(f.getName(), new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda15
                @Override // java.lang.Runnable
                public final void run() {
                    ZipScreen.this.m413lambda$open$0$commimaxaiZipScreen();
                }
            });
        } catch (IOException e) {
            this.a.showError("تعذر فتح الأرشيف:\n" + e.getMessage());
        }
    }

    /* renamed from: lambda$open$0$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m413lambda$open$0$commimaxaiZipScreen() {
        m422lambda$render$4$commimaxaiZipScreen("");
    }

    static String tagOf(String n) {
        int i = n.lastIndexOf(46);
        if (i < 0 || i == n.length() - 1) {
            return "FILE";
        }
        String e = n.substring(i + 1).toUpperCase();
        return e.length() > 5 ? "FILE" : e;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: render, reason: merged with bridge method [inline-methods] */
    public void m422lambda$render$4$commimaxaiZipScreen(String prefix) {
        this.a.header(prefix.isEmpty() ? this.zip.getName() : prefix, true, false);
        LinearLayout p = this.a.page();
        if (prefix.isEmpty()) {
            long total = 0;
            int n = 0;
            for (Archives.Item i : this.items) {
                if (!i.dir) {
                    total += Math.max(0L, i.size);
                    n++;
                }
            }
            boolean apk = this.zip.getName().toLowerCase().endsWith(".apk");
            p.addView(this.a.note(n + " ملف — الحجم بعد الفك " + Io.human(total) + " — حجم الأرشيف " + Io.human(this.zip.length()) + (apk ? "\nتنبيه: أي تعديل داخل APK يُبطل توقيعه، ولن يُثبَّت قبل إعادة توقيعه." : "")));
            p.addView(this.a.btn("استخراج الكل", this.a.AC, this.a.ON, new View.OnClickListener() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda31
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ZipScreen.this.m420lambda$render$1$commimaxaiZipScreen(view);
                }
            }));
            p.addView(this.a.btn("فحص سلامة الأرشيف (CRC)", this.a.SF2, this.a.TX, new View.OnClickListener() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ZipScreen.this.m421lambda$render$2$commimaxaiZipScreen(view);
                }
            }));
        }
        TreeMap<String, Integer> dirs = new TreeMap<>((Comparator<? super String>) String.CASE_INSENSITIVE_ORDER);
        List<Archives.Item> fl = new ArrayList<>();
        for (Archives.Item i2 : this.items) {
            if (i2.name.startsWith(prefix)) {
                String rest = i2.name.substring(prefix.length());
                if (!rest.isEmpty()) {
                    int s = rest.indexOf(47);
                    if (s >= 0) {
                        String d = rest.substring(0, s);
                        Integer c = dirs.get(d);
                        dirs.put(d, Integer.valueOf(c == null ? 1 : c.intValue() + 1));
                    } else if (!i2.dir) {
                        fl.add(i2);
                    }
                }
            }
        }
        Collections.sort(fl, new Comparator() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda2
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compareToIgnoreCase;
                compareToIgnoreCase = ((Archives.Item) obj).name.compareToIgnoreCase(((Archives.Item) obj2).name);
                return compareToIgnoreCase;
            }
        });
        if (dirs.isEmpty() && fl.isEmpty()) {
            p.addView(this.a.note("المجلد فارغ"));
        }
        for (Map.Entry<String, Integer> d2 : dirs.entrySet()) {
            final String np = prefix + d2.getKey() + "/";
            p.addView(this.a.row("DIR", d2.getKey(), d2.getValue() + " عنصر", new View.OnClickListener() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ZipScreen.this.m423lambda$render$5$commimaxaiZipScreen(np, view);
                }
            }));
        }
        for (final Archives.Item it : fl) {
            String shortName = it.name.substring(prefix.length());
            p.addView(this.a.row(tagOf(shortName), shortName, Io.human(Math.max(0L, it.size)) + (it.stored ? " — مخزَّن" : "") + ((it.size <= 0 || it.packed < 0) ? "" : " — مضغوط " + Io.human(it.packed)), new View.OnClickListener() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ZipScreen.this.m424lambda$render$6$commimaxaiZipScreen(it, view);
                }
            }));
        }
        this.a.setPage(p);
    }

    /* renamed from: lambda$render$1$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m420lambda$render$1$commimaxaiZipScreen(View v) {
        extractAll();
    }

    /* renamed from: lambda$render$2$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m421lambda$render$2$commimaxaiZipScreen(View v) {
        testZip();
    }

    /* renamed from: lambda$render$5$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m423lambda$render$5$commimaxaiZipScreen(final String np, View v) {
        this.a.openScreen(np, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                ZipScreen.this.m422lambda$render$4$commimaxaiZipScreen(np);
            }
        });
    }

    /* renamed from: lambda$render$6$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m424lambda$render$6$commimaxaiZipScreen(Archives.Item it, View v) {
        entryMenu(it);
    }

    void menu(String title, String[] labels, final Act[] acts) {
        this.a.gb().setTitle(title).setItems(labels, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda18
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                acts[i].go();
            }
        }).show();
    }

    void entryMenu(final Archives.Item it) {
        final String n = it.name;
        List<String> L = new ArrayList<>();
        List<Act> A = new ArrayList<>();
        L.add("معاينة بدون فك");
        A.add(new Act() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda19
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                ZipScreen.this.m407lambda$entryMenu$8$commimaxaiZipScreen(it);
            }
        });
        L.add("تعديل (نص)");
        A.add(new Act() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda20
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                ZipScreen.this.m408lambda$entryMenu$9$commimaxaiZipScreen(it);
            }
        });
        if (MediaUi.isAudio(n) || MediaUi.isVideo(n)) {
            L.add("تشغيل");
            A.add(new Act() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda21
                @Override // com.mimax.ai.ZipScreen.Act
                public final void go() {
                    ZipScreen.this.m401lambda$entryMenu$10$commimaxaiZipScreen(it);
                }
            });
        }
        L.add("استخراج هذا الملف");
        A.add(new Act() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda23
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                ZipScreen.this.m402lambda$entryMenu$11$commimaxaiZipScreen(it);
            }
        });
        L.add("حذف من الأرشيف");
        A.add(new Act() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda24
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                ZipScreen.this.m406lambda$entryMenu$15$commimaxaiZipScreen(n);
            }
        });
        menu(n, (String[]) L.toArray(new String[0]), (Act[]) A.toArray(new Act[0]));
    }

    /* renamed from: lambda$entryMenu$15$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m406lambda$entryMenu$15$commimaxaiZipScreen(final String n) {
        this.a.confirm("حذف «" + n + "» من الأرشيف؟ (تُحفظ نسخة .bak قبل أول تعديل)", new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                ZipScreen.this.m405lambda$entryMenu$14$commimaxaiZipScreen(n);
            }
        });
    }

    /* renamed from: lambda$entryMenu$14$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m405lambda$entryMenu$14$commimaxaiZipScreen(String n) {
        final Set<String> del = new HashSet<>();
        del.add(n);
        this.a.runBg("جارٍ إعادة كتابة الأرشيف…", null, new MainActivity.Job() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda0
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ZipScreen.this.m403lambda$entryMenu$12$commimaxaiZipScreen(del);
            }
        }, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                ZipScreen.this.m404lambda$entryMenu$13$commimaxaiZipScreen();
            }
        });
    }

    /* renamed from: lambda$entryMenu$12$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m403lambda$entryMenu$12$commimaxaiZipScreen(Set del) throws Exception {
        commit(null, del);
    }

    /* renamed from: lambda$entryMenu$13$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m404lambda$entryMenu$13$commimaxaiZipScreen() {
        this.a.toast("تم الحذف");
        this.a.screens.peek().build.run();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: preview, reason: merged with bridge method [inline-methods] */
    public void m407lambda$entryMenu$8$commimaxaiZipScreen(final Archives.Item it) {
        String n = it.name.toLowerCase();
        if (n.matches(".*\\.(png|jpg|jpeg|gif|webp|bmp)$")) {
            final byte[][] box = new byte[1][];
            this.a.runBg("جارٍ القراءة…", null, new MainActivity.Job() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda27
                @Override // com.mimax.ai.MainActivity.Job
                public final void run() {
                    ZipScreen.this.m416lambda$preview$16$commimaxaiZipScreen(box, it);
                }
            }, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda28
                @Override // java.lang.Runnable
                public final void run() {
                    ZipScreen.this.m417lambda$preview$17$commimaxaiZipScreen(box);
                }
            });
        } else if (MediaUi.isAudio(n) || MediaUi.isVideo(n)) {
            m401lambda$entryMenu$10$commimaxaiZipScreen(it);
        } else {
            final byte[][] box2 = new byte[1][];
            this.a.runBg("جارٍ القراءة…", null, new MainActivity.Job() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda29
                @Override // com.mimax.ai.MainActivity.Job
                public final void run() {
                    ZipScreen.this.m418lambda$preview$18$commimaxaiZipScreen(box2, it);
                }
            }, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda30
                @Override // java.lang.Runnable
                public final void run() {
                    ZipScreen.this.m419lambda$preview$19$commimaxaiZipScreen(it, box2);
                }
            });
        }
    }

    /* renamed from: lambda$preview$16$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m416lambda$preview$16$commimaxaiZipScreen(byte[][] box, Archives.Item it) throws Exception {
        box[0] = Archives.read(this.zip, it.name, 25165824L);
    }

    /* renamed from: lambda$preview$17$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m417lambda$preview$17$commimaxaiZipScreen(byte[][] box) {
        showImage(box[0]);
    }

    /* renamed from: lambda$preview$18$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m418lambda$preview$18$commimaxaiZipScreen(byte[][] box, Archives.Item it) throws Exception {
        box[0] = Archives.read(this.zip, it.name, 2097152L);
    }

    /* renamed from: lambda$preview$19$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m419lambda$preview$19$commimaxaiZipScreen(Archives.Item it, byte[][] box) {
        EditorScreen.open(this.a, it.name, box[0], false, null);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: edit, reason: merged with bridge method [inline-methods] */
    public void m408lambda$entryMenu$9$commimaxaiZipScreen(final Archives.Item it) {
        final byte[][] box = new byte[1][];
        this.a.runBg("جارٍ القراءة…", null, new MainActivity.Job() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda22
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ZipScreen.this.m398lambda$edit$20$commimaxaiZipScreen(box, it);
            }
        }, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                ZipScreen.this.m400lambda$edit$22$commimaxaiZipScreen(it, box);
            }
        });
    }

    /* renamed from: lambda$edit$20$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m398lambda$edit$20$commimaxaiZipScreen(byte[][] box, Archives.Item it) throws Exception {
        box[0] = Archives.read(this.zip, it.name, 2097152L);
    }

    /* renamed from: lambda$edit$22$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m400lambda$edit$22$commimaxaiZipScreen(final Archives.Item it, byte[][] box) {
        EditorScreen.open(this.a, it.name, box[0], true, new EditorScreen.Saver() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda26
            @Override // com.mimax.ai.EditorScreen.Saver
            public final void save(byte[] bArr) {
                ZipScreen.this.m399lambda$edit$21$commimaxaiZipScreen(it, bArr);
            }
        });
    }

    /* renamed from: lambda$edit$21$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m399lambda$edit$21$commimaxaiZipScreen(Archives.Item it, byte[] data) throws Exception {
        Map<String, byte[]> rep = new HashMap<>();
        rep.put(it.name, data);
        commit(rep, null);
    }

    void commit(Map<String, byte[]> rep, Set<String> del) throws Exception {
        File dir = this.zip.getAbsoluteFile().getParentFile();
        File tmp = new File(dir, this.zip.getName() + ".tmp");
        File bak = new File(dir, this.zip.getName() + ".bak");
        Archives.rewrite(this.zip, rep, del, tmp, null);
        if (!bak.exists()) {
            copy(this.zip, bak);
        }
        if (!tmp.renameTo(this.zip)) {
            copy(tmp, this.zip);
            tmp.delete();
        }
        this.items = Archives.list(this.zip);
    }

    static void copy(File s, File d) throws IOException {
        InputStream in = new FileInputStream(s);
        try {
            OutputStream o = new FileOutputStream(d);
            try {
                byte[] b = new byte[Parser.ARGC_LIMIT];
                while (true) {
                    int n = in.read(b);
                    if (n <= 0) {
                        o.close();
                        in.close();
                        return;
                    }
                    o.write(b, 0, n);
                }
            } finally {
            }
        } catch (Throwable th) {
            try {
                in.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: play, reason: merged with bridge method [inline-methods] */
    public void m401lambda$entryMenu$10$commimaxaiZipScreen(final Archives.Item it) {
        final File out = new File(this.a.getCacheDir(), "zipmedia/" + new File(it.name).getName());
        this.a.runBg("جارٍ تجهيز الملف…", null, new MainActivity.Job() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda9
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ZipScreen.this.m414lambda$play$23$commimaxaiZipScreen(out, it);
            }
        }, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                ZipScreen.this.m415lambda$play$24$commimaxaiZipScreen(out);
            }
        });
    }

    /* renamed from: lambda$play$23$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m414lambda$play$23$commimaxaiZipScreen(File out, Archives.Item it) throws Exception {
        out.getParentFile().mkdirs();
        Archives.extractOne(this.zip, it.name, out);
    }

    /* renamed from: lambda$play$24$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m415lambda$play$24$commimaxaiZipScreen(File out) {
        if (MediaUi.isVideo(out.getName())) {
            this.a.media.playVideo(out);
        } else {
            this.a.media.playAudio(out);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: extractOne, reason: merged with bridge method [inline-methods] */
    public void m402lambda$entryMenu$11$commimaxaiZipScreen(final Archives.Item it) {
        final File dest = new File(this.zip.getAbsoluteFile().getParentFile(), baseName(this.zip.getName()) + "_extracted/" + it.name);
        this.a.runBg("جارٍ الاستخراج…", null, new MainActivity.Job() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda12
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ZipScreen.this.m411lambda$extractOne$25$commimaxaiZipScreen(dest, it);
            }
        }, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                ZipScreen.this.m412lambda$extractOne$26$commimaxaiZipScreen(dest);
            }
        });
    }

    /* renamed from: lambda$extractOne$25$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m411lambda$extractOne$25$commimaxaiZipScreen(File dest, Archives.Item it) throws Exception {
        Io.checkSpace(dest.getParentFile(), Math.max(0L, it.size));
        Archives.extractOne(this.zip, it.name, dest);
    }

    /* renamed from: lambda$extractOne$26$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m412lambda$extractOne$26$commimaxaiZipScreen(File dest) {
        this.a.showError("تم الاستخراج إلى:\n" + dest.getPath());
    }

    static String baseName(String n) {
        int i = n.lastIndexOf(46);
        return i > 0 ? n.substring(0, i) : n;
    }

    void extractAll() {
        final File dest = new File(this.zip.getAbsoluteFile().getParentFile(), baseName(this.zip.getName()));
        final Io.Cancel c = new Io.Cancel();
        final Archives.Report[] r = new Archives.Report[1];
        this.a.runBg("جارٍ الاستخراج…", c, new MainActivity.Job() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda16
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ZipScreen.this.m409lambda$extractAll$27$commimaxaiZipScreen(r, dest, c);
            }
        }, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                ZipScreen.this.m410lambda$extractAll$28$commimaxaiZipScreen(r, dest);
            }
        });
    }

    /* renamed from: lambda$extractAll$27$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m409lambda$extractAll$27$commimaxaiZipScreen(Archives.Report[] r, File dest, Io.Cancel c) throws Exception {
        r[0] = Archives.extract(this.zip, dest, null, null, c);
    }

    /* renamed from: lambda$extractAll$28$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m410lambda$extractAll$28$commimaxaiZipScreen(Archives.Report[] r, File dest) {
        StringBuilder sb = new StringBuilder("تم استخراج " + r[0].files + " ملف (" + Io.human(r[0].bytes) + ") إلى:\n" + dest.getPath());
        if (!r[0].errors.isEmpty()) {
            sb.append("\n\nأخطاء (").append(r[0].errors.size()).append("):");
            for (int i = 0; i < Math.min(8, r[0].errors.size()); i++) {
                sb.append("\n• ").append(r[0].errors.get(i));
            }
        }
        this.a.showError(sb.toString());
    }

    void testZip() {
        final List<String>[] r = new List[1];
        this.a.runBg("جارٍ فحص كل المدخلات…", null, new MainActivity.Job() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda5
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                ZipScreen.this.m425lambda$testZip$29$commimaxaiZipScreen(r);
            }
        }, new Runnable() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                ZipScreen.this.m426lambda$testZip$30$commimaxaiZipScreen(r);
            }
        });
    }

    /* renamed from: lambda$testZip$29$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m425lambda$testZip$29$commimaxaiZipScreen(List[] r) throws Exception {
        r[0] = Archives.test(this.zip);
    }

    /* renamed from: lambda$testZip$30$com-mimax-ai-ZipScreen, reason: not valid java name */
    /* synthetic */ void m426lambda$testZip$30$commimaxaiZipScreen(List[] r) {
        if (!r[0].isEmpty()) {
            StringBuilder sb = new StringBuilder("وُجدت " + r[0].size() + " مشكلة:");
            for (int i = 0; i < Math.min(10, r[0].size()); i++) {
                sb.append("\n• ").append((String) r[0].get(i));
            }
            this.a.showError(sb.toString());
            return;
        }
        this.a.showError("الأرشيف سليم: كل المدخلات اجتازت فحص CRC.");
    }

    void showImage(byte[] b) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(b, 0, b.length, o);
        int s = 1;
        while (Math.max(o.outWidth, o.outHeight) / s > 2048) {
            s *= 2;
        }
        BitmapFactory.Options o2 = new BitmapFactory.Options();
        o2.inSampleSize = s;
        Bitmap bm = BitmapFactory.decodeByteArray(b, 0, b.length, o2);
        if (bm == null) {
            this.a.toast("تعذر عرض الصورة");
            return;
        }
        final Dialog d = new Dialog(this.a, android.R.style.Theme.Black.NoTitleBar.Fullscreen);
        ImageView iv = new ImageView(this.a);
        iv.setBackgroundColor(-16777216);
        iv.setImageBitmap(bm);
        iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
        iv.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ZipScreen$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                d.dismiss();
            }
        });
        d.setContentView(iv);
        d.show();
    }
}
