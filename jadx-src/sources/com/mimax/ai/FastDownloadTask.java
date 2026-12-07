package com.mimax.ai;

import android.content.Context;
import java.io.File;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import org.mozilla.javascript.Parser;

/* loaded from: classes4.dex */
public final class FastDownloadTask {
    private final Context context;
    private final String cookie;
    private volatile boolean failed;
    private final String fileName;
    private final Listener listener;
    private volatile RandomAccessFile output;
    private ExecutorService pool;
    private final String referer;
    private final String url;
    private final String userAgent;
    private final AtomicLong downloaded = new AtomicLong();
    private final AtomicInteger active = new AtomicInteger();
    private final AtomicBoolean cancelled = new AtomicBoolean();

    public interface Listener {
        void onComplete(File file);

        void onError(String str);

        void onProgress(long j, long j2, int i);
    }

    public FastDownloadTask(Context c, String u, String ua, String ck, String ref, String name, Listener l) {
        this.context = c.getApplicationContext();
        this.url = u;
        this.userAgent = ua;
        this.cookie = ck;
        this.referer = ref;
        this.fileName = name;
        this.listener = l;
    }

    public void start() {
        new Thread(new Runnable() { // from class: com.mimax.ai.FastDownloadTask$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                FastDownloadTask.this.prepare();
            }
        }, "MiMax-FastPrepare").start();
    }

    public void cancel() {
        this.cancelled.set(true);
        if (this.pool != null) {
            this.pool.shutdownNow();
        }
        try {
            if (this.output != null) {
                this.output.close();
            }
        } catch (Exception e) {
        }
    }

    private HttpURLConnection connect(long start, long end, boolean range) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(this.url).openConnection();
        c.setConnectTimeout(20000);
        c.setReadTimeout(30000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("Accept-Encoding", "identity");
        if (this.userAgent != null) {
            c.setRequestProperty("User-Agent", this.userAgent);
        }
        if (this.cookie != null && !this.cookie.isEmpty()) {
            c.setRequestProperty("Cookie", this.cookie);
        }
        if (this.referer != null && !this.referer.isEmpty()) {
            c.setRequestProperty("Referer", this.referer);
        }
        if (range) {
            c.setRequestProperty("Range", "bytes=" + start + "-" + end);
        }
        return c;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't wrap try/catch for region: R(25:2|3|4|(1:51)(1:8)|9|(1:11)|12|(2:17|18)|20|21|(14:26|27|(1:29)|30|(1:32)(1:49)|33|(1:37)|38|39|(1:41)|43|(1:47)|45|46)|50|27|(0)|30|(0)(0)|33|(2:35|37)|38|39|(0)|43|(0)|45|46) */
    /* JADX WARN: Removed duplicated region for block: B:29:0x007e A[Catch: all -> 0x00dd, Exception -> 0x00df, TryCatch #0 {Exception -> 0x00df, blocks: (B:4:0x0006, B:9:0x0025, B:11:0x0032, B:12:0x0040, B:14:0x0046, B:17:0x004d, B:18:0x0054, B:20:0x0055, B:23:0x005b, B:26:0x0068, B:27:0x0073, B:29:0x007e, B:30:0x009d, B:32:0x00a8, B:33:0x00bc, B:35:0x00c4, B:37:0x00c8, B:49:0x00b2), top: B:3:0x0006, outer: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00a8 A[Catch: all -> 0x00dd, Exception -> 0x00df, TryCatch #0 {Exception -> 0x00df, blocks: (B:4:0x0006, B:9:0x0025, B:11:0x0032, B:12:0x0040, B:14:0x0046, B:17:0x004d, B:18:0x0054, B:20:0x0055, B:23:0x005b, B:26:0x0068, B:27:0x0073, B:29:0x007e, B:30:0x009d, B:32:0x00a8, B:33:0x00bc, B:35:0x00c4, B:37:0x00c8, B:49:0x00b2), top: B:3:0x0006, outer: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00d1 A[Catch: Exception -> 0x00d7, TRY_LEAVE, TryCatch #2 {Exception -> 0x00d7, blocks: (B:39:0x00cd, B:41:0x00d1), top: B:38:0x00cd }] */
    /* JADX WARN: Removed duplicated region for block: B:47:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00b2 A[Catch: all -> 0x00dd, Exception -> 0x00df, TryCatch #0 {Exception -> 0x00df, blocks: (B:4:0x0006, B:9:0x0025, B:11:0x0032, B:12:0x0040, B:14:0x0046, B:17:0x004d, B:18:0x0054, B:20:0x0055, B:23:0x005b, B:26:0x0068, B:27:0x0073, B:29:0x007e, B:30:0x009d, B:32:0x00a8, B:33:0x00bc, B:35:0x00c4, B:37:0x00c8, B:49:0x00b2), top: B:3:0x0006, outer: #4 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void prepare() {
        /*
            Method dump skipped, instructions count: 292
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.FastDownloadTask.prepare():void");
    }

    private long parseTotal(String value) {
        if (value == null) {
            return -1L;
        }
        try {
            return Long.parseLong(value.substring(value.lastIndexOf(47) + 1).trim());
        } catch (Exception e) {
            return -1L;
        }
    }

    private void runRanges(File file, final long total, int parts) throws Exception {
        this.pool = Executors.newFixedThreadPool(parts);
        long j = 1;
        long chunk = ((total + parts) - 1) / parts;
        int i = 0;
        while (i < parts) {
            final long start = i * chunk;
            final long end = Math.min(total - j, (start + chunk) - j);
            if (start >= total) {
                break;
            }
            this.pool.submit(new Runnable() { // from class: com.mimax.ai.FastDownloadTask$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    FastDownloadTask.this.m148lambda$runRanges$0$commimaxaiFastDownloadTask(start, end, total);
                }
            });
            i++;
            j = 1;
        }
        this.pool.shutdown();
        while (!this.pool.isTerminated()) {
            try {
                Thread.sleep(150L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                this.pool.shutdownNow();
            }
        }
        if (this.cancelled.get() || this.failed) {
            throw new Exception("تم إيقاف التنزيل أو فشل أحد أجزائه");
        }
        if (this.downloaded.get() != total) {
            throw new Exception("حجم الملف المستلم غير مكتمل");
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:36:0x00a6, code lost:
    
        if (r10 != null) goto L61;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00f9, code lost:
    
        r22.active.decrementAndGet();
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x00fe, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00f6, code lost:
    
        r10.disconnect();
     */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x00f4, code lost:
    
        if (r10 != null) goto L61;
     */
    /* JADX WARN: Removed duplicated region for block: B:70:0x0102  */
    /* renamed from: lambda$runRanges$0$com-mimax-ai-FastDownloadTask, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m148lambda$runRanges$0$commimaxaiFastDownloadTask(long r23, long r25, long r27) {
        /*
            Method dump skipped, instructions count: 267
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.FastDownloadTask.m148lambda$runRanges$0$commimaxaiFastDownloadTask(long, long, long):void");
    }

    private void runSingle(File file) throws Exception {
        int n;
        HttpURLConnection c = connect(0L, 0L, false);
        try {
            int code = c.getResponseCode();
            if (code < 200 || code >= 300) {
                throw new Exception("HTTP " + code);
            }
            long total = c.getContentLengthLong();
            InputStream in = c.getInputStream();
            try {
                byte[] b = new byte[Parser.ARGC_LIMIT];
                while (!this.cancelled.get() && (n = in.read(b)) != -1) {
                    this.output.write(b, 0, n);
                    long now = this.downloaded.addAndGet(n);
                    this.listener.onProgress(now, total, 1);
                }
                if (in != null) {
                    in.close();
                }
                if (this.cancelled.get()) {
                    throw new Exception("أُلغي التنزيل");
                }
            } finally {
            }
        } finally {
            c.disconnect();
        }
    }
}
