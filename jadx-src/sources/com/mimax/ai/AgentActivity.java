package com.mimax.ai;

import android.app.Activity;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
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
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public class AgentActivity extends Activity {
    private static final int EXPORT_WORKSPACE = 72;
    private static final int PICK_FILE = 71;
    private Button apply;
    private TextView output;
    private EditText pcHost;
    private EditText pcToken;
    private EditText task;
    private File workspace;
    private String attachedName = "";
    private String attachedText = "";
    private JSONArray pending = new JSONArray();

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        this.workspace = new File(getFilesDir(), "workspace");
        if (!this.workspace.exists()) {
            this.workspace.mkdirs();
        }
        getWindow().setStatusBarColor(-15261395);
        getWindow().setNavigationBarColor(-15261395);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setPadding(dp(12), dp(8), dp(12), dp(8));
        root.setBackgroundColor(-723208);
        TextView title = new TextView(this);
        title.setText("Mi_Max Ai Agent");
        title.setTextSize(20.0f);
        title.setTextColor(-15261395);
        title.setGravity(16);
        root.addView(title, new LinearLayout.LayoutParams(-1, dp(48)));
        TextView info = new TextView(this);
        info.setText("وكيل برمجي يعمل بنموذج OpenRouter. يستورد مشروع ZIP، يقرأ ملفاته ويقترح تعديلات لا تُحفظ إلا بعد موافقتك. يمكنك رفع مساحة العمل إلى الكمبيوتر وتشغيل بناء Gradle.");
        info.setTextColor(-11312525);
        info.setTextSize(13.0f);
        root.addView(info);
        this.task = new EditText(this);
        this.task.setHint("اكتب المهمة: حلّل ملفاً، أنشئ كوداً، أو عدّل مشروعاً داخل مساحة العمل...");
        this.task.setTextSize(14.0f);
        this.task.setMinLines(3);
        this.task.setGravity(8388659);
        this.task.setBackgroundColor(-1);
        this.task.setPadding(dp(10), dp(8), dp(10), dp(8));
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(-1, -2);
        tp.topMargin = dp(10);
        root.addView(this.task, tp);
        Button pick = new Button(this);
        pick.setText("استيراد ملف نصي أو مشروع ZIP");
        pick.setAllCaps(false);
        root.addView(pick, new LinearLayout.LayoutParams(-1, dp(44)));
        pick.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AgentActivity.this.m4lambda$onCreate$0$commimaxaiAgentActivity(view);
            }
        });
        this.pcHost = new EditText(this);
        this.pcHost.setSingleLine(true);
        this.pcHost.setHint("عنوان PC Bridge مثل http://192.168.1.5:8765");
        this.pcHost.setTextSize(13.0f);
        this.pcHost.setTextColor(-15261395);
        this.pcHost.setBackgroundColor(-1);
        this.pcHost.setPadding(dp(10), 0, dp(10), 0);
        root.addView(this.pcHost, new LinearLayout.LayoutParams(-1, dp(44)));
        this.pcToken = new EditText(this);
        this.pcToken.setSingleLine(true);
        this.pcToken.setHint("رمز PC Bridge");
        this.pcToken.setTextSize(13.0f);
        this.pcToken.setTextColor(-15261395);
        this.pcToken.setBackgroundColor(-1);
        this.pcToken.setPadding(dp(10), 0, dp(10), 0);
        root.addView(this.pcToken, new LinearLayout.LayoutParams(-1, dp(44)));
        Button uploadPc = new Button(this);
        uploadPc.setText("رفع مساحة العمل إلى الكمبيوتر");
        uploadPc.setAllCaps(false);
        root.addView(uploadPc, new LinearLayout.LayoutParams(-1, dp(44)));
        uploadPc.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AgentActivity.this.m5lambda$onCreate$1$commimaxaiAgentActivity(view);
            }
        });
        Button buildPc = new Button(this);
        buildPc.setText("بناء APK على الكمبيوتر");
        buildPc.setAllCaps(false);
        root.addView(buildPc, new LinearLayout.LayoutParams(-1, dp(44)));
        buildPc.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AgentActivity.this.m6lambda$onCreate$2$commimaxaiAgentActivity(view);
            }
        });
        Button send = new Button(this);
        send.setText("إرسال المهمة إلى الوكيل");
        send.setAllCaps(false);
        root.addView(send, new LinearLayout.LayoutParams(-1, dp(46)));
        send.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AgentActivity.this.m7lambda$onCreate$3$commimaxaiAgentActivity(view);
            }
        });
        ScrollView sc = new ScrollView(this);
        this.output = new TextView(this);
        this.output.setText("مساحة العمل: " + this.workspace.getAbsolutePath() + "\nارفق ملفاً أو اكتب مهمة ثم أرسلها.");
        this.output.setTextColor(-15261395);
        this.output.setTextSize(13.0f);
        this.output.setTextIsSelectable(true);
        this.output.setPadding(dp(10), dp(10), dp(10), dp(10));
        this.output.setBackgroundColor(-1);
        sc.addView(this.output);
        LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        sp.topMargin = dp(8);
        root.addView(sc, sp);
        this.apply = new Button(this);
        this.apply.setText("اعتماد التغييرات وحفظ الملفات");
        this.apply.setAllCaps(false);
        this.apply.setEnabled(false);
        root.addView(this.apply, new LinearLayout.LayoutParams(-1, dp(48)));
        this.apply.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AgentActivity.this.m8lambda$onCreate$4$commimaxaiAgentActivity(view);
            }
        });
        Button exportWorkspace = new Button(this);
        exportWorkspace.setText("تصدير مساحة العمل ZIP");
        exportWorkspace.setAllCaps(false);
        root.addView(exportWorkspace, new LinearLayout.LayoutParams(-1, dp(44)));
        exportWorkspace.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AgentActivity.this.m9lambda$onCreate$5$commimaxaiAgentActivity(view);
            }
        });
        Button back = new Button(this);
        back.setText("العودة إلى Mi_Max Ai");
        back.setAllCaps(false);
        root.addView(back, new LinearLayout.LayoutParams(-1, dp(42)));
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AgentActivity.this.m10lambda$onCreate$6$commimaxaiAgentActivity(view);
            }
        });
        setContentView(root);
        AppPalette.apply(this, root);
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m4lambda$onCreate$0$commimaxaiAgentActivity(View v) {
        pickFile();
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m5lambda$onCreate$1$commimaxaiAgentActivity(View v) {
        uploadWorkspaceToPc();
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m6lambda$onCreate$2$commimaxaiAgentActivity(View v) {
        buildOnPc();
    }

    /* renamed from: lambda$onCreate$3$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m7lambda$onCreate$3$commimaxaiAgentActivity(View v) {
        runAgent();
    }

    /* renamed from: lambda$onCreate$4$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m8lambda$onCreate$4$commimaxaiAgentActivity(View v) {
        applyActions();
    }

    /* renamed from: lambda$onCreate$5$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m9lambda$onCreate$5$commimaxaiAgentActivity(View v) {
        Intent i = new Intent("android.intent.action.CREATE_DOCUMENT");
        i.addCategory("android.intent.category.OPENABLE");
        i.setType("application/zip");
        i.putExtra("android.intent.extra.TITLE", "MiMaxAi-workspace.zip");
        startActivityForResult(i, 72);
    }

    /* renamed from: lambda$onCreate$6$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m10lambda$onCreate$6$commimaxaiAgentActivity(View v) {
        finish();
    }

    private void pickFile() {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.setType("*/*");
        i.addCategory("android.intent.category.OPENABLE");
        try {
            startActivityForResult(i, 71);
        } catch (Exception e) {
            toast("تعذر فتح منتقي الملفات");
        }
    }

    @Override // android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != -1 || data == null || data.getData() == null) {
            return;
        }
        Uri uri = data.getData();
        try {
            if (requestCode == 72) {
                exportWorkspaceTo(uri);
                return;
            }
            if (requestCode != 71) {
                return;
            }
            String name = displayName(uri);
            if (name.toLowerCase().endsWith(".zip")) {
                importZip(uri);
                this.attachedName = name;
                this.attachedText = "تم استيراد مشروع ZIP إلى مساحة العمل.\n" + snapshot();
                toast("تم فك المشروع داخل مساحة العمل");
                return;
            }
            InputStream in = getContentResolver().openInputStream(uri);
            byte[] buf = new byte[8192];
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            while (true) {
                int n = in.read(buf);
                if (n == -1 || out.size() >= 102400) {
                    break;
                } else {
                    out.write(buf, 0, n);
                }
            }
            in.close();
            this.attachedText = new String(out.toByteArray(), "UTF-8");
            this.attachedName = name;
            toast("تم إرفاق الملف: " + this.attachedName);
        } catch (Exception e) {
            toast("تعذرت العملية: " + e.getMessage());
        }
    }

    private String pcBase() {
        String base = this.pcHost.getText().toString().trim().replaceAll("/+$", "");
        if ((!base.startsWith("http://") && !base.startsWith("https://")) || this.pcToken.getText().toString().trim().isEmpty()) {
            throw new IllegalArgumentException("أدخل عنوان الكمبيوتر ورمز الاتصال أولاً.");
        }
        return base;
    }

    private void uploadWorkspaceToPc() {
        final String key = this.pcToken.getText().toString().trim();
        try {
            final String base = pcBase();
            this.output.setText("جارٍ ضغط مساحة العمل وإرسالها إلى الكمبيوتر...");
            new Thread(new Runnable() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    AgentActivity.this.m16lambda$uploadWorkspaceToPc$9$commimaxaiAgentActivity(base, key);
                }
            }).start();
        } catch (Exception e) {
            toast(e.getMessage());
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:53:0x0190  */
    /* JADX WARN: Removed duplicated region for block: B:57:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:58:0x0193 A[Catch: all -> 0x01b1, TryCatch #1 {all -> 0x01b1, blocks: (B:25:0x00c3, B:26:0x00d6, B:28:0x00dd, B:30:0x00e1, B:32:0x00ef, B:33:0x00f8, B:34:0x010e, B:36:0x0115, B:38:0x0119, B:40:0x0133, B:41:0x015f, B:48:0x0155, B:49:0x00f4, B:51:0x017f, B:54:0x0197, B:58:0x0193), top: B:2:0x000e }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x01b8  */
    /* renamed from: lambda$uploadWorkspaceToPc$9$com-mimax-ai-AgentActivity, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m16lambda$uploadWorkspaceToPc$9$commimaxaiAgentActivity(java.lang.String r22, java.lang.String r23) {
        /*
            Method dump skipped, instructions count: 444
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.AgentActivity.m16lambda$uploadWorkspaceToPc$9$commimaxaiAgentActivity(java.lang.String, java.lang.String):void");
    }

    /* renamed from: lambda$uploadWorkspaceToPc$7$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m14lambda$uploadWorkspaceToPc$7$commimaxaiAgentActivity(String message) {
        this.output.setText(message);
    }

    /* renamed from: lambda$uploadWorkspaceToPc$8$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m15lambda$uploadWorkspaceToPc$8$commimaxaiAgentActivity(String message) {
        this.output.setText(message);
    }

    private void buildOnPc() {
        final String key = this.pcToken.getText().toString().trim();
        try {
            final String base = pcBase();
            this.output.setText("جارٍ تشغيل Gradle على الكمبيوتر...");
            new Thread(new Runnable() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    AgentActivity.this.m3lambda$buildOnPc$12$commimaxaiAgentActivity(base, key);
                }
            }).start();
        } catch (Exception e) {
            toast(e.getMessage());
        }
    }

    /* renamed from: lambda$buildOnPc$12$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m3lambda$buildOnPc$12$commimaxaiAgentActivity(String base, String key) {
        HttpURLConnection c = null;
        try {
            try {
                c = (HttpURLConnection) new URL(base + "/run").openConnection();
                c.setRequestMethod("POST");
                c.setConnectTimeout(15000);
                c.setReadTimeout(950000);
                c.setDoOutput(true);
                c.setRequestProperty("X-MiMax-Token", key);
                c.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                JSONObject body = new JSONObject();
                body.put("command", "gradle --no-daemon :app:assembleDebug");
                OutputStream out = c.getOutputStream();
                out.write(body.toString().getBytes("UTF-8"));
                out.close();
                int status = c.getResponseCode();
                InputStream response = status < 400 ? c.getInputStream() : c.getErrorStream();
                BufferedReader reader = new BufferedReader(new InputStreamReader(response, "UTF-8"));
                StringBuilder text = new StringBuilder();
                while (true) {
                    String line = reader.readLine();
                    if (line == null) {
                        break;
                    } else {
                        text.append(line).append('\n');
                    }
                }
                reader.close();
                JSONObject result = new JSONObject(text.toString());
                final String message = result.optString("output", result.optString("error", "لا توجد مخرجات")) + "\nHTTP " + status + " — exit " + result.optInt("exit_code", -1);
                runOnUiThread(new Runnable() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        AgentActivity.this.m1lambda$buildOnPc$10$commimaxaiAgentActivity(message);
                    }
                });
                if (c == null) {
                    return;
                }
            } catch (Exception e) {
                final String message2 = "فشل البناء عن بعد: " + (e.getMessage() == null ? "خطأ غير معروف" : e.getMessage());
                runOnUiThread(new Runnable() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda7
                    @Override // java.lang.Runnable
                    public final void run() {
                        AgentActivity.this.m2lambda$buildOnPc$11$commimaxaiAgentActivity(message2);
                    }
                });
                if (c == null) {
                    return;
                }
            }
            c.disconnect();
        } catch (Throwable th) {
            if (c != null) {
                c.disconnect();
            }
            throw th;
        }
    }

    /* renamed from: lambda$buildOnPc$10$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m1lambda$buildOnPc$10$commimaxaiAgentActivity(String message) {
        this.output.setText(message);
    }

    /* renamed from: lambda$buildOnPc$11$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m2lambda$buildOnPc$11$commimaxaiAgentActivity(String message) {
        this.output.setText(message);
    }

    private String displayName(Uri uri) {
        Cursor c = getContentResolver().query(uri, null, null, null, null);
        if (c != null) {
            try {
                int i = c.getColumnIndex("_display_name");
                if (i >= 0 && c.moveToFirst()) {
                    return c.getString(i);
                }
            } finally {
                c.close();
            }
        }
        return uri.getLastPathSegment() == null ? "attached.txt" : uri.getLastPathSegment();
    }

    /* JADX WARN: Code restructure failed: missing block: B:44:0x00e5, code lost:
    
        throw new java.lang.Exception("مسار غير آمن داخل ملف ZIP.");
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void importZip(android.net.Uri r18) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 243
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.AgentActivity.importZip(android.net.Uri):void");
    }

    private void exportWorkspaceTo(Uri uri) throws Exception {
        OutputStream raw = getContentResolver().openOutputStream(uri);
        ZipOutputStream zip = new ZipOutputStream(raw);
        ArrayList<File> files = new ArrayList<>();
        collectAll(this.workspace, files, 2000);
        byte[] buffer = new byte[8192];
        long total = 0;
        Iterator<File> it = files.iterator();
        while (it.hasNext()) {
            File f = it.next();
            total += f.length();
            if (total > 104857600) {
                throw new Exception("مساحة العمل أكبر من حد التصدير (100MB).");
            }
            String rel = this.workspace.toURI().relativize(f.toURI()).getPath();
            zip.putNextEntry(new ZipEntry(rel));
            FileInputStream in = new FileInputStream(f);
            while (true) {
                int n = in.read(buffer);
                if (n != -1) {
                    zip.write(buffer, 0, n);
                }
            }
            in.close();
            zip.closeEntry();
        }
        zip.finish();
        zip.close();
        toast("تم تصدير ملفات مساحة العمل");
    }

    private void collectAll(File dir, ArrayList<File> out, int limit) {
        File[] list;
        if (out.size() < limit && (list = dir.listFiles()) != null) {
            for (File f : list) {
                if (out.size() >= limit) {
                    return;
                }
                if (f.isDirectory()) {
                    collectAll(f, out, limit);
                } else {
                    out.add(f);
                }
            }
        }
    }

    private String snapshot() {
        StringBuilder b = new StringBuilder();
        ArrayList<File> files = new ArrayList<>();
        collect(this.workspace, files);
        int total = 0;
        Iterator<File> it = files.iterator();
        while (it.hasNext()) {
            File f = it.next();
            if (files.size() > 20) {
                break;
            }
            String rel = this.workspace.toURI().relativize(f.toURI()).getPath();
            b.append("\n--- ").append(rel).append(" ---\n");
            if (f.length() > 24576 || total > 102400) {
                b.append("[ملف غير نصي أو كبير؛ لم يُضمَّن محتواه]\n");
            } else {
                try {
                    FileInputStream in = new FileInputStream(f);
                    byte[] data = new byte[(int) f.length()];
                    int n = in.read(data);
                    in.close();
                    String text = new String(data, 0, Math.max(0, n), "UTF-8");
                    if (text.indexOf(0) >= 0) {
                        b.append("[محتوى ثنائي]\n");
                    } else {
                        b.append(text).append('\n');
                        total += n;
                    }
                } catch (Exception e) {
                    b.append("[تعذرت القراءة]\n");
                }
            }
        }
        if (files.isEmpty()) {
            b.append("\n[مساحة العمل فارغة]");
        }
        return b.toString();
    }

    private void collect(File dir, ArrayList<File> out) {
        File[] list;
        if (out.size() < 20 && (list = dir.listFiles()) != null) {
            for (File f : list) {
                if (out.size() >= 20) {
                    return;
                }
                if (f.isDirectory()) {
                    collect(f, out);
                } else {
                    out.add(f);
                }
            }
        }
    }

    private void runAgent() {
        final String request = this.task.getText().toString().trim();
        if (request.isEmpty()) {
            toast("اكتب المهمة أولاً");
            return;
        }
        if (Store.key().isEmpty()) {
            toast("أضف مفتاح OpenRouter من الإعدادات أولاً");
            return;
        }
        this.output.setText("الوكيل يحلل المهمة وملفات مساحة العمل...");
        this.apply.setEnabled(false);
        this.pending = new JSONArray();
        new Thread(new Runnable() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                AgentActivity.this.m13lambda$runAgent$15$commimaxaiAgentActivity(request);
            }
        }).start();
    }

    /* renamed from: lambda$runAgent$15$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m13lambda$runAgent$15$commimaxaiAgentActivity(String request) {
        String str;
        String context;
        JSONArray msgs;
        String str2 = "";
        try {
            JSONArray msgs2 = new JSONArray();
            JSONObject sys = new JSONObject();
            sys.put("role", "system");
            sys.put("content", "أنت وكيل برمجي داخل تطبيق Mi_Max Ai. حلّل الملفات والمهمة. لا تدّع تنفيذ شيء. أعد JSON صالحاً فقط بالشكل: {\"reply\":\"شرح عربي موجز\",\"actions\":[{\"type\":\"write_file\",\"path\":\"relative/path\",\"content\":\"full file content\"}]}. أنشئ ملفات كاملة أو تعديلات كاملة فقط عند الحاجة. لا تستخدم مسارات مطلقة أو .. ولا تحذف ملفات. لا تضف أوامر خطرة أو أوامر تفليش. إذا لم تكن متأكداً فاطلب معلومات بدلاً من التخمين. لا تضع Markdown fences حول JSON.");
            msgs2.put(sys);
            JSONObject user = new JSONObject();
            user.put("role", "user");
            String context2 = "المهمة: " + request + "\n\nملفات مساحة العمل الحالية:" + snapshot();
            if (!this.attachedText.isEmpty()) {
                context2 = context2 + "\n\nالملف المرفق (" + this.attachedName + "):\n" + this.attachedText;
            }
            user.put("content", context2);
            msgs2.put(user);
            String model = Models.resolve(Store.model());
            String response = Api.chat(Store.key(), model, msgs2, Math.min(0.4d, Store.temp()), false, null, null);
            JSONObject parsed = parse(response);
            final String reply = parsed.optString("reply", response);
            JSONArray actions = parsed.optJSONArray("actions");
            final JSONArray safe = new JSONArray();
            if (actions != null) {
                int i = 0;
                while (i < actions.length() && i < 10) {
                    JSONObject a = actions.optJSONObject(i);
                    if (a != null) {
                        context = context2;
                        if ("write_file".equals(a.optString("type"))) {
                            String path = a.optString("path", str2);
                            String content = a.optString("content", str2);
                            if (validPath(path)) {
                                str = str2;
                                msgs = msgs2;
                                if (content.length() <= 500000) {
                                    JSONObject clean = new JSONObject();
                                    clean.put("type", "write_file");
                                    clean.put("path", path);
                                    clean.put("content", content);
                                    safe.put(clean);
                                }
                            } else {
                                str = str2;
                                msgs = msgs2;
                            }
                        } else {
                            str = str2;
                            msgs = msgs2;
                        }
                    } else {
                        str = str2;
                        context = context2;
                        msgs = msgs2;
                    }
                    i++;
                    context2 = context;
                    str2 = str;
                    msgs2 = msgs;
                }
            }
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    AgentActivity.this.m11lambda$runAgent$13$commimaxaiAgentActivity(safe, reply);
                }
            });
        } catch (Exception e) {
            final String msg = e.getMessage() == null ? "تعذر تنفيذ المهمة" : e.getMessage();
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.AgentActivity$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    AgentActivity.this.m12lambda$runAgent$14$commimaxaiAgentActivity(msg);
                }
            });
        }
    }

    /* renamed from: lambda$runAgent$13$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m11lambda$runAgent$13$commimaxaiAgentActivity(JSONArray finalActions, String finalReply) {
        this.pending = finalActions;
        this.output.setText(finalReply + (this.pending.length() > 0 ? "\n\nملفات مقترحة للتعديل:" : "\n\nلا توجد تغييرات ملفات معلّقة."));
        for (int i = 0; i < this.pending.length(); i++) {
            JSONObject a = this.pending.optJSONObject(i);
            this.output.append("\n\n• " + a.optString("path") + " (" + a.optString("content").length() + " حرف)");
        }
        this.apply.setEnabled(this.pending.length() > 0);
    }

    /* renamed from: lambda$runAgent$14$com-mimax-ai-AgentActivity, reason: not valid java name */
    /* synthetic */ void m12lambda$runAgent$14$commimaxaiAgentActivity(String msg) {
        this.output.setText("فشل الوكيل: " + msg);
    }

    private JSONObject parse(String text) throws Exception {
        int start = text.indexOf(123);
        int end = text.lastIndexOf(125);
        if (start < 0 || end <= start) {
            throw new Exception("النموذج لم يُرجع JSON صالحاً. أعد المحاولة.");
        }
        return new JSONObject(text.substring(start, end + 1));
    }

    private boolean validPath(String path) {
        if (path == null || path.trim().isEmpty() || path.startsWith("/") || path.contains("..") || path.contains("\\") || path.length() > 180) {
            return false;
        }
        File f = new File(this.workspace, path);
        try {
            String base = this.workspace.getCanonicalPath();
            String full = f.getCanonicalPath();
            if (!full.startsWith(base + File.separator)) {
                if (!full.equals(base)) {
                    return false;
                }
            }
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    private void applyActions() {
        int done = 0;
        for (int i = 0; i < this.pending.length(); i++) {
            try {
                JSONObject a = this.pending.getJSONObject(i);
                String path = a.getString("path");
                if (validPath(path)) {
                    File f = new File(this.workspace, path);
                    File parent = f.getParentFile();
                    if (parent != null && !parent.exists()) {
                        parent.mkdirs();
                    }
                    FileOutputStream out = new FileOutputStream(f, false);
                    out.write(a.getString("content").getBytes("UTF-8"));
                    out.close();
                    done++;
                }
            } catch (Exception e) {
                toast("فشل الحفظ: " + e.getMessage());
                return;
            }
        }
        this.pending = new JSONArray();
        this.apply.setEnabled(false);
        this.output.append("\n\nتم حفظ " + done + " ملف داخل مساحة العمل الخاصة بالتطبيق.");
        toast("تم تطبيق التغييرات");
    }

    private void toast(String s) {
        Toast.makeText(this, s, 0).show();
    }
}
