package com.mimax.ai;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public final class TerminalSessionStore {
    private static final String KEY = "sessions";
    private static final String PREFS = "mimax_terminal_sessions_v1";
    private final SharedPreferences prefs;

    public static final class Record {
        public String cwd;
        public String id;
        public String name;
        public final List<String> history = new ArrayList();
        public final List<String> transcript = new ArrayList();
        public final Map<String, String> env = new LinkedHashMap();
    }

    public TerminalSessionStore(Context context) {
        this.prefs = context.getSharedPreferences(PREFS, 0);
    }

    public synchronized List<Record> load() {
        List<Record> result;
        result = new ArrayList<>();
        try {
            JSONArray all = new JSONArray(this.prefs.getString(KEY, "[]"));
            for (int i = 0; i < all.length(); i++) {
                JSONObject o = all.optJSONObject(i);
                if (o != null) {
                    Record r = new Record();
                    r.id = o.optString("id", UUID.randomUUID().toString());
                    r.name = o.optString("name", "جلسة " + (i + 1));
                    r.cwd = o.optString("cwd", "");
                    JSONArray h = o.optJSONArray("history");
                    if (h != null) {
                        for (int j = 0; j < h.length(); j++) {
                            r.history.add(h.optString(j));
                        }
                    }
                    JSONArray t = o.optJSONArray("transcript");
                    if (t != null) {
                        for (int j2 = 0; j2 < t.length(); j2++) {
                            r.transcript.add(t.optString(j2));
                        }
                    }
                    JSONObject e = o.optJSONObject("env");
                    if (e != null) {
                        Iterator<String> keys = e.keys();
                        while (keys.hasNext()) {
                            String k = keys.next();
                            r.env.put(k, e.optString(k, ""));
                        }
                    }
                    result.add(r);
                }
            }
        } catch (Exception e2) {
        }
        return result;
    }

    public synchronized void save(List<Record> records) {
        JSONArray jSONArray = new JSONArray();
        try {
            for (Record r : records) {
                JSONObject o = new JSONObject();
                o.put("id", r.id);
                o.put("name", r.name);
                o.put("cwd", r.cwd);
                JSONArray h = new JSONArray();
                for (String s : r.history) {
                    h.put(s);
                }
                o.put("history", h);
                JSONArray t = new JSONArray();
                int start = Math.max(0, r.transcript.size() - 500);
                for (int i = start; i < r.transcript.size(); i++) {
                    t.put(r.transcript.get(i));
                }
                o.put("transcript", t);
                JSONObject e = new JSONObject();
                for (Map.Entry<String, String> entry : r.env.entrySet()) {
                    e.put(entry.getKey(), entry.getValue());
                }
                o.put("env", e);
                jSONArray.put(o);
            }
            this.prefs.edit().putString(KEY, jSONArray.toString()).commit();
        } catch (Exception e2) {
        }
    }

    public static Record create(String name, File workspace) {
        Record r = new Record();
        r.id = UUID.randomUUID().toString();
        r.name = name;
        r.cwd = workspace.getAbsolutePath();
        r.transcript.add("جلسة جديدة — تم حفظ بياناتها محلياً.");
        return r;
    }
}
