package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Iterator;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public class ThemeStudioActivity extends Activity {
    private static final int EXPORT_THEME = 941;
    private static final int IMPORT_THEME = 940;
    private LinearLayout list;
    private File pendingExport;
    private TextView status;
    private File themesDir;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    private void toast(String s) {
        Toast.makeText(this, s, 1).show();
    }

    private TextView text(String s, int size, int color) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(size);
        t.setTextColor(color);
        t.setPadding(dp(4), dp(5), dp(4), dp(5));
        return t;
    }

    private Button button(String s, final Runnable r) {
        Button b = new Button(this);
        b.setText(s);
        b.setAllCaps(false);
        b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                r.run();
            }
        });
        return b;
    }

    @Override // android.app.Activity
    public void onCreate(Bundle b) {
        super.onCreate(b);
        Store.init(this);
        this.themesDir = new File(getFilesDir(), "themes");
        this.themesDir.mkdirs();
        getWindow().setStatusBarColor(-15261395);
        getWindow().setNavigationBarColor(-15261395);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setPadding(dp(12), dp(8), dp(12), dp(8));
        root.setBackgroundColor(-854793);
        TextView title = text("Mi_Max Theme Studio • .mt_1", 20, -15261395);
        title.setTypeface(null, 1);
        root.addView(title);
        root.addView(text("حزم الثيمات مستقلة عن إضافات .mt1. يمكن استيرادها ومعاينتها وتطبيقها وتصديرها.", 13, -11312525));
        root.addView(button("استيراد ثيم .mt_1", new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                ThemeStudioActivity.this.pickImport();
            }
        }));
        root.addView(button("إنشاء ثيم بالذكاء الاصطناعي", new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ThemeStudioActivity.this.createAi();
            }
        }));
        this.status = text("جاهز", 12, -11312525);
        root.addView(this.status);
        ScrollView sc = new ScrollView(this);
        this.list = new LinearLayout(this);
        this.list.setOrientation(1);
        sc.addView(this.list);
        root.addView(sc, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        root.addView(button("العودة", new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                ThemeStudioActivity.this.finish();
            }
        }));
        setContentView(root);
        AppPalette.apply(this, root);
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickImport() {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.setType("*/*");
        i.addCategory("android.intent.category.OPENABLE");
        try {
            startActivityForResult(i, IMPORT_THEME);
        } catch (Exception e) {
            toast("تعذر فتح مدير الملفات");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createAi() {
        final EditText prompt = new EditText(this);
        prompt.setMinLines(3);
        prompt.setGravity(8388659);
        prompt.setHint("صف الثيم: مثلاً زجاج داكن أزرق...");
        new AlertDialog.Builder(this).setTitle("إنشاء ثيم .mt_1").setView(prompt).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("إنشاء", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ThemeStudioActivity.this.m389lambda$createAi$1$commimaxaiThemeStudioActivity(prompt, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$createAi$1$com-mimax-ai-ThemeStudioActivity, reason: not valid java name */
    /* synthetic */ void m389lambda$createAi$1$commimaxaiThemeStudioActivity(EditText prompt, DialogInterface d, int w) {
        generate(prompt.getText().toString().trim());
    }

    private void generate(final String description) {
        if (description.isEmpty()) {
            toast("اكتب وصف الثيم");
        } else if (Store.key().isEmpty()) {
            toast("مفتاح OpenRouter غير متاح");
        } else {
            this.status.setText("يتم تصميم الثيم...");
            new Thread(new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    ThemeStudioActivity.this.m392lambda$generate$4$commimaxaiThemeStudioActivity(description);
                }
            }).start();
        }
    }

    /* renamed from: lambda$generate$4$com-mimax-ai-ThemeStudioActivity, reason: not valid java name */
    /* synthetic */ void m392lambda$generate$4$commimaxaiThemeStudioActivity(String description) {
        try {
            JSONArray messages = new JSONArray();
            JSONObject sys = new JSONObject();
            sys.put("role", "system");
            sys.put("content", "صمم لوحة ألوان لتطبيق Android. أعد JSON فقط بهذا الشكل {\"name\":\"Theme\",\"description\":\"...\",\"colors\":{\"base\":\"#AARRGGBB\",\"surface\":\"#AARRGGBB\",\"surface2\":\"#AARRGGBB\",\"line\":\"#AARRGGBB\",\"tx\":\"#AARRGGBB\",\"mut\":\"#AARRGGBB\",\"ac\":\"#AARRGGBB\",\"er\":\"#AARRGGBB\",\"b0\":\"#AARRGGBB\",\"b1\":\"#AARRGGBB\",\"b2\":\"#AARRGGBB\",\"b3\":\"#AARRGGBB\"}}. كل لون 8 خانات hex بعد #. لا Markdown.");
            messages.put(sys);
            JSONObject user = new JSONObject();
            user.put("role", "user");
            user.put("content", description);
            messages.put(user);
            String answer = Api.chat(Store.key(), Models.resolve(Store.model()), messages, 0.25d, false, null, null);
            final JSONObject spec = parse(answer);
            makeTheme(spec);
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ThemeStudioActivity.this.m390lambda$generate$2$commimaxaiThemeStudioActivity(spec);
                }
            });
        } catch (Exception e) {
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    ThemeStudioActivity.this.m391lambda$generate$3$commimaxaiThemeStudioActivity(e);
                }
            });
        }
    }

    /* renamed from: lambda$generate$2$com-mimax-ai-ThemeStudioActivity, reason: not valid java name */
    /* synthetic */ void m390lambda$generate$2$commimaxaiThemeStudioActivity(JSONObject spec) {
        this.status.setText("تم إنشاء " + spec.optString("name") + " بصيغة .mt_1");
        refresh();
        toast("تم حفظ الثيم");
    }

    /* renamed from: lambda$generate$3$com-mimax-ai-ThemeStudioActivity, reason: not valid java name */
    /* synthetic */ void m391lambda$generate$3$commimaxaiThemeStudioActivity(Exception e) {
        this.status.setText("فشل إنشاء الثيم: " + e.getMessage());
    }

    private JSONObject parse(String raw) throws Exception {
        int a = raw.indexOf(123);
        int b = raw.lastIndexOf(125);
        if (a < 0 || b <= a) {
            throw new Exception("لم يصل JSON صالح");
        }
        JSONObject o = new JSONObject(raw.substring(a, b + 1));
        JSONObject colors = o.optJSONObject("colors");
        if (colors == null) {
            throw new Exception("الألوان غير موجودة");
        }
        validateColors(colors);
        return o;
    }

    private void validateColors(JSONObject c) throws Exception {
        String[] keys = {"base", "surface", "surface2", "line", "tx", "mut", "ac", "er", "b0", "b1", "b2", "b3"};
        for (String k : keys) {
            if (!c.optString(k, "").matches("#[0-9a-fA-F]{8}")) {
                throw new Exception("لون غير صالح: " + k);
            }
        }
    }

    private File makeTheme(JSONObject spec) throws Exception {
        String name = spec.optString("name", "Custom Theme");
        String id = name.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9_-]", "_");
        if (id.length() < 2) {
            id = "theme_" + Long.toString(System.currentTimeMillis(), 36);
        }
        JSONObject manifest = new JSONObject();
        manifest.put("format", "MiMaxTheme");
        manifest.put("formatVersion", 1);
        manifest.put("id", id + "_" + Long.toString(System.currentTimeMillis(), 36));
        manifest.put("name", name);
        manifest.put("description", spec.optString("description", ""));
        manifest.put("colors", spec.getJSONObject("colors"));
        File out = new File(this.themesDir, manifest.optString("id") + ".mt_1");
        ZipOutputStream z = new ZipOutputStream(new FileOutputStream(out));
        try {
            put(z, "theme.json", manifest.toString(2));
            put(z, "README.txt", "Mi_Max Ai Theme Package (.mt_1)\nFormat version 1\n");
            z.close();
            return out;
        } catch (Throwable th) {
            try {
                z.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:49:0x0115, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x0116, code lost:
    
        r3 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:0x00e5, code lost:
    
        throw new java.lang.Exception("حجم الثيم أكبر من 1MB");
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x00e6, code lost:
    
        r3 = r6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x00e7, code lost:
    
        r0.close();
        r0.closeEntry();
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x00ed, code lost:
    
        r6 = r3;
        r3 = r16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x00a3, code lost:
    
        throw new java.lang.Exception("ملف غير معروف داخل الثيم: " + r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:92:0x0123, code lost:
    
        throw new java.lang.Exception("مسار غير آمن");
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void importTheme(android.net.Uri r18) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 567
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.ThemeStudioActivity.importTheme(android.net.Uri):void");
    }

    private void refresh() {
        this.list.removeAllViews();
        File[] files = this.themesDir.listFiles();
        int n = 0;
        if (files != null) {
            for (final File f : files) {
                if (f.isFile() && f.getName().endsWith(".mt_1")) {
                    n++;
                    try {
                        final JSONObject m = readManifest(f);
                        String name = m.optString("name", f.getName());
                        LinearLayout card = new LinearLayout(this);
                        card.setOrientation(1);
                        card.setPadding(dp(10), dp(8), dp(10), dp(8));
                        card.setBackgroundColor(-1);
                        TextView t = text(name + " • .mt_1", 16, -15261395);
                        t.setTypeface(null, 1);
                        card.addView(t);
                        card.addView(text(m.optString("description", "ثيم مستورد"), 12, -10193781));
                        card.addView(button("معاينة الألوان", new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda8
                            @Override // java.lang.Runnable
                            public final void run() {
                                ThemeStudioActivity.this.m393lambda$refresh$5$commimaxaiThemeStudioActivity(m);
                            }
                        }));
                        card.addView(button("تطبيق الثيم", new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda9
                            @Override // java.lang.Runnable
                            public final void run() {
                                ThemeStudioActivity.this.m394lambda$refresh$6$commimaxaiThemeStudioActivity(m);
                            }
                        }));
                        card.addView(button("تصدير .mt_1", new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda10
                            @Override // java.lang.Runnable
                            public final void run() {
                                ThemeStudioActivity.this.m395lambda$refresh$7$commimaxaiThemeStudioActivity(f);
                            }
                        }));
                        card.addView(button("حذف", new Runnable() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda11
                            @Override // java.lang.Runnable
                            public final void run() {
                                ThemeStudioActivity.this.m397lambda$refresh$9$commimaxaiThemeStudioActivity(f);
                            }
                        }));
                        this.list.addView(card);
                    } catch (Exception e) {
                        this.list.addView(text("ثيم تالف: " + f.getName(), 13, -4645860));
                    }
                }
            }
        }
        if (n == 0) {
            this.list.addView(text("لا توجد ثيمات مستوردة بعد.", 13, -10193781));
        }
    }

    /* renamed from: lambda$refresh$8$com-mimax-ai-ThemeStudioActivity, reason: not valid java name */
    /* synthetic */ void m396lambda$refresh$8$commimaxaiThemeStudioActivity(File f, DialogInterface d, int w) {
        f.delete();
        refresh();
    }

    /* renamed from: lambda$refresh$9$com-mimax-ai-ThemeStudioActivity, reason: not valid java name */
    /* synthetic */ void m397lambda$refresh$9$commimaxaiThemeStudioActivity(final File f) {
        new AlertDialog.Builder(this).setMessage("حذف الثيم؟").setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("حذف", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ThemeStudioActivity$$ExternalSyntheticLambda7
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ThemeStudioActivity.this.m396lambda$refresh$8$commimaxaiThemeStudioActivity(f, dialogInterface, i);
            }
        }).show();
    }

    private JSONObject readManifest(File archive) throws Exception {
        ZipEntry e;
        ZipInputStream z = new ZipInputStream(new FileInputStream(archive));
        do {
            try {
                e = z.getNextEntry();
                if (e == null) {
                    z.close();
                    throw new Exception("theme.json غير موجود");
                }
            } catch (Throwable th) {
                try {
                    z.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } while (!"theme.json".equals(e.getName()));
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] b = new byte[2048];
        while (true) {
            int n = z.read(b);
            if (n == -1) {
                JSONObject m = new JSONObject(out.toString("UTF-8"));
                if (!"MiMaxTheme".equals(m.optString("format")) || m.optInt("formatVersion") != 1) {
                    throw new Exception("صيغة غير مدعومة");
                }
                validateColors(m.getJSONObject("colors"));
                z.close();
                return m;
            }
            if (out.size() + n > 1048576) {
                throw new Exception("ملف كبير");
            }
            out.write(b, 0, n);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: preview, reason: merged with bridge method [inline-methods] */
    public void m393lambda$refresh$5$commimaxaiThemeStudioActivity(JSONObject m) {
        JSONObject c = m.optJSONObject("colors");
        if (c == null) {
            return;
        }
        StringBuilder b = new StringBuilder(m.optString("name") + "\n");
        Iterator<String> it = c.keys();
        while (it.hasNext()) {
            String k = it.next();
            b.append(k).append("  ").append(c.optString(k)).append("\n");
        }
        new AlertDialog.Builder(this).setTitle("معاينة لوحة الألوان").setMessage(b.toString()).setPositiveButton("إغلاق", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: apply, reason: merged with bridge method [inline-methods] */
    public void m394lambda$refresh$6$commimaxaiThemeStudioActivity(JSONObject m) {
        try {
            JSONObject c = m.getJSONObject("colors");
            String[] keys = {"base", "surface", "surface2", "line", "tx", "mut", "ac", "er", "b0", "b1", "b2", "b3"};
            for (String k : keys) {
                Store.setCc(k, (int) Long.parseLong(c.getString(k).substring(1), 16));
            }
            Store.setFlag("ccOn", true);
            MainActivity.extensionThemeChanged = true;
            toast("تم تطبيق الثيم. ستُحدّث واجهة التطبيق عند العودة.");
            finish();
        } catch (Exception e) {
            toast("تعذر تطبيق الثيم: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: export, reason: merged with bridge method [inline-methods] */
    public void m395lambda$refresh$7$commimaxaiThemeStudioActivity(File f) {
        this.pendingExport = f;
        Intent i = new Intent("android.intent.action.CREATE_DOCUMENT");
        i.addCategory("android.intent.category.OPENABLE");
        i.setType("application/octet-stream");
        i.putExtra("android.intent.extra.TITLE", f.getName());
        try {
            startActivityForResult(i, EXPORT_THEME);
        } catch (Exception e) {
            toast("تعذر فتح حفظ الملفات");
        }
    }

    private void put(ZipOutputStream z, String name, String data) throws Exception {
        z.putNextEntry(new ZipEntry(name));
        z.write(data.getBytes("UTF-8"));
        z.closeEntry();
    }

    private void deleteTree(File f) {
        if (f == null || !f.exists()) {
            return;
        }
        File[] c = f.listFiles();
        if (c != null) {
            for (File x : c) {
                deleteTree(x);
            }
        }
        f.delete();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int rq, int rs, Intent data) {
        super.onActivityResult(rq, rs, data);
        if (rs != -1 || data == null || data.getData() == null) {
            return;
        }
        try {
            if (rq != IMPORT_THEME) {
                if (rq != EXPORT_THEME || this.pendingExport == null) {
                    return;
                }
                InputStream in = new FileInputStream(this.pendingExport);
                try {
                    OutputStream out = getContentResolver().openOutputStream(data.getData());
                    try {
                        byte[] b = new byte[ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES];
                        while (true) {
                            int n = in.read(b);
                            if (n == -1) {
                                break;
                            } else {
                                out.write(b, 0, n);
                            }
                        }
                        if (out != null) {
                            out.close();
                        }
                        in.close();
                        toast("تم تصدير الثيم");
                        return;
                    } finally {
                    }
                } finally {
                }
            }
            importTheme(data.getData());
            refresh();
            toast("تم استيراد الثيم");
        } catch (Exception e) {
            toast("فشلت العملية: " + e.getMessage());
        }
    }
}
