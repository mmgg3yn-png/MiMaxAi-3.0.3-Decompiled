package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.mimax.ai.ExtensionEngine;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.javascript.ES6Iterator;

/* loaded from: classes4.dex */
public class ExtensionActivity extends Activity {
    private static final int PICK_MT1 = 810;
    private static final int SAVE_MT1 = 811;
    private ExtensionEngine engine;
    private LinearLayout list;
    private File pendingExport;
    private EditText request;
    private TextView status;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    private TextView text(String s, int size, int color) {
        TextView v = new TextView(this);
        v.setText(s);
        v.setTextSize(size);
        v.setTextColor(color);
        v.setPadding(dp(4), dp(5), dp(4), dp(5));
        return v;
    }

    private Button button(String s, final Runnable r) {
        Button b = new Button(this);
        b.setText(s);
        b.setAllCaps(false);
        b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                r.run();
            }
        });
        return b;
    }

    private void toast(String s) {
        Toast.makeText(this, s, 1).show();
    }

    @Override // android.app.Activity
    public void onCreate(Bundle b) {
        super.onCreate(b);
        this.engine = new ExtensionEngine(this);
        getWindow().setStatusBarColor(-15261395);
        getWindow().setNavigationBarColor(-15261395);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setPadding(dp(14), dp(8), dp(14), dp(10));
        root.setBackgroundColor(-854793);
        TextView title = text("Mi_Max Extension Control", 21, -15261395);
        title.setTypeface(null, 1);
        root.addView(title);
        root.addView(text("إدارة حزم .mt1 وإنشاء إضافات بالذكاء الاصطناعي. الإصدار الأول يطبق إضافات الثيمات المعلنة فقط؛ دعم تعديل الشاشات والوظائف سيضاف عبر واجهات API موثقة.", 13, -11312525));
        root.addView(button("تثبيت إضافة .mt1", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                ExtensionActivity.this.pickPackage();
            }
        }));
        root.addView(button("إنشاء إضافة بالذكاء الاصطناعي", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                ExtensionActivity.this.createWithAi();
            }
        }));
        root.addView(button("إنشاء شاشة أو أداة بالذكاء الاصطناعي", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                ExtensionActivity.this.createUiWithAi();
            }
        }));
        this.request = new EditText(this);
        this.request.setMinLines(3);
        this.request.setGravity(8388659);
        this.request.setHint("صف الإضافة المطلوبة: مثلاً ثيم زجاجي أزرق داكن مع تباين واضح...");
        this.request.setTextSize(14.0f);
        this.request.setPadding(dp(10), dp(8), dp(10), dp(8));
        root.addView(this.request, new LinearLayout.LayoutParams(-1, -2));
        this.status = text("جاهز. اكتب وصف الإضافة ثم أنشئها.", 13, -13418155);
        root.addView(this.status);
        ScrollView sc = new ScrollView(this);
        this.list = new LinearLayout(this);
        this.list.setOrientation(1);
        sc.addView(this.list);
        root.addView(sc, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        root.addView(button("تحديث القائمة", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                ExtensionActivity.this.refresh();
            }
        }));
        root.addView(button("العودة", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                ExtensionActivity.this.finish();
            }
        }));
        setContentView(root);
        AppPalette.apply(this, root);
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickPackage() {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.setType("*/*");
        i.addCategory("android.intent.category.OPENABLE");
        try {
            startActivityForResult(i, PICK_MT1);
        } catch (Exception e) {
            toast("تعذر فتح الملفات");
        }
    }

    @Override // android.app.Activity
    protected void onActivityResult(int rq, int rs, Intent data) {
        super.onActivityResult(rq, rs, data);
        if (rs != -1 || data == null || data.getData() == null) {
            return;
        }
        Uri uri = data.getData();
        try {
            if (rq == PICK_MT1) {
                ExtensionEngine.Item item = this.engine.install(uri);
                toast("تم تثبيت: " + item.name);
                refresh();
            } else if (rq == SAVE_MT1 && this.pendingExport != null) {
                InputStreamCopy copy = new InputStreamCopy(new FileInputStream(this.pendingExport), getContentResolver().openOutputStream(uri));
                try {
                    copy.copy();
                    copy.close();
                    toast("تم حفظ حزمة .mt1");
                } finally {
                }
            }
        } catch (Exception e) {
            toast("فشلت العملية: " + message(e));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refresh() {
        this.list.removeAllViews();
        List<ExtensionEngine.Item> items = this.engine.list();
        if (items.isEmpty()) {
            this.list.addView(text("لا توجد إضافات مثبتة حالياً.", 14, -10193781));
        }
        for (final ExtensionEngine.Item item : items) {
            LinearLayout card = new LinearLayout(this);
            card.setOrientation(1);
            card.setPadding(dp(10), dp(8), dp(10), dp(8));
            card.setBackgroundColor(-1);
            LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(-1, -2);
            cp.bottomMargin = dp(8);
            card.setLayoutParams(cp);
            TextView name = text(item.name + "  •  " + item.version, 16, -15261395);
            name.setTypeface(null, 1);
            card.addView(name);
            card.addView(text("ID: " + item.id + " | API: " + item.manifest.optInt("apiVersion"), 12, -10193781));
            card.addView(text(item.manifest.optString("description", "إضافة Mi_Max"), 12, -12102295));
            if ("ui".equals(item.manifest.optString("type", ""))) {
                card.addView(button("فتح شاشة الإضافة", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        ExtensionActivity.this.m107lambda$refresh$1$commimaxaiExtensionActivity(item);
                    }
                }));
            }
            card.addView(button(item.enabled ? "تعطيل الإضافة" : "تفعيل الإضافة", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m108lambda$refresh$2$commimaxaiExtensionActivity(item);
                }
            }));
            card.addView(button("تصدير نسخة .mt1", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m109lambda$refresh$3$commimaxaiExtensionActivity(item);
                }
            }));
            card.addView(button("حذف الإضافة", new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m111lambda$refresh$5$commimaxaiExtensionActivity(item);
                }
            }));
            this.list.addView(card);
        }
    }

    /* renamed from: lambda$refresh$1$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m107lambda$refresh$1$commimaxaiExtensionActivity(ExtensionEngine.Item item) {
        Intent open = new Intent(this, (Class<?>) ExtensionScreenActivity.class);
        open.putExtra("extension_id", item.id);
        startActivity(open);
    }

    /* renamed from: lambda$refresh$2$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m108lambda$refresh$2$commimaxaiExtensionActivity(ExtensionEngine.Item item) {
        try {
            this.engine.setEnabled(item.id, !item.enabled);
            MainActivity.extensionThemeChanged = true;
            refresh();
            toast(item.enabled ? "تم تعطيل الإضافة" : "تم تفعيل الإضافة");
        } catch (Exception e) {
            toast("تعذر التفعيل: " + message(e));
        }
    }

    /* renamed from: lambda$refresh$5$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m111lambda$refresh$5$commimaxaiExtensionActivity(final ExtensionEngine.Item item) {
        new AlertDialog.Builder(this).setTitle("حذف " + item.name + "؟").setMessage("سيتم حذف ملفات هذه الإضافة.").setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("حذف", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ExtensionActivity.this.m110lambda$refresh$4$commimaxaiExtensionActivity(item, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$refresh$4$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m110lambda$refresh$4$commimaxaiExtensionActivity(ExtensionEngine.Item item, DialogInterface d, int w) {
        try {
            this.engine.delete(item.id);
            MainActivity.extensionThemeChanged = true;
            refresh();
            toast("تم الحذف");
        } catch (Exception e) {
            toast(message(e));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createWithAi() {
        final String task = this.request.getText().toString().trim();
        if (task.isEmpty()) {
            toast("اكتب وصف الإضافة أولاً");
        } else if (Store.key().isEmpty()) {
            toast("أضف مفتاح OpenRouter من الإعدادات أولاً");
        } else {
            this.status.setText("الذكاء الاصطناعي يصمم الإضافة ويتحقق من ألوانها...");
            new Thread(new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m102lambda$createWithAi$10$commimaxaiExtensionActivity(task);
                }
            }).start();
        }
    }

    /* renamed from: lambda$createWithAi$10$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m102lambda$createWithAi$10$commimaxaiExtensionActivity(String task) {
        try {
            JSONArray msgs = new JSONArray();
            JSONObject sys = new JSONObject();
            sys.put("role", "system");
            sys.put("content", "أنت مصمم إضافات Mi_Max Ai بصيغة mt1 API v1. حالياً النوع المدعوم فعلياً هو theme فقط. حوّل وصف المستخدم إلى لوحة ألوان متناسقة قابلة للتطبيق. أعد JSON فقط بهذا الشكل: {\"id\":\"lowercase_id_3_to_48_chars\",\"name\":\"اسم عربي\",\"description\":\"وصف\",\"colors\":{\"base\":\"#AARRGGBB\",\"surface\":\"#AARRGGBB\",\"surface2\":\"#AARRGGBB\",\"line\":\"#AARRGGBB\",\"tx\":\"#AARRGGBB\",\"mut\":\"#AARRGGBB\",\"ac\":\"#AARRGGBB\",\"er\":\"#AARRGGBB\",\"b0\":\"#AARRGGBB\",\"b1\":\"#AARRGGBB\",\"b2\":\"#AARRGGBB\",\"b3\":\"#AARRGGBB\"}}. كل لون يجب أن يكون # متبوعاً بثمانية أرقام hex. لا تدّع إنشاء وظائف أو شاشات لأنها غير مدعومة في API v1. لا تضف Markdown.");
            msgs.put(sys);
            JSONObject user = new JSONObject();
            user.put("role", "user");
            user.put("content", task);
            msgs.put(user);
            String model = Models.resolve(Store.model());
            String answer = Api.chat(Store.key(), model, msgs, 0.25d, false, null, null);
            final JSONObject spec = parseJson(answer);
            final File archive = buildPackage(spec);
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m105lambda$createWithAi$8$commimaxaiExtensionActivity(archive, spec);
                }
            });
        } catch (Exception e) {
            final String m = "تعذر إنشاء الإضافة: " + message(e);
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m106lambda$createWithAi$9$commimaxaiExtensionActivity(m);
                }
            });
        }
    }

    /* renamed from: lambda$createWithAi$8$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m105lambda$createWithAi$8$commimaxaiExtensionActivity(final File archive, JSONObject spec) {
        this.pendingExport = archive;
        this.status.setText("تم إنشاء إضافة ثيم وفحص ملفها. ثبّتها الآن أو صدّر ملف .mt1.");
        new AlertDialog.Builder(this).setTitle("الإضافة جاهزة").setMessage("تم إنشاء " + spec.optString("name") + " بصيغة .mt1. هل تريد تثبيتها الآن؟").setNegativeButton("لاحقاً", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ExtensionActivity.this.m103lambda$createWithAi$6$commimaxaiExtensionActivity(archive, dialogInterface, i);
            }
        }).setPositiveButton("تثبيت", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ExtensionActivity.this.m104lambda$createWithAi$7$commimaxaiExtensionActivity(archive, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$createWithAi$6$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m103lambda$createWithAi$6$commimaxaiExtensionActivity(File archive, DialogInterface d, int w) {
        exportPackageFile(archive);
    }

    /* renamed from: lambda$createWithAi$7$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m104lambda$createWithAi$7$commimaxaiExtensionActivity(File archive, DialogInterface d, int w) {
        try {
            this.engine.install(Uri.fromFile(archive));
            refresh();
            toast("تم تثبيت الإضافة");
        } catch (Exception e) {
            toast("فشل التثبيت: " + message(e));
        }
    }

    /* renamed from: lambda$createWithAi$9$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m106lambda$createWithAi$9$commimaxaiExtensionActivity(String m) {
        this.status.setText(m);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createUiWithAi() {
        final String task = this.request.getText().toString().trim();
        if (task.isEmpty()) {
            toast("اكتب وصف الشاشة أو الأداة أولاً");
        } else if (Store.key().isEmpty()) {
            toast("أضف مفتاح OpenRouter من الإعدادات أولاً");
        } else {
            this.status.setText("الذكاء الاصطناعي يصمم شاشة الإضافة...");
            new Thread(new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda18
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m101lambda$createUiWithAi$15$commimaxaiExtensionActivity(task);
                }
            }).start();
        }
    }

    /* renamed from: lambda$createUiWithAi$15$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m101lambda$createUiWithAi$15$commimaxaiExtensionActivity(String task) {
        try {
            JSONArray msgs = new JSONArray();
            JSONObject sys = new JSONObject();
            sys.put("role", "system");
            sys.put("content", "أنت منشئ إضافات واجهة Mi_Max Ai بصيغة .mt1. أعد JSON فقط بالشكل: {\"id\":\"lowercase_id_3_to_48_chars\",\"name\":\"اسم\",\"description\":\"وصف\",\"title\":\"عنوان الشاشة\",\"components\":[{\"type\":\"text\",\"text\":\"نص\",\"style\":\"body\"},{\"type\":\"button\",\"text\":\"زر\",\"action\":\"toast\",\"value\":\"رسالة\"}]}. الأنواع المسموحة text وbutton. أفعال الأزرار: toast أو openTool أو openUrl. أدوات openTool المسموحة: terminal,browser,agent,developer_studio,theme_studio,backup,extensions. روابط openUrl يجب أن تكون https. لا تنشئ كود Java أو JavaScript أو shell. حد أقصى 40 عنصراً. لا Markdown.");
            msgs.put(sys);
            JSONObject user = new JSONObject();
            user.put("role", "user");
            user.put("content", task);
            msgs.put(user);
            String answer = Api.chat(Store.key(), Models.resolve(Store.model()), msgs, 0.25d, false, null, null);
            final JSONObject spec = parseUiJson(answer);
            final File archive = buildUiPackage(spec);
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda19
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m99lambda$createUiWithAi$13$commimaxaiExtensionActivity(archive, spec);
                }
            });
        } catch (Exception e) {
            final String m = "تعذر إنشاء شاشة الإضافة: " + message(e);
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionActivity.this.m100lambda$createUiWithAi$14$commimaxaiExtensionActivity(m);
                }
            });
        }
    }

    /* renamed from: lambda$createUiWithAi$13$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m99lambda$createUiWithAi$13$commimaxaiExtensionActivity(final File archive, JSONObject spec) {
        this.pendingExport = archive;
        this.status.setText("تم إنشاء شاشة إضافة وفحص ملف .mt1.");
        new AlertDialog.Builder(this).setTitle("إضافة الواجهة جاهزة").setMessage("تم إنشاء " + spec.optString("name") + ". هل تريد تثبيتها الآن؟").setNegativeButton("لاحقاً", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ExtensionActivity.this.m97lambda$createUiWithAi$11$commimaxaiExtensionActivity(archive, dialogInterface, i);
            }
        }).setPositiveButton("تثبيت", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.ExtensionActivity$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ExtensionActivity.this.m98lambda$createUiWithAi$12$commimaxaiExtensionActivity(archive, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$createUiWithAi$11$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m97lambda$createUiWithAi$11$commimaxaiExtensionActivity(File archive, DialogInterface d, int w) {
        exportPackageFile(archive);
    }

    /* renamed from: lambda$createUiWithAi$12$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m98lambda$createUiWithAi$12$commimaxaiExtensionActivity(File archive, DialogInterface d, int w) {
        try {
            this.engine.install(Uri.fromFile(archive));
            refresh();
            toast("تم تثبيت شاشة الإضافة");
        } catch (Exception e) {
            toast("فشل التثبيت: " + message(e));
        }
    }

    /* renamed from: lambda$createUiWithAi$14$com-mimax-ai-ExtensionActivity, reason: not valid java name */
    /* synthetic */ void m100lambda$createUiWithAi$14$commimaxaiExtensionActivity(String m) {
        this.status.setText(m);
    }

    private JSONObject parseUiJson(String raw) throws Exception {
        int a = raw.indexOf(123);
        int b = raw.lastIndexOf(125);
        if (a < 0 || b <= a) {
            throw new Exception("لم يرجع النموذج JSON صالحاً");
        }
        JSONObject o = new JSONObject(raw.substring(a, b + 1));
        String id = o.optString("id", "").toLowerCase(Locale.ROOT);
        if (!id.matches("[a-z0-9._-]{3,48}")) {
            throw new Exception("معرّف الإضافة غير صالح");
        }
        JSONArray components = o.optJSONArray("components");
        if (components == null || components.length() < 1 || components.length() > 40) {
            throw new Exception("عدد عناصر الشاشة غير صالح");
        }
        for (int i = 0; i < components.length(); i++) {
            JSONObject c = components.getJSONObject(i);
            String type = c.optString("type", "");
            if (!"text".equals(type) && !"button".equals(type)) {
                throw new Exception("نوع عنصر غير مدعوم");
            }
            if (c.optString("text", "").length() > 500) {
                throw new Exception("نص العنصر طويل جداً");
            }
            if ("button".equals(type)) {
                String action = c.optString("action", "");
                if (!"toast".equals(action) && !"openTool".equals(action) && !"openUrl".equals(action)) {
                    throw new Exception("فعل زر غير مسموح");
                }
                if ("openTool".equals(action) && !Arrays.asList("terminal", "browser", "agent", "developer_studio", "theme_studio", "backup", "extensions").contains(c.optString(ES6Iterator.VALUE_PROPERTY))) {
                    throw new Exception("أداة غير مسموحة");
                }
                if ("openUrl".equals(action) && !c.optString(ES6Iterator.VALUE_PROPERTY, "").matches("https://[^\\s]{1,500}")) {
                    throw new Exception("يسمح بروابط HTTPS فقط");
                }
            }
        }
        return o;
    }

    private File buildUiPackage(JSONObject spec) throws Exception {
        String id = spec.optString("id") + "_" + Long.toString(System.currentTimeMillis(), 36);
        JSONObject manifest = new JSONObject();
        manifest.put("format", "MiMaxExtension");
        manifest.put("formatVersion", 1);
        manifest.put("apiVersion", 1);
        manifest.put("id", id);
        manifest.put("name", spec.optString("name", id));
        manifest.put("version", "1.0.0");
        manifest.put("type", "ui");
        manifest.put("description", spec.optString("description", "واجهة إضافية"));
        manifest.put("permissions", new JSONArray());
        JSONObject screen = new JSONObject();
        screen.put("title", spec.optString("title", spec.optString("name")));
        screen.put("components", spec.getJSONArray("components"));
        File out = new File(getCacheDir(), id + ".mt1");
        ZipOutputStream zip = new ZipOutputStream(new FileOutputStream(out));
        try {
            addEntry(zip, "manifest.json", manifest.toString(2));
            addEntry(zip, "app/screen.json", screen.toString(2));
            addEntry(zip, "README.txt", "Mi_Max Ai declarative UI extension. No executable code included.");
            zip.close();
            return out;
        } catch (Throwable th) {
            try {
                zip.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private JSONObject parseJson(String raw) throws Exception {
        int a = raw.indexOf(123);
        int b = raw.lastIndexOf(125);
        if (a < 0 || b <= a) {
            throw new Exception("لم يُرجع النموذج JSON صالحاً");
        }
        JSONObject o = new JSONObject(raw.substring(a, b + 1));
        JSONObject colors = o.optJSONObject("colors");
        if (colors == null) {
            throw new Exception("ملف الألوان غير موجود");
        }
        String[] keys = {"base", "surface", "surface2", "line", "tx", "mut", "ac", "er", "b0", "b1", "b2", "b3"};
        for (String k : keys) {
            if (!colors.optString(k, "").matches("#[0-9a-fA-F]{8}")) {
                throw new Exception("قيمة اللون غير صالحة: " + k);
            }
        }
        String id = o.optString("id", "").toLowerCase(Locale.ROOT);
        if (!id.matches("[a-z0-9._-]{3,48}")) {
            throw new Exception("معرّف الإضافة غير صالح");
        }
        return o;
    }

    private File buildPackage(JSONObject spec) throws Exception {
        String baseId = spec.optString("id");
        if (baseId.length() > 48) {
            baseId = baseId.substring(0, 48);
        }
        String packageId = baseId + "_" + Long.toString(System.currentTimeMillis(), 36);
        File out = new File(getCacheDir(), packageId + ".mt1");
        JSONObject manifest = new JSONObject();
        manifest.put("format", "MiMaxExtension");
        manifest.put("formatVersion", 1);
        manifest.put("apiVersion", 1);
        manifest.put("id", packageId);
        manifest.put("name", spec.optString("name", spec.getString("id")));
        manifest.put("version", "1.0.0");
        manifest.put("type", "theme");
        manifest.put("description", spec.optString("description", "AI generated theme"));
        manifest.put("permissions", new JSONArray());
        ZipOutputStream zip = new ZipOutputStream(new FileOutputStream(out));
        try {
            addEntry(zip, "manifest.json", manifest.toString(2));
            addEntry(zip, "resources/theme.json", spec.getJSONObject("colors").toString(2));
            addEntry(zip, "README.txt", "Mi_Max Ai .mt1 theme package\nAPI version: 1\nGenerated by AI Extension Creator.");
            zip.close();
            return out;
        } catch (Throwable th) {
            try {
                zip.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private void addEntry(ZipOutputStream z, String name, String data) throws Exception {
        z.putNextEntry(new ZipEntry(name));
        z.write(data.getBytes("UTF-8"));
        z.closeEntry();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: exportPackage, reason: merged with bridge method [inline-methods] */
    public void m109lambda$refresh$3$commimaxaiExtensionActivity(ExtensionEngine.Item item) {
        File f = new File(getCacheDir(), item.id + ".mt1");
        try {
            FileOutputStream out = new FileOutputStream(f);
            ZipOutputStream zip = new ZipOutputStream(out);
            addFile(zip, item.dir, new File(item.dir, "manifest.json"));
            addFolder(zip, item.dir, new File(item.dir, "resources"));
            addFolder(zip, item.dir, new File(item.dir, "app"));
            zip.close();
            this.pendingExport = f;
            exportPackageFile(f);
        } catch (Exception e) {
            toast("تعذر تجهيز الحزمة: " + message(e));
        }
    }

    private void addFile(ZipOutputStream z, File root, File f) throws Exception {
        if (!f.isFile()) {
            return;
        }
        String rel = root.toURI().relativize(f.toURI()).getPath();
        z.putNextEntry(new ZipEntry(rel));
        FileInputStream in = new FileInputStream(f);
        byte[] b = new byte[8192];
        while (true) {
            int n = in.read(b);
            if (n == -1) {
                in.close();
                z.closeEntry();
                return;
            }
            z.write(b, 0, n);
        }
    }

    private void addFolder(ZipOutputStream z, File root, File folder) throws Exception {
        File[] files;
        if (folder.isDirectory() && (files = folder.listFiles()) != null) {
            for (File f : files) {
                if (f.isDirectory()) {
                    addFolder(z, root, f);
                } else {
                    addFile(z, root, f);
                }
            }
        }
    }

    private void exportPackageFile(File f) {
        this.pendingExport = f;
        Intent i = new Intent("android.intent.action.CREATE_DOCUMENT");
        i.addCategory("android.intent.category.OPENABLE");
        i.setType("application/octet-stream");
        i.putExtra("android.intent.extra.TITLE", f.getName());
        try {
            startActivityForResult(i, SAVE_MT1);
        } catch (Exception e) {
            toast("تعذر فتح نافذة الحفظ");
        }
    }

    private String message(Exception e) {
        return e.getMessage() == null ? "خطأ غير معروف" : e.getMessage();
    }

    private static final class InputStreamCopy implements AutoCloseable {
        final InputStream in;
        final OutputStream out;

        InputStreamCopy(InputStream i, OutputStream o) throws Exception {
            if (i == null || o == null) {
                throw new Exception("تعذر فتح ملف النسخ");
            }
            this.in = i;
            this.out = o;
        }

        void copy() throws Exception {
            byte[] b = new byte[8192];
            while (this.in.read(b) != -1) {
                this.out.write(b);
            }
            this.out.flush();
        }

        @Override // java.lang.AutoCloseable
        public void close() {
            try {
                this.in.close();
            } catch (Exception e) {
            }
            try {
                this.out.close();
            } catch (Exception e2) {
            }
        }
    }
}
