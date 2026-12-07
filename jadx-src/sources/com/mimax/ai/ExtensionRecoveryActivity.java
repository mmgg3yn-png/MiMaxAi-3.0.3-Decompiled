package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.File;

/* loaded from: classes4.dex */
public class ExtensionRecoveryActivity extends Activity {
    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Theme t = Theme.get(Store.theme());
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(1);
        page.setPadding(dp(18), dp(18), dp(18), dp(18));
        page.setBackgroundColor(t.base);
        TextView title = new TextView(this);
        title.setText("Mi_Max Extension Recovery");
        title.setTextSize(22.0f);
        title.setTextColor(t.tx);
        page.addView(title);
        final String id = ExtensionState.recoveryId(this);
        final TextView detail = new TextView(this);
        detail.setText(id.isEmpty() ? "وضع الصيانة: يمكنك تعطيل الإضافات أو استعادة نسخة سابقة." : "تم تعطيل الإضافة تلقائياً بعد تعطل التطبيق:\n" + id + "\nيمكنك مراجعة سجلها أو حذفها.");
        detail.setTextColor(t.mut);
        detail.setPadding(0, dp(12), 0, dp(12));
        page.addView(detail);
        Button disableAll = new Button(this);
        disableAll.setText("تعطيل جميع الإضافات");
        page.addView(disableAll);
        disableAll.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionRecoveryActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionRecoveryActivity.this.m129lambda$onCreate$0$commimaxaiExtensionRecoveryActivity(detail, view);
            }
        });
        Button enableAll = new Button(this);
        enableAll.setText("إعادة تفعيل جميع الإضافات");
        page.addView(enableAll);
        enableAll.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionRecoveryActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionRecoveryActivity.this.m130lambda$onCreate$1$commimaxaiExtensionRecoveryActivity(detail, view);
            }
        });
        Button restore = new Button(this);
        restore.setText("استعادة آخر نسخة سابقة للإضافة");
        page.addView(restore);
        restore.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionRecoveryActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionRecoveryActivity.this.m131lambda$onCreate$2$commimaxaiExtensionRecoveryActivity(id, detail, view);
            }
        });
        Button delete = new Button(this);
        delete.setText("حذف الإضافة المتسببة");
        page.addView(delete);
        delete.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionRecoveryActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionRecoveryActivity.this.m132lambda$onCreate$3$commimaxaiExtensionRecoveryActivity(id, detail, view);
            }
        });
        Button logs = new Button(this);
        logs.setText("عرض سجل الإضافة المتسببة");
        page.addView(logs);
        logs.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionRecoveryActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionRecoveryActivity.this.m133lambda$onCreate$4$commimaxaiExtensionRecoveryActivity(id, view);
            }
        });
        Button back = new Button(this);
        back.setText("العودة إلى التطبيق");
        page.addView(back);
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionRecoveryActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ExtensionRecoveryActivity.this.m134lambda$onCreate$5$commimaxaiExtensionRecoveryActivity(view);
            }
        });
        setContentView(page);
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-ExtensionRecoveryActivity, reason: not valid java name */
    /* synthetic */ void m129lambda$onCreate$0$commimaxaiExtensionRecoveryActivity(TextView detail, View v) {
        File root = ExtensionRuntime.root(this);
        File[] dirs = root.listFiles();
        if (dirs != null) {
            for (File d : dirs) {
                if (d.isDirectory()) {
                    ExtensionState.setEnabled(this, d.getName(), false);
                }
            }
        }
        ExtensionState.clearRecovery(this);
        detail.setText("تم تعطيل جميع الإضافات. يمكنك العودة إلى التطبيق.");
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-ExtensionRecoveryActivity, reason: not valid java name */
    /* synthetic */ void m130lambda$onCreate$1$commimaxaiExtensionRecoveryActivity(TextView detail, View v) {
        File root = ExtensionRuntime.root(this);
        File[] dirs = root.listFiles();
        if (dirs != null) {
            for (File d : dirs) {
                if (d.isDirectory()) {
                    ExtensionState.setEnabled(this, d.getName(), true);
                }
            }
        }
        ExtensionState.clearRecovery(this);
        detail.setText("تمت إعادة تفعيل الإضافات.");
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-ExtensionRecoveryActivity, reason: not valid java name */
    /* synthetic */ void m131lambda$onCreate$2$commimaxaiExtensionRecoveryActivity(String id, TextView detail, View v) {
        if (id.isEmpty()) {
            detail.setText("لا توجد إضافة محددة لاستعادتها.");
            return;
        }
        File backups = new File(getFilesDir(), "extension_backups/" + id);
        File[] versions = backups.listFiles();
        File latest = null;
        if (versions != null) {
            for (File candidate : versions) {
                if (candidate.isDirectory() && (latest == null || candidate.lastModified() > latest.lastModified())) {
                    latest = candidate;
                }
            }
        }
        if (latest == null) {
            detail.setText("لا توجد نسخة احتياطية لهذه الإضافة.");
            return;
        }
        File target = new File(ExtensionRuntime.root(this), id);
        File failed = new File(getCacheDir(), "failed-extension-" + id);
        if (target.exists() && !target.renameTo(failed)) {
            detail.setText("تعذر نقل النسخة الحالية.");
            return;
        }
        if (latest.renameTo(target)) {
            ExtensionState.setEnabled(this, id, true);
            ExtensionState.clearRecovery(this);
            detail.setText("تمت استعادة النسخة السابقة. أعد تشغيل التطبيق عند الحاجة.");
        } else {
            if (failed.exists()) {
                failed.renameTo(target);
            }
            detail.setText("فشلت الاستعادة؛ لم نحذف النسخة الحالية.");
        }
    }

    /* renamed from: lambda$onCreate$3$com-mimax-ai-ExtensionRecoveryActivity, reason: not valid java name */
    /* synthetic */ void m132lambda$onCreate$3$commimaxaiExtensionRecoveryActivity(String id, TextView detail, View v) {
        if (id.isEmpty()) {
            detail.setText("لا توجد إضافة محددة للحذف.");
            return;
        }
        File target = new File(ExtensionRuntime.root(this), id);
        if (deleteTree(target)) {
            ExtensionState.clearRecovery(this);
            detail.setText("تم حذف الإضافة المتسببة. يمكنك العودة إلى التطبيق.");
        } else {
            detail.setText("تعذر حذف الإضافة بالكامل.");
        }
    }

    /* renamed from: lambda$onCreate$4$com-mimax-ai-ExtensionRecoveryActivity, reason: not valid java name */
    /* synthetic */ void m133lambda$onCreate$4$commimaxaiExtensionRecoveryActivity(String id, View v) {
        String log = id.isEmpty() ? "لا توجد إضافة محددة." : ExtensionState.readLog(this, id);
        new AlertDialog.Builder(this).setTitle("سجل الأعطال").setMessage(log).setPositiveButton("إغلاق", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$onCreate$5$com-mimax-ai-ExtensionRecoveryActivity, reason: not valid java name */
    /* synthetic */ void m134lambda$onCreate$5$commimaxaiExtensionRecoveryActivity(View v) {
        ExtensionState.clearRecovery(this);
        Intent home = new Intent(this, (Class<?>) MainActivity.class);
        home.addFlags(335544320);
        startActivity(home);
        finish();
    }

    private boolean deleteTree(File file) {
        File[] children;
        if (!file.exists()) {
            return true;
        }
        if (file.isDirectory() && (children = file.listFiles()) != null) {
            for (File child : children) {
                if (!deleteTree(child)) {
                    return false;
                }
            }
        }
        return file.delete();
    }
}
