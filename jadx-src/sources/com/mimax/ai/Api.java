package com.mimax.ai;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes4.dex */
public class Api {
    static final String BASE = "https://openrouter.ai/api/v1";

    public interface Delta {
        void on(String str);
    }

    public static class Item {
        public String file;
        public String label;
        public String url;
    }

    public static class Video {
        public String cover;
        public ArrayList<Item> items = new ArrayList<>();
        public String title;
    }

    static String friendly(int st, String m) {
        return st == 401 ? "مفتاح API غير صالح أو منتهي. أدخل مفتاحاً جديداً من الإعدادات ← الذكاء الاصطناعي." : st == 402 ? "الرصيد غير كافٍ في حساب OpenRouter. اشحن الرصيد أو اختر نموذجاً مجانياً." : st == 404 ? "النموذج غير موجود أو لا يدعم هذا النوع من الإدخال. اختر نموذجاً آخر. (" + m + ")" : st == 429 ? "عدد الطلبات كبير. انتظر قليلاً ثم أعد المحاولة." : (m == null || m.isEmpty()) ? "خطأ " + st : m;
    }

    static String readAll(InputStream in) throws Exception {
        BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
        StringBuilder sb = new StringBuilder();
        while (true) {
            String l = r.readLine();
            if (l == null) {
                r.close();
                return sb.toString();
            }
            sb.append(l).append('\n');
        }
    }

    static String errMsg(HttpURLConnection c, int st, boolean openRouter) {
        try {
            String b = readAll(c.getErrorStream());
            if (!openRouter) {
                return "فشل الاتصال (HTTP " + st + ")";
            }
            JSONObject j = new JSONObject(b);
            JSONObject e = j.optJSONObject("error");
            return friendly(st, e != null ? e.optString("message") : b);
        } catch (Exception e2) {
            return openRouter ? friendly(st, "HTTP " + st) : "فشل الاتصال (HTTP " + st + ")";
        }
    }

    static String get(String url, String auth) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(20000);
        c.setReadTimeout(30000);
        c.setRequestProperty("User-Agent", "Mozilla/5.0");
        if (auth != null) {
            c.setRequestProperty("Authorization", "Bearer " + auth);
        }
        int st = c.getResponseCode();
        if (st != 200) {
            String m = errMsg(c, st, auth != null);
            c.disconnect();
            throw new Exception(m);
        }
        String s = readAll(c.getInputStream());
        c.disconnect();
        return s;
    }

    /* JADX WARN: Code restructure failed: missing block: B:95:0x01b8, code lost:
    
        throw new java.lang.Exception(friendly(0, r18.optString("message")));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String chat(java.lang.String r22, java.lang.String r23, org.json.JSONArray r24, double r25, boolean r27, com.mimax.ai.Api.Delta r28, boolean[] r29) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 498
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.Api.chat(java.lang.String, java.lang.String, org.json.JSONArray, double, boolean, com.mimax.ai.Api$Delta, boolean[]):java.lang.String");
    }

    public static String keyInfo(String key) throws Exception {
        JSONObject d = new JSONObject(get("https://openrouter.ai/api/v1/auth/key", key)).optJSONObject("data");
        if (d == null) {
            return "المفتاح يعمل.";
        }
        String s = "المفتاح يعمل. الاستهلاك: " + String.format("%.4f", Double.valueOf(d.optDouble("usage", 0.0d))) + " دولار";
        if (!d.isNull("limit")) {
            return s + " من " + d.optDouble("limit");
        }
        return s;
    }

    public static JSONArray models() throws Exception {
        return new JSONObject(get("https://openrouter.ai/api/v1/models", null)).getJSONArray("data");
    }

    static String abs(String u) {
        if (u == null || u.isEmpty()) {
            return null;
        }
        return u.startsWith("/") ? "https://www.tikwm.com" + u : u;
    }

    static void add(Video v, String label, String url, String file) {
        if (url == null) {
            return;
        }
        Item i = new Item();
        i.label = label;
        i.url = url;
        i.file = file;
        v.items.add(i);
    }

    public static Video resolve(String url, String dlApi, String dlKey) throws Exception {
        Video v = new Video();
        if (url.matches("(?i).*(tiktok\\.com|douyin\\.com).*")) {
            JSONObject j = new JSONObject(get("https://www.tikwm.com/api/?hd=1&url=" + URLEncoder.encode(url, "UTF-8"), null));
            if (j.optInt("code", -1) != 0) {
                throw new Exception(j.optString("msg", "تعذر جلب الفيديو من تيك توك"));
            }
            JSONObject d = j.getJSONObject("data");
            v.title = d.optString("title", "فيديو تيك توك");
            v.cover = abs(d.optString("cover", ""));
            String id = Long.toString(System.currentTimeMillis(), 36);
            String hd = abs(d.optString("hdplay", ""));
            String sd = abs(d.optString("play", ""));
            add(v, "فيديو بجودة عالية", hd, "tiktok_hd_" + id + ".mp4");
            add(v, "فيديو", sd, "tiktok_" + id + ".mp4");
            add(v, "الصوت فقط", abs(d.optString("music", "")), "tiktok_audio_" + id + ".mp3");
            if (v.items.isEmpty()) {
                throw new Exception("لم يتم العثور على روابط تنزيل");
            }
            return v;
        }
        if (dlApi != null && !dlApi.isEmpty()) {
            HttpURLConnection c = (HttpURLConnection) new URL(dlApi).openConnection();
            c.setRequestMethod("POST");
            c.setConnectTimeout(20000);
            c.setReadTimeout(60000);
            c.setDoOutput(true);
            c.setRequestProperty("Accept", "application/json");
            c.setRequestProperty("Content-Type", "application/json");
            if (dlKey != null && !dlKey.isEmpty()) {
                c.setRequestProperty("Authorization", "Api-Key " + dlKey);
            }
            JSONObject body = new JSONObject();
            body.put("url", url);
            body.put("videoQuality", "1080");
            OutputStream os = c.getOutputStream();
            os.write(body.toString().getBytes("UTF-8"));
            os.close();
            int st = c.getResponseCode();
            InputStream in = st < 400 ? c.getInputStream() : c.getErrorStream();
            JSONObject j2 = new JSONObject(readAll(in));
            c.disconnect();
            String status = j2.optString("status", "");
            if (status.equals("error")) {
                JSONObject e = j2.optJSONObject("error");
                throw new Exception("رفض الخادم الطلب: " + (e != null ? e.optString("code") : ""));
            }
            v.title = j2.optString("filename", "ملف جاهز");
            if (!status.equals("picker")) {
                add(v, "تنزيل", j2.optString("url", null), j2.optString("filename", "video.mp4"));
            } else {
                int i = 0;
                for (JSONArray p = j2.optJSONArray("picker"); p != null && i < p.length(); p = p) {
                    JSONObject o = p.getJSONObject(i);
                    add(v, o.optString("type", "ملف") + " " + (i + 1), o.optString("url", null), "media_" + (i + 1));
                    i++;
                }
            }
            if (v.items.isEmpty()) {
                throw new Exception("لم يرجع الخادم أي رابط");
            }
            return v;
        }
        throw new Exception("هذا الموقع (مثل يوتيوب) يحتاج خادم تنزيل. أضف رابط الخادم من الإعدادات ← إعدادات التنزيل.");
    }
}
