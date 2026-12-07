package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.mimax.ai.TerminalSessionStore;
import com.mimax.ai.TermuxBridge;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.Shell;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* loaded from: classes4.dex */
public class TerminalActivity extends Activity {
    private static final int REQUEST_IMPORT = 7310;
    private volatile boolean commandRunning;
    private EditText input;
    private LinearLayout log;
    private boolean resultReceiverRegistered;
    private LinearLayout root;
    private ScrollView scroll;
    private TerminalSessionStore store;
    private LinearLayout tabs;
    private TextView title;
    private File workspace;
    private final List<TerminalSessionStore.Record> records = new ArrayList();
    private final List<Shell> shells = new ArrayList();
    private int selected = -1;
    private final BroadcastReceiver termuxResultEvents = new BroadcastReceiver() { // from class: com.mimax.ai.TerminalActivity.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            TerminalActivity.this.drainTermuxResults();
        }
    };

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().setStatusBarColor(Color.rgb(14, 18, 24));
        getWindow().setNavigationBarColor(Color.rgb(14, 18, 24));
        this.workspace = new File(getFilesDir(), "terminal/workspace");
        File imports = new File(this.workspace, "imports");
        imports.mkdirs();
        this.store = new TerminalSessionStore(this);
        this.records.addAll(this.store.load());
        for (TerminalSessionStore.Record r : this.records) {
            this.shells.add(restoreShell(r));
        }
        build();
        if (this.records.isEmpty()) {
            addSession();
        } else {
            select(Math.max(0, Math.min(getPreferences(0).getInt("active_session", 0), this.records.size() - 1)));
        }
    }

    private Shell restoreShell(TerminalSessionStore.Record r) {
        File cwd = (r.cwd == null || r.cwd.isEmpty() || TermuxBridge.isTermuxPath(r.cwd)) ? this.workspace : new File(r.cwd);
        if (!cwd.isDirectory()) {
            cwd = this.workspace;
        }
        Shell s = new Shell(cwd, this.workspace, new File(getFilesDir(), "terminal/bin"), new File(getFilesDir(), "terminal/tmp"));
        s.env.putAll(r.env);
        s.history.addAll(r.history);
        return s;
    }

    private void build() {
        this.root = new LinearLayout(this);
        this.root.setOrientation(1);
        this.root.setPadding(dp(9), dp(7), dp(9), dp(7));
        this.root.setBackgroundColor(Color.rgb(14, 18, 24));
        LinearLayout header = new LinearLayout(this);
        header.setGravity(16);
        this.title = new TextView(this);
        this.title.setText("Mi_Max Ai • Terminal");
        this.title.setTextColor(-1);
        this.title.setTextSize(16.0f);
        this.title.setTypeface(Typeface.DEFAULT_BOLD);
        header.addView(this.title, new LinearLayout.LayoutParams(0, dp(42), 1.0f));
        Button add = button("+ جلسة");
        add.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TerminalActivity.this.m373lambda$build$0$commimaxaiTerminalActivity(view);
            }
        });
        header.addView(add);
        Button importer = button("استيراد");
        importer.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TerminalActivity.this.m374lambda$build$1$commimaxaiTerminalActivity(view);
            }
        });
        header.addView(importer);
        Button delete = button("حذف");
        delete.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TerminalActivity.this.m375lambda$build$2$commimaxaiTerminalActivity(view);
            }
        });
        header.addView(delete);
        Button engine = button("المحرك");
        engine.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TerminalActivity.this.m376lambda$build$3$commimaxaiTerminalActivity(view);
            }
        });
        header.addView(engine);
        this.root.addView(header);
        HorizontalScrollView tabScroll = new HorizontalScrollView(this);
        tabScroll.setHorizontalScrollBarEnabled(false);
        this.tabs = new LinearLayout(this);
        this.tabs.setOrientation(0);
        tabScroll.addView(this.tabs);
        this.root.addView(tabScroll, new LinearLayout.LayoutParams(-1, dp(42)));
        this.scroll = new ScrollView(this);
        this.log = new LinearLayout(this);
        this.log.setOrientation(1);
        this.log.setPadding(dp(4), dp(6), dp(4), dp(10));
        this.scroll.addView(this.log);
        this.root.addView(this.scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout commandBar = new LinearLayout(this);
        commandBar.setGravity(16);
        this.input = new EditText(this);
        this.input.setSingleLine(true);
        this.input.setTextColor(-1);
        this.input.setHintTextColor(-7760475);
        this.input.setHint("اكتب الأمر...");
        this.input.setTextSize(14.0f);
        this.input.setBackgroundColor(-14669514);
        this.input.setPadding(dp(10), 0, dp(10), 0);
        this.input.setInputType(524289);
        commandBar.addView(this.input, new LinearLayout.LayoutParams(0, dp(47), 1.0f));
        Button run = button("تنفيذ");
        run.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TerminalActivity.this.m377lambda$build$4$commimaxaiTerminalActivity(view);
            }
        });
        commandBar.addView(run, new LinearLayout.LayoutParams(dp(78), dp(44)));
        this.input.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda4
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return TerminalActivity.this.m378lambda$build$5$commimaxaiTerminalActivity(textView, i, keyEvent);
            }
        });
        this.root.addView(commandBar);
        Button back = button("العودة إلى Mi_Max Ai");
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TerminalActivity.this.m379lambda$build$6$commimaxaiTerminalActivity(view);
            }
        });
        this.root.addView(back, new LinearLayout.LayoutParams(-1, dp(39)));
        setContentView(this.root);
        AppPalette.apply(this, this.root);
    }

    /* renamed from: lambda$build$0$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m373lambda$build$0$commimaxaiTerminalActivity(View v) {
        addSession();
    }

    /* renamed from: lambda$build$1$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m374lambda$build$1$commimaxaiTerminalActivity(View v) {
        openImporter();
    }

    /* renamed from: lambda$build$2$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m375lambda$build$2$commimaxaiTerminalActivity(View v) {
        deleteSession();
    }

    /* renamed from: lambda$build$3$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m376lambda$build$3$commimaxaiTerminalActivity(View v) {
        showTermuxSetup();
    }

    /* renamed from: lambda$build$4$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m377lambda$build$4$commimaxaiTerminalActivity(View v) {
        execute();
    }

    /* renamed from: lambda$build$5$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ boolean m378lambda$build$5$commimaxaiTerminalActivity(TextView v, int action, KeyEvent event) {
        execute();
        return true;
    }

    /* renamed from: lambda$build$6$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m379lambda$build$6$commimaxaiTerminalActivity(View v) {
        finish();
    }

    private Button button(String text) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(11.0f);
        b.setMinWidth(dp(46));
        b.setMinimumHeight(dp(36));
        b.setPadding(dp(4), 0, dp(4), 0);
        return b;
    }

    private void addSession() {
        if (this.records.size() >= 12) {
            Toast.makeText(this, "الحد الأقصى 12 جلسة محفوظة", 0).show();
            return;
        }
        TerminalSessionStore.Record r = TerminalSessionStore.create("جلسة " + (this.records.size() + 1), this.workspace);
        if (TermuxBridge.isInstalled(this)) {
            r.cwd = TermuxBridge.home();
        }
        this.records.add(r);
        this.shells.add(restoreShell(r));
        persist();
        select(this.records.size() - 1);
    }

    private void select(int index) {
        if (index < 0 || index >= this.records.size()) {
            return;
        }
        this.selected = index;
        getPreferences(0).edit().putInt("active_session", this.selected).apply();
        refreshTabs();
        renderTranscript();
        this.title.setText("Mi_Max Ai • " + this.records.get(this.selected).name);
    }

    private void refreshTabs() {
        this.tabs.removeAllViews();
        int i = 0;
        while (i < this.records.size()) {
            final int at = i;
            Button tab = button(this.records.get(i).name);
            tab.setTextColor(i == this.selected ? -1 : -4668721);
            tab.setBackgroundTintList(ColorStateList.valueOf(i == this.selected ? -13542838 : -14669514));
            tab.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda11
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    TerminalActivity.this.m384lambda$refreshTabs$7$commimaxaiTerminalActivity(at, view);
                }
            });
            this.tabs.addView(tab);
            i++;
        }
    }

    /* renamed from: lambda$refreshTabs$7$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m384lambda$refreshTabs$7$commimaxaiTerminalActivity(int at, View v) {
        select(at);
    }

    private void renderTranscript() {
        this.log.removeAllViews();
        if (this.selected < 0 || this.selected >= this.records.size()) {
            return;
        }
        for (String entry : this.records.get(this.selected).transcript) {
            appendLine(entry, entry.startsWith("$ ") ? -8594523 : -1643021, false);
        }
        this.scroll.post(new Runnable() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                TerminalActivity.this.m385lambda$renderTranscript$8$commimaxaiTerminalActivity();
            }
        });
    }

    /* renamed from: lambda$renderTranscript$8$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m385lambda$renderTranscript$8$commimaxaiTerminalActivity() {
        this.scroll.fullScroll(130);
    }

    private void appendLine(String text, int color, boolean save) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextColor(color);
        t.setTextSize(12.5f);
        t.setTypeface(Typeface.MONOSPACE);
        t.setTextIsSelectable(true);
        t.setPadding(0, dp(2), 0, dp(2));
        this.log.addView(t);
        while (this.log.getChildCount() > 500) {
            this.log.removeViewAt(0);
        }
        this.scroll.post(new Runnable() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                TerminalActivity.this.m372lambda$appendLine$9$commimaxaiTerminalActivity();
            }
        });
        if (save && this.selected >= 0 && this.selected < this.records.size()) {
            TerminalSessionStore.Record r = this.records.get(this.selected);
            r.transcript.add(text);
            if (r.transcript.size() > 500) {
                r.transcript.remove(0);
            }
        }
    }

    /* renamed from: lambda$appendLine$9$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m372lambda$appendLine$9$commimaxaiTerminalActivity() {
        this.scroll.fullScroll(130);
    }

    private void execute() {
        if (this.selected < 0 || this.commandRunning) {
            return;
        }
        final String command = this.input.getText().toString().trim();
        if (command.isEmpty()) {
            return;
        }
        this.input.setText("");
        final int sessionIndex = this.selected;
        final Shell shell = this.shells.get(sessionIndex);
        final TerminalSessionStore.Record record = this.records.get(sessionIndex);
        appendLine("$ " + command, -8594523, true);
        if (TermuxBridge.isInstalled(this)) {
            if (!TermuxBridge.hasRunPermission(this)) {
                appendLine("يلزم منح إذن RUN_COMMAND لـ Mi_Max Ai وتفعيل allow-external-apps داخل Termux. اضغط «المحرك» لمعرفة الخطوات.", -15253, true);
                persist();
                showTermuxSetup();
                return;
            }
            if (!TermuxBridge.isTermuxPath(record.cwd)) {
                record.cwd = TermuxBridge.home();
            }
            record.history.add(command);
            shell.history.add(command);
            if ("clear".equals(command)) {
                record.transcript.clear();
                renderTranscript();
                persist();
                return;
            }
            if ("history".equals(command)) {
                StringBuilder historyText = new StringBuilder();
                for (int i = 0; i < record.history.size(); i++) {
                    historyText.append(i + 1).append("  ").append(record.history.get(i)).append("\n");
                }
                String value = historyText.toString();
                record.transcript.add(value);
                appendLine(value, -1643021, false);
                persist();
                return;
            }
            if (command.startsWith("export ")) {
                String assignment = command.substring(7).trim();
                int eq = assignment.indexOf(61);
                if (eq > 0) {
                    String key = assignment.substring(0, eq).trim();
                    String value2 = assignment.substring(eq + 1).trim();
                    if (value2.length() >= 2 && value2.startsWith("\"") && value2.endsWith("\"")) {
                        value2 = value2.substring(1, value2.length() - 1);
                    }
                    if (key.matches("[A-Za-z_][A-Za-z0-9_]*")) {
                        record.env.put(key, value2);
                    }
                } else {
                    for (Map.Entry<String, String> entry : record.env.entrySet()) {
                        appendLine("export " + entry.getKey() + "=" + entry.getValue(), -1643021, false);
                    }
                }
                persist();
                return;
            }
            if (command.startsWith("unset ")) {
                record.env.remove(command.substring(6).trim());
                persist();
                return;
            }
            this.commandRunning = true;
            persist();
            try {
                TermuxBridge.run(this, record.id, record.cwd, command, record.env);
                return;
            } catch (Exception e) {
                this.commandRunning = false;
                String message = "تعذر إرسال الأمر إلى Termux: " + (e.getMessage() == null ? e.toString() : e.getMessage());
                record.transcript.add(message);
                appendLine(message, -30080, false);
                persist();
                return;
            }
        }
        persist();
        this.commandRunning = true;
        new Thread(new Runnable() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                TerminalActivity.this.m381lambda$execute$12$commimaxaiTerminalActivity(shell, command, record, sessionIndex);
            }
        }, "MiMax-Terminal-Command").start();
    }

    /* renamed from: lambda$execute$12$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m381lambda$execute$12$commimaxaiTerminalActivity(final Shell shell, String command, final TerminalSessionStore.Record record, final int sessionIndex) {
        Shell.Result result;
        final StringBuilder output = new StringBuilder();
        Io.Cancel cancel = new Io.Cancel();
        try {
            result = shell.run(command, new Shell.Out() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda9
                @Override // com.mimax.ai.engine.Shell.Out
                public final void on(String str) {
                    TerminalActivity.lambda$execute$10(output, str);
                }
            }, cancel);
        } catch (Exception e) {
            synchronized (output) {
                output.append("خطأ: ").append(e.getMessage());
            }
        }
        if (result.exit != 0) {
            synchronized (output) {
                output.append("\n[exit ").append(result.exit).append("]");
            }
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    TerminalActivity.this.m380lambda$execute$11$commimaxaiTerminalActivity(record, shell, out, sessionIndex);
                }
            });
        }
        synchronized (output) {
            final String out = output.toString();
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    TerminalActivity.this.m380lambda$execute$11$commimaxaiTerminalActivity(record, shell, out, sessionIndex);
                }
            });
        }
    }

    static /* synthetic */ void lambda$execute$10(StringBuilder output, String chunk) {
        synchronized (output) {
            output.append(chunk);
        }
    }

    /* renamed from: lambda$execute$11$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m380lambda$execute$11$commimaxaiTerminalActivity(TerminalSessionStore.Record record, Shell shell, String out, int sessionIndex) {
        this.commandRunning = false;
        record.cwd = shell.cwd.getAbsolutePath();
        record.history.clear();
        record.history.addAll(shell.history);
        record.env.clear();
        record.env.putAll(shell.env);
        if (!out.isEmpty()) {
            record.transcript.add(out);
            if (sessionIndex == this.selected) {
                appendLine(out, -1643021, false);
            }
        }
        persist();
        if (sessionIndex == this.selected) {
            refreshTabs();
        }
    }

    private void showTermuxSetup() {
        String message;
        if (!TermuxBridge.isInstalled(this)) {
            message = "محرك الأوامر يحتاج تطبيق Termux مثبتاً. بعد تثبيته يمكن تشغيل pkg وapt وpip وnpm من داخل هذه الواجهة.";
        } else if (!TermuxBridge.hasRunPermission(this)) {
            message = "1) افتح أذونات Mi_Max Ai وامنح إذن تشغيل الأوامر في بيئة Termux (RUN_COMMAND).\n\n2) افتح Termux واجعل allow-external-apps = true داخل ~/.termux/termux.properties ثم أعد تحميل إعدادات Termux.\n\nهذا الإذن يسمح لـ Mi_Max Ai بتنفيذ الأوامر التي تكتبها في الطرفية؛ لا تمنحه لتطبيقات لا تثق بها.";
        } else {
            message = "Termux مثبت وإذن RUN_COMMAND متاح. إذا رفض Termux تنفيذ الأمر، تأكد أن allow-external-apps = true مفعّل في ~/.termux/termux.properties.";
        }
        new AlertDialog.Builder(this).setTitle("إعداد محرك الطرفية").setMessage(message).setPositiveButton("فتح أذونات Mi_Max Ai", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                TerminalActivity.this.m386lambda$showTermuxSetup$13$commimaxaiTerminalActivity(dialogInterface, i);
            }
        }).setNegativeButton("إغلاق", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$showTermuxSetup$13$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m386lambda$showTermuxSetup$13$commimaxaiTerminalActivity(DialogInterface d, int w) {
        try {
            Intent i = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + getPackageName()));
            startActivity(i);
        } catch (Exception e) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drainTermuxResults() {
        for (TermuxBridge.Result result : TermuxBridge.consumeResults(this)) {
            int index = -1;
            int i = 0;
            while (true) {
                if (i >= this.records.size()) {
                    break;
                }
                if (this.records.get(i).id.equals(result.sessionId)) {
                    index = i;
                    break;
                }
                i++;
            }
            if (index >= 0) {
                TerminalSessionStore.Record record = this.records.get(index);
                String output = result.output == null ? "" : result.output;
                int at = output.lastIndexOf("__MIMAX_CWD__");
                if (at >= 0) {
                    int start = "__MIMAX_CWD__".length() + at;
                    int end = output.indexOf(10, start);
                    if (end < 0) {
                        end = output.length();
                    }
                    String cwd = output.substring(start, end).trim();
                    if (TermuxBridge.isTermuxPath(cwd)) {
                        record.cwd = cwd;
                    }
                    output = output.substring(0, at).trim();
                }
                if (result.exitCode != 0) {
                    if (!output.isEmpty()) {
                        output = output + "\n";
                    }
                    output = output + "[exit " + result.exitCode + "]";
                }
                if (!output.isEmpty()) {
                    record.transcript.add(output);
                    if (record.transcript.size() > 500) {
                        record.transcript.remove(0);
                    }
                    if (index == this.selected) {
                        appendLine(output, -1643021, false);
                    }
                }
                this.commandRunning = false;
                persist();
            }
        }
    }

    private void deleteSession() {
        if (this.selected < 0 || this.selected >= this.records.size()) {
            return;
        }
        this.records.remove(this.selected);
        this.shells.remove(this.selected);
        if (this.records.isEmpty()) {
            this.selected = -1;
            addSession();
        } else {
            select(Math.min(this.selected, this.records.size() - 1));
        }
        persist();
    }

    private void openImporter() {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.addCategory("android.intent.category.OPENABLE");
        i.setType("*/*");
        i.addFlags(1);
        startActivityForResult(i, REQUEST_IMPORT);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != REQUEST_IMPORT || resultCode != -1 || data == null || data.getData() == null) {
            return;
        }
        final Uri uri = data.getData();
        new Thread(new Runnable() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                TerminalActivity.this.m383lambda$onActivityResult$15$commimaxaiTerminalActivity(uri);
            }
        }, "MiMax-Terminal-Import").start();
    }

    /* renamed from: lambda$onActivityResult$15$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m383lambda$onActivityResult$15$commimaxaiTerminalActivity(Uri uri) {
        String result;
        File target;
        InputStream in;
        FileOutputStream out;
        try {
            String name = displayName(uri).replaceAll("[^A-Za-z0-9._ -]", "_");
            File dir = new File(this.workspace, "imports");
            dir.mkdirs();
            target = new File(dir, System.currentTimeMillis() + "_" + name);
            in = getContentResolver().openInputStream(uri);
            try {
                out = new FileOutputStream(target);
                try {
                } finally {
                }
            } finally {
            }
        } catch (Exception e) {
            result = "فشل الاستيراد: " + e.getMessage();
        }
        if (in == null) {
            throw new IOException("تعذر فتح الملف");
        }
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
        result = "تم استيراد الملف: " + target.getAbsolutePath();
        final String message = result;
        runOnUiThread(new Runnable() { // from class: com.mimax.ai.TerminalActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                TerminalActivity.this.m382lambda$onActivityResult$14$commimaxaiTerminalActivity(message);
            }
        });
    }

    /* renamed from: lambda$onActivityResult$14$com-mimax-ai-TerminalActivity, reason: not valid java name */
    /* synthetic */ void m382lambda$onActivityResult$14$commimaxaiTerminalActivity(String message) {
        if (this.selected >= 0) {
            this.records.get(this.selected).transcript.add(message);
            appendLine(message, -8594523, false);
            persist();
        }
    }

    private String displayName(Uri uri) {
        int col;
        String name = "imported_file";
        try {
            Cursor c = getContentResolver().query(uri, null, null, null, null);
            if (c != null) {
                try {
                    if (c.moveToFirst() && (col = c.getColumnIndex("_display_name")) >= 0) {
                        name = c.getString(col);
                    }
                } finally {
                }
            }
            if (c != null) {
                c.close();
            }
        } catch (Exception e) {
        }
        return name;
    }

    private void persist() {
        for (int i = 0; i < this.records.size(); i++) {
            Shell s = this.shells.get(i);
            TerminalSessionStore.Record r = this.records.get(i);
            if (!TermuxBridge.isTermuxPath(r.cwd)) {
                r.cwd = s.cwd.getAbsolutePath();
                r.history.clear();
                r.history.addAll(s.history);
                r.env.clear();
                r.env.putAll(s.env);
            }
        }
        this.store.save(this.records);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        IntentFilter filter = new IntentFilter(TermuxBridge.ACTION_RESULT);
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(this.termuxResultEvents, filter, 4);
        } else {
            registerReceiver(this.termuxResultEvents, filter);
        }
        this.resultReceiverRegistered = true;
        drainTermuxResults();
    }

    @Override // android.app.Activity
    protected void onPause() {
        if (this.resultReceiverRegistered) {
            try {
                unregisterReceiver(this.termuxResultEvents);
            } catch (Exception e) {
            }
            this.resultReceiverRegistered = false;
        }
        persist();
        super.onPause();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        persist();
        super.onDestroy();
    }
}
