package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Build;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.mimax.ai.ExtensionScriptRuntime;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.javascript.ClassShutter;
import org.mozilla.javascript.Context;
import org.mozilla.javascript.ContextAction;
import org.mozilla.javascript.ContextFactory;
import org.mozilla.javascript.EvaluatorException;
import org.mozilla.javascript.Scriptable;
import org.mozilla.javascript.ScriptableObject;

/* loaded from: classes4.dex */
public final class ExtensionScriptRuntime {
    private ExtensionScriptRuntime() {
    }

    public static void execute(Activity activity, final String extensionId, File selectedFile) throws Exception {
        File root = new File(ExtensionRuntime.root(activity), extensionId);
        File script = new File(root, "main.js");
        if (!script.isFile() || script.length() > 524288) {
            throw new Exception("main.js missing or too large");
        }
        final String source = new String(read(script, 524288), StandardCharsets.UTF_8);
        ContextFactory factory = new ContextFactory() { // from class: com.mimax.ai.ExtensionScriptRuntime.1
            private int observedInstructions;

            @Override // org.mozilla.javascript.ContextFactory
            protected Context makeContext() {
                Context context = super.makeContext();
                context.setOptimizationLevel(-1);
                context.setLanguageVersion(200);
                context.setInstructionObserverThreshold(10000);
                context.setClassShutter(new ClassShutter() { // from class: com.mimax.ai.ExtensionScriptRuntime.1.1
                    @Override // org.mozilla.javascript.ClassShutter
                    public boolean visibleToScripts(String className) {
                        return PluginApi.class.getName().equals(className);
                    }
                });
                return context;
            }

            @Override // org.mozilla.javascript.ContextFactory
            protected void observeInstructionCount(Context context, int instructionCount) {
                this.observedInstructions += instructionCount;
                if (this.observedInstructions > 1000000) {
                    throw new EvaluatorException("Extension instruction limit exceeded");
                }
            }
        };
        final PluginApi pluginApi = new PluginApi(activity, extensionId, selectedFile);
        factory.call(new ContextAction() { // from class: com.mimax.ai.ExtensionScriptRuntime$$ExternalSyntheticLambda0
            @Override // org.mozilla.javascript.ContextAction
            public final Object run(Context context) {
                return ExtensionScriptRuntime.lambda$execute$0(ExtensionScriptRuntime.PluginApi.this, source, extensionId, context);
            }
        });
    }

    static /* synthetic */ Object lambda$execute$0(PluginApi pluginApi, String source, String extensionId, Context context) {
        Scriptable scope = context.initSafeStandardObjects();
        ScriptableObject.putProperty(scope, "api", Context.javaToJS(pluginApi, scope));
        context.evaluateString(scope, source, extensionId + "/main.js", 1, null);
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static byte[] read(File file, int max) throws Exception {
        int n;
        if (!file.isFile() || file.length() > max) {
            throw new Exception("File exceeds size limit");
        }
        FileInputStream in = new FileInputStream(file);
        try {
            byte[] data = new byte[(int) file.length()];
            int off = 0;
            while (off < data.length && (n = in.read(data, off, data.length - off)) > 0) {
                off += n;
            }
            if (off != data.length) {
                throw new Exception("Incomplete file read");
            }
            return data;
        } finally {
            in.close();
        }
    }

    public static final class PluginApi {
        private final Activity activity;
        private final File data;
        private final String id;
        private final File selected;

        PluginApi(Activity a, String extensionId, File selectedFile) throws Exception {
            this.activity = a;
            this.id = extensionId;
            this.selected = selectedFile;
            this.data = new File(new File(ExtensionRuntime.root(a), this.id), "data");
            if (!this.data.exists() && !this.data.mkdirs()) {
                throw new Exception("Cannot create extension data directory");
            }
        }

        public String getApiVersion() {
            return "2.0";
        }

        public String getAppVersion() {
            return BuildConfig.VERSION_NAME;
        }

        public String getSelectedFileName() {
            return this.selected != null ? this.selected.getName() : "";
        }

        public boolean hasSelectedFile() {
            return this.selected != null && this.selected.isFile();
        }

        public String getAppInfo() {
            JSONObject o = new JSONObject();
            try {
                o.put("name", "Mi_Max Ai");
                o.put("version", getAppVersion());
                o.put("androidSdk", Build.VERSION.SDK_INT);
                o.put("api", getApiVersion());
                o.put("extensionId", this.id);
            } catch (Exception e) {
            }
            return o.toString();
        }

        public String readSelectedText() throws Exception {
            require("read_selected_file");
            if (!hasSelectedFile()) {
                throw new Exception("No selected file");
            }
            return new String(ExtensionScriptRuntime.read(this.selected, 1048576), StandardCharsets.UTF_8);
        }

        public void writeSelectedText(String value) throws Exception {
            require("write_selected_file");
            if (!hasSelectedFile()) {
                throw new Exception("No selected file");
            }
            if (value == null || value.getBytes(StandardCharsets.UTF_8).length > 1048576) {
                throw new Exception("Selected file content exceeds 1 MB");
            }
            File backup = new File(this.selected.getParentFile(), this.selected.getName() + ".mimax-backup-" + System.currentTimeMillis());
            copy(this.selected, backup);
            File temp = new File(this.selected.getParentFile(), this.selected.getName() + ".mimax-tmp");
            FileOutputStream out = new FileOutputStream(temp);
            try {
                out.write(value.getBytes(StandardCharsets.UTF_8));
                out.flush();
                out.close();
                if (!temp.renameTo(this.selected)) {
                    temp.delete();
                    throw new Exception("Could not replace selected file; backup kept at " + backup.getName());
                }
                log("Updated selected file; backup: " + backup.getName());
            } catch (Throwable th) {
                out.close();
                throw th;
            }
        }

        public void applyTheme(String json) throws Exception {
            require("theme_control");
            if (json == null || json.length() > 4096) {
                throw new Exception("Invalid theme data");
            }
            JSONObject colors = new JSONObject(json);
            String[] keys = {"base", "surface", "surface2", "line", "tx", "mut", "ac", "er", "b0", "b1", "b2", "b3"};
            int applied = 0;
            for (String key : keys) {
                if (colors.has(key)) {
                    String value = colors.optString(key, "");
                    if (!value.matches("#[0-9A-Fa-f]{6}([0-9A-Fa-f]{2})?")) {
                        throw new Exception("Invalid color for " + key);
                    }
                    long parsed = Long.parseLong(value.substring(1), 16);
                    int color = value.length() == 7 ? (int) (4278190080L | parsed) : (int) parsed;
                    Store.setCc(key, color);
                    applied++;
                }
            }
            if (applied < 8) {
                throw new Exception("Theme must include the 8 core colors");
            }
            Store.setFlag("ccOn", true);
            this.activity.runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionScriptRuntime.PluginApi.this.m137xfa9e43e5();
                }
            });
            log("Applied custom theme (" + applied + " colors)");
        }

        /* renamed from: lambda$applyTheme$0$com-mimax-ai-ExtensionScriptRuntime$PluginApi, reason: not valid java name */
        /* synthetic */ void m137xfa9e43e5() {
            if (!this.activity.isFinishing()) {
                this.activity.recreate();
            }
        }

        public void resetTheme() throws Exception {
            require("theme_control");
            Store.clearCc();
            this.activity.runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionScriptRuntime.PluginApi.this.m139x8e45bae5();
                }
            });
            log("Reset custom theme");
        }

        /* renamed from: lambda$resetTheme$1$com-mimax-ai-ExtensionScriptRuntime$PluginApi, reason: not valid java name */
        /* synthetic */ void m139x8e45bae5() {
            if (this.activity.isFinishing()) {
                return;
            }
            this.activity.recreate();
        }

        public String getAppSetting(String key) throws Exception {
            require("app_settings");
            if ("model".equals(key)) {
                return Store.model();
            }
            if ("audioModel".equals(key)) {
                return Store.audioModel();
            }
            if ("temp".equals(key)) {
                return String.valueOf(Store.temp());
            }
            if ("prompt".equals(key)) {
                return Store.prompt();
            }
            if ("style".equals(key)) {
                return String.valueOf(Store.style());
            }
            if ("theme".equals(key)) {
                return String.valueOf(Store.theme());
            }
            throw new Exception("Setting is not exposed: " + key);
        }

        public void setAppSetting(String key, String value) throws Exception {
            require("app_settings");
            if (value == null || value.length() > 12000) {
                throw new Exception("Invalid setting value");
            }
            if ("model".equals(key) || "audioModel".equals(key)) {
                if (value.length() > 180) {
                    throw new Exception("Model name too long");
                }
                Store.put(key, value.trim());
            } else if ("temp".equals(key)) {
                double v = Double.parseDouble(value);
                if (v >= 0.0d && v <= 2.0d) {
                    Store.put("temp", String.valueOf(v));
                } else {
                    throw new Exception("Temperature must be between 0 and 2");
                }
            } else if ("prompt".equals(key)) {
                Store.setPrompt(value);
            } else if ("style".equals(key)) {
                int v2 = Integer.parseInt(value);
                if (v2 < 0 || v2 > 2) {
                    throw new Exception("Invalid style");
                }
                Store.setStyle(v2);
            } else if ("theme".equals(key)) {
                int v3 = Integer.parseInt(value);
                if (v3 < 0 || v3 >= Theme.ALL.length) {
                    throw new Exception("Invalid theme index");
                }
                Store.setTheme(v3);
            } else {
                throw new Exception("Setting is not exposed: " + key);
            }
            log("Updated app setting: " + key);
        }

        public void showUi(String json) throws Exception {
            require("ui_control");
            if (json == null || json.length() > 16000) {
                throw new Exception("UI description too large");
            }
            final JSONObject spec = new JSONObject(json);
            final JSONArray items = spec.optJSONArray("items");
            if (items == null || items.length() > 40) {
                throw new Exception("UI items missing or too many");
            }
            this.activity.runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionScriptRuntime.PluginApi.this.m142lambda$showUi$3$commimaxaiExtensionScriptRuntime$PluginApi(items, spec);
                }
            });
        }

        /* renamed from: lambda$showUi$3$com-mimax-ai-ExtensionScriptRuntime$PluginApi, reason: not valid java name */
        /* synthetic */ void m142lambda$showUi$3$commimaxaiExtensionScriptRuntime$PluginApi(JSONArray items, JSONObject spec) {
            if (this.activity.isFinishing()) {
                return;
            }
            int[] colors = currentColors();
            LinearLayout body = new LinearLayout(this.activity);
            body.setOrientation(1);
            body.setPadding(dp(18), dp(12), dp(18), dp(12));
            body.setBackgroundColor(colors[0]);
            ScrollView scroll = new ScrollView(this.activity);
            scroll.addView(body);
            for (int i = 0; i < items.length(); i++) {
                JSONObject item = items.optJSONObject(i);
                if (item != null) {
                    String type = item.optString("type", "text");
                    String label = limit(item.optString("text", ""), 1200);
                    if ("button".equals(type)) {
                        Button button = new Button(this.activity);
                        button.setText(label);
                        button.setAllCaps(false);
                        body.addView(button, new LinearLayout.LayoutParams(-1, dp(48)));
                        final String action = item.optString("action", "");
                        button.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda2
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                ExtensionScriptRuntime.PluginApi.this.m141lambda$showUi$2$commimaxaiExtensionScriptRuntime$PluginApi(action, view);
                            }
                        });
                    } else {
                        TextView text = new TextView(this.activity);
                        text.setText(label);
                        text.setTextColor(colors[1]);
                        text.setTextSize(15.0f);
                        text.setPadding(dp(4), dp(8), dp(4), dp(8));
                        body.addView(text);
                    }
                }
            }
            new AlertDialog.Builder(this.activity).setTitle(limit(spec.optString("title", "إضافة Mi_Max"), 80)).setView(scroll).setPositiveButton("إغلاق", (DialogInterface.OnClickListener) null).show();
        }

        /* renamed from: lambda$showUi$2$com-mimax-ai-ExtensionScriptRuntime$PluginApi, reason: not valid java name */
        /* synthetic */ void m141lambda$showUi$2$commimaxaiExtensionScriptRuntime$PluginApi(String action, View v) {
            runUiAction(action);
        }

        private void runUiAction(String action) {
            if (action == null) {
                return;
            }
            if (action.startsWith("toast:")) {
                toast(action.substring(6));
                return;
            }
            if (action.startsWith("tool:")) {
                try {
                    openTool(action.substring(5));
                    return;
                } catch (Exception e) {
                    showMessage("تعذر تنفيذ الإجراء", e.getMessage());
                    return;
                }
            }
            if (action.startsWith("message:")) {
                showMessage("رسالة الإضافة", action.substring(8));
            } else {
                toast("إجراء غير معروف");
            }
        }

        public void openTool(final String tool) throws Exception {
            require("app_navigation");
            String[] allowed = {"home", "extensions", "logo_bin", "terminal", "browser", "agent", "capabilities", "backup", "pc_bridge"};
            boolean ok = false;
            for (String name : allowed) {
                if (name.equals(tool)) {
                    ok = true;
                }
            }
            if (!ok) {
                throw new Exception("Tool is not available: " + tool);
            }
            this.activity.runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionScriptRuntime.PluginApi.this.m138lambda$openTool$4$commimaxaiExtensionScriptRuntime$PluginApi(tool);
                }
            });
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* renamed from: lambda$openTool$4$com-mimax-ai-ExtensionScriptRuntime$PluginApi, reason: not valid java name */
        /* synthetic */ void m138lambda$openTool$4$commimaxaiExtensionScriptRuntime$PluginApi(String tool) {
            char c;
            if (this.activity.isFinishing()) {
                return;
            }
            Class<?> target = null;
            switch (tool.hashCode()) {
                case -1809421292:
                    if (tool.equals("extensions")) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                case -1487597642:
                    if (tool.equals("capabilities")) {
                        c = 6;
                        break;
                    }
                    c = 65535;
                    break;
                case -1396673086:
                    if (tool.equals("backup")) {
                        c = 7;
                        break;
                    }
                    c = 65535;
                    break;
                case -1181248900:
                    if (tool.equals("terminal")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                case 3208415:
                    if (tool.equals("home")) {
                        c = 0;
                        break;
                    }
                    c = 65535;
                    break;
                case 92750597:
                    if (tool.equals("agent")) {
                        c = 5;
                        break;
                    }
                    c = 65535;
                    break;
                case 150940456:
                    if (tool.equals("browser")) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                case 1495763797:
                    if (tool.equals("pc_bridge")) {
                        c = '\b';
                        break;
                    }
                    c = 65535;
                    break;
                case 2027857011:
                    if (tool.equals("logo_bin")) {
                        c = 2;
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
                    target = MainActivity.class;
                    break;
                case 1:
                    target = ExtensionManagerActivity.class;
                    break;
                case 2:
                    target = LogoBinExtractorActivity.class;
                    break;
                case 3:
                    target = TerminalActivity.class;
                    break;
                case 4:
                    target = BrowserActivity.class;
                    break;
                case 5:
                    target = AgentActivity.class;
                    break;
                case 6:
                    target = CapabilityActivity.class;
                    break;
                case 7:
                    target = BackupActivity.class;
                    break;
                case '\b':
                    target = RemotePcActivity.class;
                    break;
            }
            if (target != null) {
                this.activity.startActivity(new Intent(this.activity, target));
            }
        }

        public String listExtensions() throws Exception {
            require("manage_extensions");
            JSONArray out = new JSONArray();
            File[] dirs = ExtensionRuntime.root(this.activity).listFiles();
            if (dirs != null) {
                for (File dir : dirs) {
                    if (dir.isDirectory()) {
                        File mf = new File(dir, "manifest.json");
                        if (mf.isFile() && mf.length() <= 131072) {
                            try {
                                JSONObject m = new JSONObject(new String(ExtensionScriptRuntime.read(mf, 131072), StandardCharsets.UTF_8));
                                JSONObject item = new JSONObject();
                                item.put("id", m.optString("id", dir.getName()));
                                item.put("name", m.optString("name", dir.getName()));
                                item.put("version", m.optString("version", ""));
                                item.put("enabled", ExtensionState.enabled(this.activity, m.optString("id", dir.getName())));
                                out.put(item);
                            } catch (Exception e) {
                            }
                        }
                    }
                }
            }
            return out.toString();
        }

        public void setExtensionEnabled(String extensionId, boolean enabled) throws Exception {
            require("manage_extensions");
            if (extensionId == null || !extensionId.matches("[A-Za-z0-9._-]{2,64}")) {
                throw new Exception("Invalid extension id");
            }
            File target = new File(ExtensionRuntime.root(this.activity), extensionId);
            if (!target.isDirectory()) {
                throw new Exception("Extension not found");
            }
            ExtensionState.setEnabled(this.activity, extensionId, enabled);
            ExtensionState.appendLog(this.activity, this.id, "Changed extension " + extensionId + " enabled=" + enabled);
        }

        public String readData(String name) throws Exception {
            File f = dataFile(name);
            return !f.isFile() ? "" : new String(ExtensionScriptRuntime.read(f, 1048576), StandardCharsets.UTF_8);
        }

        public void writeData(String name, String value) throws Exception {
            if (value == null || value.getBytes(StandardCharsets.UTF_8).length > 1048576) {
                throw new Exception("Data exceeds 1 MB");
            }
            File f = dataFile(name);
            FileOutputStream out = new FileOutputStream(f);
            try {
                out.write(value.getBytes(StandardCharsets.UTF_8));
            } finally {
                out.close();
            }
        }

        public void toast(String message) {
            final String safe = limit(message, 300);
            this.activity.runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionScriptRuntime.PluginApi.this.m143lambda$toast$5$commimaxaiExtensionScriptRuntime$PluginApi(safe);
                }
            });
        }

        /* renamed from: lambda$toast$5$com-mimax-ai-ExtensionScriptRuntime$PluginApi, reason: not valid java name */
        /* synthetic */ void m143lambda$toast$5$commimaxaiExtensionScriptRuntime$PluginApi(String safe) {
            Toast.makeText(this.activity, safe, 1).show();
        }

        public void showMessage(String title, String message) {
            final String t = limit(title, 100);
            final String m = limit(message, 4000);
            this.activity.runOnUiThread(new Runnable() { // from class: com.mimax.ai.ExtensionScriptRuntime$PluginApi$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ExtensionScriptRuntime.PluginApi.this.m140x644a1060(t, m);
                }
            });
        }

        /* renamed from: lambda$showMessage$6$com-mimax-ai-ExtensionScriptRuntime$PluginApi, reason: not valid java name */
        /* synthetic */ void m140x644a1060(String t, String m) {
            if (!this.activity.isFinishing()) {
                new AlertDialog.Builder(this.activity).setTitle(t).setMessage(m).setPositiveButton("OK", (DialogInterface.OnClickListener) null).show();
            }
        }

        public void log(String message) {
            ExtensionState.appendLog(this.activity, this.id, limit(message, 1000));
        }

        private void require(String permission) throws Exception {
            if (!ExtensionState.permissionGranted(this.activity, this.id, permission)) {
                throw new Exception("Permission required: " + permission + " (enable it in Extension Manager)");
            }
        }

        private File dataFile(String name) throws Exception {
            if (name == null || !name.matches("[A-Za-z0-9._-]{1,80}") || name.equals(".") || name.equals("..")) {
                throw new Exception("Invalid data filename");
            }
            File f = new File(this.data, name);
            if (!f.getCanonicalPath().startsWith(this.data.getCanonicalPath() + File.separator)) {
                throw new Exception("Invalid data path");
            }
            return f;
        }

        private int[] currentColors() {
            Theme t = Theme.get(Store.theme());
            return new int[]{t.surface, t.tx};
        }

        private int dp(int n) {
            return Math.round(n * this.activity.getResources().getDisplayMetrics().density);
        }

        private static void copy(File from, File to) throws Exception {
            FileInputStream in = new FileInputStream(from);
            FileOutputStream out = new FileOutputStream(to);
            try {
                byte[] b = new byte[8192];
                while (true) {
                    int n = in.read(b);
                    if (n <= 0) {
                        out.flush();
                        return;
                    }
                    out.write(b, 0, n);
                }
            } finally {
                in.close();
                out.close();
            }
        }

        private static String limit(String s, int max) {
            return s == null ? "" : s.length() > max ? s.substring(0, max) : s;
        }
    }
}
