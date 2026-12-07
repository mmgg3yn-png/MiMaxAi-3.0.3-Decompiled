package com.mimax.ai.engine;

import com.mimax.ai.engine.Io;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.StandardCopyOption;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.mozilla.javascript.Parser;

/* loaded from: classes3.dex */
public final class Fetch {

    public static class Info {
        public String etag;
        public String finalUrl;
        public String lastModified;
        public String mime;
        public String name;
        public boolean ranges;
        public long total = -1;
    }

    public static class Opts {
        public int connections = 16;
        public int connectTimeout = 15000;
        public int readTimeout = 30000;
        public int retries = 6;
        public int maxRedirects = 10;
        public long minSplit = 1048576;
        public Map<String, String> headers = new LinkedHashMap();
    }

    private Fetch() {
    }

    static class NoRange extends IOException {
        NoRange() {
            super("الخادم تجاهل طلب المجال (Range)");
        }
    }

    static class Changed extends IOException {
        Changed() {
            super("الملف تغيّر على الخادم أثناء التنزيل");
        }
    }

    static HttpURLConnection open(String url, Opts o, long from, long to) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setInstanceFollowRedirects(false);
        c.setConnectTimeout(o.connectTimeout);
        c.setReadTimeout(o.readTimeout);
        c.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13) MiMaxAi");
        c.setRequestProperty("Accept-Encoding", "identity");
        for (Map.Entry<String, String> e : o.headers.entrySet()) {
            c.setRequestProperty(e.getKey(), e.getValue());
        }
        if (from >= 0) {
            c.setRequestProperty("Range", "bytes=" + from + "-" + (to >= 0 ? String.valueOf(to) : ""));
        }
        return c;
    }

    static long totalFrom(String cr) {
        int i;
        if (cr == null || (i = cr.lastIndexOf(47)) < 0) {
            return -1L;
        }
        try {
            return Long.parseLong(cr.substring(i + 1).trim());
        } catch (NumberFormatException e) {
            return -1L;
        }
    }

    static String nameOf(String cd, String url) {
        String n = null;
        if (cd != null) {
            Matcher m = Pattern.compile("filename\\*\\s*=\\s*[^']*''([^;]+)", 2).matcher(cd);
            if (m.find()) {
                try {
                    n = URLDecoder.decode(m.group(1).trim().replace("+", "%2B"), "UTF-8");
                } catch (Exception e) {
                    n = null;
                }
            }
            if (n == null) {
                Matcher m2 = Pattern.compile("filename\\s*=\\s*\"?([^\";]+)\"?", 2).matcher(cd);
                if (m2.find()) {
                    n = m2.group(1).trim();
                }
            }
        }
        if (n == null || n.isEmpty()) {
            try {
                String p = new URL(url).getPath();
                n = URLDecoder.decode(p.substring(p.lastIndexOf(47) + 1).replace("+", "%2B"), "UTF-8");
            } catch (Exception e2) {
                n = "";
            }
        }
        String n2 = n.replaceAll("[\\\\/:*?\"<>|\\x00-\\x1f]", "_").trim();
        return n2.isEmpty() ? "download" : n2;
    }

    public static Info probe(String url, Opts o) throws IOException {
        String cur = url;
        for (int hop = 0; hop <= o.maxRedirects; hop++) {
            HttpURLConnection c = open(cur, o, 0L, 0L);
            try {
                int code = c.getResponseCode();
                if (code >= 300 && code < 400 && code != 304) {
                    String loc = c.getHeaderField("Location");
                    if (loc == null) {
                        throw new IOException("تحويل بلا عنوان وجهة (HTTP " + code + ")");
                    }
                    cur = new URL(new URL(cur), loc).toString();
                    c.disconnect();
                } else {
                    Info i = new Info();
                    i.finalUrl = cur;
                    i.etag = c.getHeaderField("ETag");
                    i.lastModified = c.getHeaderField("Last-Modified");
                    i.mime = c.getContentType();
                    i.name = nameOf(c.getHeaderField("Content-Disposition"), cur);
                    if (code == 206) {
                        i.ranges = true;
                        i.total = totalFrom(c.getHeaderField("Content-Range"));
                    } else if (code == 200) {
                        long l = c.getContentLengthLong();
                        i.total = l < 0 ? -1L : l;
                    } else {
                        if (code != 416 || totalFrom(c.getHeaderField("Content-Range")) != 0) {
                            throw new IOException("استجاب الخادم بالخطأ HTTP " + code + (c.getResponseMessage() == null ? "" : " " + c.getResponseMessage()));
                        }
                        i.total = 0L;
                        i.ranges = true;
                    }
                    return i;
                }
            } finally {
                c.disconnect();
            }
        }
        throw new IOException("تحويلات كثيرة جداً (أكثر من " + o.maxRedirects + ")");
    }

    public static File download(String url, File dest, Opts o, Io.Progress p, Io.Cancel c) throws IOException {
        Info info = probe(url, o);
        File dir = dest.getAbsoluteFile().getParentFile();
        if (dir != null) {
            dir.mkdirs();
        }
        File part = new File(dest.getPath() + ".part");
        File st = new File(dest.getPath() + ".mmdl");
        if (info.total != 0) {
            if (info.total < 0 || !info.ranges || info.total < o.minSplit || o.connections <= 1) {
                return single(info, dest, part, st, o, p, c);
            }
            try {
                return multi(url, info, dest, part, st, o, p, c);
            } catch (NoRange e) {
                part.delete();
                st.delete();
                return single(info, dest, part, st, o, p, c);
            }
        }
        if (dest.exists()) {
            dest.delete();
        }
        if (!dest.createNewFile()) {
            throw new IOException("تعذر إنشاء الملف");
        }
        return dest;
    }

    public static void discard(File dest) {
        new File(dest.getPath() + ".part").delete();
        new File(dest.getPath() + ".mmdl").delete();
    }

    static File finish(File part, File dest) throws IOException {
        if (dest.exists() && !dest.delete()) {
            throw new IOException("تعذر استبدال الملف الموجود");
        }
        try {
            Files.move(part.toPath(), dest.toPath(), StandardCopyOption.REPLACE_EXISTING);
            return dest;
        } catch (IOException e) {
            throw new IOException("تعذر إنهاء الملف: " + e.getMessage());
        }
    }

    static File single(Info info, File dest, File part, File st, Opts o, Io.Progress p, Io.Cancel c) throws IOException {
        st.delete();
        File dir = dest.getAbsoluteFile().getParentFile();
        if (info.total > 0) {
            Io.checkSpace(dir, info.total);
        }
        HttpURLConnection conn = open(info.finalUrl, o, -1L, -1L);
        try {
            int code = conn.getResponseCode();
            try {
                if (code != 200) {
                    throw new IOException("استجاب الخادم بالخطأ HTTP " + code);
                }
                long total = conn.getContentLengthLong();
                InputStream in = conn.getInputStream();
                try {
                    OutputStream out = new BufferedOutputStream(new FileOutputStream(part), Parser.ARGC_LIMIT);
                    try {
                        byte[] b = new byte[Parser.ARGC_LIMIT];
                        long done = 0;
                        while (true) {
                            int n = in.read(b);
                            if (n <= 0) {
                                break;
                            }
                            if (c != null) {
                                c.check();
                            }
                            out.write(b, 0, n);
                            byte[] b2 = b;
                            done += n;
                            if (p != null) {
                                p.on(done, total);
                            }
                            b = b2;
                        }
                        out.close();
                        if (in != null) {
                            in.close();
                        }
                        if (total >= 0 && part.length() != total) {
                            throw new IOException("اكتمل التنزيل ناقصاً: " + part.length() + " من " + total + " بايت");
                        }
                        conn.disconnect();
                        if (1 == 0) {
                            part.delete();
                        }
                        return finish(part, dest);
                    } catch (Throwable th) {
                        try {
                            try {
                                out.close();
                                throw th;
                            } catch (Throwable th2) {
                                th = th2;
                                Throwable th3 = th;
                                if (in == null) {
                                    throw th3;
                                }
                                try {
                                    in.close();
                                    throw th3;
                                } catch (Throwable th4) {
                                    th3.addSuppressed(th4);
                                    throw th3;
                                }
                            }
                        } catch (Throwable th5) {
                            th.addSuppressed(th5);
                            throw th;
                        }
                    }
                } catch (Throwable th6) {
                    th = th6;
                }
            } catch (Throwable th7) {
                th = th7;
                conn.disconnect();
                if (0 == 0) {
                    part.delete();
                }
                throw th;
            }
        } catch (Throwable th8) {
            th = th8;
        }
    }

    static long loadState(File st, File part, String url, Info info, long cs, boolean[] done) {
        try {
            if (!st.isFile() || !part.isFile()) {
                throw new IOException();
            }
            List<String> l = Files.readAllLines(st.toPath(), StandardCharsets.UTF_8);
            if (l.size() >= 7 && l.get(0).equals("MMDL1")) {
                if (l.get(1).equals(url) && Long.parseLong(l.get(2)) == info.total && Long.parseLong(l.get(3)) == cs && l.get(4).equals(String.valueOf(info.etag)) && l.get(5).equals(String.valueOf(info.lastModified)) && part.length() == info.total && l.get(6).length() == done.length) {
                    long have = 0;
                    for (int i = 0; i < done.length; i++) {
                        if (l.get(6).charAt(i) == '1') {
                            done[i] = true;
                            have += Math.min(cs, info.total - (i * cs));
                        }
                    }
                    return have;
                }
            }
            throw new IOException();
        } catch (Exception e) {
            st.delete();
            part.delete();
            return 0L;
        }
    }

    static synchronized void saveState(File st, String url, Info info, long cs, boolean[] done) {
        synchronized (Fetch.class) {
            try {
                StringBuilder bits = new StringBuilder();
                int length = done.length;
                for (int i = 0; i < length; i++) {
                    boolean b = done[i];
                    bits.append(b ? '1' : '0');
                }
                String txt = "MMDL1\n" + url + "\n" + info.total + "\n" + cs + "\n" + info.etag + "\n" + info.lastModified + "\n" + ((Object) bits) + "\n";
                File tmp = new File(st.getPath() + ".tmp");
                Files.write(tmp.toPath(), txt.getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
                Files.move(tmp.toPath(), st.toPath(), StandardCopyOption.REPLACE_EXISTING);
            } catch (IOException e) {
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:107:0x02bb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:94:0x02a4 A[Catch: all -> 0x03b0, TRY_LEAVE, TryCatch #10 {all -> 0x03b0, blocks: (B:92:0x02a0, B:94:0x02a4, B:97:0x02a9, B:100:0x02b7, B:103:0x02b0, B:106:0x02ba, B:84:0x027c, B:91:0x0297, B:171:0x0252), top: B:83:0x027c, inners: #4, #11 }] */
    /* JADX WARN: Type inference failed for: r2v28 */
    /* JADX WARN: Type inference failed for: r2v8 */
    /* JADX WARN: Type inference failed for: r2v9, types: [int] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:142:? -> B:139:0x0253). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.io.File multi(java.lang.String r40, final com.mimax.ai.engine.Fetch.Info r41, java.io.File r42, java.io.File r43, java.io.File r44, final com.mimax.ai.engine.Fetch.Opts r45, com.mimax.ai.engine.Io.Progress r46, com.mimax.ai.engine.Io.Cancel r47) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 1026
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Fetch.multi(java.lang.String, com.mimax.ai.engine.Fetch$Info, java.io.File, java.io.File, java.io.File, com.mimax.ai.engine.Fetch$Opts, com.mimax.ai.engine.Io$Progress, com.mimax.ai.engine.Io$Cancel):java.io.File");
    }

    /* JADX WARN: Code restructure failed: missing block: B:137:0x00f2, code lost:
    
        if (r0 == null) goto L239;
     */
    /* JADX WARN: Code restructure failed: missing block: B:139:0x00f4, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:146:0x0106, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:148:0x010f, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:150:0x0101, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:153:0x00f8, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:41:0x02cf  */
    /* JADX WARN: Removed duplicated region for block: B:44:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x02d9  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0253  */
    /* JADX WARN: Removed duplicated region for block: B:91:0x024a A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r21v13 */
    /* JADX WARN: Type inference failed for: r21v16 */
    /* JADX WARN: Type inference failed for: r21v18 */
    /* JADX WARN: Type inference failed for: r21v20 */
    /* JADX WARN: Type inference failed for: r21v4 */
    /* JADX WARN: Type inference failed for: r21v5 */
    /* JADX WARN: Type inference failed for: r21v6 */
    /* JADX WARN: Type inference failed for: r21v7, types: [long] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static /* synthetic */ void lambda$multi$0(boolean[] r30, java.util.concurrent.atomic.AtomicInteger r31, java.util.List r32, long r33, long r35, com.mimax.ai.engine.Fetch.Info r37, com.mimax.ai.engine.Fetch.Opts r38, java.util.Set r39, java.nio.channels.FileChannel r40, java.util.concurrent.atomic.AtomicLong r41, java.util.concurrent.atomic.AtomicReference r42, boolean[] r43) {
        /*
            Method dump skipped, instructions count: 768
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Fetch.lambda$multi$0(boolean[], java.util.concurrent.atomic.AtomicInteger, java.util.List, long, long, com.mimax.ai.engine.Fetch$Info, com.mimax.ai.engine.Fetch$Opts, java.util.Set, java.nio.channels.FileChannel, java.util.concurrent.atomic.AtomicLong, java.util.concurrent.atomic.AtomicReference, boolean[]):void");
    }
}
