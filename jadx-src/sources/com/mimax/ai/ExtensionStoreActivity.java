package com.mimax.ai;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.File;
import java.util.Locale;

/* loaded from: classes4.dex */
public class ExtensionStoreActivity extends Activity {
    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Theme t = Theme.get(Store.theme());
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(1);
        page.setPadding(dp(16), dp(14), dp(16), dp(14));
        page.setBackgroundColor(t.base);
        TextView title = new TextView(this);
        title.setText("متجر إضافات Mi_Max");
        title.setTextSize(22.0f);
        title.setTextColor(t.tx);
        page.addView(title);
        TextView note = new TextView(this);
        note.setText("أدخل رابط HTTPS مباشر لملف إضافة .mt1. سيُنزّل الملف ثم يفتح مدير الإضافات لفحصه وتثبيته. لا تثبّت إضافات من مصادر لا تثق بها.");
        note.setTextColor(t.mut);
        page.addView(note);
        final EditText url = new EditText(this);
        url.setSingleLine(true);
        url.setHint("https://example.com/extension.mt1");
        page.addView(url);
        final TextView status = new TextView(this);
        status.setTextColor(t.mut);
        page.addView(status);
        final Button install = new Button(this);
        install.setText("تنزيل وفحص الإضافة");
        page.addView(install);
        install.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionStoreActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionStoreActivity.this.m146lambda$onCreate$3$commimaxaiExtensionStoreActivity(url, status, install, view);
            }
        });
        Button back = new Button(this);
        back.setText("رجوع");
        page.addView(back);
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionStoreActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionStoreActivity.this.m147lambda$onCreate$4$commimaxaiExtensionStoreActivity(view);
            }
        });
        setContentView(page);
    }

    /* renamed from: lambda$onCreate$3$com-mimax-ai-ExtensionStoreActivity, reason: not valid java name */
    /* synthetic */ void m146lambda$onCreate$3$commimaxaiExtensionStoreActivity(EditText url, final TextView status, final Button install, View v) {
        final String value = url.getText().toString().trim();
        if (!value.startsWith("https://") || !value.toLowerCase(Locale.US).endsWith(".mt1")) {
            status.setText("استخدم رابط HTTPS مباشر ينتهي بـ .mt1");
            return;
        }
        install.setEnabled(false);
        status.setText("جارٍ تنزيل الإضافة...");
        new Thread(new Runnable() { // from class: com.mimax.ai.ExtensionStoreActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                ExtensionStoreActivity.this.m145lambda$onCreate$2$commimaxaiExtensionStoreActivity(value, install, status);
            }
        }).start();
    }

    /* JADX WARN: Removed duplicated region for block: B:42:0x00da  */
    /* renamed from: lambda$onCreate$2$com-mimax-ai-ExtensionStoreActivity, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m145lambda$onCreate$2$commimaxaiExtensionStoreActivity(java.lang.String r17, final android.widget.Button r18, final android.widget.TextView r19) {
        /*
            r16 = this;
            r1 = r16
            r2 = r18
            r3 = r19
            java.io.File r0 = new java.io.File
            java.io.File r4 = r16.getCacheDir()
            java.lang.String r5 = "store-download.mt1"
            r0.<init>(r4, r5)
            r4 = r0
            r5 = 0
            java.net.URL r0 = new java.net.URL     // Catch: java.lang.Throwable -> Lc5 java.lang.Exception -> Lc9
            r6 = r17
            r0.<init>(r6)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.net.URLConnection r0 = r0.openConnection()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.net.HttpURLConnection r0 = (java.net.HttpURLConnection) r0     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r5 = r0
            r0 = 15000(0x3a98, float:2.102E-41)
            r5.setConnectTimeout(r0)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r0 = 20000(0x4e20, float:2.8026E-41)
            r5.setReadTimeout(r0)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r0 = 1
            r5.setInstanceFollowRedirects(r0)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r5.connect()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.lang.String r0 = "https"
            java.net.URL r7 = r5.getURL()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.lang.String r7 = r7.getProtocol()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            boolean r0 = r0.equalsIgnoreCase(r7)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            if (r0 == 0) goto Lb9
            int r0 = r5.getResponseCode()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r7 = 200(0xc8, float:2.8E-43)
            if (r0 != r7) goto L9c
            long r7 = r5.getContentLengthLong()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r9 = 20971520(0x1400000, double:1.03613076E-316)
            int r0 = (r7 > r9 ? 1 : (r7 == r9 ? 0 : -1))
            java.lang.String r7 = "حجم الملف أكبر من 20MB."
            if (r0 > 0) goto L96
            java.io.InputStream r0 = r5.getInputStream()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.io.FileOutputStream r8 = new java.io.FileOutputStream     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r8.<init>(r4)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r11 = 8192(0x2000, float:1.14794E-41)
            byte[] r11 = new byte[r11]     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r12 = 0
        L66:
            int r14 = r0.read(r11)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r15 = r14
            r9 = -1
            if (r14 == r9) goto L82
            long r9 = (long) r15     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            long r12 = r12 + r9
            r9 = 20971520(0x1400000, double:1.03613076E-316)
            int r14 = (r12 > r9 ? 1 : (r12 == r9 ? 0 : -1))
            if (r14 > 0) goto L7c
            r14 = 0
            r8.write(r11, r14, r15)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            goto L66
        L7c:
            java.lang.Exception r9 = new java.lang.Exception     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r9.<init>(r7)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            throw r9     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
        L82:
            r8.close()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r0.close()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            com.mimax.ai.ExtensionStoreActivity$$ExternalSyntheticLambda0 r7 = new com.mimax.ai.ExtensionStoreActivity$$ExternalSyntheticLambda0     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r7.<init>()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r1.runOnUiThread(r7)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            if (r5 == 0) goto Ld7
        L92:
            r5.disconnect()
            goto Ld7
        L96:
            java.lang.Exception r0 = new java.lang.Exception     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r0.<init>(r7)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            throw r0     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
        L9c:
            java.lang.Exception r0 = new java.lang.Exception     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.lang.StringBuilder r7 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r7.<init>()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.lang.String r8 = "HTTP "
            java.lang.StringBuilder r7 = r7.append(r8)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            int r8 = r5.getResponseCode()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.lang.StringBuilder r7 = r7.append(r8)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.lang.String r7 = r7.toString()     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            r0.<init>(r7)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            throw r0     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
        Lb9:
            java.lang.Exception r0 = new java.lang.Exception     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            java.lang.String r7 = "تم رفض التحويل إلى اتصال غير آمن."
            r0.<init>(r7)     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
            throw r0     // Catch: java.lang.Throwable -> Lc1 java.lang.Exception -> Lc3
        Lc1:
            r0 = move-exception
            goto Ld8
        Lc3:
            r0 = move-exception
            goto Lcc
        Lc5:
            r0 = move-exception
            r6 = r17
            goto Ld8
        Lc9:
            r0 = move-exception
            r6 = r17
        Lcc:
            com.mimax.ai.ExtensionStoreActivity$$ExternalSyntheticLambda1 r7 = new com.mimax.ai.ExtensionStoreActivity$$ExternalSyntheticLambda1     // Catch: java.lang.Throwable -> Lc1
            r7.<init>()     // Catch: java.lang.Throwable -> Lc1
            r1.runOnUiThread(r7)     // Catch: java.lang.Throwable -> Lc1
            if (r5 == 0) goto Ld7
            goto L92
        Ld7:
            return
        Ld8:
            if (r5 == 0) goto Ldd
            r5.disconnect()
        Ldd:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.ExtensionStoreActivity.m145lambda$onCreate$2$commimaxaiExtensionStoreActivity(java.lang.String, android.widget.Button, android.widget.TextView):void");
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-ExtensionStoreActivity, reason: not valid java name */
    /* synthetic */ void m144lambda$onCreate$0$commimaxaiExtensionStoreActivity(File out, Button install, TextView status) {
        Intent i = new Intent(this, (Class<?>) ExtensionManagerActivity.class);
        i.putExtra("store_file_path", out.getAbsolutePath());
        startActivity(i);
        install.setEnabled(true);
        status.setText("تم التنزيل. أكمل الفحص والتثبيت في مدير الإضافات.");
    }

    static /* synthetic */ void lambda$onCreate$1(Button install, TextView status, Exception e) {
        install.setEnabled(true);
        status.setText("فشل التنزيل: " + e.getMessage());
    }

    /* renamed from: lambda$onCreate$4$com-mimax-ai-ExtensionStoreActivity, reason: not valid java name */
    /* synthetic */ void m147lambda$onCreate$4$commimaxaiExtensionStoreActivity(View v) {
        finish();
    }
}
