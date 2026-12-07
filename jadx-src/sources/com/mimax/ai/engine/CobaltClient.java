package com.mimax.ai.engine;

import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.UnknownHostException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import javax.net.ssl.SSLException;

/* loaded from: classes3.dex */
public final class CobaltClient {
    public static final String DEFAULT_SERVER = "https://rue-cobalt.xenon.zone";

    public static class Item {
        public String type;
        public String url;
    }

    public static class Result {
        public String audio;
        public String filename;
        public String kind;
        public List<Item> picker = new ArrayList();
        public String url;
    }

    public static class Status {
        public String error;
        public long ms;
        public boolean online;
        public List<String> services = new ArrayList();
        public String url;
        public String version;
    }

    private CobaltClient() {
    }

    public static class Err extends IOException {
        public final String code;

        public Err(String code, String msg) {
            super(msg);
            this.code = code;
        }
    }

    public static String normalize(String base) throws IOException {
        String b = base == null ? "" : base.trim();
        if (b.isEmpty()) {
            throw new IOException("لم يُحدَّد رابط خادم التنزيل");
        }
        if (!b.matches("(?i)https?://.+")) {
            b = "https://" + b;
        }
        try {
            new URL(b);
            return b.endsWith("/") ? b : b + "/";
        } catch (Exception e) {
            throw new IOException("رابط الخادم غير صالح: " + base);
        }
    }

    static String read(HttpURLConnection c, int code) throws IOException {
        InputStream in = code >= 400 ? c.getErrorStream() : c.getInputStream();
        if (in == null) {
            return "";
        }
        InputStream i = in;
        try {
            ByteArrayOutputStream o = new ByteArrayOutputStream();
            byte[] b = new byte[ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES];
            while (true) {
                int n = i.read(b);
                if (n <= 0 || o.size() >= 4194304) {
                    break;
                }
                o.write(b, 0, n);
            }
            String str = new String(o.toByteArray(), StandardCharsets.UTF_8);
            if (i != null) {
                i.close();
            }
            return str;
        } catch (Throwable th) {
            if (i != null) {
                try {
                    i.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    public static Status status(String base, int timeoutMs) {
        Map<String, Object> m;
        Status s = new Status();
        long t0 = System.currentTimeMillis();
        try {
            String url = normalize(base);
            HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
            c.setConnectTimeout(timeoutMs);
            c.setReadTimeout(timeoutMs);
            c.setRequestProperty("Accept", "application/json");
            c.setRequestProperty("User-Agent", "MiMaxAi");
            try {
                int code = c.getResponseCode();
                String body = read(c, code);
                s.ms = System.currentTimeMillis() - t0;
                if (code != 401 && code != 403) {
                    if (code == 429) {
                        s.error = "الخادم يحدّ الطلبات حالياً (HTTP 429)، أعد المحاولة بعد قليل";
                        return s;
                    }
                    if (code >= 500) {
                        s.error = "خطأ في الخادم (HTTP " + code + ")";
                        return s;
                    }
                    if (code != 200) {
                        s.error = "ردّ غير متوقع (HTTP " + code + ")";
                        return s;
                    }
                    try {
                        m = MiniJson.map(MiniJson.parse(body));
                    } catch (IOException e) {
                        m = null;
                    }
                    Map<String, Object> cb = m == null ? null : MiniJson.map(m.get("cobalt"));
                    if (cb == null) {
                        s.error = "الرد ليس من خادم Cobalt (لا يحتوي كائن cobalt)";
                        return s;
                    }
                    s.online = true;
                    s.version = MiniJson.str(cb, "version");
                    s.url = MiniJson.str(cb, "url");
                    List<Object> sv = MiniJson.list(cb.get("services"));
                    if (sv != null) {
                        for (Object o : sv) {
                            s.services.add(MiniJson.str(o));
                        }
                    }
                    return s;
                }
                s.error = "الخادم يرفض الطلب (HTTP " + code + "): قد يتطلب مفتاحاً أو يمنع هذا الاتصال";
                return s;
            } finally {
                c.disconnect();
            }
        } catch (SocketTimeoutException e2) {
            s.error = "انتهت مهلة الاتصال بالخادم";
            s.ms = System.currentTimeMillis() - t0;
            return s;
        } catch (UnknownHostException e3) {
            s.error = "تعذر العثور على الخادم (تحقق من الرابط والإنترنت)";
            s.ms = System.currentTimeMillis() - t0;
            return s;
        } catch (SSLException e4) {
            s.error = "فشل الاتصال الآمن (SSL): " + e4.getMessage();
            s.ms = System.currentTimeMillis() - t0;
            return s;
        } catch (IOException e5) {
            s.error = e5.getMessage() == null ? "تعذر الاتصال بالخادم" : "تعذر الاتصال: " + e5.getMessage();
            s.ms = System.currentTimeMillis() - t0;
            return s;
        }
    }

    static String esc(String s) {
        StringBuilder b = new StringBuilder("\"");
        for (char c : s.toCharArray()) {
            if (c == '\"' || c == '\\') {
                b.append('\\').append(c);
            } else if (c < ' ') {
                b.append(String.format("\\u%04x", Integer.valueOf(c)));
            } else {
                b.append(c);
            }
        }
        return b.append('\"').toString();
    }

    public static Result resolve(String base, String link, String apiKey, String quality, String mode) throws IOException {
        Map<String, Object> m;
        String url = normalize(base);
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setRequestMethod("POST");
        c.setConnectTimeout(15000);
        c.setReadTimeout(60000);
        c.setDoOutput(true);
        c.setRequestProperty("Accept", "application/json");
        c.setRequestProperty("Content-Type", "application/json");
        c.setRequestProperty("User-Agent", "MiMaxAi");
        if (apiKey != null && !apiKey.isEmpty()) {
            c.setRequestProperty("Authorization", "Api-Key " + apiKey);
        }
        String body = "{\"url\":" + esc(link) + ",\"videoQuality\":" + esc(quality == null ? "1080" : quality) + ",\"downloadMode\":" + esc(mode == null ? "auto" : mode) + ",\"filenameStyle\":\"basic\"}";
        try {
            try {
                try {
                    OutputStream o = c.getOutputStream();
                    try {
                        o.write(body.getBytes(StandardCharsets.UTF_8));
                        if (o != null) {
                            o.close();
                        }
                        int code = c.getResponseCode();
                        String resp = read(c, code);
                        try {
                            m = MiniJson.map(MiniJson.parse(resp));
                        } catch (IOException e) {
                            m = null;
                        }
                        if (m == null) {
                            if (code == 401 || code == 403) {
                                throw new Err("auth", "الخادم يرفض الطلب (HTTP " + code + "): قد يتطلب مفتاح API من الإعدادات");
                            }
                            if (code == 429) {
                                throw new Err("rate", "الخادم يحدّ الطلبات حالياً، أعد المحاولة بعد قليل");
                            }
                            throw new Err("bad_response", "ردّ غير مفهوم من الخادم (HTTP " + code + ")");
                        }
                        String st = MiniJson.str(m, "status");
                        Result r = new Result();
                        if ("tunnel".equals(st) || "redirect".equals(st)) {
                            r.kind = st;
                            r.url = MiniJson.str(m, "url");
                            r.filename = MiniJson.str(m, "filename");
                            if (r.url == null) {
                                throw new Err("bad_response", "ردّ الخادم بلا رابط تنزيل");
                            }
                            return r;
                        }
                        if ("picker".equals(st)) {
                            r.kind = "picker";
                            r.audio = MiniJson.str(m, "audio");
                            List<Object> pl = MiniJson.list(m.get("picker"));
                            if (pl != null) {
                                Iterator<Object> it = pl.iterator();
                                while (it.hasNext()) {
                                    Map<String, Object> im = MiniJson.map(it.next());
                                    if (im != null && MiniJson.str(im, "url") != null) {
                                        Item it2 = new Item();
                                        it2.type = MiniJson.str(im, "type");
                                        it2.url = MiniJson.str(im, "url");
                                        r.picker.add(it2);
                                    }
                                }
                            }
                            if (r.picker.isEmpty() && r.audio == null) {
                                throw new Err("bad_response", "ردّ الخادم بقائمة اختيار فارغة");
                            }
                            return r;
                        }
                        if ("local-processing".equals(st)) {
                            throw new Err("local-processing", "هذا الرابط يتطلب معالجة محلية على جهازك (دمج صوت وفيديو) وهي غير مدعومة في هذا الإصدار. جرّب جودة أقل أو وضع «صوت فقط».");
                        }
                        if ("error".equals(st)) {
                            Map<String, Object> em = MiniJson.map(m.get("error"));
                            String ec = em == null ? "unknown" : MiniJson.str(em, "code");
                            throw new Err(ec != null ? ec : "unknown", arabic(ec == null ? "" : ec));
                        }
                        throw new Err("bad_response", "ردّ الخادم بحالة غير معروفة: " + st);
                    } finally {
                    }
                } finally {
                    c.disconnect();
                }
            } catch (UnknownHostException e2) {
                throw new Err("net", "تعذر العثور على الخادم (تحقق من الرابط والإنترنت)");
            }
        } catch (SocketTimeoutException e3) {
            throw new Err("timeout", "انتهت مهلة الخادم. قد يكون الفيديو طويلاً أو الخادم مزدحماً");
        } catch (IOException e4) {
            throw new Err("net", "تعذر الاتصال بالخادم: " + e4.getMessage());
        }
    }

    public static String arabic(String code) {
        if (code == null) {
            code = "";
        }
        if (code.startsWith("error.api.link.invalid")) {
            return "الرابط غير صالح. تأكد أنه رابط كامل لفيديو أو منشور";
        }
        if (code.startsWith("error.api.link.unsupported") || code.startsWith("error.api.service.unsupported")) {
            return "هذا الموقع أو نوع الرابط غير مدعوم في هذا الخادم";
        }
        if (code.startsWith("error.api.service.disabled")) {
            return "تم تعطيل هذه الخدمة مؤقتاً في الخادم";
        }
        if (code.startsWith("error.api.content.video.live")) {
            return "هذا بث مباشر ولا يمكن تنزيله";
        }
        if (code.startsWith("error.api.content.video.private")) {
            return "الفيديو خاص ولا يمكن الوصول إليه";
        }
        if (code.startsWith("error.api.content.video.age")) {
            return "الفيديو مقيّد بالعمر ويحتاج تسجيل دخول";
        }
        if (code.startsWith("error.api.content.video.region")) {
            return "الفيديو غير متاح في منطقة الخادم";
        }
        if (code.startsWith("error.api.content.video.unavailable")) {
            return "الفيديو غير متاح (محذوف أو مقيّد)";
        }
        if (code.startsWith("error.api.content.too_long")) {
            return "الفيديو أطول من الحد الذي يسمح به الخادم";
        }
        if (code.startsWith("error.api.content.post.private")) {
            return "المنشور خاص";
        }
        if (code.startsWith("error.api.content.post.age")) {
            return "المنشور مقيّد بالعمر";
        }
        if (code.startsWith("error.api.content.post.unavailable")) {
            return "المنشور غير متاح";
        }
        if (code.startsWith("error.api.fetch.empty")) {
            return "لم يجد الخادم أي وسائط قابلة للتنزيل في هذا الرابط";
        }
        if (code.startsWith("error.api.fetch.rate")) {
            return "الخدمة المصدر تحدّ طلبات الخادم حالياً، أعد المحاولة بعد قليل";
        }
        if (code.startsWith("error.api.fetch.critical") || code.startsWith("error.api.fetch.fail")) {
            return "فشل الخادم في جلب الوسائط من الموقع المصدر. جرّب لاحقاً";
        }
        if (code.startsWith("error.api.rate_exceeded")) {
            return "تجاوزت حد الطلبات المسموح. انتظر قليلاً ثم أعد المحاولة";
        }
        if (code.startsWith("error.api.capacity")) {
            return "الخادم ممتلئ حالياً. أعد المحاولة بعد قليل";
        }
        if (code.startsWith("error.api.auth.key.missing") || code.startsWith("error.api.auth.jwt.missing")) {
            return "هذا الخادم يتطلب مفتاح API. أضفه من الإعدادات ← خادم التنزيل";
        }
        if (code.startsWith("error.api.auth")) {
            return "فشل التحقق من الهوية على الخادم (المفتاح غير صالح أو غير مسموح)";
        }
        if (code.startsWith("error.api.youtube.login")) {
            return "يوتيوب طلب تسجيل دخول من الخادم لهذا الفيديو";
        }
        if (code.startsWith("error.api.youtube")) {
            return "تعذر على الخادم معالجة هذا الفيديو من يوتيوب حالياً";
        }
        if (code.startsWith("error.api.invalid_body") || code.startsWith("error.api.header")) {
            return "طلب غير متوافق مع إصدار الخادم. حدّث التطبيق أو غيّر الخادم";
        }
        if (code.startsWith("error.api.generic")) {
            return "حدث خطأ عام في الخادم";
        }
        if (code.startsWith("error.api.unknown_response")) {
            return "الخدمة المصدر أعادت ردّاً غير متوقع";
        }
        return "رفض الخادم الطلب: " + (code.isEmpty() ? "بلا رمز خطأ" : code);
    }
}
