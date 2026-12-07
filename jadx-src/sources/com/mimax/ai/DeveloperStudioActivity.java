package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.util.Base64;
import android.view.View;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public class DeveloperStudioActivity extends Activity {
    private static final int IMPORT_PROJECT_FILE = 931;
    private static final int PICK_APP_ICON = 932;
    private static final int SAVE_APK = 930;
    private File currentEditingFile;
    private boolean currentHtml;
    private File currentProject;
    private EditText editor;
    private EditText hostField;
    private File pendingApk;
    private File selectedProjectIcon;
    private TextView status;
    private EditText tokenField;
    private File workspace;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    private void toast(String s) {
        Toast.makeText(this, s, 1).show();
    }

    private TextView label(String s, int size, int color) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(size);
        t.setTextColor(color);
        t.setPadding(dp(4), dp(5), dp(4), dp(5));
        return t;
    }

    private Button button(String s, final Runnable action) {
        Button b = new Button(this);
        b.setText(s);
        b.setAllCaps(false);
        b.setTextSize(11.0f);
        b.setMinHeight(dp(34));
        b.setMinimumHeight(dp(34));
        b.setPadding(dp(4), 0, dp(4), 0);
        b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                action.run();
            }
        });
        return b;
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Store.init(this);
        this.workspace = new File(getFilesDir(), "workspace");
        if (!this.workspace.exists()) {
            this.workspace.mkdirs();
        }
        getWindow().setStatusBarColor(-15261395);
        getWindow().setNavigationBarColor(-15261395);
        showHome();
    }

    private LinearLayout root(String titleText) {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setPadding(dp(12), dp(8), dp(12), dp(10));
        root.setBackgroundColor(-920328);
        TextView title = label(titleText, 21, -15261395);
        title.setTypeface(null, 1);
        root.addView(title);
        return root;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showHome() {
        LinearLayout actions;
        int i;
        LinearLayout root = root("Mi_Max Ai • Developer Studio");
        root.addView(label("أنشئ مشاريع HTML وPython وحرّرها وعاينها محلياً. تحويل المشاريع إلى APK يتم على الهاتف؛ Python يستخدم Pyodide ويحتاج الإنترنت لتحميل بيئة التشغيل والمكتبات أول مرة.", 13, -11312525));
        LinearLayout actions2 = new LinearLayout(this);
        actions2.addView(button("مشروع HTML جديد", new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                DeveloperStudioActivity.this.m90lambda$showHome$1$commimaxaiDeveloperStudioActivity();
            }
        }), new LinearLayout.LayoutParams(0, -2, 1.0f));
        actions2.addView(button("مشروع Python جديد", new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                DeveloperStudioActivity.this.m91lambda$showHome$2$commimaxaiDeveloperStudioActivity();
            }
        }), new LinearLayout.LayoutParams(0, -2, 1.0f));
        root.addView(actions2);
        root.addView(label("مشاريعك", 17, -15261395));
        ScrollView scrollView = new ScrollView(this);
        LinearLayout linearLayout = new LinearLayout(this);
        int i2 = 1;
        linearLayout.setOrientation(1);
        File[] dirs = this.workspace.listFiles();
        int found = 0;
        if (dirs != null) {
            int length = dirs.length;
            int i3 = 0;
            while (i3 < length) {
                final File dir = dirs[i3];
                if (!dir.isDirectory() || dir.getName().startsWith("HTML_APK_BUILD")) {
                    actions = actions2;
                    i = i2;
                } else if (dir.getName().startsWith("PYTHON_APK_BUILD")) {
                    actions = actions2;
                    i = i2;
                } else {
                    File html = new File(dir, "main.html");
                    File python = new File(dir, "main.py");
                    if (html.isFile() || python.isFile()) {
                        found++;
                        final boolean isHtml = html.isFile();
                        LinearLayout card = new LinearLayout(this);
                        card.setOrientation(i2);
                        actions = actions2;
                        card.setPadding(dp(10), dp(6), dp(10), dp(6));
                        card.setBackgroundColor(-1);
                        TextView name = label(dir.getName() + (isHtml ? "  •  HTML" : "  •  Python"), 15, -15261395);
                        i = 1;
                        name.setTypeface(null, 1);
                        card.addView(name);
                        card.addView(button("فتح المحرر", new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda18
                            @Override // java.lang.Runnable
                            public final void run() {
                                DeveloperStudioActivity.this.m92lambda$showHome$3$commimaxaiDeveloperStudioActivity(dir, isHtml);
                            }
                        }));
                        linearLayout.addView(card);
                    } else {
                        actions = actions2;
                        i = i2;
                    }
                }
                i3++;
                i2 = i;
                actions2 = actions;
            }
        }
        if (found == 0) {
            linearLayout.addView(label("لا توجد مشاريع بعد. أنشئ مشروع HTML أو Python.", 13, -10193781));
        }
        scrollView.addView(linearLayout);
        root.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.status = label("HTML: بناء APK محلي. Python: تشغيل عبر Pyodide وبناء APK محلي. Kotlin/Java: GitHub Actions.", 12, -11312525);
        root.addView(this.status);
        root.addView(button("العودة", new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                DeveloperStudioActivity.this.finish();
            }
        }));
        setContentView(root);
        AppPalette.apply(this, root);
    }

    /* renamed from: lambda$showHome$1$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m90lambda$showHome$1$commimaxaiDeveloperStudioActivity() {
        createProject(true);
    }

    /* renamed from: lambda$showHome$2$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m91lambda$showHome$2$commimaxaiDeveloperStudioActivity() {
        createProject(false);
    }

    private void saveConnection() {
        Store.put("dev_pc_host", this.hostField.getText().toString().trim());
        Store.put("dev_pc_token", this.tokenField.getText().toString().trim());
        toast("تم حفظ إعدادات PC Bridge");
    }

    private void createProject(final boolean html) {
        final String[] ids = html ? new String[]{"html/basic", "html/offline", "html/multipage"} : new String[]{"python/kivy", "python/canvas"};
        String[] labels = html ? new String[]{"HTML أساسي", "HTML يعمل دون إنترنت", "موقع متعدد الصفحات"} : new String[]{"Python محلي (Pyodide)", "Python + Canvas"};
        new AlertDialog.Builder(this).setTitle(html ? "اختر قالب HTML" : "اختر قالب Python").setItems(labels, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                DeveloperStudioActivity.this.m83lambda$createProject$4$commimaxaiDeveloperStudioActivity(html, ids, dialogInterface, i);
            }
        }).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$createProject$4$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m83lambda$createProject$4$commimaxaiDeveloperStudioActivity(boolean html, String[] ids, DialogInterface d, int w) {
        promptProjectName(html, ids[w]);
    }

    private void promptProjectName(final boolean html, final String templateId) {
        final EditText name = new EditText(this);
        name.setSingleLine(true);
        name.setHint("اسم المشروع");
        new AlertDialog.Builder(this).setTitle("اسم المشروع").setView(name).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("إنشاء من القالب", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                DeveloperStudioActivity.this.m85lambda$promptProjectName$5$commimaxaiDeveloperStudioActivity(name, templateId, html, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$promptProjectName$5$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m85lambda$promptProjectName$5$commimaxaiDeveloperStudioActivity(EditText name, String templateId, boolean html, DialogInterface d, int w) {
        String raw = name.getText().toString().trim().toLowerCase(Locale.ROOT);
        String safe = raw.replaceAll("[^a-z0-9_-]", "_");
        if (safe.length() < 2) {
            toast("اكتب اسماً صالحاً من حرفين على الأقل");
            return;
        }
        File dir = new File(this.workspace, safe);
        if (dir.exists()) {
            toast("يوجد مشروع بهذا الاسم");
            return;
        }
        if (!dir.mkdirs()) {
            toast("تعذر إنشاء المشروع");
            return;
        }
        try {
            copyAssetTree("project-templates/" + templateId, dir);
            if (!new File(dir, html ? "main.html" : "main.py").isFile()) {
                throw new Exception("ملف البداية غير موجود في القالب");
            }
            m92lambda$showHome$3$commimaxaiDeveloperStudioActivity(dir, html);
        } catch (Exception ex) {
            deleteTree(dir);
            toast("فشل إنشاء المشروع: " + ex.getMessage());
        }
    }

    private void copyAssetTree(String assetPath, File destination) throws Exception {
        String[] children = getAssets().list(assetPath);
        if (children != null && children.length > 0) {
            if (!destination.exists() && !destination.mkdirs()) {
                throw new Exception("تعذر إنشاء مجلد");
            }
            for (String child : children) {
                copyAssetTree(assetPath + "/" + child, new File(destination, child));
            }
            return;
        }
        InputStream in = getAssets().open(assetPath);
        try {
            FileOutputStream out = new FileOutputStream(destination);
            try {
                byte[] buffer = new byte[8192];
                while (true) {
                    int n = in.read(buffer);
                    if (n == -1) {
                        break;
                    } else {
                        out.write(buffer, 0, n);
                    }
                }
                out.close();
                if (in != null) {
                    in.close();
                }
            } finally {
            }
        } catch (Throwable th) {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: openProject, reason: merged with bridge method [inline-methods] */
    public void m92lambda$showHome$3$commimaxaiDeveloperStudioActivity(File dir, boolean html) {
        this.currentProject = dir;
        this.currentHtml = html;
        File source = new File(dir, html ? "main.html" : "main.py");
        this.currentEditingFile = source;
        try {
            String text = read(source);
            LinearLayout root = root((html ? "HTML Studio" : "Python Studio") + " • " + dir.getName());
            View path = label(source.getAbsolutePath(), 11, -10193781);
            root.addView(path);
            this.editor = new EditText(this);
            this.editor.setGravity(8388659);
            this.editor.setTextDirection(3);
            this.editor.setText(text);
            this.editor.setTextSize(13.0f);
            this.editor.setTypeface(Typeface.MONOSPACE);
            this.editor.setMinLines(12);
            this.editor.setHorizontallyScrolling(true);
            this.editor.setTextColor(-15261395);
            this.editor.setHintTextColor(-10193781);
            this.editor.setBackgroundColor(-1);
            this.editor.setPadding(dp(10), dp(10), dp(10), dp(10));
            ScrollView scroll = new ScrollView(this);
            scroll.addView(this.editor);
            root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            LinearLayout actions = new LinearLayout(this);
            actions.setOrientation(1);
            addCompactRow(actions, new String[]{"حفظ", "ملفات + إضافة"}, new Runnable[]{new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() {
                    DeveloperStudioActivity.this.saveSource();
                }
            }, new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda22
                @Override // java.lang.Runnable
                public final void run() {
                    DeveloperStudioActivity.this.showProjectFiles();
                }
            }});
            if (!html) {
                addCompactRow(actions, new String[]{"requirements.txt", "Python والمكتبات"}, new Runnable[]{new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda23
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.editRequirements();
                    }
                }, new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda24
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.showPythonRuntimeInfo();
                    }
                }});
            }
            if (html) {
                addCompactRow(actions, new String[]{"معاينة HTML دون إنترنت", "حالة محركات البناء"}, new Runnable[]{new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda25
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.previewHtml();
                    }
                }, new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda26
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.showOfflineBuildStatus();
                    }
                }});
            } else {
                addCompactRow(actions, new String[]{"حالة محركات البناء", "إنشاء APK"}, new Runnable[]{new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda26
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.showOfflineBuildStatus();
                    }
                }, new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda27
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.buildLocalApk();
                    }
                }});
            }
            if (html) {
                addCompactRow(actions, new String[]{"إنشاء APK", "العودة للمشاريع"}, new Runnable[]{new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda27
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.buildLocalApk();
                    }
                }, new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda21
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.showHome();
                    }
                }});
            } else {
                addCompactRow(actions, new String[]{"العودة للمشاريع"}, new Runnable[]{new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda21
                    @Override // java.lang.Runnable
                    public final void run() {
                        DeveloperStudioActivity.this.showHome();
                    }
                }});
            }
            root.addView(actions);
            setContentView(root);
            AppPalette.apply(this, root);
        } catch (Exception e) {
            toast("تعذر فتح المشروع: " + e.getMessage());
        }
    }

    private void addCompactRow(LinearLayout linearLayout, String[] labels, Runnable[] actions) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(0);
        for (int i = 0; i < labels.length; i++) {
            Button b = button(labels[i], actions[i]);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, dp(36), 1.0f);
            lp.setMargins(dp(2), dp(2), dp(2), dp(2));
            row.addView(b, lp);
        }
        linearLayout.addView(row, new LinearLayout.LayoutParams(-1, dp(40)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveSource() {
        try {
            if (this.currentEditingFile == null) {
                this.currentEditingFile = new File(this.currentProject, this.currentHtml ? "main.html" : "main.py");
            }
            write(this.currentEditingFile, this.editor.getText().toString());
            toast("تم حفظ: " + this.currentEditingFile.getName());
        } catch (Exception e) {
            toast("فشل الحفظ: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void previewHtml() {
        saveSource();
        WebView web = new WebView(this);
        WebSettings settings = web.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        web.setWebViewClient(new WebViewClient());
        web.setWebChromeClient(new WebChromeClient());
        web.getSettings().setAllowFileAccess(true);
        web.getSettings().setAllowContentAccess(true);
        web.loadUrl(Uri.fromFile(new File(this.currentProject, "main.html")).toString());
        LinearLayout root = root("معاينة HTML • " + this.currentProject.getName());
        root.addView(web, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        root.addView(button("العودة للمحرر", new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                DeveloperStudioActivity.this.m84lambda$previewHtml$6$commimaxaiDeveloperStudioActivity();
            }
        }));
        setContentView(root);
        AppPalette.apply(this, root);
    }

    /* renamed from: lambda$previewHtml$6$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m84lambda$previewHtml$6$commimaxaiDeveloperStudioActivity() {
        m92lambda$showHome$3$commimaxaiDeveloperStudioActivity(this.currentProject, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildLocalApk() {
        if (this.currentProject == null) {
            toast("افتح مشروعاً أولاً");
            return;
        }
        saveSource();
        LinearLayout form = new LinearLayout(this);
        form.setOrientation(1);
        form.setPadding(dp(12), dp(4), dp(12), dp(4));
        final EditText appTitle = new EditText(this);
        appTitle.setSingleLine(true);
        appTitle.setHint("اسم التطبيق");
        appTitle.setText(this.currentProject.getName());
        final EditText packageName = new EditText(this);
        packageName.setSingleLine(true);
        packageName.setHint("com.example.myapp");
        String segment = this.currentProject.getName().toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9_]", "_");
        if (segment.isEmpty() || !Character.isLetter(segment.charAt(0))) {
            segment = "project_" + segment;
        }
        packageName.setText("com.mimax.generated." + segment);
        form.addView(label("اسم التطبيق الظاهر", 13, -11312525));
        form.addView(appTitle);
        form.addView(label("اسم الحزمة (Package ID)", 13, -11312525));
        form.addView(packageName);
        Button iconButton = button(this.selectedProjectIcon == null ? "اختيار أيقونة من الهاتف" : "تغيير الأيقونة المحددة", new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                DeveloperStudioActivity.this.m80lambda$buildLocalApk$7$commimaxaiDeveloperStudioActivity();
            }
        });
        form.addView(iconButton);
        form.addView(label("سيتم تضمين الأيقونة كاختصار قابل للإضافة إلى الشاشة الرئيسية عند فتح التطبيق الناتج.", 11, -10193781));
        new AlertDialog.Builder(this).setTitle("إعدادات APK").setView(form).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("إنشاء APK", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda14
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                DeveloperStudioActivity.this.m79lambda$buildLocalApk$11$commimaxaiDeveloperStudioActivity(appTitle, packageName, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$buildLocalApk$7$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m80lambda$buildLocalApk$7$commimaxaiDeveloperStudioActivity() {
        Intent pick = new Intent("android.intent.action.OPEN_DOCUMENT");
        pick.addCategory("android.intent.category.OPENABLE");
        pick.setType("image/*");
        startActivityForResult(pick, PICK_APP_ICON);
    }

    /* renamed from: lambda$buildLocalApk$11$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m79lambda$buildLocalApk$11$commimaxaiDeveloperStudioActivity(EditText appTitle, EditText packageName, DialogInterface dialog, int which) {
        final String title = appTitle.getText().toString().trim();
        final String pkg = packageName.getText().toString().trim();
        if (title.isEmpty() || !pkg.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*){1,7}")) {
            toast("تحقق من اسم التطبيق واسم الحزمة");
            return;
        }
        final File project = this.currentProject;
        final boolean html = this.currentHtml;
        final File icon = this.selectedProjectIcon;
        statusUpdate("جاري تجهيز APK ومحاذاته وتوقيعه على الهاتف...");
        new Thread(new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                DeveloperStudioActivity.this.m78lambda$buildLocalApk$10$commimaxaiDeveloperStudioActivity(project, html, title, pkg, icon);
            }
        }).start();
    }

    /* renamed from: lambda$buildLocalApk$10$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m78lambda$buildLocalApk$10$commimaxaiDeveloperStudioActivity(File project, boolean html, String title, String pkg, File icon) {
        try {
            final File apk = LocalApkBuilder.build(this, project, html, title, pkg, icon);
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    DeveloperStudioActivity.this.m81lambda$buildLocalApk$8$commimaxaiDeveloperStudioActivity(apk);
                }
            });
        } catch (Exception e) {
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    DeveloperStudioActivity.this.m82lambda$buildLocalApk$9$commimaxaiDeveloperStudioActivity(e);
                }
            });
        }
    }

    /* renamed from: lambda$buildLocalApk$8$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m81lambda$buildLocalApk$8$commimaxaiDeveloperStudioActivity(File apk) {
        this.pendingApk = apk;
        Intent save = new Intent("android.intent.action.CREATE_DOCUMENT");
        save.addCategory("android.intent.category.OPENABLE");
        save.setType("application/vnd.android.package-archive");
        save.putExtra("android.intent.extra.TITLE", apk.getName());
        statusUpdate("اكتمل البناء. اختر مكان حفظ APK.");
        startActivityForResult(save, SAVE_APK);
    }

    /* renamed from: lambda$buildLocalApk$9$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m82lambda$buildLocalApk$9$commimaxaiDeveloperStudioActivity(Exception e) {
        statusUpdate("فشل البناء المحلي: " + e.getMessage());
        toast("فشل بناء APK محلياً: " + e.getMessage());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showPythonRuntimeInfo() {
        new AlertDialog.Builder(this).setTitle("Python المحلي داخل APK").setMessage("يُضمّن ملف main.py داخل التطبيق الناتج ويُشغّل باستخدام Pyodide 0.27.7 داخل WebView. أول تشغيل يحتاج الإنترنت لتنزيل بيئة Python، وتُنزّل المكتبات من PyPI عبر micropip. ليست كل مكتبات pip متوافقة: المكتبات التي تحتاج امتدادات C/Native أو واجهة Kivy/SDL لا تعمل بهذا المحرك. هذا مسار Python محلي مستقل عن GitHub Actions.").setPositiveButton("حسناً", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showOfflineBuildStatus() {
        new AlertDialog.Builder(this).setTitle("حالة محركات البناء").setMessage("HTML: تُنسخ ملفات المشروع داخل قالب WebView ويُوقّع APK على الهاتف. Python: يُضمّن main.py ويعمل عبر Pyodide؛ تنزيل بيئة التشغيل والمكتبات يحتاج الإنترنت. ملفات Kotlin وJava الأصلية تبقى للبناء عبر GitHub Actions. قوالب APK العامة تستخدم معرف حزمة ثابت لكل نوع، لذلك لا يمكن تثبيت أكثر من مشروع مولّد من النوع نفسه بجانب الآخر حالياً.").setPositiveButton("حسناً", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showProjectFiles() {
        if (this.currentProject == null) {
            return;
        }
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        ScrollView sc = new ScrollView(this);
        LinearLayout list = new LinearLayout(this);
        list.setOrientation(1);
        ArrayList<File> files = new ArrayList<>();
        collect(this.currentProject, files);
        Iterator<File> it = files.iterator();
        while (it.hasNext()) {
            final File f = it.next();
            String rel = this.currentProject.toURI().relativize(f.toURI()).getPath();
            list.addView(button(rel, new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    DeveloperStudioActivity.this.m93lambda$showProjectFiles$12$commimaxaiDeveloperStudioActivity(f);
                }
            }));
        }
        sc.addView(list);
        linearLayout.addView(sc, new LinearLayout.LayoutParams(-1, dp(280)));
        linearLayout.addView(button("استيراد ملف من الهاتف", new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                DeveloperStudioActivity.this.m94lambda$showProjectFiles$13$commimaxaiDeveloperStudioActivity();
            }
        }));
        new AlertDialog.Builder(this).setTitle("ملفات المشروع").setView(linearLayout).setNegativeButton("إغلاق", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$showProjectFiles$13$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m94lambda$showProjectFiles$13$commimaxaiDeveloperStudioActivity() {
        Intent pick = new Intent("android.intent.action.OPEN_DOCUMENT");
        pick.addCategory("android.intent.category.OPENABLE");
        pick.setType("*/*");
        startActivityForResult(pick, IMPORT_PROJECT_FILE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: openProjectFile, reason: merged with bridge method [inline-methods] */
    public void m93lambda$showProjectFiles$12$commimaxaiDeveloperStudioActivity(File file) {
        try {
            this.currentEditingFile = file;
            this.editor.setText(read(file));
            toast("تم فتح " + file.getName());
        } catch (Exception e) {
            toast("تعذر فتح الملف: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void editRequirements() {
        File req = new File(this.currentProject, "requirements.txt");
        try {
            this.currentEditingFile = req;
            this.editor.setText(req.exists() ? read(req) : "# مكتبة في كل سطر\\n");
            toast("عدّل المتطلبات ثم اضغط حفظ الملف");
        } catch (Exception e) {
            toast("تعذر فتح requirements.txt");
        }
    }

    private void showCloudBuildDialog() {
        if (this.currentProject == null) {
            toast("افتح مشروعاً أولاً");
            return;
        }
        LinearLayout form = new LinearLayout(this);
        form.setOrientation(1);
        form.setPadding(dp(12), dp(4), dp(12), dp(4));
        final EditText appTitle = new EditText(this);
        appTitle.setSingleLine(true);
        appTitle.setHint("اسم التطبيق");
        appTitle.setText(this.currentProject.getName());
        final EditText packageName = new EditText(this);
        packageName.setSingleLine(true);
        packageName.setHint("اسم الحزمة مثل com.example.myapp");
        packageName.setText("com.mimax.generated." + this.currentProject.getName().replaceAll("[^A-Za-z0-9]", "").toLowerCase(Locale.ROOT));
        final EditText token = new EditText(this);
        token.setSingleLine(true);
        token.setHint("GitHub Personal Access Token (لا يُحفظ)");
        token.setInputType(129);
        form.addView(label("اسم التطبيق", 13, -11312525));
        form.addView(appTitle);
        form.addView(label("اسم الحزمة", 13, -11312525));
        form.addView(packageName);
        form.addView(label("رمز GitHub بصلاحية Contents: Read and write", 13, -11312525));
        form.addView(token);
        form.addView(label("سيُرفع مصدر هذا المشروع فقط إلى مجلد خاص في المستودع، ثم يبدأ GitHub Actions البناء. لا تضع كلمة مرور أو مفتاحاً سرياً داخل ملفات المشروع.", 12, -10193781));
        new AlertDialog.Builder(this).setTitle("إنشاء APK من المشروع").setView(form).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("رفع وبدء البناء", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda7
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                DeveloperStudioActivity.this.m89xacf795f0(appTitle, packageName, token, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$showCloudBuildDialog$17$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m89xacf795f0(EditText appTitle, EditText packageName, EditText token, DialogInterface d, int w) {
        final String title = appTitle.getText().toString().trim();
        final String pkg = packageName.getText().toString().trim();
        final String pat = token.getText().toString().trim();
        if (title.isEmpty() || !pkg.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*){1,7}") || pat.isEmpty()) {
            toast("تحقق من اسم التطبيق والحزمة ورمز GitHub");
        } else {
            new Thread(new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    DeveloperStudioActivity.this.m88x4ba4f951(title, pkg, pat);
                }
            }).start();
        }
    }

    /* renamed from: lambda$showCloudBuildDialog$16$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m88x4ba4f951(String title, String pkg, String pat) {
        try {
            uploadForCloudBuild(this.currentProject, this.currentHtml ? "html" : "python", title, pkg, pat);
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    DeveloperStudioActivity.this.m86x88ffc013();
                }
            });
        } catch (Exception e) {
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    DeveloperStudioActivity.this.m87xea525cb2(e);
                }
            });
        }
    }

    /* renamed from: lambda$showCloudBuildDialog$14$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m86x88ffc013() {
        new AlertDialog.Builder(this).setTitle("تم رفع المشروع").setMessage("تم رفع ملفات المشروع وبدأ GitHub Actions البناء تلقائياً عند تسجيل التغيير. افتح صفحة Actions في المستودع لمتابعة النتيجة وتنزيل APK من Artifacts. هذا بناء سحابي وليس محلياً.").setPositiveButton("حسناً", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$showCloudBuildDialog$15$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m87xea525cb2(Exception e) {
        toast("فشل رفع/بدء البناء: " + e.getMessage());
    }

    /* JADX WARN: Can't wrap try/catch for region: R(3:(4:46|47|48|(1:50)(1:51))|43|44) */
    /* JADX WARN: Code restructure failed: missing block: B:77:0x0182, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:78:0x0183, code lost:
    
        r2 = r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void uploadForCloudBuild(java.io.File r21, java.lang.String r22, java.lang.String r23, java.lang.String r24, java.lang.String r25) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 417
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.DeveloperStudioActivity.uploadForCloudBuild(java.io.File, java.lang.String, java.lang.String, java.lang.String, java.lang.String):void");
    }

    private void putGithubFile(String path, String content, String token, String message) throws Exception {
        putGithubFile(path, content, token, message, false);
    }

    private void putGithubFile(String path, String content, String token, String message, boolean alreadyBase64) throws Exception {
        String encoded = alreadyBase64 ? content : Base64.encodeToString(content.getBytes("UTF-8"), 2);
        JSONObject body = new JSONObject();
        body.put("message", message);
        body.put("content", encoded);
        body.put("branch", "main");
        URL url = new URL("https://api.github.com/repos/mmgg3yn-png/MiMaxAi-Android-3.0/contents/" + path);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("PUT");
        conn.setConnectTimeout(20000);
        conn.setReadTimeout(60000);
        conn.setDoOutput(true);
        conn.setRequestProperty("Authorization", "Bearer " + token);
        conn.setRequestProperty("Accept", "application/vnd.github+json");
        conn.setRequestProperty("X-GitHub-Api-Version", "2022-11-28");
        conn.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        OutputStream out = conn.getOutputStream();
        try {
            out.write(body.toString().getBytes("UTF-8"));
            if (out != null) {
                out.close();
            }
            int code = conn.getResponseCode();
            String response = readStream(code < 400 ? conn.getInputStream() : conn.getErrorStream());
            conn.disconnect();
            if (code < 200 || code >= 300) {
                throw new Exception("GitHub API HTTP " + code + ": " + response);
            }
        } catch (Throwable th) {
            if (out != null) {
                try {
                    out.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private void buildCurrentApk() {
        showOfflineBuildStatus();
    }

    private void statusUpdate(final String s) {
        runOnUiThread(new Runnable() { // from class: com.mimax.ai.DeveloperStudioActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                DeveloperStudioActivity.this.m95lambda$statusUpdate$18$commimaxaiDeveloperStudioActivity(s);
            }
        });
    }

    /* renamed from: lambda$statusUpdate$18$com-mimax-ai-DeveloperStudioActivity, reason: not valid java name */
    /* synthetic */ void m95lambda$statusUpdate$18$commimaxaiDeveloperStudioActivity(String s) {
        if (this.status != null) {
            this.status.setText(s);
        }
    }

    private File makeHtmlAndroidProject() throws Exception {
        File dir = new File(this.workspace, "HTML_APK_BUILD");
        deleteTree(dir);
        new File(dir, "app/src/main/assets").mkdirs();
        new File(dir, "app/src/main/java/com/mimax/generated").mkdirs();
        write(new File(dir, "settings.gradle"), "pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }\ndependencyResolutionManagement { repositories { google(); mavenCentral() } }\nrootProject.name='MiMaxHtmlApp'\ninclude ':app'\n");
        write(new File(dir, "build.gradle"), "plugins { id 'com.android.application' version '8.5.2' apply false }\n");
        write(new File(dir, "app/build.gradle"), "plugins { id 'com.android.application' }\nandroid { namespace 'com.mimax.generated'; compileSdk 34; defaultConfig { applicationId 'com.mimax.generated'; minSdk 26; targetSdk 34; versionCode 1; versionName '1.0' } }\n");
        write(new File(dir, "app/src/main/AndroidManifest.xml"), "<?xml version=\"1.0\" encoding=\"utf-8\"?><manifest xmlns:android=\"http://schemas.android.com/apk/res/android\"><uses-permission android:name=\"android.permission.INTERNET\"/><application android:label=\"MiMax HTML App\" android:usesCleartextTraffic=\"true\" android:theme=\"@android:style/Theme.Material.Light.NoActionBar\"><activity android:name=\".MainActivity\" android:exported=\"true\"><intent-filter><action android:name=\"android.intent.action.MAIN\"/><category android:name=\"android.intent.category.LAUNCHER\"/></intent-filter></activity></application></manifest>");
        write(new File(dir, "app/src/main/java/com/mimax/generated/MainActivity.java"), "package com.mimax.generated;\nimport android.app.Activity;import android.os.Bundle;import android.webkit.WebView;import android.webkit.WebSettings;import android.webkit.WebViewClient;import android.webkit.WebChromeClient;\npublic class MainActivity extends Activity { public void onCreate(Bundle b){super.onCreate(b); WebView w=new WebView(this); WebSettings s=w.getSettings(); s.setJavaScriptEnabled(true); s.setDomStorageEnabled(true); w.setWebViewClient(new WebViewClient()); w.setWebChromeClient(new WebChromeClient()); setContentView(w); w.loadUrl(\"file:///android_asset/index.html\"); } }");
        write(new File(dir, "app/src/main/assets/index.html"), read(new File(this.currentProject, "main.html")));
        return dir;
    }

    private File makePythonAndroidProject() throws Exception {
        File dir = new File(this.workspace, "PYTHON_APK_BUILD");
        deleteTree(dir);
        dir.mkdirs();
        write(new File(dir, "main.py"), read(new File(this.currentProject, "main.py")));
        String spec = "[app]\ntitle = " + this.currentProject.getName() + "\npackage.name = " + this.currentProject.getName().replaceAll("[^A-Za-z0-9]", "") + "\npackage.domain = org.mimax.generated\nsource.dir = .\nsource.include_exts = py,kv,png,jpg,jpeg,json,txt\nversion = 1.0\nrequirements = python3,kivy\norientation = portrait\nfullscreen = 0\nandroid.permissions = INTERNET\nandroid.api = 34\nandroid.minapi = 26\nandroid.archs = armeabi-v7a, arm64-v8a\n\n[buildozer]\nlog_level = 2\nwarn_on_root = 1\n";
        write(new File(dir, "buildozer.spec"), spec);
        write(new File(dir, "README.txt"), "Mi_Max Ai Python APK project. Requires Linux, Buildozer, Android SDK and NDK on the connected PC. Kivy runtime is used.\n");
        return dir;
    }

    private void uploadProject(File project, String host, String token) throws Exception {
        File archive = new File(getCacheDir(), "mimax-code-project.zip");
        ZipOutputStream zip = new ZipOutputStream(new FileOutputStream(archive));
        try {
            ArrayList<File> files = new ArrayList<>();
            try {
                collect(project, files);
                byte[] buffer = new byte[8192];
                Iterator<File> it = files.iterator();
                while (it.hasNext()) {
                    File file = it.next();
                    String rel = project.toURI().relativize(file.toURI()).getPath();
                    zip.putNextEntry(new ZipEntry(rel));
                    FileInputStream in = new FileInputStream(file);
                    while (true) {
                        try {
                            int n = in.read(buffer);
                            if (n != -1) {
                                zip.write(buffer, 0, n);
                            }
                        } catch (Throwable th) {
                            try {
                                in.close();
                                throw th;
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                                throw th;
                            }
                        }
                    }
                    in.close();
                    zip.closeEntry();
                }
                zip.close();
                HttpURLConnection c = (HttpURLConnection) new URL(trimHost(host) + "/upload").openConnection();
                c.setRequestMethod("POST");
                c.setConnectTimeout(15000);
                c.setReadTimeout(180000);
                c.setDoOutput(true);
                c.setFixedLengthStreamingMode(archive.length());
                c.setRequestProperty("X-MiMax-Token", token);
                c.setRequestProperty("Content-Type", "application/zip");
                OutputStream out = c.getOutputStream();
                try {
                    FileInputStream in2 = new FileInputStream(archive);
                    try {
                        byte[] buffer2 = new byte[8192];
                        while (true) {
                            int n2 = in2.read(buffer2);
                            if (n2 == -1) {
                                break;
                            } else {
                                out.write(buffer2, 0, n2);
                            }
                        }
                        in2.close();
                        if (out != null) {
                            out.close();
                        }
                        int code = c.getResponseCode();
                        String body = readStream(code < 400 ? c.getInputStream() : c.getErrorStream());
                        c.disconnect();
                        archive.delete();
                        JSONObject response = new JSONObject(body);
                        if (code >= 400 || !response.optBoolean("ok")) {
                            throw new Exception(response.optString("error", "فشل رفع المشروع إلى الكمبيوتر"));
                        }
                    } finally {
                    }
                } finally {
                }
            } catch (Throwable th3) {
                th = th3;
                Throwable th4 = th;
                try {
                    zip.close();
                    throw th4;
                } catch (Throwable th5) {
                    th4.addSuppressed(th5);
                    throw th4;
                }
            }
        } catch (Throwable th6) {
            th = th6;
        }
    }

    private JSONObject postJson(String url, String token, JSONObject body, int timeout) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setRequestMethod("POST");
        c.setConnectTimeout(15000);
        c.setReadTimeout(timeout);
        c.setDoOutput(true);
        c.setRequestProperty("X-MiMax-Token", token);
        c.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        OutputStream out = c.getOutputStream();
        try {
            out.write(body.toString().getBytes("UTF-8"));
            if (out != null) {
                out.close();
            }
            int code = c.getResponseCode();
            JSONObject response = new JSONObject(readStream(code < 400 ? c.getInputStream() : c.getErrorStream()));
            c.disconnect();
            if (code < 400 || response.has("exit_code")) {
                return response;
            }
            throw new Exception(response.optString("error", "HTTP " + code));
        } catch (Throwable th) {
            if (out != null) {
                try {
                    out.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private File downloadApk(String host, String token, String endpoint) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(trimHost(host) + "/download/" + endpoint).openConnection();
        c.setRequestMethod("GET");
        c.setConnectTimeout(15000);
        c.setReadTimeout(120000);
        c.setRequestProperty("X-MiMax-Token", token);
        int code = c.getResponseCode();
        if (code != 200) {
            throw new Exception(readStream(c.getErrorStream()));
        }
        File out = new File(getCacheDir(), "mimax-" + endpoint + ".apk");
        InputStream in = c.getInputStream();
        try {
            FileOutputStream fos = new FileOutputStream(out);
            try {
                byte[] buffer = new byte[8192];
                while (true) {
                    int n = in.read(buffer);
                    if (n == -1) {
                        break;
                    }
                    fos.write(buffer, 0, n);
                }
                fos.close();
                if (in != null) {
                    in.close();
                }
                c.disconnect();
                if (out.length() < 1024) {
                    throw new Exception("ملف APK الناتج أصغر من المتوقع");
                }
                return out;
            } finally {
            }
        } catch (Throwable th) {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private String trimHost(String host) {
        return host.endsWith("/") ? host.substring(0, host.length() - 1) : host;
    }

    private String readStream(InputStream in) throws Exception {
        if (in == null) {
            return "";
        }
        BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
        try {
            StringBuilder b = new StringBuilder();
            while (true) {
                String line = r.readLine();
                if (line == null) {
                    String sb = b.toString();
                    r.close();
                    return sb;
                }
                b.append(line).append('\n');
            }
        } catch (Throwable th) {
            try {
                r.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private void collect(File dir, ArrayList<File> out) {
        File[] children = dir.listFiles();
        if (children == null) {
            return;
        }
        for (File f : children) {
            if (f.isDirectory()) {
                collect(f, out);
            } else {
                out.add(f);
            }
        }
    }

    private void write(File f, String text) throws Exception {
        File parent = f.getParentFile();
        if (parent != null) {
            parent.mkdirs();
        }
        FileOutputStream out = new FileOutputStream(f);
        try {
            out.write(text.getBytes("UTF-8"));
            out.close();
        } catch (Throwable th) {
            try {
                out.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private String read(File f) throws Exception {
        byte[] b = new byte[(int) f.length()];
        FileInputStream in = new FileInputStream(f);
        int p = 0;
        while (p < b.length) {
            try {
                int n = in.read(b, p, b.length - p);
                if (n <= 0) {
                    break;
                }
                p += n;
            } catch (Throwable th) {
                try {
                    in.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        in.close();
        return new String(b, "UTF-8");
    }

    private void deleteTree(File f) {
        if (f == null || !f.exists()) {
            return;
        }
        File[] children = f.listFiles();
        if (children != null) {
            for (File c : children) {
                deleteTree(c);
            }
        }
        f.delete();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int request, int result, Intent data) {
        InputStream in;
        FileOutputStream out;
        super.onActivityResult(request, result, data);
        if (request == IMPORT_PROJECT_FILE && result == -1 && data != null && data.getData() != null && this.currentProject != null) {
            try {
                in = getContentResolver().openInputStream(data.getData());
                try {
                    String name = "imported_" + System.currentTimeMillis();
                    String display = data.getData().getLastPathSegment();
                    if (display != null && display.matches("[A-Za-z0-9._-]{1,100}")) {
                        name = display;
                    }
                    File dest = new File(this.currentProject, name);
                    out = new FileOutputStream(dest);
                    try {
                        byte[] buf = new byte[8192];
                        while (true) {
                            int n = in.read(buf);
                            if (n == -1) {
                                break;
                            } else {
                                out.write(buf, 0, n);
                            }
                        }
                        out.close();
                        toast("تم استيراد الملف: " + name);
                        showProjectFiles();
                        if (in != null) {
                            in.close();
                        }
                    } finally {
                    }
                } finally {
                }
            } catch (Exception e) {
                toast("فشل استيراد الملف: " + e.getMessage());
            }
        }
        if (request == PICK_APP_ICON && result == -1 && data != null && data.getData() != null) {
            try {
                in = getContentResolver().openInputStream(data.getData());
                try {
                    out = new FileOutputStream(new File(getCacheDir(), "mimax-project-icon.png"));
                    try {
                        byte[] buffer = new byte[8192];
                        while (true) {
                            int n2 = in.read(buffer);
                            if (n2 == -1) {
                                break;
                            } else {
                                out.write(buffer, 0, n2);
                            }
                        }
                        this.selectedProjectIcon = new File(getCacheDir(), "mimax-project-icon.png");
                        toast("تم اختيار الأيقونة. اضغط إنشاء APK للمتابعة.");
                        out.close();
                        if (in != null) {
                            in.close();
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
                toast("تعذر قراءة الأيقونة: " + e2.getMessage());
            }
        }
        if (request == SAVE_APK && result == -1 && data != null && data.getData() != null && this.pendingApk != null) {
            try {
                InputStream in2 = new FileInputStream(this.pendingApk);
                try {
                    OutputStream out2 = getContentResolver().openOutputStream(data.getData());
                    try {
                        byte[] buffer2 = new byte[8192];
                        while (true) {
                            int n3 = in2.read(buffer2);
                            if (n3 == -1) {
                                break;
                            } else {
                                out2.write(buffer2, 0, n3);
                            }
                        }
                        toast("تم حفظ ملف APK بنجاح");
                        if (out2 != null) {
                            out2.close();
                        }
                        in2.close();
                    } finally {
                    }
                } finally {
                    try {
                        in2.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                }
            } catch (Exception e3) {
                toast("تعذر حفظ APK: " + e3.getMessage());
            }
        }
    }
}
