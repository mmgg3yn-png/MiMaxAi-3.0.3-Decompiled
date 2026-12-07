package com.mimax.ai;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/* loaded from: classes4.dex */
public class RemotePcActivity extends Activity {
    private EditText command;
    private EditText confirm;
    private LinearLayout container;
    private EditText host;
    private TextView output;
    private EditText token;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().setStatusBarColor(-15261395);
        getWindow().setNavigationBarColor(-15261395);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setPadding(dp(12), dp(8), dp(12), dp(8));
        root.setBackgroundColor(-723208);
        this.container = root;
        TextView title = new TextView(this);
        title.setText("اتصال الكمبيوتر — ADB / Fastboot");
        title.setTextColor(-15261395);
        title.setTextSize(19.0f);
        root.addView(title, new LinearLayout.LayoutParams(-1, dp(48)));
        TextView note = new TextView(this);
        note.setText("شغّل pc-agent/mimax_pc_agent.py على الكمبيوتر أولاً. الهاتف والكمبيوتر يجب أن يكونا على نفس شبكة Wi‑Fi. الاتصال محلي برمز عشوائي.");
        note.setTextColor(-11378318);
        note.setTextSize(13.0f);
        root.addView(note);
        this.host = field("عنوان الكمبيوتر", "http://192.168.1.100:8765");
        this.token = field("رمز الاتصال", "");
        Button connect = new Button(this);
        connect.setText("اختبار الاتصال");
        connect.setAllCaps(false);
        root.addView(connect, new LinearLayout.LayoutParams(-1, dp(44)));
        connect.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.RemotePcActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RemotePcActivity.this.m366lambda$onCreate$0$commimaxaiRemotePcActivity(view);
            }
        });
        this.command = field("أمر ADB / Fastboot", "adb devices");
        this.confirm = field("تأكيد إضافي للتفليش فقط", "");
        this.confirm.setHint("اتركه فارغاً إلا إذا كنت متأكداً — اكتب FLASH");
        Button run = new Button(this);
        run.setText("تنفيذ الأمر على الكمبيوتر");
        run.setAllCaps(false);
        root.addView(run, new LinearLayout.LayoutParams(-1, dp(48)));
        run.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.RemotePcActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RemotePcActivity.this.m367lambda$onCreate$1$commimaxaiRemotePcActivity(view);
            }
        });
        ScrollView sc = new ScrollView(this);
        this.output = new TextView(this);
        this.output.setText("لم يتم الاتصال بعد.");
        this.output.setTextColor(-15261395);
        this.output.setTextSize(13.0f);
        this.output.setTextIsSelectable(true);
        this.output.setPadding(dp(10), dp(10), dp(10), dp(10));
        this.output.setBackgroundColor(-1);
        sc.addView(this.output);
        root.addView(sc, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        Button back = new Button(this);
        back.setText("العودة إلى Mi_Max Ai");
        back.setAllCaps(false);
        root.addView(back, new LinearLayout.LayoutParams(-1, dp(42)));
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.RemotePcActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RemotePcActivity.this.m368lambda$onCreate$2$commimaxaiRemotePcActivity(view);
            }
        });
        setContentView(root);
        AppPalette.apply(this, root);
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-RemotePcActivity, reason: not valid java name */
    /* synthetic */ void m366lambda$onCreate$0$commimaxaiRemotePcActivity(View v) {
        request(false);
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-RemotePcActivity, reason: not valid java name */
    /* synthetic */ void m367lambda$onCreate$1$commimaxaiRemotePcActivity(View v) {
        request(true);
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-RemotePcActivity, reason: not valid java name */
    /* synthetic */ void m368lambda$onCreate$2$commimaxaiRemotePcActivity(View v) {
        finish();
    }

    private EditText field(String label, String value) {
        EditText e = new EditText(this);
        e.setSingleLine(true);
        e.setText(value);
        e.setHint(label);
        e.setTextSize(14.0f);
        e.setPadding(dp(10), 0, dp(10), 0);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, dp(48));
        p.topMargin = dp(6);
        this.container.addView(e, p);
        return e;
    }

    private void request(final boolean execute) {
        final String base = this.host.getText().toString().trim().replaceAll("/+$", "");
        final String key = this.token.getText().toString().trim();
        if ((!base.startsWith("http://") && !base.startsWith("https://")) || key.isEmpty()) {
            toast("أدخل عنوان الكمبيوتر ورمز الاتصال.");
            return;
        }
        final String cmd = this.command.getText().toString().trim();
        final String conf = this.confirm.getText().toString().trim();
        if (execute && cmd.toLowerCase().startsWith("fastboot flash") && !"FLASH".equals(conf)) {
            toast("للتفليش يلزم كتابة FLASH في خانة التأكيد.");
        } else {
            this.output.setText(execute ? "جارٍ تنفيذ الأمر..." : "جارٍ اختبار الاتصال...");
            new Thread(new Runnable() { // from class: com.mimax.ai.RemotePcActivity$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    RemotePcActivity.this.m371lambda$request$5$commimaxaiRemotePcActivity(base, execute, key, cmd, conf);
                }
            }).start();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:52:0x0197  */
    /* JADX WARN: Removed duplicated region for block: B:55:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:56:0x019a A[Catch: all -> 0x01b2, TryCatch #1 {all -> 0x01b2, blocks: (B:24:0x006b, B:25:0x008b, B:27:0x0093, B:28:0x009c, B:29:0x00ac, B:31:0x00b3, B:33:0x00b7, B:35:0x00c5, B:36:0x015a, B:43:0x00fe, B:46:0x0118, B:48:0x0098, B:50:0x0186, B:53:0x019e, B:56:0x019a), top: B:2:0x0003 }] */
    /* JADX WARN: Removed duplicated region for block: B:65:0x01b5  */
    /* renamed from: lambda$request$5$com-mimax-ai-RemotePcActivity, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m371lambda$request$5$commimaxaiRemotePcActivity(java.lang.String r18, boolean r19, java.lang.String r20, java.lang.String r21, java.lang.String r22) {
        /*
            Method dump skipped, instructions count: 441
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.RemotePcActivity.m371lambda$request$5$commimaxaiRemotePcActivity(java.lang.String, boolean, java.lang.String, java.lang.String, java.lang.String):void");
    }

    /* renamed from: lambda$request$3$com-mimax-ai-RemotePcActivity, reason: not valid java name */
    /* synthetic */ void m369lambda$request$3$commimaxaiRemotePcActivity(String show) {
        this.output.setText(show);
    }

    /* renamed from: lambda$request$4$com-mimax-ai-RemotePcActivity, reason: not valid java name */
    /* synthetic */ void m370lambda$request$4$commimaxaiRemotePcActivity(String msg) {
        this.output.setText(msg);
    }

    private void toast(String s) {
        Toast.makeText(this, s, 0).show();
    }
}
