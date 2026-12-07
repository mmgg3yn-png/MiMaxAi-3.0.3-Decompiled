package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public class BackupActivity extends Activity {
    private static final int EXPORT = 81;
    private static final int IMPORT = 82;

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Store.init(this);
        getWindow().setStatusBarColor(-15261395);
        getWindow().setNavigationBarColor(-15261395);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setPadding(dp(14), dp(10), dp(14), dp(10));
        root.setBackgroundColor(-723208);
        TextView title = new TextView(this);
        title.setText("النسخ الاحتياطي والاستعادة");
        title.setTextColor(-15261395);
        title.setTextSize(19.0f);
        root.addView(title, new LinearLayout.LayoutParams(-1, dp(48)));
        TextView note = new TextView(this);
        note.setText("احفظ محادثاتك وذاكرتك والبرمبت والثيم والنماذج والإعدادات في ملف JSON، ثم استعدها على جهاز آخر. مفتاح OpenRouter لا يُضمَّن في النسخة الاحتياطية لحمايته.");
        note.setTextColor(-11378318);
        note.setTextSize(13.0f);
        root.addView(note);
        Button export = new Button(this);
        export.setText("تصدير نسخة احتياطية");
        export.setAllCaps(false);
        root.addView(export, new LinearLayout.LayoutParams(-1, dp(48)));
        export.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BackupActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BackupActivity.this.m24lambda$onCreate$0$commimaxaiBackupActivity(view);
            }
        });
        Button imp = new Button(this);
        imp.setText("استعادة نسخة احتياطية");
        imp.setAllCaps(false);
        root.addView(imp, new LinearLayout.LayoutParams(-1, dp(48)));
        imp.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BackupActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BackupActivity.this.m25lambda$onCreate$1$commimaxaiBackupActivity(view);
            }
        });
        TextView warning = new TextView(this);
        warning.setText("تنبيه: الاستعادة تستبدل المحادثات والذاكرة والإعدادات الحالية بالبيانات الموجودة في الملف. لا تحذف الملف الأصلي حتى تتأكد من نجاح الاستعادة.");
        warning.setTextColor(-6599886);
        warning.setTextSize(13.0f);
        warning.setPadding(0, dp(16), 0, dp(16));
        root.addView(warning);
        Button back = new Button(this);
        back.setText("العودة إلى Mi_Max Ai");
        back.setAllCaps(false);
        root.addView(back, new LinearLayout.LayoutParams(-1, dp(44)));
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BackupActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BackupActivity.this.m26lambda$onCreate$2$commimaxaiBackupActivity(view);
            }
        });
        setContentView(root);
        AppPalette.apply(this, root);
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-BackupActivity, reason: not valid java name */
    /* synthetic */ void m24lambda$onCreate$0$commimaxaiBackupActivity(View v) {
        Intent i = new Intent("android.intent.action.CREATE_DOCUMENT");
        i.addCategory("android.intent.category.OPENABLE");
        i.setType("application/json");
        i.putExtra("android.intent.extra.TITLE", "MiMaxAi-backup.json");
        startActivityForResult(i, 81);
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-BackupActivity, reason: not valid java name */
    /* synthetic */ void m25lambda$onCreate$1$commimaxaiBackupActivity(View v) {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.addCategory("android.intent.category.OPENABLE");
        i.setType("application/json");
        startActivityForResult(i, 82);
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-BackupActivity, reason: not valid java name */
    /* synthetic */ void m26lambda$onCreate$2$commimaxaiBackupActivity(View v) {
        finish();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != -1 || data == null || data.getData() == null) {
            return;
        }
        final Uri uri = data.getData();
        if (requestCode == 81) {
            try {
                exportTo(uri);
                return;
            } catch (Exception e) {
                toast("فشل التصدير: " + (e.getMessage() == null ? "خطأ غير معروف" : e.getMessage()));
                return;
            }
        }
        if (requestCode == 82) {
            new AlertDialog.Builder(this).setTitle("تأكيد استعادة النسخة").setMessage("ستُستبدل المحادثات والذاكرة والإعدادات الموجودة بالبيانات داخل الملف. هل تريد المتابعة؟").setPositiveButton("استعادة", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BackupActivity$$ExternalSyntheticLambda3
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    BackupActivity.this.m23lambda$onActivityResult$3$commimaxaiBackupActivity(uri, dialogInterface, i);
                }
            }).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).show();
        }
    }

    /* renamed from: lambda$onActivityResult$3$com-mimax-ai-BackupActivity, reason: not valid java name */
    /* synthetic */ void m23lambda$onActivityResult$3$commimaxaiBackupActivity(Uri uri, DialogInterface d, int w) {
        try {
            importFrom(uri);
        } catch (Exception e) {
            toast("فشل الاستعادة: " + (e.getMessage() == null ? "خطأ غير معروف" : e.getMessage()));
        }
    }

    private void exportTo(Uri uri) throws Exception {
        JSONObject root = new JSONObject();
        root.put("format", "MiMaxAiBackup");
        root.put("version", 1);
        JSONObject data = new JSONObject();
        Map<String, ?> all = Store.sp.getAll();
        for (Map.Entry<String, ?> e : all.entrySet()) {
            String key = e.getKey();
            if (!key.equals("key") && !key.equals("session") && !key.startsWith("google")) {
                Object value = e.getValue();
                if ((value instanceof String) || (value instanceof Boolean) || (value instanceof Number)) {
                    data.put(key, value);
                }
            }
        }
        root.put("data", data);
        OutputStream out = getContentResolver().openOutputStream(uri);
        out.write(root.toString(2).getBytes("UTF-8"));
        out.close();
        toast("تم تصدير النسخة الاحتياطية");
    }

    private void importFrom(Uri uri) throws Exception {
        InputStream in = getContentResolver().openInputStream(uri);
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        while (true) {
            int n = in.read(buffer);
            if (n != -1) {
                if (bytes.size() + n > 5242880) {
                    throw new Exception("ملف النسخة أكبر من 5MB");
                }
                bytes.write(buffer, 0, n);
            } else {
                in.close();
                JSONObject root = new JSONObject(new String(bytes.toByteArray(), "UTF-8"));
                if (!"MiMaxAiBackup".equals(root.optString("format")) || root.optInt("version") != 1) {
                    throw new Exception("ملف النسخة غير متوافق");
                }
                JSONObject data = root.optJSONObject("data");
                if (data == null) {
                    throw new Exception("النسخة لا تحتوي بيانات");
                }
                String apiKey = Store.get("key", "");
                SharedPreferences.Editor e = Store.sp.edit().clear();
                if (apiKey != null && !apiKey.isEmpty()) {
                    e.putString("key", apiKey);
                }
                Iterator<String> keys = data.keys();
                while (keys.hasNext()) {
                    String key = keys.next();
                    if (!key.equals("key") && !key.equals("session") && !key.startsWith("google")) {
                        Object value = data.opt(key);
                        if (value instanceof Boolean) {
                            e.putBoolean(key, ((Boolean) value).booleanValue());
                        } else if (value instanceof Integer) {
                            e.putInt(key, ((Integer) value).intValue());
                        } else if (value instanceof Long) {
                            e.putLong(key, ((Long) value).longValue());
                        } else if (value instanceof Number) {
                            e.putFloat(key, ((Number) value).floatValue());
                        } else if (value instanceof String) {
                            e.putString(key, (String) value);
                        }
                    }
                }
                e.apply();
                toast("تمت الاستعادة. أعد فتح التطبيق لتطبيق كل الإعدادات.");
                return;
            }
        }
    }

    private void toast(String s) {
        Toast.makeText(this, s, 1).show();
    }
}
