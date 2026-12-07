package com.mimax.ai;

import com.mimax.ai.Models;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes4.dex */
public final class Models {

    public static class M {
        public boolean audio;
        public long ctx;
        public String desc;
        public boolean file;
        public String id;
        public boolean image;
        public String name;
        public boolean reasoning;
        public boolean tools;
        public boolean video;
    }

    private Models() {
    }

    static boolean has(JSONArray a, String v) {
        if (a == null) {
            return false;
        }
        for (int i = 0; i < a.length(); i++) {
            if (v.equals(a.optString(i))) {
                return true;
            }
        }
        return false;
    }

    public static ArrayList<M> parseFree(JSONArray d) {
        JSONObject pr;
        ArrayList<M> out = new ArrayList<>();
        for (int i = 0; i < d.length(); i++) {
            JSONObject o = d.optJSONObject(i);
            if (o != null && (pr = o.optJSONObject("pricing")) != null) {
                double pp = pr.optDouble("prompt", -1.0d);
                double pc = pr.optDouble("completion", -1.0d);
                if (pp == 0.0d && pc == 0.0d) {
                    JSONObject ar = o.optJSONObject("architecture");
                    JSONArray in = ar != null ? ar.optJSONArray("input_modalities") : null;
                    JSONArray outm = ar != null ? ar.optJSONArray("output_modalities") : null;
                    if (outm == null || has(outm, "text")) {
                        JSONArray sp = o.optJSONArray("supported_parameters");
                        M m = new M();
                        m.id = o.optString("id");
                        if (!m.id.isEmpty()) {
                            m.name = o.optString("name", m.id);
                            String ds = (o.isNull("description") ? "" : o.optString("description", "")).replace('\n', ' ').trim();
                            m.desc = ds.length() > 190 ? ds.substring(0, ByteCode.ARRAYLENGTH) + "…" : ds;
                            m.ctx = o.optLong("context_length", 0L);
                            m.image = has(in, "image");
                            m.audio = has(in, "audio");
                            m.video = has(in, "video");
                            m.file = has(in, "file");
                            m.tools = has(sp, "tools");
                            m.reasoning = has(sp, "reasoning") || has(sp, "include_reasoning");
                            out.add(m);
                        }
                    }
                }
            }
        }
        Collections.sort(out, new Comparator() { // from class: com.mimax.ai.Models$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return Models.lambda$parseFree$0((Models.M) obj, (Models.M) obj2);
            }
        });
        return out;
    }

    static /* synthetic */ int lambda$parseFree$0(M m, M m2) {
        int i = (m.tools ? 4 : 0) + (m.image ? 2 : 0) + (m.reasoning ? 1 : 0);
        int i2 = (m2.tools ? 4 : 0) + (m2.image ? 2 : 0) + (m2.reasoning ? 1 : 0);
        return i != i2 ? i2 - i : Long.compare(m2.ctx, m.ctx);
    }

    public static String ctxStr(long n) {
        return n <= 0 ? "" : n >= 1000000 ? String.format(Locale.US, "%.1fM", Double.valueOf(n / 1000000.0d)) : (n / 1000) + "K";
    }

    public static String features(M m) {
        StringBuilder s = new StringBuilder("نصوص");
        if (m.image) {
            s.append(" • يفهم الصور");
        }
        if (m.audio) {
            s.append(" • يفهم الصوت");
        }
        if (m.video) {
            s.append(" • يفهم الفيديو");
        }
        if (m.file) {
            s.append(" • يقرأ الملفات");
        }
        if (m.tools) {
            s.append(" • يدعم الأدوات");
        }
        if (m.reasoning) {
            s.append(" • استدلال");
        }
        if (m.ctx > 0) {
            s.append(" • سياق ").append(ctxStr(m.ctx));
        }
        return s.toString();
    }

    public static void save(List<M> l) {
        try {
            JSONArray a = new JSONArray();
            for (M m : l) {
                JSONObject o = new JSONObject();
                o.put("id", m.id);
                o.put("n", m.name);
                o.put("d", m.desc);
                o.put("c", m.ctx);
                int i = 0;
                int i2 = (m.image ? 1 : 0) | (m.audio ? 2 : 0) | (m.video ? 4 : 0) | (m.file ? 8 : 0) | (m.tools ? 16 : 0);
                if (m.reasoning) {
                    i = 32;
                }
                int f = i2 | i;
                o.put("f", f);
                a.put(o);
            }
            Store.put("freeModels", a.toString());
            Store.put("freeModelsTs", String.valueOf(System.currentTimeMillis()));
        } catch (Exception e) {
        }
    }

    public static ArrayList<M> load() {
        ArrayList<M> out = new ArrayList<>();
        try {
            JSONArray a = new JSONArray(Store.get("freeModels", "[]"));
            for (int i = 0; i < a.length(); i++) {
                JSONObject o = a.getJSONObject(i);
                M m = new M();
                m.id = o.getString("id");
                m.name = o.optString("n", m.id);
                m.desc = o.optString("d", "");
                m.ctx = o.optLong("c", 0L);
                int f = o.optInt("f", 0);
                m.image = (f & 1) != 0;
                m.audio = (f & 2) != 0;
                m.video = (f & 4) != 0;
                m.file = (f & 8) != 0;
                m.tools = (f & 16) != 0;
                m.reasoning = (f & 32) != 0;
                out.add(m);
            }
        } catch (Exception e) {
        }
        return out;
    }

    public static M best(List<M> l) {
        M best = null;
        for (M m : l) {
            if (m.tools && (best == null || m.ctx > best.ctx)) {
                best = m;
            }
        }
        if (best != null || l.isEmpty()) {
            return best;
        }
        M best2 = l.get(0);
        return best2;
    }

    public static String resolve(String pref) throws Exception {
        if (pref != null && !pref.isEmpty()) {
            return pref;
        }
        String auto = Store.get("autoModel", "");
        if (!auto.isEmpty()) {
            return auto;
        }
        List<M> l = load();
        if (l.isEmpty()) {
            l = parseFree(Api.models());
            save(l);
        }
        M b = best(l);
        if (b == null) {
            throw new Exception("تعذر العثور على نموذج مجاني. اخترته يدوياً من الإعدادات ← النماذج المجانية.");
        }
        Store.put("autoModel", b.id);
        return b.id;
    }
}
