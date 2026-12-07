package com.mimax.ai;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;
import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public final class ExtensionEngine {
    public static final int API_VERSION = 1;
    private static final int MAX_FILES = 300;
    private static final long MAX_TOTAL = 20971520;
    private final Context app;
    private final File root;

    public static final class Item {
        public final File dir;
        public final boolean enabled;
        public final String id;
        public final JSONObject manifest;
        public final String name;
        public final String version;

        Item(File d, JSONObject m, boolean e) {
            this.dir = d;
            this.manifest = m;
            this.id = m.optString("id", d.getName());
            this.name = m.optString("name", this.id);
            this.version = m.optString("version", "1.0");
            this.enabled = e;
        }
    }

    public ExtensionEngine(Context c) {
        this.app = c.getApplicationContext();
        this.root = new File(this.app.getFilesDir(), "extensions");
        if (!this.root.exists()) {
            this.root.mkdirs();
        }
    }

    public File getRoot() {
        return this.root;
    }

    public List<Item> list() {
        ArrayList<Item> out = new ArrayList<>();
        File[] dirs = this.root.listFiles();
        if (dirs == null) {
            return out;
        }
        for (File d : dirs) {
            if (d.isDirectory()) {
                File mf = new File(d, "manifest.json");
                try {
                    JSONObject m = readJson(mf);
                    if (m.optInt("apiVersion", 0) <= 1) {
                        out.add(new Item(d, m, this.app.getSharedPreferences("mm_extensions", 0).getBoolean("enabled_" + m.optString("id"), false)));
                    }
                } catch (Exception e) {
                }
            }
        }
        Collections.sort(out, new Comparator<Item>() { // from class: com.mimax.ai.ExtensionEngine.1
            @Override // java.util.Comparator
            public int compare(Item a, Item b) {
                return a.name.compareToIgnoreCase(b.name);
            }
        });
        return out;
    }

    /* JADX WARN: Code restructure failed: missing block: B:100:0x012e, code lost:
    
        r4 = readJson(new java.io.File(r3, "manifest.json"));
        r5 = r4.optString("id", "").trim();
     */
    /* JADX WARN: Code restructure failed: missing block: B:101:0x014e, code lost:
    
        if (r5.matches("[a-zA-Z0-9._-]{3,64}") == false) goto L114;
     */
    /* JADX WARN: Code restructure failed: missing block: B:103:0x0156, code lost:
    
        if (r4.optInt("apiVersion", 0) > 1) goto L112;
     */
    /* JADX WARN: Code restructure failed: missing block: B:105:0x015c, code lost:
    
        if (r4.optInt("apiVersion", 0) < 1) goto L110;
     */
    /* JADX WARN: Code restructure failed: missing block: B:106:0x015e, code lost:
    
        r2 = r4.optString("type", "theme");
     */
    /* JADX WARN: Code restructure failed: missing block: B:108:0x016a, code lost:
    
        if ("theme".equals(r2) != false) goto L77;
     */
    /* JADX WARN: Code restructure failed: missing block: B:110:0x0170, code lost:
    
        if ("ui".equals(r2) == false) goto L75;
     */
    /* JADX WARN: Code restructure failed: missing block: B:113:0x017a, code lost:
    
        throw new java.lang.Exception("نوع الإضافة غير مدعوم");
     */
    /* JADX WARN: Code restructure failed: missing block: B:115:0x017f, code lost:
    
        if ("ui".equals(r2) == false) goto L92;
     */
    /* JADX WARN: Code restructure failed: missing block: B:116:0x0181, code lost:
    
        r0 = new java.io.File(r3, "app/screen.json");
     */
    /* JADX WARN: Code restructure failed: missing block: B:117:0x018c, code lost:
    
        if (r0.isFile() == false) goto L90;
     */
    /* JADX WARN: Code restructure failed: missing block: B:119:0x0197, code lost:
    
        if (r0.length() > 262144) goto L90;
     */
    /* JADX WARN: Code restructure failed: missing block: B:120:0x0199, code lost:
    
        r11 = readJson(r0);
        r12 = r11.optJSONArray("components");
     */
    /* JADX WARN: Code restructure failed: missing block: B:121:0x01a3, code lost:
    
        if (r12 == null) goto L88;
     */
    /* JADX WARN: Code restructure failed: missing block: B:123:0x01ab, code lost:
    
        if (r12.length() > 40) goto L88;
     */
    /* JADX WARN: Code restructure failed: missing block: B:126:0x01b5, code lost:
    
        throw new java.lang.Exception("مكونات شاشة الإضافة غير صالحة");
     */
    /* JADX WARN: Code restructure failed: missing block: B:128:0x01bd, code lost:
    
        throw new java.lang.Exception("إضافة الواجهة تحتاج app/screen.json صالحاً");
     */
    /* JADX WARN: Code restructure failed: missing block: B:129:0x01be, code lost:
    
        r0 = new java.io.File(r20.root, r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:130:0x01c9, code lost:
    
        if (r0.exists() != false) goto L108;
     */
    /* JADX WARN: Code restructure failed: missing block: B:132:0x01cf, code lost:
    
        if (r3.renameTo(r0) == false) goto L106;
     */
    /* JADX WARN: Code restructure failed: missing block: B:133:0x01d1, code lost:
    
        r20.app.getSharedPreferences("mm_extensions", 0).edit().putBoolean("enabled_" + r5, false).apply();
        r11 = find(r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:135:0x01fd, code lost:
    
        r9.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:136:0x0200, code lost:
    
        if (r7 == null) goto L103;
     */
    /* JADX WARN: Code restructure failed: missing block: B:137:0x020b, code lost:
    
        return r11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:139:0x0202, code lost:
    
        r7.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:141:0x0206, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:146:0x020c, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:147:0x020d, code lost:
    
        r2 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:150:0x025c, code lost:
    
        r7.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:152:?, code lost:
    
        throw r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:153:0x0260, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:155:0x0262, code lost:
    
        r2.addSuppressed(r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:156:0x0265, code lost:
    
        throw r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:158:?, code lost:
    
        throw r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:160:0x0218, code lost:
    
        throw new java.lang.Exception("تعذر اعتماد ملفات الإضافة");
     */
    /* JADX WARN: Code restructure failed: missing block: B:162:0x0220, code lost:
    
        throw new java.lang.Exception("هذه الإضافة مثبتة بالفعل. احذف النسخة الحالية أو استخدم معرّفاً مختلفاً.");
     */
    /* JADX WARN: Code restructure failed: missing block: B:164:0x0228, code lost:
    
        throw new java.lang.Exception("apiVersion مفقود أو غير صالح");
     */
    /* JADX WARN: Code restructure failed: missing block: B:166:0x0230, code lost:
    
        throw new java.lang.Exception("الإضافة تحتاج إصدار API أحدث");
     */
    /* JADX WARN: Code restructure failed: missing block: B:168:0x0238, code lost:
    
        throw new java.lang.Exception("معرّف الإضافة غير صالح");
     */
    /* JADX WARN: Code restructure failed: missing block: B:62:0x00e8, code lost:
    
        throw new java.lang.Exception("حجم الإضافة يتجاوز 20 ميغابايت");
     */
    /* JADX WARN: Removed duplicated region for block: B:149:0x025c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:158:? A[Catch: Exception -> 0x0266, SYNTHETIC, TRY_LEAVE, TryCatch #10 {Exception -> 0x0266, blocks: (B:8:0x0035, B:156:0x0265, B:155:0x0262, B:150:0x025c), top: B:7:0x0035, inners: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.mimax.ai.ExtensionEngine.Item install(android.net.Uri r21) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 633
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.ExtensionEngine.install(android.net.Uri):com.mimax.ai.ExtensionEngine$Item");
    }

    public Item find(String id) {
        for (Item i : list()) {
            if (i.id.equals(id)) {
                return i;
            }
        }
        return null;
    }

    public void setEnabled(String id, boolean enabled) throws Exception {
        Item item = find(id);
        if (item == null) {
            throw new Exception("الإضافة غير موجودة");
        }
        SharedPreferences prefs = this.app.getSharedPreferences("mm_extensions", 0);
        if (enabled && "theme".equals(item.manifest.optString("type", "theme"))) {
            saveThemeSnapshot(prefs);
            for (Item other : list()) {
                if (!other.id.equals(id) && "theme".equals(other.manifest.optString("type", "theme"))) {
                    prefs.edit().putBoolean("enabled_" + other.id, false).apply();
                }
            }
        }
        prefs.edit().putBoolean("enabled_" + id, enabled).apply();
        if (!enabled || !"theme".equals(item.manifest.optString("type", "theme"))) {
            if (enabled || !"theme".equals(item.manifest.optString("type", "theme")) || hasEnabledTheme()) {
                return;
            }
            resetTheme(prefs);
            return;
        }
        applyTheme(item);
    }

    public void delete(String id) throws Exception {
        Item item = find(id);
        if (item == null) {
            return;
        }
        SharedPreferences prefs = this.app.getSharedPreferences("mm_extensions", 0);
        prefs.edit().remove("enabled_" + id).apply();
        deleteTree(item.dir);
        if (!"theme".equals(item.manifest.optString("type", "theme")) || hasEnabledTheme()) {
            return;
        }
        resetTheme(prefs);
    }

    public void applyEnabledThemes() {
        List<Item> all = list();
        for (Item i : all) {
            if (i.enabled && "theme".equals(i.manifest.optString("type", "theme"))) {
                try {
                    applyTheme(i);
                } catch (Exception e) {
                }
            }
        }
    }

    private void applyTheme(Item item) throws Exception {
        File f = new File(item.dir, "resources/theme.json");
        if (!f.isFile()) {
            f = new File(item.dir, "theme.json");
        }
        if (f.isFile()) {
            JSONObject colors = readJson(f);
            String[] keys = {"base", "surface", "surface2", "line", "tx", "mut", "ac", "er", "b0", "b1", "b2", "b3"};
            for (String k : keys) {
                if (colors.has(k)) {
                    String v = colors.optString(k, "");
                    if (v.matches("#[0-9a-fA-F]{6,8}")) {
                        long parsed = Long.parseLong(v.substring(1), 16);
                        int color = v.length() == 7 ? (int) (4278190080L | parsed) : (int) parsed;
                        Store.setCc(k, color);
                    }
                }
            }
            Store.setFlag("ccOn", true);
        }
    }

    private boolean hasEnabledTheme() {
        for (Item i : list()) {
            if (i.enabled && "theme".equals(i.manifest.optString("type", "theme"))) {
                return true;
            }
        }
        return false;
    }

    private void saveThemeSnapshot(SharedPreferences prefs) {
        if (prefs.getBoolean("snapshot_valid", false)) {
            return;
        }
        SharedPreferences.Editor edit = prefs.edit();
        edit.putBoolean("snapshot_ccOn", Store.flag("ccOn", false));
        String[] keys = {"base", "surface", "surface2", "line", "tx", "mut", "ac", "er", "b0", "b1", "b2", "b3", "bubU", "bubA", "top", "nav", "glass"};
        for (String k : keys) {
            String value = Store.get("cc_" + k, null);
            edit.putString("snapshot_cc_" + k, value == null ? "__NULL__" : value);
        }
        edit.putBoolean("snapshot_valid", true).apply();
    }

    private void resetTheme(SharedPreferences prefs) {
        if (!prefs.getBoolean("snapshot_valid", false)) {
            Store.clearCc();
            return;
        }
        Store.clearCc();
        String[] keys = {"base", "surface", "surface2", "line", "tx", "mut", "ac", "er", "b0", "b1", "b2", "b3", "bubU", "bubA", "top", "nav", "glass"};
        for (String k : keys) {
            String value = prefs.getString("snapshot_cc_" + k, "__NULL__");
            if (!"__NULL__".equals(value)) {
                Store.put("cc_" + k, value);
            }
        }
        Store.setFlag("ccOn", prefs.getBoolean("snapshot_ccOn", false));
        SharedPreferences.Editor edit = prefs.edit().remove("snapshot_valid").remove("snapshot_ccOn");
        for (String str : keys) {
            edit.remove("snapshot_cc_" + str);
        }
        edit.apply();
    }

    private static JSONObject readJson(File f) throws Exception {
        if (!f.isFile()) {
            throw new Exception("manifest.json غير موجود");
        }
        if (f.length() > 262144) {
            throw new Exception("ملف JSON كبير جداً");
        }
        byte[] b = new byte[(int) f.length()];
        FileInputStream in = new FileInputStream(f);
        int p = 0;
        while (p < b.length) {
            try {
                int n = in.read(b, p, b.length - p);
                if (n <= 0) {
                    break;
                }
                p += n;
            } catch (Throwable th) {
                try {
                    in.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        in.close();
        return new JSONObject(new String(b, "UTF-8"));
    }

    private static void deleteTree(File f) {
        if (f == null || !f.exists()) {
            return;
        }
        File[] children = f.listFiles();
        if (children != null) {
            for (File c : children) {
                deleteTree(c);
            }
        }
        try {
            f.delete();
        } catch (Exception e) {
        }
    }
}
