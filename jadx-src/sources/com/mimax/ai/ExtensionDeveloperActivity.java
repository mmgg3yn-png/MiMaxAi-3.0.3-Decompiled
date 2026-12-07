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
import android.widget.TextView;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public class ExtensionDeveloperActivity extends Activity {
    private String pendingProjectId;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Theme t = Theme.get(Store.theme());
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(1);
        page.setPadding(dp(16), dp(12), dp(16), dp(12));
        page.setBackgroundColor(t.base);
        TextView title = new TextView(this);
        title.setText("منشئ الإضافات");
        title.setTextSize(21.0f);
        title.setTextColor(t.tx);
        page.addView(title);
        TextView note = new TextView(this);
        note.setText("أنشئ إضافة .mt1 تعمل بعد تثبيتها دون إعادة بناء APK. اكتب javascript في خانة المعالج لاستخدام محرك JavaScript المدمج وواجهة API الآمنة.");
        note.setTextColor(t.mut);
        page.addView(note);
        final EditText id = field("المعرّف: example.my.extension");
        page.addView(id);
        final EditText name = field("اسم الإضافة");
        page.addView(name);
        final EditText label = field("عنوان الإجراء");
        page.addView(label);
        final EditText handler = field("معالج مدعوم مثل open_terminal أو logo_bin_extractor");
        page.addView(handler);
        Button make = new Button(this);
        make.setText("إنشاء manifest.json");
        page.addView(make);
        make.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionDeveloperActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionDeveloperActivity.this.m112lambda$onCreate$0$commimaxaiExtensionDeveloperActivity(id, name, handler, label, view);
            }
        });
        Button export = new Button(this);
        export.setText("تصدير المشروع كملف .mt1");
        page.addView(export);
        export.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionDeveloperActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionDeveloperActivity.this.m113lambda$onCreate$1$commimaxaiExtensionDeveloperActivity(id, view);
            }
        });
        Button back = new Button(this);
        back.setText("رجوع");
        page.addView(back);
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionDeveloperActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionDeveloperActivity.this.m114lambda$onCreate$2$commimaxaiExtensionDeveloperActivity(view);
            }
        });
        setContentView(page);
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-ExtensionDeveloperActivity, reason: not valid java name */
    /* synthetic */ void m112lambda$onCreate$0$commimaxaiExtensionDeveloperActivity(EditText id, EditText name, EditText handler, EditText label, View v) {
        try {
            String safeId = id.getText().toString().trim();
            String safeName = name.getText().toString().trim();
            String h = handler.getText().toString().trim();
            if (!safeId.matches("[A-Za-z0-9._-]{2,64}") || safeName.isEmpty() || h.isEmpty()) {
                throw new Exception("أكمل المعرّف والاسم والمعالج.");
            }
            JSONObject m = new JSONObject();
            m.put("id", safeId);
            m.put("name", safeName);
            m.put("version", "1.0.0");
            m.put("description", "إضافة تم إنشاؤها باستخدام Mi_Max Extension Developer.");
            m.put("runtime", "javascript".equals(h) ? "javascript" : "declarative");
            JSONObject action = new JSONObject();
            action.put("label", label.getText().toString().trim().isEmpty() ? safeName : label.getText().toString().trim());
            action.put("handler", h);
            m.put("action", action);
            JSONArray perms = new JSONArray();
            String[] strArr = {"ui_control", "theme_control", "app_settings", "app_navigation", "read_selected_file", "write_selected_file", "manage_extensions"};
            for (int i = 0; i < 7; i++) {
                String permission = strArr[i];
                perms.put(permission);
            }
            m.put("permissions", perms);
            File dir = new File(getFilesDir(), "extension_projects/" + safeId);
            if (!dir.exists() && !dir.mkdirs()) {
                throw new Exception("تعذر إنشاء مجلد المشروع.");
            }
            File out = new File(dir, "manifest.json");
            FileOutputStream stream = new FileOutputStream(out);
            stream.write(m.toString(2).getBytes("UTF-8"));
            stream.close();
            if ("javascript".equals(h)) {
                File js = new File(dir, "main.js");
                FileOutputStream script = new FileOutputStream(js);
                script.write("// Mi_Max Ai Extension API v2.0\napi.toast('Hello from your extension');\n// api.showUi(JSON.stringify({title:'My extension',items:[{type:'text',text:'Welcome'},{type:'button',text:'Open Logo tool',action:'tool:logo_bin'}]}));\n// api.applyTheme(JSON.stringify({base:'#10131F',surface:'#1B2030',surface2:'#252C40',line:'#39425B',tx:'#F3F5FF',mut:'#A8B0C8',ac:'#9A7BFF',er:'#FF6B86'}));\n// api.setAppSetting('temp','0.8');\n// api.openTool('extensions');\n".getBytes("UTF-8"));
                script.close();
            }
            new AlertDialog.Builder(this).setTitle("تم إنشاء القالب").setMessage(out.getAbsolutePath() + "\nيمكنك ضغط مجلد المشروع إلى ملف .mt1 بعد إضافة ملفاتك.").setPositiveButton("حسناً", (DialogInterface.OnClickListener) null).show();
        } catch (Exception e) {
            new AlertDialog.Builder(this).setMessage(e.getMessage()).setPositiveButton("حسناً", (DialogInterface.OnClickListener) null).show();
        }
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-ExtensionDeveloperActivity, reason: not valid java name */
    /* synthetic */ void m113lambda$onCreate$1$commimaxaiExtensionDeveloperActivity(EditText id, View v) {
        this.pendingProjectId = id.getText().toString().trim();
        if (!this.pendingProjectId.matches("[A-Za-z0-9._-]{2,64}")) {
            new AlertDialog.Builder(this).setMessage("أدخل معرّف مشروع صحيحاً أولاً.").setPositiveButton("حسناً", (DialogInterface.OnClickListener) null).show();
            return;
        }
        Intent pick = new Intent("android.intent.action.CREATE_DOCUMENT");
        pick.setType("application/zip");
        pick.putExtra("android.intent.extra.TITLE", this.pendingProjectId + ".mt1");
        startActivityForResult(pick, 7310);
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-ExtensionDeveloperActivity, reason: not valid java name */
    /* synthetic */ void m114lambda$onCreate$2$commimaxaiExtensionDeveloperActivity(View v) {
        finish();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != 7310 || resultCode != -1 || data == null || data.getData() == null || this.pendingProjectId == null) {
            return;
        }
        try {
            File dir = new File(getFilesDir(), "extension_projects/" + this.pendingProjectId);
            OutputStream raw = getContentResolver().openOutputStream(data.getData());
            if (raw == null) {
                throw new Exception("تعذر فتح ملف التصدير.");
            }
            ZipOutputStream zip = new ZipOutputStream(raw);
            zipTree(dir, dir, zip);
            zip.close();
            new AlertDialog.Builder(this).setMessage("تم تصدير ملف الإضافة .mt1").setPositiveButton("حسناً", (DialogInterface.OnClickListener) null).show();
        } catch (Exception e) {
            new AlertDialog.Builder(this).setMessage("فشل التصدير: " + e.getMessage()).setPositiveButton("حسناً", (DialogInterface.OnClickListener) null).show();
        }
    }

    private void zipTree(File root, File current, ZipOutputStream zip) throws Exception {
        File[] children = current.listFiles();
        if (children == null) {
            return;
        }
        byte[] buffer = new byte[8192];
        for (File child : children) {
            if (child.isDirectory()) {
                zipTree(root, child, zip);
            } else {
                String name = root.toURI().relativize(child.toURI()).getPath();
                zip.putNextEntry(new ZipEntry(name));
                FileInputStream in = new FileInputStream(child);
                while (true) {
                    int n = in.read(buffer);
                    if (n == -1) {
                        break;
                    } else {
                        zip.write(buffer, 0, n);
                    }
                }
                in.close();
                zip.closeEntry();
            }
        }
    }

    private EditText field(String hint) {
        EditText e = new EditText(this);
        e.setSingleLine(true);
        e.setHint(hint);
        return e;
    }
}
