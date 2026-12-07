package com.mimax.ai;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/* loaded from: classes4.dex */
public class CapabilityActivity extends Activity {
    private LinearLayout content;
    private TextView rootStatus;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Theme theme = Theme.get(Store.theme());
        boolean z = theme.dark;
        int bg = theme.base;
        int fg = theme.tx;
        int muted = theme.mut;
        getWindow().setStatusBarColor(bg);
        getWindow().setNavigationBarColor(bg);
        ScrollView scroll = new ScrollView(this);
        this.content = new LinearLayout(this);
        this.content.setOrientation(1);
        this.content.setPadding(dp(16), dp(12), dp(16), dp(20));
        this.content.setBackgroundColor(bg);
        scroll.addView(this.content);
        TextView title = text("Device Capability Manager", fg, 21.0f);
        this.content.addView(title);
        this.content.addView(text("يفحص قدرات Android الفعلية ويعرض الأدوات المتوافقة مع الجهاز.", muted, 13.0f));
        DeviceCapabilities c = DeviceCapabilities.detect();
        card("معمارية التطبيق", c.appIs64Bit ? "64-bit" : "32-bit", fg, muted);
        card("قدرات النظام", c.architectureLabel(), fg, muted);
        card("ABI المدعومة", c.abiList(), fg, muted);
        card("إصدار Android", c.release + " (API " + c.sdkInt + ")", fg, muted);
        card("ADB Debugging", c.adbEnabled(this) ? "مفعّل في إعدادات النظام" : "غير مفعّل أو غير قابل للقراءة", fg, muted);
        card("وجود ملف su", c.suBinaryPresent() ? "تم العثور على ملف su — لا يعني ذلك أن Root ممنوح" : "لم يُعثر على ملف su في المسارات الشائعة", fg, muted);
        this.rootStatus = text("حالة Root: لم يتم طلب فحص الصلاحية بعد.", muted, 14.0f);
        this.rootStatus.setPadding(0, dp(14), 0, dp(8));
        this.content.addView(this.rootStatus);
        final Button check = new Button(this);
        check.setText("فحص صلاحية Root الآن");
        check.setAllCaps(false);
        this.content.addView(check, new LinearLayout.LayoutParams(-1, dp(48)));
        check.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.CapabilityActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CapabilityActivity.this.m76lambda$onCreate$2$commimaxaiCapabilityActivity(check, view);
            }
        });
        TextView note = text("ملاحظة: خيارات المطور لا تمنح Root. يمكن إظهار أقسام ADB يدوياً، لكن تنفيذها يحتاج تفعيل USB/Wireless Debugging وإتمام اقتران Android عند الطلب.", muted, 12.0f);
        note.setPadding(0, dp(14), 0, dp(8));
        this.content.addView(note);
        Button back = new Button(this);
        back.setText("العودة");
        back.setAllCaps(false);
        this.content.addView(back, new LinearLayout.LayoutParams(-1, dp(46)));
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.CapabilityActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CapabilityActivity.this.m77lambda$onCreate$3$commimaxaiCapabilityActivity(view);
            }
        });
        setContentView(scroll);
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-CapabilityActivity, reason: not valid java name */
    /* synthetic */ void m76lambda$onCreate$2$commimaxaiCapabilityActivity(final Button check, View v) {
        check.setEnabled(false);
        this.rootStatus.setText("جارٍ طلب التحقق من مدير Root...");
        new Thread(new Runnable() { // from class: com.mimax.ai.CapabilityActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                CapabilityActivity.this.m75lambda$onCreate$1$commimaxaiCapabilityActivity(check);
            }
        }).start();
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-CapabilityActivity, reason: not valid java name */
    /* synthetic */ void m75lambda$onCreate$1$commimaxaiCapabilityActivity(final Button check) {
        final String result = DeviceCapabilities.requestRootCheck();
        runOnUiThread(new Runnable() { // from class: com.mimax.ai.CapabilityActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CapabilityActivity.this.m74lambda$onCreate$0$commimaxaiCapabilityActivity(result, check);
            }
        });
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-CapabilityActivity, reason: not valid java name */
    /* synthetic */ void m74lambda$onCreate$0$commimaxaiCapabilityActivity(String result, Button check) {
        this.rootStatus.setText("نتيجة الفحص: " + result);
        check.setEnabled(true);
    }

    /* renamed from: lambda$onCreate$3$com-mimax-ai-CapabilityActivity, reason: not valid java name */
    /* synthetic */ void m77lambda$onCreate$3$commimaxaiCapabilityActivity(View v) {
        finish();
    }

    private TextView text(String value, int color, float size) {
        TextView t = new TextView(this);
        t.setText(value);
        t.setTextColor(color);
        t.setTextSize(size);
        t.setPadding(0, dp(5), 0, dp(5));
        return t;
    }

    private void card(String label, String value, int fg, int muted) {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(1);
        box.setPadding(dp(12), dp(9), dp(12), dp(9));
        box.setBackgroundColor(Theme.mix(Theme.get(Store.theme()).surface, -1, 0.06f));
        TextView l = text(label, muted, 12.0f);
        TextView v = text(value, fg, 15.0f);
        box.addView(l);
        box.addView(v);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
        p.topMargin = dp(8);
        this.content.addView(box, p);
    }
}
