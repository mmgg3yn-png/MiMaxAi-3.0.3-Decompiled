package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public class ExtensionManagerActivity extends Activity {
    private static final int PICK_MT1 = 810;
    private LinearLayout list;
    private File root;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        this.root = new File(getFilesDir(), "extensions");
        if (!this.root.exists()) {
            this.root.mkdirs();
        }
        Theme th = Theme.get(Store.theme());
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(1);
        page.setPadding(dp(14), dp(10), dp(14), dp(14));
        page.setBackgroundColor(th.base);
        TextView title = new TextView(this);
        title.setText("إدارة الإضافات .mt1");
        title.setTextColor(th.tx);
        title.setTextSize(21.0f);
        page.addView(title);
        TextView info = new TextView(this);
        info.setText("إضافات .mt1 قابلة للتثبيت والتحديث دون إعادة بناء التطبيق. شغّل الإضافة وامنحها الصلاحيات المطلوبة من شاشة الصلاحيات.");
        info.setTextColor(th.mut);
        info.setTextSize(13.0f);
        page.addView(info);
        Button recovery = new Button(this);
        recovery.setText("وضع الصيانة والإنقاذ");
        recovery.setAllCaps(false);
        page.addView(recovery, new LinearLayout.LayoutParams(-1, dp(44)));
        recovery.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionManagerActivity.this.m116lambda$onCreate$0$commimaxaiExtensionManagerActivity(view);
            }
        });
        Button developer = new Button(this);
        developer.setText("أدوات مطوري الإضافات");
        developer.setAllCaps(false);
        page.addView(developer, new LinearLayout.LayoutParams(-1, dp(44)));
        developer.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionManagerActivity.this.m117lambda$onCreate$1$commimaxaiExtensionManagerActivity(view);
            }
        });
        Button store = new Button(this);
        store.setText("متجر الإضافات");
        store.setAllCaps(false);
        page.addView(store, new LinearLayout.LayoutParams(-1, dp(44)));
        store.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionManagerActivity.this.m118lambda$onCreate$2$commimaxaiExtensionManagerActivity(view);
            }
        });
        Button install = new Button(this);
        install.setText("استيراد إضافة .mt1");
        install.setAllCaps(false);
        page.addView(install, new LinearLayout.LayoutParams(-1, dp(48)));
        install.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionManagerActivity.this.m119lambda$onCreate$3$commimaxaiExtensionManagerActivity(view);
            }
        });
        ScrollView scroll = new ScrollView(this);
        this.list = new LinearLayout(this);
        this.list.setOrientation(1);
        scroll.addView(this.list);
        page.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        Button back = new Button(this);
        back.setText("العودة");
        back.setAllCaps(false);
        page.addView(back, new LinearLayout.LayoutParams(-1, dp(44)));
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionManagerActivity.this.m120lambda$onCreate$4$commimaxaiExtensionManagerActivity(view);
            }
        });
        setContentView(page);
        render();
        String downloaded = getIntent().getStringExtra("store_file_path");
        if (downloaded != null && !downloaded.isEmpty()) {
            getIntent().removeExtra("store_file_path");
            try {
                install(Uri.fromFile(new File(downloaded)));
                render();
            } catch (Exception e) {
                toast("رفضت الإضافة: " + e.getMessage());
            }
        }
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m116lambda$onCreate$0$commimaxaiExtensionManagerActivity(View v) {
        startActivity(new Intent(this, (Class<?>) ExtensionRecoveryActivity.class));
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m117lambda$onCreate$1$commimaxaiExtensionManagerActivity(View v) {
        startActivity(new Intent(this, (Class<?>) ExtensionDeveloperActivity.class));
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m118lambda$onCreate$2$commimaxaiExtensionManagerActivity(View v) {
        startActivity(new Intent(this, (Class<?>) ExtensionStoreActivity.class));
    }

    /* renamed from: lambda$onCreate$3$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m119lambda$onCreate$3$commimaxaiExtensionManagerActivity(View v) {
        pick();
    }

    /* renamed from: lambda$onCreate$4$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m120lambda$onCreate$4$commimaxaiExtensionManagerActivity(View v) {
        finish();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        if (!isFinishing() && !ExtensionState.recoveryId(this).isEmpty()) {
            startActivity(new Intent(this, (Class<?>) ExtensionRecoveryActivity.class));
            finish();
        }
    }

    private void pick() {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.setType("*/*");
        i.addCategory("android.intent.category.OPENABLE");
        try {
            startActivityForResult(i, PICK_MT1);
        } catch (Exception e) {
            toast("تعذر فتح منتقي الملفات");
        }
    }

    @Override // android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != PICK_MT1 || resultCode != -1 || data == null || data.getData() == null) {
            return;
        }
        try {
            install(data.getData());
        } catch (Exception e) {
            toast("رفضت الإضافة: " + (e.getMessage() == null ? e.toString() : e.getMessage()));
        }
        render();
    }

    private void install(Uri uri) throws Exception {
        String str;
        InputStream raw;
        File stage = new File(getCacheDir(), "mt1-stage-" + System.currentTimeMillis());
        if (!stage.mkdirs()) {
            throw new Exception("تعذر إنشاء مجلد مؤقت.");
        }
        byte[] buffer = new byte[8192];
        InputStream raw2 = getContentResolver().openInputStream(uri);
        if (raw2 == null) {
            throw new Exception("تعذر قراءة الملف.");
        }
        ZipInputStream zip = new ZipInputStream(raw2);
        int count = 0;
        long total = 0;
        JSONObject manifest = null;
        while (true) {
            try {
                ZipEntry entry = zip.getNextEntry();
                if (entry == null) {
                    zip.close();
                    if (manifest == null) {
                        throw new Exception("ملف manifest.json غير موجود.");
                    }
                    String str2 = "";
                    String id = manifest.optString("id", "");
                    String name = manifest.optString("name", "");
                    String version = manifest.optString("version", "");
                    if (!id.matches("[A-Za-z0-9._-]{2,64}")) {
                        throw new Exception("معرّف الإضافة غير صالح.");
                    }
                    if (name.trim().isEmpty() || version.trim().isEmpty()) {
                        throw new Exception("الاسم والإصدار مطلوبان.");
                    }
                    String runtime = manifest.optString("runtime", "declarative");
                    if (!"declarative".equals(runtime) && !"javascript".equals(runtime)) {
                        throw new Exception("نوع الإضافة غير مدعوم. استخدم declarative أو javascript.");
                    }
                    if ("javascript".equals(runtime)) {
                        JSONObject action = manifest.optJSONObject("action");
                        if (action == null || !"javascript".equals(action.optString("handler", ""))) {
                            throw new Exception("إضافة JavaScript تحتاج action.handler=javascript.");
                        }
                        File script = new File(stage, "main.js");
                        if (!script.isFile() || script.length() == 0 || script.length() > 524288) {
                            throw new Exception("ملف main.js غير موجود أو حجمه غير صالح.");
                        }
                    }
                    JSONArray dependencies = manifest.optJSONArray("dependencies");
                    if (dependencies != null) {
                        int i = 0;
                        while (i < dependencies.length()) {
                            String dependency = dependencies.optString(i, str2);
                            if (dependency.isEmpty()) {
                                str = str2;
                            } else {
                                str = str2;
                                if (!new File(this.root, dependency).isDirectory()) {
                                    throw new Exception("اعتمادية ناقصة: " + dependency);
                                }
                            }
                            i++;
                            str2 = str;
                            buffer = buffer;
                        }
                    }
                    int minVersion = manifest.optInt("min_app_version", 30);
                    int maxSdk = manifest.optInt("max_android_sdk", 1000);
                    if (minVersion > 33) {
                        throw new Exception("هذه الإضافة تتطلب إصدار تطبيق أحدث.");
                    }
                    if (Build.VERSION.SDK_INT > maxSdk) {
                        throw new Exception("الإضافة غير متوافقة مع إصدار Android الحالي.");
                    }
                    File target = new File(this.root, id);
                    File backup = null;
                    if (target.exists()) {
                        File backups = new File(getFilesDir(), "extension_backups/" + id);
                        if (!backups.exists() && !backups.mkdirs()) {
                            throw new Exception("تعذر إنشاء مجلد النسخ الاحتياطية.");
                        }
                        backup = new File(backups, "backup-" + System.currentTimeMillis());
                        if (!target.renameTo(backup)) {
                            throw new Exception("تعذر حفظ النسخة السابقة؛ أُلغي التحديث لحماية الإضافة.");
                        }
                    }
                    if (stage.renameTo(target)) {
                        ExtensionState.setEnabled(this, id, true);
                        ExtensionState.appendLog(this, id, "تم تثبيت/تحديث الإصدار " + version);
                        toast("تم تثبيت " + name + " (" + version + ") مع الاحتفاظ بالنسخة السابقة إن وجدت.");
                        return;
                    } else {
                        if (backup != null && backup.exists() && !backup.renameTo(target)) {
                            throw new Exception("فشل التثبيت وتعذرت استعادة النسخة السابقة؛ النسخة محفوظة في " + backup.getAbsolutePath());
                        }
                        throw new Exception("تعذر تثبيت الإضافة؛ تمت استعادة النسخة السابقة إن وجدت.");
                    }
                }
                count++;
                if (count > 300) {
                    throw new Exception("الإضافة تحتوي على عناصر كثيرة.");
                }
                try {
                    String name2 = entry.getName().replace('\\', '/');
                    if (name2.startsWith("/") || name2.contains("../") || name2.equals("..") || name2.contains(":")) {
                        break;
                    }
                    File out = new File(stage, name2);
                    String base = stage.getCanonicalPath();
                    String full = out.getCanonicalPath();
                    long total2 = total;
                    try {
                        if (!full.startsWith(base + File.separator)) {
                            try {
                                if (!full.equals(base)) {
                                    throw new Exception("مسار خارج الحزمة.");
                                }
                            } catch (Throwable th) {
                                th = th;
                                zip.close();
                                throw th;
                            }
                        }
                        if (entry.isDirectory()) {
                            out.mkdirs();
                            raw = raw2;
                            total = total2;
                        } else {
                            File parent = out.getParentFile();
                            if (parent != null) {
                                parent.mkdirs();
                            }
                            FileOutputStream fos = new FileOutputStream(out);
                            while (true) {
                                int n = zip.read(buffer);
                                File parent2 = parent;
                                if (n != -1) {
                                    InputStream raw3 = raw2;
                                    total2 += n;
                                    if (total2 > 20971520) {
                                        fos.close();
                                        throw new Exception("حجم الإضافة يتجاوز 20MB.");
                                    }
                                    try {
                                        fos.write(buffer, 0, n);
                                        raw2 = raw3;
                                        parent = parent2;
                                    } catch (Throwable th2) {
                                        th = th2;
                                        zip.close();
                                        throw th;
                                    }
                                } else {
                                    raw = raw2;
                                    fos.close();
                                    if ("manifest.json".equals(name2)) {
                                        byte[] bytes = readFile(out, 131072);
                                        manifest = new JSONObject(new String(bytes, "UTF-8"));
                                        total = total2;
                                    } else {
                                        total = total2;
                                    }
                                }
                            }
                        }
                    } catch (Throwable th3) {
                        th = th3;
                    }
                    try {
                        zip.closeEntry();
                        raw2 = raw;
                    } catch (Throwable th4) {
                        th = th4;
                        zip.close();
                        throw th;
                    }
                } catch (Throwable th5) {
                    th = th5;
                }
            } catch (Throwable th6) {
                th = th6;
            }
        }
        throw new Exception("مسار غير آمن داخل الإضافة.");
    }

    private byte[] readFile(File f, int max) throws Exception {
        int n;
        if (f.length() > max) {
            throw new Exception("manifest أكبر من الحد.");
        }
        FileInputStream in = new FileInputStream(f);
        byte[] b = new byte[(int) f.length()];
        int off = 0;
        while (off < b.length && (n = in.read(b, off, b.length - off)) > 0) {
            off += n;
        }
        in.close();
        return b;
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    private void render() {
        File[] dirs;
        final JSONObject m;
        LinearLayout card;
        final String extensionId;
        Button permissions;
        this.list.removeAllViews();
        File[] dirs2 = this.root.listFiles();
        boolean z = false;
        if (dirs2 != null && dirs2.length != 0) {
            int length = dirs2.length;
            int i = 0;
            while (i < length) {
                final File dir = dirs2[i];
                if (dir.isDirectory()) {
                    File mf = new File(dir, "manifest.json");
                    try {
                        m = new JSONObject(new String(readFile(mf, 131072), "UTF-8"));
                        card = new LinearLayout(this);
                        card.setOrientation(1);
                        card.setPadding(dp(12), dp(10), dp(12), dp(10));
                        card.setBackgroundColor(Theme.get(Store.theme()).surface);
                        extensionId = m.optString("id", dir.getName());
                        boolean enabled = ExtensionState.enabled(this, extensionId);
                        TextView label = new TextView(this);
                        label.setText(m.optString("name", dir.getName()) + "  •  " + m.optString("version", "") + (enabled ? "  •  مفعلة" : "  •  معطلة"));
                        label.setTextSize(16.0f);
                        label.setTextColor(Theme.get(Store.theme()).tx);
                        card.addView(label);
                        TextView desc = new TextView(this);
                        desc.setText(m.optString("description", "بدون وصف"));
                        desc.setTextColor(Theme.get(Store.theme()).mut);
                        card.addView(desc);
                        Button toggle = new Button(this);
                        toggle.setText(enabled ? "تعطيل الإضافة" : "إعادة تفعيل الإضافة");
                        toggle.setAllCaps(z);
                        card.addView(toggle);
                        toggle.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda13
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                ExtensionManagerActivity.this.m122lambda$render$5$commimaxaiExtensionManagerActivity(extensionId, view);
                            }
                        });
                        Button action = new Button(this);
                        action.setText("تشغيل الإضافة");
                        action.setAllCaps(z);
                        action.setEnabled(enabled);
                        card.addView(action);
                        action.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda1
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                ExtensionManagerActivity.this.m123lambda$render$6$commimaxaiExtensionManagerActivity(m, view);
                            }
                        });
                        Button rollback = new Button(this);
                        rollback.setText("استعادة الإصدار السابق");
                        rollback.setAllCaps(false);
                        card.addView(rollback);
                        rollback.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda2
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                ExtensionManagerActivity.this.m124lambda$render$7$commimaxaiExtensionManagerActivity(extensionId, dir, view);
                            }
                        });
                        permissions = new Button(this);
                        dirs = dirs2;
                    } catch (Exception e) {
                        dirs = dirs2;
                    }
                    try {
                        permissions.setText("الصلاحيات وسجل الأخطاء");
                        permissions.setAllCaps(false);
                        card.addView(permissions);
                        permissions.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda3
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                ExtensionManagerActivity.this.m125lambda$render$8$commimaxaiExtensionManagerActivity(extensionId, m, view);
                            }
                        });
                        Button remove = new Button(this);
                        remove.setText("إزالة الإضافة");
                        remove.setAllCaps(false);
                        card.addView(remove);
                        remove.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda4
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                ExtensionManagerActivity.this.m121lambda$render$10$commimaxaiExtensionManagerActivity(m, extensionId, dir, view);
                            }
                        });
                        addCard(card);
                    } catch (Exception e2) {
                        TextView bad = new TextView(this);
                        bad.setText("إضافة غير صالحة: " + dir.getName());
                        bad.setTextColor(-43691);
                        this.list.addView(bad);
                        i++;
                        dirs2 = dirs;
                        z = false;
                    }
                } else {
                    dirs = dirs2;
                }
                i++;
                dirs2 = dirs;
                z = false;
            }
            return;
        }
        TextView empty = new TextView(this);
        empty.setText("لا توجد إضافات مستوردة حالياً.");
        empty.setTextSize(14.0f);
        empty.setPadding(0, dp(8), 0, dp(8));
        this.list.addView(empty);
    }

    /* renamed from: lambda$render$5$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m122lambda$render$5$commimaxaiExtensionManagerActivity(String extensionId, View v) {
        ExtensionState.setEnabled(this, extensionId, !ExtensionState.enabled(this, extensionId));
        ExtensionState.appendLog(this, extensionId, ExtensionState.enabled(this, extensionId) ? "تم تفعيل الإضافة" : "تم تعطيل الإضافة");
        render();
    }

    /* renamed from: lambda$render$6$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m123lambda$render$6$commimaxaiExtensionManagerActivity(JSONObject m, View v) {
        ExtensionRuntime.run(this, m, null);
    }

    /* renamed from: lambda$render$7$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m124lambda$render$7$commimaxaiExtensionManagerActivity(String extensionId, File dir, View v) {
        restoreBackup(extensionId, dir);
    }

    /* renamed from: lambda$render$8$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m125lambda$render$8$commimaxaiExtensionManagerActivity(String extensionId, JSONObject m, View v) {
        showPermissionsAndLogs(extensionId, m);
    }

    /* renamed from: lambda$render$10$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m121lambda$render$10$commimaxaiExtensionManagerActivity(JSONObject m, final String extensionId, final File dir, View v) {
        new AlertDialog.Builder(this).setTitle("حذف الإضافة").setMessage("هل تريد حذف " + m.optString("name", extensionId) + "؟").setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("حذف", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ExtensionManagerActivity.this.m126lambda$render$9$commimaxaiExtensionManagerActivity(dir, extensionId, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$render$9$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m126lambda$render$9$commimaxaiExtensionManagerActivity(File dir, String extensionId, DialogInterface dialog, int which) {
        if (!deleteTree(dir)) {
            toast("تعذرت إزالة بعض الملفات");
            return;
        }
        ExtensionState.appendLog(this, extensionId, "تم حذف الإضافة");
        toast("تمت إزالة الإضافة");
        render();
    }

    private void restoreBackup(String id, File target) {
        File backups = new File(getFilesDir(), "extension_backups/" + id);
        File[] versions = backups.listFiles();
        File latest = null;
        if (versions != null) {
            for (File candidate : versions) {
                if (candidate.isDirectory() && (latest == null || candidate.lastModified() > latest.lastModified())) {
                    latest = candidate;
                }
            }
        }
        if (latest == null) {
            toast("لا توجد نسخة سابقة.");
            return;
        }
        File current = new File(getCacheDir(), "extension-current-" + id);
        if (target.exists() && !target.renameTo(current)) {
            toast("تعذر حفظ الإصدار الحالي.");
            return;
        }
        if (!latest.renameTo(target)) {
            if (current.exists()) {
                current.renameTo(target);
            }
            toast("فشلت الاستعادة؛ تم الاحتفاظ بالإصدار الحالي.");
        } else {
            ExtensionState.setEnabled(this, id, true);
            ExtensionState.appendLog(this, id, "تمت استعادة نسخة سابقة.");
            toast("تمت استعادة النسخة السابقة.");
            render();
        }
    }

    private void showPermissionsAndLogs(final String id, JSONObject manifest) {
        JSONArray requested = manifest.optJSONArray("permissions");
        ArrayList<String> labels = new ArrayList<>();
        final ArrayList<String> keys = new ArrayList<>();
        if (requested != null) {
            for (int i = 0; i < requested.length(); i++) {
                String key = requested.optString(i, "");
                if (!key.isEmpty()) {
                    keys.add(key);
                    labels.add(key + (ExtensionState.permissionGranted(this, id, key) ? " (مسموح)" : " (غير مسموح)"));
                }
            }
        }
        String[] items = (String[]) labels.toArray(new String[0]);
        boolean[] checked = new boolean[keys.size()];
        for (int i2 = 0; i2 < keys.size(); i2++) {
            checked[i2] = ExtensionState.permissionGranted(this, id, keys.get(i2));
        }
        new AlertDialog.Builder(this).setTitle("صلاحيات " + id).setMultiChoiceItems(items, checked, new DialogInterface.OnMultiChoiceClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(DialogInterface dialogInterface, int i3, boolean z) {
                ExtensionManagerActivity.this.m127xd4239035(id, keys, dialogInterface, i3, z);
            }
        }).setPositiveButton("حفظ", (DialogInterface.OnClickListener) null).setNeutralButton("سجل الأخطاء", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda12
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                ExtensionManagerActivity.this.m128x9d248776(id, dialogInterface, i3);
            }
        }).setNegativeButton("إغلاق", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$showPermissionsAndLogs$11$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m127xd4239035(String id, ArrayList keys, DialogInterface d, int which, boolean value) {
        ExtensionState.setPermission(this, id, (String) keys.get(which), value);
    }

    /* renamed from: lambda$showPermissionsAndLogs$12$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m128x9d248776(String id, DialogInterface d, int w) {
        new AlertDialog.Builder(this).setTitle("سجل " + id).setMessage(ExtensionState.readLog(this, id)).setPositiveButton("إغلاق", (DialogInterface.OnClickListener) null).show();
    }

    private void addBuiltinExtractor() {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(1);
        card.setPadding(dp(12), dp(10), dp(12), dp(10));
        card.setBackgroundColor(Theme.get(Store.theme()).surface);
        TextView label = new TextView(this);
        label.setText("Logo.bin Extractor  •  1.0.0");
        label.setTextSize(16.0f);
        label.setTextColor(Theme.get(Store.theme()).tx);
        card.addView(label);
        TextView desc = new TextView(this);
        desc.setText("إضافة مدمجة: استخراج صور MediaTek logo.bin إلى PNG أو RGBA وتصديرها كملف ZIP. قراءة فقط.");
        desc.setTextColor(Theme.get(Store.theme()).mut);
        card.addView(desc);
        Button open = new Button(this);
        open.setText("فتح الإضافة");
        open.setAllCaps(false);
        card.addView(open);
        open.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionManagerActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionManagerActivity.this.m115x1a93b38e(view);
            }
        });
        addCard(card);
    }

    /* renamed from: lambda$addBuiltinExtractor$13$com-mimax-ai-ExtensionManagerActivity, reason: not valid java name */
    /* synthetic */ void m115x1a93b38e(View v) {
        startActivity(new Intent(this, (Class<?>) LogoBinExtractorActivity.class));
    }

    private void addCard(LinearLayout card) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
        p.topMargin = dp(8);
        this.list.addView(card, p);
    }

    private boolean deleteTree(File f) {
        File[] children;
        if (f.isDirectory() && (children = f.listFiles()) != null) {
            for (File child : children) {
                if (!deleteTree(child)) {
                    return false;
                }
            }
        }
        return !f.exists() || f.delete();
    }

    private void toast(String s) {
        Toast.makeText(this, s, 1).show();
    }
}
