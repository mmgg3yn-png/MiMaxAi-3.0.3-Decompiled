package com.mimax.ai;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.mimax.ai.ExtensionEngine;
import java.io.File;
import java.io.FileInputStream;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.javascript.ES6Iterator;

/* loaded from: classes4.dex */
public class ExtensionScreenActivity extends Activity {
    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    private void toast(String s) {
        Toast.makeText(this, s, 1).show();
    }

    @Override // android.app.Activity
    public void onCreate(Bundle b) {
        super.onCreate(b);
        Store.init(this);
        String id = getIntent().getStringExtra("extension_id");
        ExtensionEngine.Item item = new ExtensionEngine(this).find(id == null ? "" : id);
        if (item == null || !item.enabled || !"ui".equals(item.manifest.optString("type", ""))) {
            finish();
            return;
        }
        try {
            File f = new File(item.dir, "app/screen.json");
            if (!f.isFile() || f.length() > 262144) {
                throw new Exception("ملف الشاشة غير صالح");
            }
            byte[] bytes = new byte[(int) f.length()];
            FileInputStream in = new FileInputStream(f);
            int p = 0;
            while (p < bytes.length) {
                try {
                    int n = in.read(bytes, p, bytes.length - p);
                    if (n <= 0) {
                        break;
                    } else {
                        p += n;
                    }
                } finally {
                }
            }
            in.close();
            JSONObject spec = new JSONObject(new String(bytes, "UTF-8"));
            JSONArray components = spec.optJSONArray("components");
            if (components == null || components.length() > 40) {
                throw new Exception("عدد العناصر غير صالح");
            }
            getWindow().setStatusBarColor(-15261395);
            getWindow().setNavigationBarColor(-15261395);
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            linearLayout.setPadding(dp(14), dp(10), dp(14), dp(10));
            linearLayout.setBackgroundColor(-854793);
            TextView title = new TextView(this);
            title.setText(spec.optString("title", item.name));
            title.setTextSize(21.0f);
            title.setTextColor(-15261395);
            title.setTypeface(null, 1);
            linearLayout.addView(title);
            ScrollView sc = new ScrollView(this);
            LinearLayout body = new LinearLayout(this);
            body.setOrientation(1);
            body.setPadding(0, dp(10), 0, dp(10));
            sc.addView(body);
            for (int i = 0; i < components.length(); i++) {
                addComponent(body, components.getJSONObject(i));
            }
            linearLayout.addView(sc, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            Button close = new Button(this);
            close.setText("إغلاق");
            close.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionScreenActivity$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ExtensionScreenActivity.this.m136lambda$onCreate$0$commimaxaiExtensionScreenActivity(view);
                }
            });
            linearLayout.addView(close);
            setContentView(linearLayout);
            AppPalette.apply(this, linearLayout);
        } catch (Exception e) {
            toast("تعذر فتح الإضافة: " + e.getMessage());
            finish();
        }
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-ExtensionScreenActivity, reason: not valid java name */
    /* synthetic */ void m136lambda$onCreate$0$commimaxaiExtensionScreenActivity(View v) {
        finish();
    }

    private void addComponent(LinearLayout parent, final JSONObject c) throws Exception {
        String type = c.optString("type");
        String value = c.optString("text", "");
        if (value.length() > 500) {
            throw new Exception("نص عنصر طويل");
        }
        if ("text".equals(type)) {
            TextView t = new TextView(this);
            t.setText(value);
            t.setTextSize("title".equals(c.optString("style")) ? 18.0f : 14.0f);
            t.setTextColor(-15261395);
            t.setPadding(dp(4), dp(8), dp(4), dp(8));
            parent.addView(t);
            return;
        }
        if ("button".equals(type)) {
            Button b = new Button(this);
            b.setText(value);
            b.setAllCaps(false);
            parent.addView(b, new LinearLayout.LayoutParams(-1, dp(48)));
            b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionScreenActivity$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ExtensionScreenActivity.this.m135lambda$addComponent$1$commimaxaiExtensionScreenActivity(c, view);
                }
            });
            return;
        }
        throw new Exception("نوع عنصر غير مدعوم");
    }

    /* renamed from: lambda$addComponent$1$com-mimax-ai-ExtensionScreenActivity, reason: not valid java name */
    /* synthetic */ void m135lambda$addComponent$1$commimaxaiExtensionScreenActivity(JSONObject c, View v) {
        runAction(c.optString("action"), c.optString(ES6Iterator.VALUE_PROPERTY));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private void runAction(String action, String value) {
        char c;
        Class<?> target;
        try {
            if ("toast".equals(action)) {
                toast(value);
                return;
            }
            if ("openUrl".equals(action)) {
                if (value.startsWith("https://")) {
                    startActivity(new Intent("android.intent.action.VIEW", Uri.parse(value)));
                    return;
                } else {
                    toast("يسمح بروابط HTTPS فقط");
                    return;
                }
            }
            if ("openTool".equals(action)) {
                switch (value.hashCode()) {
                    case -1809421292:
                        if (value.equals("extensions")) {
                            c = 6;
                            break;
                        }
                        c = 65535;
                        break;
                    case -1572780053:
                        if (value.equals("developer_studio")) {
                            c = 3;
                            break;
                        }
                        c = 65535;
                        break;
                    case -1396673086:
                        if (value.equals("backup")) {
                            c = 5;
                            break;
                        }
                        c = 65535;
                        break;
                    case -1181248900:
                        if (value.equals("terminal")) {
                            c = 0;
                            break;
                        }
                        c = 65535;
                        break;
                    case -475935476:
                        if (value.equals("theme_studio")) {
                            c = 4;
                            break;
                        }
                        c = 65535;
                        break;
                    case 92750597:
                        if (value.equals("agent")) {
                            c = 2;
                            break;
                        }
                        c = 65535;
                        break;
                    case 150940456:
                        if (value.equals("browser")) {
                            c = 1;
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
                        target = TerminalActivity.class;
                        break;
                    case 1:
                        target = BrowserActivity.class;
                        break;
                    case 2:
                        target = AgentActivity.class;
                        break;
                    case 3:
                        target = DeveloperStudioActivity.class;
                        break;
                    case 4:
                        target = ThemeStudioActivity.class;
                        break;
                    case 5:
                        target = BackupActivity.class;
                        break;
                    case 6:
                        target = ExtensionActivity.class;
                        break;
                    default:
                        toast("الأداة غير متاحة");
                        return;
                }
                startActivity(new Intent(this, target));
                return;
            }
            toast("إجراء غير مدعوم");
        } catch (Exception e) {
            toast("تعذر تنفيذ الإجراء: " + e.getMessage());
        }
    }
}
