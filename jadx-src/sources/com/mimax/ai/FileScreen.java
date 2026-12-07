package com.mimax.ai;

import android.app.Dialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import com.mimax.ai.EditorScreen;
import com.mimax.ai.FileScreen;
import com.mimax.ai.MainActivity;
import com.mimax.ai.ZipScreen;
import com.mimax.ai.engine.Archives;
import com.mimax.ai.engine.BootImg;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.LogoBin;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.attribute.FileAttribute;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import org.json.JSONObject;

/* loaded from: classes4.dex */
class FileScreen {
    static final int REQ = 4;
    static final String[] SORTS = {"الاسم", "الحجم", "التاريخ", "النوع"};
    final MainActivity a;
    final BootScreen boot;
    File clip;
    boolean clipCut;
    File cur;
    final SimpleDateFormat df = new SimpleDateFormat("yyyy/MM/dd HH:mm", Locale.US);
    final ImgScreen img;
    boolean pendingPermission;
    final ZipScreen zip;

    FileScreen(MainActivity a) {
        this.a = a;
        this.zip = new ZipScreen(a);
        this.boot = new BootScreen(a);
        this.img = new ImgScreen(a);
    }

    boolean hasAccess() {
        return Build.VERSION.SDK_INT >= 30 ? Environment.isExternalStorageManager() : this.a.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") == 0 && this.a.checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") == 0;
    }

    void requestAccess() {
        this.pendingPermission = true;
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                this.a.startActivity(new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION", Uri.parse("package:" + this.a.getPackageName())));
                return;
            } catch (Exception e) {
                this.a.startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
                return;
            }
        }
        this.a.requestPermissions(new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE"}, 4);
    }

    void openRoot() {
        if (!hasAccess()) {
            this.a.openScreen("الملفات", new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda19
                @Override // java.lang.Runnable
                public final void run() {
                    FileScreen.this.renderPermission();
                }
            });
            return;
        }
        File start = new File(Store.get("lastDir", Environment.getExternalStorageDirectory().getPath()));
        if (!start.isDirectory() || !start.canRead()) {
            start = Environment.getExternalStorageDirectory();
        }
        final File s = start;
        this.a.openScreen("الملفات", new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                FileScreen.this.m165lambda$openRoot$0$commimaxaiFileScreen(s);
            }
        });
    }

    void renderPermission() {
        this.a.header("الملفات", false, false);
        LinearLayout p = this.a.page();
        p.addView(this.a.box("لعرض كل ملفات الهاتف وتعديلها يحتاج التطبيق إذن «الوصول إلى كل الملفات». يُستخدم محلياً فقط، ولا يُرسل أي ملف إلى الإنترنت."));
        p.addView(this.a.btn("منح الإذن", this.a.AC, this.a.ON, new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda38
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FileScreen.this.m180lambda$renderPermission$1$commimaxaiFileScreen(view);
            }
        }));
        this.a.setPage(p);
    }

    /* renamed from: lambda$renderPermission$1$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m180lambda$renderPermission$1$commimaxaiFileScreen(View v) {
        requestAccess();
    }

    static String ext(File f) {
        String n = f.getName();
        int i = n.lastIndexOf(46);
        return i < 0 ? "" : n.substring(i + 1);
    }

    Comparator<File> comparator(final int s) {
        return new Comparator() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda37
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return FileScreen.lambda$comparator$2(s, (File) obj, (File) obj2);
            }
        };
    }

    static /* synthetic */ int lambda$comparator$2(int s, File x, File y) {
        boolean dx = x.isDirectory();
        boolean dy = y.isDirectory();
        if (dx != dy) {
            return dx ? -1 : 1;
        }
        if (dx || s == 0) {
            return x.getName().compareToIgnoreCase(y.getName());
        }
        if (s == 1) {
            return Long.compare(y.length(), x.length());
        }
        if (s == 2) {
            return Long.compare(y.lastModified(), x.lastModified());
        }
        int c = ext(x).compareToIgnoreCase(ext(y));
        return c != 0 ? c : x.getName().compareToIgnoreCase(y.getName());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: renderDir, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m169lambda$placeRow$37$commimaxaiFileScreen(final File dir) {
        int sortTmp;
        this.cur = dir;
        Store.put("lastDir", dir.getPath());
        this.a.header(dir.getName().isEmpty() ? "/" : dir.getName(), this.a.screens.size() > 1, false);
        final boolean hidden = Store.flag("showHidden", false);
        try {
            sortTmp = Integer.parseInt(Store.get("fsort", "0"));
        } catch (Exception e) {
            sortTmp = 0;
        }
        int sort = sortTmp;
        File[] arr = dir.listFiles();
        List<File> list = new ArrayList<>();
        if (arr != null) {
            for (File f : arr) {
                if (hidden || !f.getName().startsWith(".")) {
                    list.add(f);
                }
            }
        }
        Collections.sort(list, comparator(sort));
        File parent = dir.getParentFile();
        boolean up = parent != null && parent.canRead();
        LinearLayout hv = new LinearLayout(this.a);
        hv.setOrientation(1);
        hv.setPadding(this.a.dp(4), this.a.dp(4), this.a.dp(4), this.a.dp(4));
        TextView crumb = this.a.tv(dir.getPath(), this.a.MUT, 12.0f);
        crumb.setTextDirection(3);
        crumb.setGravity(3);
        hv.addView(crumb);
        hv.addView(this.a.note(arr == null ? "لا يمكن قراءة هذا المجلد (صلاحية أو مسار محمي)." : list.size() + " عنصر — المتاح في القرص " + Io.human(dir.getUsableSpace())));
        LinearLayout row = new LinearLayout(this.a);
        row.setGravity(16);
        row.addView(this.a.small("فرز: " + SORTS[sort], new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FileScreen.this.m174lambda$renderDir$4$commimaxaiFileScreen(dir, view);
            }
        }));
        row.addView(gap());
        row.addView(this.a.small(hidden ? "إخفاء المخفية" : "إظهار المخفية", new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FileScreen.this.m175lambda$renderDir$5$commimaxaiFileScreen(hidden, dir, view);
            }
        }));
        row.addView(gap());
        row.addView(this.a.small("مجلد جديد", new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FileScreen.this.m177lambda$renderDir$7$commimaxaiFileScreen(dir, view);
            }
        }));
        row.addView(gap());
        row.addView(this.a.small("أماكن", new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FileScreen.this.m178lambda$renderDir$8$commimaxaiFileScreen(view);
            }
        }));
        if (this.clip != null) {
            row.addView(gap());
            row.addView(this.a.small("لصق (" + (this.clipCut ? "نقل" : "نسخ") + ": " + this.clip.getName() + ")", new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda31
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    FileScreen.this.m179lambda$renderDir$9$commimaxaiFileScreen(dir, view);
                }
            }));
        }
        HorizontalScrollView hs = new HorizontalScrollView(this.a);
        hs.setHorizontalScrollBarEnabled(false);
        hs.addView(row);
        hv.addView(hs);
        int off = up ? 1 : 0;
        ListView lv = new ListView(this.a);
        lv.setDivider(null);
        lv.setDividerHeight(0);
        lv.setSelector(new ColorDrawable(0));
        lv.setClipToPadding(false);
        lv.setPadding(this.a.dp(8), this.a.dp(4), this.a.dp(8), this.a.dp(16));
        lv.addHeaderView(hv, null, false);
        lv.setAdapter(new AnonymousClass1(list, off, up, parent));
        this.a.content.removeAllViews();
        this.a.content.addView(lv, new FrameLayout.LayoutParams(-1, -1));
    }

    /* renamed from: lambda$renderDir$4$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m174lambda$renderDir$4$commimaxaiFileScreen(final File dir, View v) {
        this.a.gb().setTitle("فرز حسب").setItems(SORTS, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                FileScreen.this.m173lambda$renderDir$3$commimaxaiFileScreen(dir, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$renderDir$3$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m173lambda$renderDir$3$commimaxaiFileScreen(File dir, DialogInterface d, int w) {
        Store.put("fsort", String.valueOf(w));
        m169lambda$placeRow$37$commimaxaiFileScreen(dir);
    }

    /* renamed from: lambda$renderDir$5$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m175lambda$renderDir$5$commimaxaiFileScreen(boolean hidden, File dir, View v) {
        Store.setFlag("showHidden", !hidden);
        m169lambda$placeRow$37$commimaxaiFileScreen(dir);
    }

    /* renamed from: lambda$renderDir$7$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m177lambda$renderDir$7$commimaxaiFileScreen(final File dir, View v) {
        this.a.input("اسم المجلد", "", new MainActivity.Txt() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda39
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str) {
                FileScreen.this.m176lambda$renderDir$6$commimaxaiFileScreen(dir, str);
            }
        });
    }

    /* renamed from: lambda$renderDir$6$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m176lambda$renderDir$6$commimaxaiFileScreen(File dir, String s) {
        File nd = new File(dir, s.trim());
        if (s.trim().isEmpty() || nd.exists() || !nd.mkdirs()) {
            this.a.toast("تعذر إنشاء المجلد");
        }
        m169lambda$placeRow$37$commimaxaiFileScreen(dir);
    }

    /* renamed from: lambda$renderDir$8$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m178lambda$renderDir$8$commimaxaiFileScreen(View v) {
        this.a.openScreen("أماكن", new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                FileScreen.this.renderPlaces();
            }
        });
    }

    /* renamed from: lambda$renderDir$9$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m179lambda$renderDir$9$commimaxaiFileScreen(File dir, View v) {
        paste(dir);
    }

    /* renamed from: com.mimax.ai.FileScreen$1, reason: invalid class name */
    class AnonymousClass1 extends BaseAdapter {
        final /* synthetic */ List val$list;
        final /* synthetic */ int val$off;
        final /* synthetic */ File val$parent;
        final /* synthetic */ boolean val$up;

        AnonymousClass1(List list, int i, boolean z, File file) {
            this.val$list = list;
            this.val$off = i;
            this.val$up = z;
            this.val$parent = file;
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return this.val$list.size() + this.val$off;
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return null;
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.Adapter
        public View getView(int i, View c, ViewGroup vg) {
            View r;
            FrameLayout w = new FrameLayout(FileScreen.this.a);
            w.setPadding(FileScreen.this.a.dp(4), FileScreen.this.a.dp(3), FileScreen.this.a.dp(4), FileScreen.this.a.dp(3));
            if (this.val$up && i == 0) {
                MainActivity mainActivity = FileScreen.this.a;
                final File file = this.val$parent;
                r = mainActivity.row("↑", "..", "المجلد الأعلى", new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$1$$ExternalSyntheticLambda0
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        FileScreen.AnonymousClass1.this.m183lambda$getView$1$commimaxaiFileScreen$1(file, view);
                    }
                });
            } else {
                final File f = (File) this.val$list.get(i - this.val$off);
                View r2 = FileScreen.this.a.row(f.isDirectory() ? "DIR" : ZipScreen.tagOf(f.getName()), f.getName(), FileScreen.this.subOf(f), new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$1$$ExternalSyntheticLambda1
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        FileScreen.AnonymousClass1.this.m184lambda$getView$2$commimaxaiFileScreen$1(f, view);
                    }
                });
                r2.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.mimax.ai.FileScreen$1$$ExternalSyntheticLambda2
                    @Override // android.view.View.OnLongClickListener
                    public final boolean onLongClick(View view) {
                        return FileScreen.AnonymousClass1.this.m185lambda$getView$3$commimaxaiFileScreen$1(f, view);
                    }
                });
                r = r2;
            }
            w.addView(r, new FrameLayout.LayoutParams(-1, -2));
            return w;
        }

        /* renamed from: lambda$getView$0$com-mimax-ai-FileScreen$1, reason: not valid java name */
        /* synthetic */ void m182lambda$getView$0$commimaxaiFileScreen$1(File parent) {
            FileScreen.this.m169lambda$placeRow$37$commimaxaiFileScreen(parent);
        }

        /* renamed from: lambda$getView$1$com-mimax-ai-FileScreen$1, reason: not valid java name */
        /* synthetic */ void m183lambda$getView$1$commimaxaiFileScreen$1(final File parent, View v) {
            FileScreen.this.a.openScreen(parent.getName(), new Runnable() { // from class: com.mimax.ai.FileScreen$1$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    FileScreen.AnonymousClass1.this.m182lambda$getView$0$commimaxaiFileScreen$1(parent);
                }
            });
        }

        /* renamed from: lambda$getView$2$com-mimax-ai-FileScreen$1, reason: not valid java name */
        /* synthetic */ void m184lambda$getView$2$commimaxaiFileScreen$1(File f, View v) {
            FileScreen.this.m149lambda$menu$18$commimaxaiFileScreen(f);
        }

        /* renamed from: lambda$getView$3$com-mimax-ai-FileScreen$1, reason: not valid java name */
        /* synthetic */ boolean m185lambda$getView$3$commimaxaiFileScreen$1(File f, View v) {
            FileScreen.this.menu(f);
            return true;
        }
    }

    View gap() {
        return new View(this.a) { // from class: com.mimax.ai.FileScreen.2
            {
                setMinimumWidth(FileScreen.this.a.dp(6));
            }
        };
    }

    String subOf(File f) {
        String d = this.df.format(new Date(f.lastModified()));
        return f.isDirectory() ? d : Io.human(f.length()) + " — " + d;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: open, reason: merged with bridge method [inline-methods] */
    public void m149lambda$menu$18$commimaxaiFileScreen(final File f) {
        if (LogoBin.looksLike(f)) {
            Intent logo = new Intent(this.a, (Class<?>) LogoBinActivity.class);
            logo.putExtra("file_path", f.getAbsolutePath());
            this.a.startActivity(logo);
            return;
        }
        if (f.isDirectory()) {
            this.a.openScreen(f.getName(), new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda40
                @Override // java.lang.Runnable
                public final void run() {
                    FileScreen.this.m163lambda$open$10$commimaxaiFileScreen(f);
                }
            });
            return;
        }
        String n = f.getName().toLowerCase();
        if (ApkInstaller.isInstallable(n)) {
            this.a.gb().setTitle(f.getName()).setItems(new String[]{"تثبيت التطبيق", "تصفح كأرشيف"}, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda1
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    FileScreen.this.m164lambda$open$11$commimaxaiFileScreen(f, dialogInterface, i);
                }
            }).show();
            return;
        }
        if (ZipScreen.zipLikeName(n)) {
            this.zip.open(f);
            return;
        }
        if (n.matches(".*\\.(png|jpg|jpeg|gif|webp|bmp)$")) {
            showImage(f);
            return;
        }
        if (MediaUi.isVideo(n)) {
            this.a.media.playVideo(f);
            return;
        }
        if (MediaUi.isAudio(n)) {
            this.a.media.playAudio(f);
            return;
        }
        if ((n.endsWith(".img") || n.endsWith(".bin") || n.contains("boot") || n.contains("recovery")) && BootImg.looksLikeBoot(f)) {
            this.boot.open(f);
            return;
        }
        if (n.endsWith(".img") || n.endsWith(".simg") || n.endsWith(".raw") || n.endsWith(".sparse")) {
            this.img.open(f);
        } else if (f.length() <= 0 || !Archives.isZip(f)) {
            m150lambda$menu$19$commimaxaiFileScreen(f);
        } else {
            this.zip.open(f);
        }
    }

    /* renamed from: lambda$open$11$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m164lambda$open$11$commimaxaiFileScreen(File f, DialogInterface d, int w) {
        if (w == 0) {
            this.a.installer.install(f);
        } else {
            this.zip.open(f);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: openText, reason: merged with bridge method [inline-methods] */
    public void m150lambda$menu$19$commimaxaiFileScreen(final File f) {
        if (f.length() > 2097152) {
            this.a.showError("الملف كبير (" + Io.human(f.length()) + ") للتحرير النصي، والحد 2MB.\nيمكنك نسخه أو نقله أو حذفه من قائمة الضغط المطوّل.");
        } else {
            final byte[][] box = new byte[1][];
            this.a.runBg("جارٍ القراءة…", null, new MainActivity.Job() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda3
                @Override // com.mimax.ai.MainActivity.Job
                public final void run() {
                    FileScreen.lambda$openText$12(f, box);
                }
            }, new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    FileScreen.this.m166lambda$openText$14$commimaxaiFileScreen(f, box);
                }
            });
        }
    }

    static /* synthetic */ void lambda$openText$12(File f, byte[][] box) throws Exception {
        int n;
        InputStream in = new FileInputStream(f);
        try {
            byte[] b = new byte[(int) f.length()];
            int o = 0;
            while (o < b.length && (n = in.read(b, o, b.length - o)) > 0) {
                o += n;
            }
            box[0] = b;
            in.close();
        } catch (Throwable th) {
            try {
                in.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* renamed from: lambda$openText$14$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m166lambda$openText$14$commimaxaiFileScreen(final File f, byte[][] box) {
        EditorScreen.open(this.a, f.getName(), box[0], true, new EditorScreen.Saver() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda33
            @Override // com.mimax.ai.EditorScreen.Saver
            public final void save(byte[] bArr) {
                FileScreen.lambda$openText$13(f, bArr);
            }
        });
    }

    static /* synthetic */ void lambda$openText$13(File f, byte[] data) throws Exception {
        File bak = new File(f.getPath() + ".bak");
        if (!bak.exists()) {
            ZipScreen.copy(f, bak);
        }
        OutputStream o = new FileOutputStream(f);
        try {
            o.write(data);
            o.close();
        } catch (Throwable th) {
            try {
                o.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    void showImage(final File f) {
        final Bitmap[] bm = new Bitmap[1];
        this.a.runBg("جارٍ التحميل…", null, new MainActivity.Job() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda23
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                FileScreen.lambda$showImage$15(f, bm);
            }
        }, new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                FileScreen.this.m181lambda$showImage$17$commimaxaiFileScreen(bm);
            }
        });
    }

    static /* synthetic */ void lambda$showImage$15(File f, Bitmap[] bm) throws Exception {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(f.getPath(), o);
        int s = 1;
        while (Math.max(o.outWidth, o.outHeight) / s > 2048) {
            s *= 2;
        }
        BitmapFactory.Options o2 = new BitmapFactory.Options();
        o2.inSampleSize = s;
        bm[0] = BitmapFactory.decodeFile(f.getPath(), o2);
    }

    /* renamed from: lambda$showImage$17$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m181lambda$showImage$17$commimaxaiFileScreen(Bitmap[] bm) {
        if (bm[0] == null) {
            this.a.toast("تعذر عرض الصورة");
            return;
        }
        final Dialog d = new Dialog(this.a, android.R.style.Theme.Black.NoTitleBar.Fullscreen);
        ImageView iv = new ImageView(this.a);
        iv.setBackgroundColor(-16777216);
        iv.setImageBitmap(bm[0]);
        iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
        iv.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                d.dismiss();
            }
        });
        d.setContentView(iv);
        d.show();
    }

    void menu(final File f) {
        List<String> L = new ArrayList<>();
        final List<ZipScreen.Act> A = new ArrayList<>();
        L.add("فتح");
        A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda5
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                FileScreen.this.m149lambda$menu$18$commimaxaiFileScreen(f);
            }
        });
        if (f.isFile()) {
            L.add("فتح كنص");
            A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda7
                @Override // com.mimax.ai.ZipScreen.Act
                public final void go() {
                    FileScreen.this.m150lambda$menu$19$commimaxaiFileScreen(f);
                }
            });
            L.add("فتح كصورة ROM");
            A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda8
                @Override // com.mimax.ai.ZipScreen.Act
                public final void go() {
                    FileScreen.this.m151lambda$menu$20$commimaxaiFileScreen(f);
                }
            });
        }
        if (f.isFile() && ApkInstaller.isInstallable(f.getName())) {
            L.add("تثبيت التطبيق");
            A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda9
                @Override // com.mimax.ai.ZipScreen.Act
                public final void go() {
                    FileScreen.this.m152lambda$menu$21$commimaxaiFileScreen(f);
                }
            });
        }
        if (f.isFile()) {
            Iterator<JSONObject> it = ExtensionRuntime.fileActions(this.a, f).iterator();
            while (it.hasNext()) {
                final JSONObject extension = it.next();
                String label = extension.optString("_file_action_label", "تشغيل إضافة");
                L.add(label);
                A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda10
                    @Override // com.mimax.ai.ZipScreen.Act
                    public final void go() {
                        FileScreen.this.m153lambda$menu$22$commimaxaiFileScreen(extension, f);
                    }
                });
            }
        }
        L.add("نسخ");
        A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda12
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                FileScreen.this.m154lambda$menu$23$commimaxaiFileScreen(f);
            }
        });
        L.add("قص");
        A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda13
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                FileScreen.this.m155lambda$menu$24$commimaxaiFileScreen(f);
            }
        });
        L.add("إعادة تسمية");
        A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda14
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                FileScreen.this.m157lambda$menu$26$commimaxaiFileScreen(f);
            }
        });
        L.add("حذف");
        A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda15
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                FileScreen.this.m161lambda$menu$30$commimaxaiFileScreen(f);
            }
        });
        L.add("خصائص");
        A.add(new ZipScreen.Act() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda16
            @Override // com.mimax.ai.ZipScreen.Act
            public final void go() {
                FileScreen.this.m162lambda$menu$31$commimaxaiFileScreen(f);
            }
        });
        String[] labels = (String[]) L.toArray(new String[0]);
        this.a.gb().setTitle(f.getName()).setItems(labels, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ((ZipScreen.Act) A.get(i)).go();
            }
        }).show();
    }

    /* renamed from: lambda$menu$20$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m151lambda$menu$20$commimaxaiFileScreen(File f) {
        this.img.open(f);
    }

    /* renamed from: lambda$menu$21$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m152lambda$menu$21$commimaxaiFileScreen(File f) {
        this.a.installer.install(f);
    }

    /* renamed from: lambda$menu$22$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m153lambda$menu$22$commimaxaiFileScreen(JSONObject extension, File f) {
        ExtensionRuntime.run(this.a, extension, f);
    }

    /* renamed from: lambda$menu$23$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m154lambda$menu$23$commimaxaiFileScreen(File f) {
        this.clip = f;
        this.clipCut = false;
        this.a.toast("تم النسخ — افتح المجلد الوجهة واضغط «لصق»");
        m169lambda$placeRow$37$commimaxaiFileScreen(this.cur);
    }

    /* renamed from: lambda$menu$24$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m155lambda$menu$24$commimaxaiFileScreen(File f) {
        this.clip = f;
        this.clipCut = true;
        this.a.toast("تم القص — افتح المجلد الوجهة واضغط «لصق»");
        m169lambda$placeRow$37$commimaxaiFileScreen(this.cur);
    }

    /* renamed from: lambda$menu$26$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m157lambda$menu$26$commimaxaiFileScreen(final File f) {
        this.a.input("الاسم الجديد", f.getName(), new MainActivity.Txt() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda34
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str) {
                FileScreen.this.m156lambda$menu$25$commimaxaiFileScreen(f, str);
            }
        });
    }

    /* renamed from: lambda$menu$25$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m156lambda$menu$25$commimaxaiFileScreen(File f, String s) {
        File t = new File(f.getParentFile(), s.trim());
        if (s.trim().isEmpty() || t.exists()) {
            this.a.toast("اسم غير صالح أو موجود");
        } else if (!f.renameTo(t)) {
            this.a.toast("تعذر إعادة التسمية");
        }
        m169lambda$placeRow$37$commimaxaiFileScreen(this.cur);
    }

    /* renamed from: lambda$menu$30$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m161lambda$menu$30$commimaxaiFileScreen(final File f) {
        this.a.confirm("حذف «" + f.getName() + "» نهائياً؟", new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                FileScreen.this.m160lambda$menu$29$commimaxaiFileScreen(f);
            }
        });
    }

    /* renamed from: lambda$menu$29$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m160lambda$menu$29$commimaxaiFileScreen(final File f) {
        final Io.Cancel c = new Io.Cancel();
        this.a.runBg("جارٍ الحذف…", c, new MainActivity.Job() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda25
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                FileScreen.this.m158lambda$menu$27$commimaxaiFileScreen(f, c);
            }
        }, new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                FileScreen.this.m159lambda$menu$28$commimaxaiFileScreen();
            }
        });
    }

    /* renamed from: lambda$menu$27$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m158lambda$menu$27$commimaxaiFileScreen(File f, Io.Cancel c) throws Exception {
        if (!deleteRec(f, c) && f.exists()) {
            throw new IOException("تعذر حذف بعض الملفات");
        }
    }

    /* renamed from: lambda$menu$28$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m159lambda$menu$28$commimaxaiFileScreen() {
        m169lambda$placeRow$37$commimaxaiFileScreen(this.cur);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: props, reason: merged with bridge method [inline-methods] */
    public void m162lambda$menu$31$commimaxaiFileScreen(final File f) {
        final long[] size = {f.length()};
        this.a.runBg("جارٍ الحساب…", null, new MainActivity.Job() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda17
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                FileScreen.this.m171lambda$props$33$commimaxaiFileScreen(f, size);
            }
        }, new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                FileScreen.this.m172lambda$props$34$commimaxaiFileScreen(f, size);
            }
        });
    }

    /* renamed from: lambda$props$33$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m171lambda$props$33$commimaxaiFileScreen(File f, long[] size) throws Exception {
        if (f.isDirectory()) {
            size[0] = sizeOf(f, null);
        }
    }

    /* renamed from: lambda$props$34$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m172lambda$props$34$commimaxaiFileScreen(File f, long[] size) {
        this.a.showError("المسار:\n" + f.getPath() + "\n\nالنوع: " + (f.isDirectory() ? "مجلد" : "ملف") + "\nالحجم: " + Io.human(size[0]) + " (" + size[0] + " بايت)\nآخر تعديل: " + this.df.format(new Date(f.lastModified())) + "\nقراءة: " + (f.canRead() ? "نعم" : "لا") + " — كتابة: " + (f.canWrite() ? "نعم" : "لا") + "\nالمتاح في القرص: " + Io.human(f.getUsableSpace()));
    }

    File unique(File f) {
        if (!f.exists()) {
            return f;
        }
        String n = f.getName();
        int i = n.lastIndexOf(46);
        String base = i > 0 ? n.substring(0, i) : n;
        String e = i > 0 ? n.substring(i) : "";
        int k = 2;
        while (true) {
            File c = new File(f.getParentFile(), base + " (" + k + ")" + e);
            if (!c.exists()) {
                return c;
            }
            k++;
        }
    }

    void paste(final File dir) {
        if (this.clip == null) {
            return;
        }
        final File src = this.clip;
        final boolean cut = this.clipCut;
        final File dst = unique(new File(dir, src.getName()));
        final Io.Cancel c = new Io.Cancel();
        this.a.runBg(cut ? "جارٍ النقل…" : "جارٍ النسخ…", c, new MainActivity.Job() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda11
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                FileScreen.this.m167lambda$paste$35$commimaxaiFileScreen(src, dst, cut, dir, c);
            }
        }, new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                FileScreen.this.m168lambda$paste$36$commimaxaiFileScreen(cut, dir);
            }
        });
    }

    /* renamed from: lambda$paste$35$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m167lambda$paste$35$commimaxaiFileScreen(File src, File dst, boolean cut, File dir, Io.Cancel c) throws Exception {
        if (src.isDirectory() && dst.getCanonicalPath().startsWith(src.getCanonicalPath() + File.separator)) {
            throw new IOException("لا يمكن نسخ مجلد إلى داخل نفسه");
        }
        if (cut && src.renameTo(dst)) {
            return;
        }
        Io.checkSpace(dir, sizeOf(src, c));
        copyRec(src, dst, c);
        if (cut) {
            deleteRec(src, c);
        }
    }

    /* renamed from: lambda$paste$36$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m168lambda$paste$36$commimaxaiFileScreen(boolean cut, File dir) {
        if (cut) {
            this.clip = null;
        }
        this.a.toast("تم");
        m169lambda$placeRow$37$commimaxaiFileScreen(dir);
    }

    long sizeOf(File f, Io.Cancel c) throws IOException {
        if (c != null) {
            c.check();
        }
        if (Files.isSymbolicLink(f.toPath())) {
            return 0L;
        }
        if (f.isFile()) {
            return f.length();
        }
        long t = 0;
        File[] l = f.listFiles();
        if (l != null) {
            for (File x : l) {
                t += sizeOf(x, c);
            }
        }
        return t;
    }

    void copyRec(File s, File d, Io.Cancel c) throws IOException {
        try {
            if (Files.isSymbolicLink(s.toPath())) {
                try {
                    Files.createSymbolicLink(d.toPath(), Files.readSymbolicLink(s.toPath()), new FileAttribute[0]);
                    return;
                } catch (Throwable th) {
                    return;
                }
            }
            if (s.isDirectory()) {
                d.mkdirs();
                File[] l = s.listFiles();
                if (l != null) {
                    for (File x : l) {
                        copyRec(x, new File(d, x.getName()), c);
                    }
                    return;
                }
                return;
            }
            InputStream in = new FileInputStream(s);
            try {
                OutputStream o = new FileOutputStream(d);
                try {
                    byte[] b = new byte[131072];
                    while (true) {
                        int n = in.read(b);
                        if (n <= 0) {
                            o.close();
                            in.close();
                            return;
                        } else {
                            c.check();
                            o.write(b, 0, n);
                        }
                    }
                } finally {
                }
            } finally {
            }
        } catch (Io.CancelledException e) {
            deleteRec(d, null);
            throw e;
        }
    }

    boolean deleteRec(File f, Io.Cancel c) throws IOException {
        File[] l;
        if (c != null) {
            c.check();
        }
        if (!Files.isSymbolicLink(f.toPath()) && f.isDirectory() && (l = f.listFiles()) != null) {
            for (File x : l) {
                deleteRec(x, c);
            }
        }
        return f.delete();
    }

    void renderPlaces() {
        String path;
        int i;
        this.a.header("أماكن", true, false);
        LinearLayout p = this.a.page();
        List<File> vols = new ArrayList<>();
        vols.add(Environment.getExternalStorageDirectory());
        File[] fs = this.a.getExternalFilesDirs(null);
        if (fs != null) {
            for (File f : fs) {
                if (f != null && (i = (path = f.getAbsolutePath()).indexOf("/Android/")) > 0) {
                    File r = new File(path.substring(0, i));
                    if (!vols.contains(r)) {
                        vols.add(r);
                    }
                }
            }
        }
        for (File v : vols) {
            p.addView(placeRow(v.equals(Environment.getExternalStorageDirectory()) ? "التخزين الداخلي" : "بطاقة / تخزين خارجي: " + v.getName(), v, Io.human(v.getUsableSpace()) + " متاح من " + Io.human(v.getTotalSpace())));
        }
        p.addView(this.a.note("اختصارات"));
        String[][] sc = {new String[]{"التنزيلات", Environment.DIRECTORY_DOWNLOADS}, new String[]{"الكاميرا والصور", Environment.DIRECTORY_DCIM}, new String[]{"الصور", Environment.DIRECTORY_PICTURES}, new String[]{"الفيديو", Environment.DIRECTORY_MOVIES}, new String[]{"الموسيقى", Environment.DIRECTORY_MUSIC}, new String[]{"المستندات", Environment.DIRECTORY_DOCUMENTS}};
        for (String[] s : sc) {
            File d = Environment.getExternalStoragePublicDirectory(s[1]);
            if (d != null && d.isDirectory()) {
                p.addView(placeRow(s[0], d, d.getPath()));
            }
        }
        File tg = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), "Telegram");
        if (tg.isDirectory()) {
            p.addView(placeRow("تنزيلات تيليجرام", tg, tg.getPath()));
        }
        this.a.setPage(p);
    }

    /* renamed from: lambda$placeRow$38$com-mimax-ai-FileScreen, reason: not valid java name */
    /* synthetic */ void m170lambda$placeRow$38$commimaxaiFileScreen(final File dir, View v) {
        this.a.openScreen(dir.getName(), new Runnable() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                FileScreen.this.m169lambda$placeRow$37$commimaxaiFileScreen(dir);
            }
        });
    }

    View placeRow(String title, final File dir, String sub) {
        return this.a.row("DIR", title, sub, new View.OnClickListener() { // from class: com.mimax.ai.FileScreen$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FileScreen.this.m170lambda$placeRow$38$commimaxaiFileScreen(dir, view);
            }
        });
    }
}
