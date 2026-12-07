package com.mimax.ai;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/* loaded from: classes4.dex */
public class LanguagePackActivity extends Activity {
    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Theme theme = Theme.get(Store.theme());
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(1);
        page.setPadding(dp(18), dp(16), dp(18), dp(16));
        page.setBackgroundColor(theme.base);
        TextView title = new TextView(this);
        title.setText("لغة التطبيق / App language");
        title.setTextColor(theme.tx);
        title.setTextSize(22.0f);
        page.addView(title);
        TextView info = new TextView(this);
        info.setText("اختر العربية أو English. يتطلب هذا الخيار تثبيت إضافة حزمة اللغات.");
        info.setTextColor(theme.mut);
        info.setPadding(0, dp(8), 0, dp(12));
        page.addView(info);
        Button ar = new Button(this);
        ar.setText("العربية");
        page.addView(ar);
        ar.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.LanguagePackActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LanguagePackActivity.this.m237lambda$onCreate$0$commimaxaiLanguagePackActivity(view);
            }
        });
        Button en = new Button(this);
        en.setText("English");
        page.addView(en);
        en.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.LanguagePackActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LanguagePackActivity.this.m238lambda$onCreate$1$commimaxaiLanguagePackActivity(view);
            }
        });
        Button back = new Button(this);
        back.setText("رجوع / Back");
        page.addView(back);
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.LanguagePackActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LanguagePackActivity.this.m239lambda$onCreate$2$commimaxaiLanguagePackActivity(view);
            }
        });
        if (!L10n.packInstalled(this)) {
            ar.setEnabled(false);
            en.setEnabled(false);
            info.setText("حزمة اللغات غير مثبتة. ثبّت language_ar_en.mt1 أولاً.");
        }
        setContentView(page);
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-LanguagePackActivity, reason: not valid java name */
    /* synthetic */ void m237lambda$onCreate$0$commimaxaiLanguagePackActivity(View v) {
        choose("ar");
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-LanguagePackActivity, reason: not valid java name */
    /* synthetic */ void m238lambda$onCreate$1$commimaxaiLanguagePackActivity(View v) {
        choose("en");
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-LanguagePackActivity, reason: not valid java name */
    /* synthetic */ void m239lambda$onCreate$2$commimaxaiLanguagePackActivity(View v) {
        finish();
    }

    private void choose(String language) {
        Store.put("app_language", language);
        L10n.clearCache();
        Intent i = new Intent(this, (Class<?>) MainActivity.class);
        i.addFlags(268468224);
        startActivity(i);
        finish();
    }
}
