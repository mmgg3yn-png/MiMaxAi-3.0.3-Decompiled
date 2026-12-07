package com.mimax.ai;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes4.dex */
final class ExtensionRuntime {
    private ExtensionRuntime() {
    }

    static File root(Context context) {
        return new File(context.getFilesDir(), "extensions");
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 4 */
    static ArrayList<JSONObject> fileActions(Context context, File selected) {
        File[] dirs;
        String filename;
        int i;
        Context context2 = context;
        ArrayList<JSONObject> result = new ArrayList<>();
        File[] dirs2 = root(context).listFiles();
        if (dirs2 != null && selected != null) {
            if (selected.isFile()) {
                String filename2 = selected.getName().toLowerCase(Locale.US);
                int length = dirs2.length;
                int i2 = 0;
                while (i2 < length) {
                    File dir = dirs2[i2];
                    if (dir.isDirectory()) {
                        File manifest = new File(dir, "manifest.json");
                        try {
                            JSONObject m = readManifest(manifest);
                            String id = m.optString("id", dir.getName());
                            if (!ExtensionState.enabled(context2, id)) {
                                dirs = dirs2;
                                filename = filename2;
                                i = length;
                            } else if (ExtensionState.permissionGranted(context2, id, "read_selected_file")) {
                                JSONObject action = m.optJSONObject("file_action");
                                if (action != null) {
                                    String exactName = action.optString("filename", "");
                                    if (!exactName.isEmpty()) {
                                        try {
                                            if (!exactName.equalsIgnoreCase(selected.getName())) {
                                                dirs = dirs2;
                                                filename = filename2;
                                                i = length;
                                            }
                                        } catch (Exception e) {
                                            dirs = dirs2;
                                            filename = filename2;
                                            i = length;
                                        }
                                    }
                                    JSONArray extensions = action.optJSONArray("extensions");
                                    if (extensions != null) {
                                        int i3 = 0;
                                        while (true) {
                                            if (i3 >= extensions.length()) {
                                                dirs = dirs2;
                                                filename = filename2;
                                                i = length;
                                                break;
                                            }
                                            String ext = extensions.optString(i3, "").toLowerCase(Locale.US);
                                            if (ext.isEmpty() || !filename2.endsWith(ext)) {
                                                i3++;
                                                dirs2 = dirs2;
                                                filename2 = filename2;
                                                length = length;
                                                dir = dir;
                                            } else {
                                                JSONObject copy = new JSONObject(m.toString());
                                                dirs = dirs2;
                                                filename = filename2;
                                                try {
                                                    i = length;
                                                } catch (Exception e2) {
                                                    i = length;
                                                }
                                                try {
                                                    try {
                                                        copy.put("_file_action_label", action.optString("label", "تشغيل " + m.optString("name", "الإضافة")));
                                                        copy.put("_file_action_handler", action.optString("handler", ""));
                                                        result.add(copy);
                                                        break;
                                                    } catch (Exception e3) {
                                                    }
                                                } catch (Exception e4) {
                                                    i2++;
                                                    context2 = context;
                                                    dirs2 = dirs;
                                                    filename2 = filename;
                                                    length = i;
                                                }
                                            }
                                        }
                                    } else {
                                        dirs = dirs2;
                                        filename = filename2;
                                        i = length;
                                    }
                                } else {
                                    dirs = dirs2;
                                    filename = filename2;
                                    i = length;
                                }
                            } else {
                                dirs = dirs2;
                                filename = filename2;
                                i = length;
                            }
                        } catch (Exception e5) {
                            dirs = dirs2;
                            filename = filename2;
                            i = length;
                        }
                    } else {
                        dirs = dirs2;
                        filename = filename2;
                        i = length;
                    }
                    i2++;
                    context2 = context;
                    dirs2 = dirs;
                    filename2 = filename;
                    length = i;
                }
                return result;
            }
        }
        return result;
    }

    static JSONObject readManifest(File file) throws Exception {
        int n;
        if (!file.isFile() || file.length() > 131072) {
            throw new Exception("ملف تعريف الإضافة غير صالح");
        }
        FileInputStream in = new FileInputStream(file);
        byte[] data = new byte[(int) file.length()];
        int off = 0;
        while (off < data.length && (n = in.read(data, off, data.length - off)) > 0) {
            off += n;
        }
        in.close();
        return new JSONObject(new String(data, "UTF-8"));
    }

    static void run(final Activity activity, JSONObject manifest, File selectedFile) {
        String handler;
        String extensionId = manifest.optString("id", "");
        if (!extensionId.isEmpty() && !ExtensionState.enabled(activity, extensionId)) {
            Toast.makeText(activity, "هذه الإضافة معطلة. افتح وضع الصيانة لإعادة تفعيلها.", 1).show();
            return;
        }
        JSONArray required = manifest.optJSONArray("permissions");
        if (!extensionId.isEmpty() && required != null) {
            for (int i = 0; i < required.length(); i++) {
                String permission = required.optString(i, "");
                if (!permission.isEmpty() && !ExtensionState.permissionGranted(activity, extensionId, permission)) {
                    Toast.makeText(activity, "تحتاج الإضافة إلى تفعيل الصلاحية: " + permission + " من مدير الإضافات.", 1).show();
                    return;
                }
            }
        }
        JSONObject action = manifest.optJSONObject("action");
        if (action == null) {
            handler = manifest.optString("_file_action_handler", "");
        } else {
            handler = action.optString("handler", "");
        }
        if ("javascript".equals(handler)) {
            if (!extensionId.isEmpty()) {
                ExtensionState.begin(activity, extensionId);
            }
            try {
                ExtensionScriptRuntime.execute(activity, extensionId, selectedFile);
                ExtensionState.appendLog(activity, extensionId, "JavaScript extension completed.");
            } finally {
                try {
                    return;
                } finally {
                }
            }
            return;
        }
        runHandler(activity, handler, selectedFile);
    }

    static /* synthetic */ void lambda$run$0(Activity activity) {
        if (!activity.isFinishing()) {
            activity.startActivity(new Intent(activity, (Class<?>) ExtensionRecoveryActivity.class));
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    static void runHandler(Activity activity, String handler, File selectedFile) {
        char c;
        try {
            switch (handler.hashCode()) {
                case -652276373:
                    if (handler.equals("open_language_pack")) {
                        c = 0;
                        break;
                    }
                    c = 65535;
                    break;
                case -549681833:
                    if (handler.equals("open_backup")) {
                        c = 6;
                        break;
                    }
                    c = 65535;
                    break;
                case 637865523:
                    if (handler.equals("open_browser")) {
                        c = 3;
                        break;
                    }
                    c = 65535;
                    break;
                case 674262224:
                    if (handler.equals("open_agent")) {
                        c = 4;
                        break;
                    }
                    c = 65535;
                    break;
                case 1028526289:
                    if (handler.equals("open_terminal")) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case 1279317920:
                    if (handler.equals("open_pc_bridge")) {
                        c = 7;
                        break;
                    }
                    c = 65535;
                    break;
                case 1414159243:
                    if (handler.equals("open_capabilities")) {
                        c = 5;
                        break;
                    }
                    c = 65535;
                    break;
                case 2026682712:
                    if (handler.equals("logo_bin_extractor")) {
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
                    activity.startActivity(new Intent(activity, (Class<?>) LanguagePackActivity.class));
                    break;
                case 1:
                    Intent intent = new Intent(activity, (Class<?>) LogoBinActivity.class);
                    if (selectedFile != null) {
                        intent.putExtra("file_path", selectedFile.getAbsolutePath());
                    }
                    activity.startActivity(intent);
                    break;
                case 2:
                    activity.startActivity(new Intent(activity, (Class<?>) TerminalActivity.class));
                    break;
                case 3:
                    activity.startActivity(new Intent(activity, (Class<?>) BrowserActivity.class));
                    break;
                case 4:
                    activity.startActivity(new Intent(activity, (Class<?>) AgentActivity.class));
                    break;
                case 5:
                    activity.startActivity(new Intent(activity, (Class<?>) CapabilityActivity.class));
                    break;
                case 6:
                    activity.startActivity(new Intent(activity, (Class<?>) BackupActivity.class));
                    break;
                case 7:
                    activity.startActivity(new Intent(activity, (Class<?>) RemotePcActivity.class));
                    break;
                default:
                    ExtensionState.clearActive(activity);
                    Toast.makeText(activity, "هذا الإجراء غير مدعوم في إصدار محرك الإضافات الحالي.", 1).show();
                    break;
            }
        } catch (Exception e) {
            ExtensionState.clearActive(activity);
            Toast.makeText(activity, "تعذر تشغيل الإضافة: " + e.getMessage(), 1).show();
        }
    }
}
