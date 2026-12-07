package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.LogoBin;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.InputStream;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Locale;
import java.util.function.Function;
import org.mozilla.classfile.ByteCode;
import org.mozilla.javascript.Parser;

/* loaded from: classes4.dex */
public final class LogoBinActivity extends Activity {
    private static final int PICK_REPLACEMENT = 9401;
    private static final int PICK_SOURCE = 9400;
    private volatile boolean busy;
    private String pendingName;
    private File project;
    private LinearLayout rows;
    private File source;
    private TextView status;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    private void toast(String s) {
        Toast.makeText(this, s, 1).show();
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        buildUi();
        String path = getIntent() == null ? null : getIntent().getStringExtra("file_path");
        if (path == null || path.trim().isEmpty()) {
            pickSource();
        } else {
            setSource(new File(path));
        }
    }

    private void setSource(File file) {
        if (file == null || !file.isFile() || !LogoBin.looksLike(file)) {
            toast("الملف المحدد ليس ملف MediaTek logo.bin صالحاً");
            return;
        }
        this.source = file;
        this.project = new File(this.source.getAbsoluteFile().getParentFile(), base(this.source.getName()) + "_logo_project");
        inspectAndRender();
    }

    private void pickSource() {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.setType("*/*");
        i.addCategory("android.intent.category.OPENABLE");
        startActivityForResult(i, PICK_SOURCE);
    }

    private String base(String name) {
        int i = name.lastIndexOf(46);
        return i > 0 ? name.substring(0, i) : name;
    }

    private TextView text(String value, int size, int color) {
        TextView t = new TextView(this);
        t.setText(value);
        t.setTextSize(size);
        t.setTextColor(color);
        t.setPadding(dp(5), dp(5), dp(5), dp(5));
        return t;
    }

    private Button button(String value, final Runnable action) {
        Button b = new Button(this);
        b.setText(value);
        b.setAllCaps(false);
        b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                action.run();
            }
        });
        return b;
    }

    private void buildUi() {
        getWindow().setStatusBarColor(-15261395);
        getWindow().setNavigationBarColor(-15261395);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setPadding(dp(12), dp(8), dp(12), dp(12));
        root.setBackgroundColor(-854793);
        root.addView(text("محرر صور MediaTek logo.bin", 20, -15261395));
        root.addView(text("فك حقيقي إلى مجلد، معاينة PNG، استبدال الصور، ثم إعادة تجميع ملف جديد دون لمس الأصل.", 12, -15261395));
        this.status = text("جارٍ فحص الملف…", 12, -15261395);
        root.addView(this.status);
        root.addView(button("فك الصور إلى مجلد المشروع", new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.extract();
            }
        }));
        root.addView(button("إعادة تجميع logo.bin من التعديلات", new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.repack();
            }
        }));
        ScrollView scroll = new ScrollView(this);
        this.rows = new LinearLayout(this);
        this.rows.setOrientation(1);
        scroll.addView(this.rows);
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        root.addView(button("إغلاق", new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.finish();
            }
        }));
        setContentView(root);
    }

    private void inspectAndRender() {
        new Thread(new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.m246lambda$inspectAndRender$2$commimaxaiLogoBinActivity();
            }
        }, "LogoBinInspect").start();
    }

    /* renamed from: lambda$inspectAndRender$2$com-mimax-ai-LogoBinActivity, reason: not valid java name */
    /* synthetic */ void m246lambda$inspectAndRender$2$commimaxaiLogoBinActivity() {
        String info;
        try {
            LogoBin.Info i = LogoBin.inspect(this.source);
            info = "عدد الصور: " + i.count + " • حجم جدول الصور: " + i.blockSize + " بايت • الملف: " + this.source.length() + " بايت";
        } catch (Exception e) {
            info = "تعذر قراءة الملف: " + e.getMessage();
        }
        final String msg = info;
        runOnUiThread(new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.m245lambda$inspectAndRender$1$commimaxaiLogoBinActivity(msg);
            }
        });
    }

    /* renamed from: lambda$inspectAndRender$1$com-mimax-ai-LogoBinActivity, reason: not valid java name */
    /* synthetic */ void m245lambda$inspectAndRender$1$commimaxaiLogoBinActivity(String msg) {
        this.status.setText(msg);
        renderProject();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void extract() {
        if (this.busy) {
            return;
        }
        this.busy = true;
        this.status.setText("جارٍ فك صور logo.bin…");
        new Thread(new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.m244lambda$extract$4$commimaxaiLogoBinActivity();
            }
        }, "LogoBinExtract").start();
    }

    /* renamed from: lambda$extract$4$com-mimax-ai-LogoBinActivity, reason: not valid java name */
    /* synthetic */ void m244lambda$extract$4$commimaxaiLogoBinActivity() {
        String result;
        try {
            LogoBin.extract(this.source, this.project, "bgrale", new Io.Cancel(), null);
            result = "اكتمل الفك إلى: " + this.project.getAbsolutePath();
        } catch (Exception e) {
            result = "فشل الفك: " + e.getMessage();
        }
        final String msg = result;
        runOnUiThread(new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.m243lambda$extract$3$commimaxaiLogoBinActivity(msg);
            }
        });
    }

    /* renamed from: lambda$extract$3$com-mimax-ai-LogoBinActivity, reason: not valid java name */
    /* synthetic */ void m243lambda$extract$3$commimaxaiLogoBinActivity(String msg) {
        this.busy = false;
        this.status.setText(msg);
        renderProject();
    }

    private void renderProject() {
        this.rows.removeAllViews();
        if (!LogoBin.isProject(this.project)) {
            this.rows.addView(text("لم يتم فك الملف بعد. اضغط زر فك الصور لإنشاء مجلد قابل للتعديل.", 13, -11312525));
            return;
        }
        File[] files = this.project.listFiles(new FilenameFilter() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda0
            @Override // java.io.FilenameFilter
            public final boolean accept(File file, String str) {
                boolean endsWith;
                endsWith = str.toLowerCase(Locale.ROOT).endsWith(".png");
                return endsWith;
            }
        });
        if (files == null) {
            files = new File[0];
        }
        Arrays.sort(files, Comparator.comparing(new Function() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda6
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                String name;
                name = ((File) obj).getName();
                return name;
            }
        }));
        if (files.length == 0) {
            this.rows.addView(text("لم تُكتشف أبعاد معروفة لإطارات PNG. ملفات raw.z الأصلية محفوظة ويمكن إعادة تجميعها دون فقد.", 12, -7714048));
        }
        for (final File f : files) {
            LinearLayout card = new LinearLayout(this);
            card.setOrientation(1);
            card.setPadding(dp(8), dp(6), dp(8), dp(6));
            card.setBackgroundColor(-1);
            TextView name = text(f.getName(), 12, -15261395);
            card.addView(name);
            ImageView preview = new ImageView(this);
            preview.setAdjustViewBounds(true);
            preview.setMaxHeight(dp(ByteCode.ARRAYLENGTH));
            preview.setScaleType(ImageView.ScaleType.FIT_CENTER);
            Bitmap bitmap = thumbnail(f);
            if (bitmap != null) {
                preview.setImageBitmap(bitmap);
            }
            card.addView(preview, new LinearLayout.LayoutParams(-1, dp(ByteCode.ARRAYLENGTH)));
            card.addView(button("استبدال هذه الصورة", new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    LogoBinActivity.this.m247lambda$renderProject$6$commimaxaiLogoBinActivity(f);
                }
            }));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.bottomMargin = dp(8);
            this.rows.addView(card, lp);
        }
        File[] raw = this.project.listFiles(new FilenameFilter() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda8
            @Override // java.io.FilenameFilter
            public final boolean accept(File file, String str) {
                boolean endsWith;
                endsWith = str.toLowerCase(Locale.ROOT).endsWith(".raw.z");
                return endsWith;
            }
        });
        this.rows.addView(text("إطارات محفوظة خاماً: " + (raw != null ? raw.length : 0) + " — تُستخدم تلقائياً عند عدم وجود PNG بديل للإطار.", 11, -11312525));
    }

    /* renamed from: lambda$renderProject$6$com-mimax-ai-LogoBinActivity, reason: not valid java name */
    /* synthetic */ void m247lambda$renderProject$6$commimaxaiLogoBinActivity(File f) {
        this.pendingName = f.getName();
        pickReplacement();
    }

    private Bitmap thumbnail(File f) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(f.getAbsolutePath(), o);
        if (o.outWidth <= 0 || o.outHeight <= 0) {
            return null;
        }
        int sample = 1;
        while (true) {
            if (o.outWidth / sample > 900 || o.outHeight / sample > 900) {
                sample *= 2;
            } else {
                BitmapFactory.Options d = new BitmapFactory.Options();
                d.inSampleSize = sample;
                return BitmapFactory.decodeFile(f.getAbsolutePath(), d);
            }
        }
    }

    private void pickReplacement() {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.setType("image/*");
        i.addCategory("android.intent.category.OPENABLE");
        startActivityForResult(i, PICK_REPLACEMENT);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int request, int result, Intent data) {
        InputStream in;
        FileOutputStream out;
        super.onActivityResult(request, result, data);
        if (result != -1 || data == null || data.getData() == null) {
            return;
        }
        Uri uri = data.getData();
        if (request == PICK_SOURCE) {
            File imported = new File(getCacheDir(), "selected-logo-" + System.currentTimeMillis() + ".bin");
            try {
                in = getContentResolver().openInputStream(uri);
                try {
                    out = new FileOutputStream(imported);
                    try {
                        if (in == null) {
                            throw new Exception("تعذر فتح الملف المحدد");
                        }
                        byte[] b = new byte[Parser.ARGC_LIMIT];
                        while (true) {
                            int n = in.read(b);
                            if (n == -1) {
                                break;
                            } else {
                                out.write(b, 0, n);
                            }
                        }
                        if (!LogoBin.looksLike(imported)) {
                            throw new Exception("توقيع MediaTek LOGO غير موجود");
                        }
                        setSource(imported);
                        out.close();
                        if (in != null) {
                            in.close();
                            return;
                        }
                        return;
                    } finally {
                    }
                } finally {
                }
            } catch (Exception e) {
                toast("تعذر فتح logo.bin: " + e.getMessage());
                return;
            }
        }
        if (request != PICK_REPLACEMENT || this.project == null || this.pendingName == null) {
            return;
        }
        File target = new File(this.project, this.pendingName);
        File temp = new File(this.project, this.pendingName + ".pending");
        File backup = new File(this.project, this.pendingName + ".previous");
        try {
            in = getContentResolver().openInputStream(uri);
            try {
                out = new FileOutputStream(temp);
                try {
                    if (in == null) {
                        throw new Exception("تعذر فتح الصورة المختارة");
                    }
                    byte[] b2 = new byte[32768];
                    while (true) {
                        int n2 = in.read(b2);
                        if (n2 == -1) {
                            break;
                        } else {
                            out.write(b2, 0, n2);
                        }
                    }
                    out.close();
                    if (in != null) {
                        in.close();
                    }
                    BitmapFactory.Options original = new BitmapFactory.Options();
                    original.inJustDecodeBounds = true;
                    BitmapFactory.decodeFile(target.getAbsolutePath(), original);
                    BitmapFactory.Options replacement = new BitmapFactory.Options();
                    replacement.inJustDecodeBounds = true;
                    BitmapFactory.decodeFile(temp.getAbsolutePath(), replacement);
                    if (replacement.outWidth <= 0 || replacement.outHeight <= 0) {
                        temp.delete();
                        toast("الملف المختار ليس صورة قابلة للقراءة");
                        return;
                    }
                    if (original.outWidth > 0 && (original.outWidth != replacement.outWidth || original.outHeight != replacement.outHeight)) {
                        temp.delete();
                        toast("أبعاد الصورة الجديدة مختلفة. يجب أن تكون " + original.outWidth + "×" + original.outHeight + " بكسل للحفاظ على توافق إطار الإقلاع.");
                        return;
                    }
                    if (backup.exists()) {
                        backup.delete();
                    }
                    if (target.exists() && !target.renameTo(backup)) {
                        temp.delete();
                        toast("تعذر حفظ نسخة من الصورة الأصلية");
                    } else {
                        if (!temp.renameTo(target)) {
                            if (backup.exists()) {
                                backup.renameTo(target);
                            }
                            temp.delete();
                            toast("تعذر اعتماد الصورة الجديدة؛ تمت محاولة استعادة الأصل");
                            return;
                        }
                        backup.delete();
                        toast("تم استبدال " + this.pendingName + " داخل مجلد المشروع");
                        renderProject();
                    }
                } finally {
                    try {
                        out.close();
                    } catch (Throwable th) {
                        th.addSuppressed(th);
                    }
                }
            } finally {
                if (in != null) {
                    try {
                        in.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
            }
        } catch (Exception e2) {
            temp.delete();
            toast("فشل استيراد الصورة: " + e2.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void repack() {
        if (this.busy) {
            return;
        }
        if (!LogoBin.isProject(this.project)) {
            toast("فك الملف أولاً");
            return;
        }
        File output = new File(this.source.getParentFile(), base(this.source.getName()) + "_edited.bin");
        if (output.exists()) {
            output = new File(this.source.getParentFile(), base(this.source.getName()) + "_edited_" + System.currentTimeMillis() + ".bin");
        }
        final File target = output;
        new AlertDialog.Builder(this).setTitle("إعادة تجميع logo.bin").setMessage("سيُنشأ ملف جديد من الصور المعدّلة والبيانات الخام المحفوظة.\n\n" + target.getAbsolutePath() + "\n\nتأكد من أن أبعاد الصور وتنسيق الألوان متوافقان مع جهازك.").setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("إعادة التجميع", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda13
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LogoBinActivity.this.m248lambda$repack$10$commimaxaiLogoBinActivity(target, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$repack$10$com-mimax-ai-LogoBinActivity, reason: not valid java name */
    /* synthetic */ void m248lambda$repack$10$commimaxaiLogoBinActivity(final File target, DialogInterface d, int w) {
        this.busy = true;
        this.status.setText("جارٍ إعادة التجميع والتحقق…");
        new Thread(new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.m250lambda$repack$9$commimaxaiLogoBinActivity(target);
            }
        }, "LogoBinRepack").start();
    }

    /* renamed from: lambda$repack$9$com-mimax-ai-LogoBinActivity, reason: not valid java name */
    /* synthetic */ void m250lambda$repack$9$commimaxaiLogoBinActivity(File target) {
        String msg;
        try {
            LogoBin.repack(this.project, target);
            LogoBin.inspect(target);
            msg = "نجحت إعادة التجميع والتحقق من الترويسة. الناتج: " + target.getAbsolutePath();
        } catch (Exception e) {
            msg = "فشلت إعادة التجميع: " + e.getMessage();
        }
        final String result = msg;
        runOnUiThread(new Runnable() { // from class: com.mimax.ai.LogoBinActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinActivity.this.m249lambda$repack$8$commimaxaiLogoBinActivity(result);
            }
        });
    }

    /* renamed from: lambda$repack$8$com-mimax-ai-LogoBinActivity, reason: not valid java name */
    /* synthetic */ void m249lambda$repack$8$commimaxaiLogoBinActivity(String result) {
        this.busy = false;
        this.status.setText(result);
        toast(result);
    }
}
