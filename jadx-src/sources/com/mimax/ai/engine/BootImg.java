package com.mimax.ai.engine;

import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.mimax.ai.engine.Io;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.zip.GZIPInputStream;
import java.util.zip.ZipException;
import org.mozilla.javascript.Parser;

/* loaded from: classes3.dex */
public final class BootImg {

    public static class Comp {
        public long len;
        public String name;
        public String note;
        public long off;
        public boolean truncated;
    }

    private BootImg() {
    }

    public static class Info {
        public String kind;
        public long pageSize;
        public long size;
        public int version;
        public String cmdline = "";
        public String osVersion = "";
        public String name = "";
        public List<Comp> comps = new ArrayList();

        public Comp comp(String n) {
            for (Comp c : this.comps) {
                if (c.name.equals(n)) {
                    return c;
                }
            }
            return null;
        }
    }

    public static boolean isBoot(byte[] h) {
        return h.length >= 8 && new String(h, 0, 8, StandardCharsets.US_ASCII).equals("ANDROID!");
    }

    public static boolean isVendorBoot(byte[] h) {
        return h.length >= 8 && new String(h, 0, 8, StandardCharsets.US_ASCII).equals("VNDRBOOT");
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x001a, code lost:
    
        if (isVendorBoot(r3) != false) goto L11;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean looksLikeBoot(java.io.File r5) {
        /*
            r0 = 0
            java.io.FileInputStream r1 = new java.io.FileInputStream     // Catch: java.io.IOException -> L2d
            r1.<init>(r5)     // Catch: java.io.IOException -> L2d
            r2 = 8
            byte[] r3 = new byte[r2]     // Catch: java.lang.Throwable -> L23
            int r4 = r1.read(r3)     // Catch: java.lang.Throwable -> L23
            if (r4 != r2) goto L1e
            boolean r2 = isBoot(r3)     // Catch: java.lang.Throwable -> L23
            if (r2 != 0) goto L1c
            boolean r2 = isVendorBoot(r3)     // Catch: java.lang.Throwable -> L23
            if (r2 == 0) goto L1e
        L1c:
            r2 = 1
            goto L1f
        L1e:
            r2 = r0
        L1f:
            r1.close()     // Catch: java.io.IOException -> L2d
            return r2
        L23:
            r2 = move-exception
            r1.close()     // Catch: java.lang.Throwable -> L28
            goto L2c
        L28:
            r3 = move-exception
            r2.addSuppressed(r3)     // Catch: java.io.IOException -> L2d
        L2c:
            throw r2     // Catch: java.io.IOException -> L2d
        L2d:
            r1 = move-exception
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.BootImg.looksLikeBoot(java.io.File):boolean");
    }

    static long al(long n, long p) {
        return (((n + p) - 1) / p) * p;
    }

    static String osVer(int v) {
        if (v == 0) {
            return "";
        }
        int a = (v >>> 25) & 127;
        int b = (v >>> 18) & 127;
        int c = (v >>> 11) & 127;
        int y = ((v >>> 4) & 127) + 2000;
        int m = v & 15;
        return a + "." + b + "." + c + " (patch " + y + "-" + (m < 10 ? "0" : "") + m + ")";
    }

    static void add(Info i, String name, long off, long len) {
        if (len <= 0) {
            return;
        }
        Comp c = new Comp();
        c.name = name;
        c.off = off;
        c.len = len;
        if (off + len > i.size) {
            c.truncated = true;
            c.note = "مبتور: يتجاوز نهاية الصورة بـ " + ((off + len) - i.size) + " بايت";
        }
        i.comps.add(c);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Not initialized variable reg: 32, insn: 0x01fe: MOVE (r1 I:??[OBJECT, ARRAY]) = (r32 I:??[OBJECT, ARRAY] A[D('s' com.mimax.ai.engine.Io$FileSource)]), block:B:139:0x01fd */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v2, types: [com.mimax.ai.engine.Io$FileSource] */
    /* JADX WARN: Type inference failed for: r1v37 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v8 */
    public static Info parse(File file) throws IOException {
        ?? r1;
        Throwable th;
        Object obj;
        Io.FileSource fileSource;
        Io.FileSource fileSource2;
        long j;
        long j2;
        ByteBuffer byteBuffer;
        long j3;
        long j4;
        long j5;
        boolean z;
        File file2 = file;
        Io.FileSource fileSource3 = new Io.FileSource(file2);
        try {
            byte[] readUpTo = fileSource3.readUpTo(0L, ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES);
            try {
                if (readUpTo.length < 64) {
                    throw new Io.Corrupt("الملف أقصر من ترويسة الإقلاع", true);
                }
                ByteBuffer order = ByteBuffer.wrap(readUpTo).order(ByteOrder.LITTLE_ENDIAN);
                Info info = new Info();
                info.size = fileSource3.size;
                try {
                    if (isBoot(readUpTo)) {
                        try {
                            info.kind = "boot";
                            if (readUpTo.length < 1648) {
                                throw new Io.Corrupt("ترويسة boot مبتورة", true);
                            }
                            int i = order.getInt(40);
                            if (i < 0 || i > 4) {
                                throw new Io.Unsupported("إصدار ترويسة boot غير مدعوم: " + i + " (قد تكون صيغة خاصة بشركة مصنّعة)");
                            }
                            info.version = i;
                            long j6 = order.getInt(8) & 4294967295L;
                            if (i >= 3) {
                                try {
                                    info.pageSize = 4096L;
                                    info.osVersion = osVer(order.getInt(16));
                                    info.cmdline = Io.cstr(readUpTo, 44, 1536);
                                    add(info, "kernel", 4096L, j6);
                                    long al = 4096 + al(j6, 4096L);
                                    long j7 = order.getInt(12) & 4294967295L;
                                    add(info, "ramdisk", al, j7);
                                    long al2 = al + al(j7, 4096L);
                                    if (i >= 4) {
                                        add(info, "boot_signature", al2, order.getInt(1580) & 4294967295L);
                                    }
                                    fileSource = fileSource3;
                                } catch (Throwable th2) {
                                    r1 = fileSource3;
                                    th = th2;
                                    try {
                                        r1.close();
                                        throw th;
                                    } catch (Throwable th3) {
                                        th.addSuppressed(th3);
                                        throw th;
                                    }
                                }
                            } else {
                                long j8 = order.getInt(36) & 4294967295L;
                                if (j8 < 512 || ((j8 - 1) & j8) != 0 || j8 > 1048576) {
                                    throw new Io.Corrupt("حجم الصفحة في الترويسة غير صالح: " + j8);
                                }
                                info.pageSize = j8;
                                long j9 = order.getInt(16) & 4294967295L;
                                long j10 = order.getInt(24) & 4294967295L;
                                info.osVersion = osVer(order.getInt(44));
                                info.name = Io.cstr(readUpTo, 48, 16);
                                info.cmdline = Io.cstr(readUpTo, 64, LogoBin.HEADER_SIZE) + Io.cstr(readUpTo, 608, 1024);
                                fileSource = fileSource3;
                                add(info, "kernel", j8, j6);
                                long al3 = j8 + al(j6, j8);
                                add(info, "ramdisk", al3, j9);
                                long al4 = al3 + al(j9, j8);
                                add(info, "second", al4, j10);
                                long al5 = al4 + al(j10, j8);
                                if (i >= 1) {
                                    long j11 = order.getInt(1632) & 4294967295L;
                                    add(info, "recovery_dtbo", order.getLong(1636), j11);
                                    al5 += al(j11, j8);
                                }
                                if (i >= 2) {
                                    add(info, "dtb", al5, order.getInt(1648) & 4294967295L);
                                }
                            }
                            fileSource2 = fileSource;
                        } catch (Throwable th4) {
                            th = th4;
                            r1 = fileSource3;
                        }
                    } else {
                        try {
                            if (!isVendorBoot(readUpTo)) {
                                throw new Io.Corrupt("ليست صورة إقلاع Android (ANDROID! أو VNDRBOOT)");
                            }
                            info.kind = "vendor_boot";
                            if (readUpTo.length < 2112) {
                                throw new Io.Corrupt("ترويسة vendor_boot مبتورة", true);
                            }
                            int i2 = order.getInt(8);
                            if (i2 != 3 && i2 != 4) {
                                throw new Io.Unsupported("إصدار vendor_boot غير مدعوم: " + i2);
                            }
                            info.version = i2;
                            long j12 = order.getInt(12) & 4294967295L;
                            if (j12 < 512 || ((j12 - 1) & j12) != 0 || j12 > 1048576) {
                                throw new Io.Corrupt("حجم الصفحة غير صالح: " + j12);
                            }
                            info.pageSize = j12;
                            long j13 = order.getInt(24) & 4294967295L;
                            long j14 = order.getInt(2096) & 4294967295L;
                            long j15 = order.getInt(2100) & 4294967295L;
                            info.cmdline = Io.cstr(readUpTo, 28, 2048);
                            info.name = Io.cstr(readUpTo, 2080, 16);
                            if (j14 < 2112 || j14 > 4096) {
                                throw new Io.Corrupt("حجم ترويسة vendor_boot غير صالح: " + j14);
                            }
                            long al6 = al(j14, j12);
                            if (i2 == 3) {
                                j = j15;
                                j2 = j13;
                                add(info, "vendor_ramdisk", al6, j2);
                            } else {
                                j = j15;
                                j2 = j13;
                            }
                            long j16 = j2;
                            long al7 = al6 + al(j16, j12);
                            add(info, "dtb", al7, j);
                            long j17 = j;
                            long al8 = al7 + al(j17, j12);
                            if (i2 == 4) {
                                long j18 = order.getInt(2112) & 4294967295L;
                                long j19 = order.getInt(2116) & 4294967295L;
                                long j20 = order.getInt(2120) & 4294967295L;
                                long j21 = order.getInt(2124) & 4294967295L;
                                if (j19 > 0) {
                                    if (j20 < 108 || j19 * j20 > j18) {
                                        j5 = j18;
                                        fileSource2 = fileSource3;
                                        z = false;
                                    } else {
                                        fileSource2 = fileSource3;
                                        if (al8 + j18 > fileSource2.size) {
                                            j5 = j18;
                                            z = false;
                                        } else {
                                            long j22 = j18;
                                            ByteBuffer le = fileSource2.le(al8, (int) j22);
                                            int i3 = 0;
                                            while (true) {
                                                long j23 = j17;
                                                if (i3 >= j19) {
                                                    break;
                                                }
                                                byte[] bArr = new byte[32];
                                                le.position(((int) (i3 * j20)) + 12);
                                                le.get(bArr);
                                                int i4 = i2;
                                                String cstr = Io.cstr(bArr, 0, 32);
                                                add(info, "vendor_ramdisk_" + (cstr.isEmpty() ? String.valueOf(i3) : cstr), al6 + (le.getInt(r13 + 4) & 4294967295L), le.getInt(r13) & 4294967295L);
                                                i3++;
                                                j22 = j22;
                                                j17 = j23;
                                                le = le;
                                                j12 = j12;
                                                order = order;
                                                i2 = i4;
                                            }
                                            byteBuffer = order;
                                            j3 = j12;
                                            j4 = j22;
                                        }
                                    }
                                    throw new Io.Corrupt("جدول ramdisk في vendor_boot v4 تالف أو مبتور", al8 + j5 > fileSource2.size ? true : z);
                                }
                                byteBuffer = order;
                                j3 = j12;
                                j4 = j18;
                                fileSource2 = fileSource3;
                                add(info, "vendor_ramdisk", al6, j16);
                                add(info, "bootconfig", al8 + al(j4, j3), j21);
                            } else {
                                fileSource2 = fileSource3;
                            }
                        } catch (Throwable th5) {
                            r1 = fileSource3;
                            th = th5;
                            r1.close();
                            throw th;
                        }
                    }
                    fileSource2.close();
                    return info;
                } catch (Throwable th6) {
                    th = th6;
                    r1 = obj;
                }
            } catch (Throwable th7) {
                th = th7;
                r1 = file2;
            }
        } catch (Throwable th8) {
            r1 = fileSource3;
            th = th8;
        }
    }

    public static String compression(byte[] h) {
        return (h.length >= 2 && (h[0] & 255) == 31 && (h[1] & 255) == 139) ? "gzip" : Lz4.isLz4(h) ? "lz4" : (h.length >= 6 && (h[0] & 255) == 253 && h[1] == 55 && h[2] == 122 && h[3] == 88 && h[4] == 90) ? "xz" : (h.length >= 3 && h[0] == 66 && h[1] == 90 && h[2] == 104) ? "bzip2" : (h.length >= 4 && (h[0] & 255) == 40 && (h[1] & 255) == 181 && (h[2] & 255) == 47 && (h[3] & 255) == 253) ? "zstd" : (h.length >= 3 && h[0] == 93 && h[1] == 0 && h[2] == 0) ? "lzma" : (h.length < 6 || !new String(h, 0, 6, StandardCharsets.US_ASCII).startsWith("07070")) ? "raw" : "cpio";
    }

    static void copyRange(RandomAccessFile r, long off, long len, OutputStream o) throws IOException {
        byte[] buf = new byte[1048576];
        r.seek(off);
        long left = len;
        while (left > 0) {
            int k = (int) Math.min(buf.length, left);
            r.readFully(buf, 0, k);
            o.write(buf, 0, k);
            left -= k;
        }
    }

    public static class Result {
        public List<String> lines = new ArrayList();
        public boolean ok = true;

        void fail(String m) {
            this.ok = false;
            this.lines.add("✗ " + m);
        }
    }

    public static Result extract(File img, Info info, File outDir, boolean unpackRamdisk, Io.Cancel c) throws IOException {
        RandomAccessFile raf;
        Throwable th;
        String str;
        Throwable th2;
        Throwable th3;
        Io.Cancel cancel;
        Info info2 = info;
        Io.Cancel cancel2 = c;
        Result r = new Result();
        outDir.mkdirs();
        long need = 0;
        for (Comp k : info2.comps) {
            if (!k.truncated) {
                need += k.len;
            }
        }
        Io.checkSpace(outDir, 3 * need);
        RandomAccessFile raf2 = new RandomAccessFile(img, "r");
        try {
            for (Comp k2 : info2.comps) {
                try {
                    if (cancel2 != null) {
                        try {
                            c.check();
                        } catch (Throwable th4) {
                            th = th4;
                            raf = raf2;
                            try {
                                raf.close();
                                throw th;
                            } catch (Throwable th5) {
                                th.addSuppressed(th5);
                                throw th;
                            }
                        }
                    }
                    if (k2.truncated) {
                        r.fail(k2.name + ": " + k2.note);
                    } else {
                        raf2.seek(k2.off);
                        long need2 = need;
                        try {
                            byte[] head = new byte[(int) Math.min(16L, k2.len)];
                            raf2.readFully(head);
                            String comp = compression(head);
                            boolean rd = k2.name.contains("ramdisk");
                            String str2 = "";
                            if (k2.name.equals("kernel")) {
                                try {
                                    str = comp.equals("gzip") ? ".gz" : "";
                                } catch (Throwable th6) {
                                    th = th6;
                                    raf = raf2;
                                    raf.close();
                                    throw th;
                                }
                            } else {
                                str = ".bin";
                                if (rd && !comp.equals("raw")) {
                                    str = comp.equals("cpio") ? ".cpio" : "." + comp;
                                }
                            }
                            String ext = str;
                            File f = new File(outDir, k2.name + ext);
                            OutputStream o = new BufferedOutputStream(new FileOutputStream(f));
                            try {
                                raf = raf2;
                                try {
                                    copyRange(raf2, k2.off, k2.len, o);
                                    try {
                                        o.close();
                                        if (f.length() != k2.len) {
                                            try {
                                                r.fail(k2.name + ": حجم الناتج لا يطابق");
                                                info2 = info;
                                                cancel2 = c;
                                                need = need2;
                                                raf2 = raf;
                                            } catch (Throwable th7) {
                                                th3 = th7;
                                                th = th3;
                                                raf.close();
                                                throw th;
                                            }
                                        } else {
                                            List<String> list = r.lines;
                                            StringBuilder append = new StringBuilder().append("✓ ").append(k2.name).append(" → ").append(f.getName()).append(" (").append(Io.human(k2.len));
                                            if (rd && !comp.equals("raw")) {
                                                str2 = "، ضغط: " + comp;
                                            }
                                            list.add(append.append(str2).append(")").toString());
                                            if (unpackRamdisk && rd) {
                                                try {
                                                    cancel = c;
                                                } catch (Io.CancelledException e) {
                                                    throw e;
                                                } catch (IOException e2) {
                                                    e = e2;
                                                    cancel = c;
                                                }
                                                try {
                                                    try {
                                                        File cpio = toCpio(f, comp, new File(outDir, k2.name + ".cpio"), cancel);
                                                        int n = Cpio.extractAll(cpio, new File(outDir, k2.name + "_files"), cancel);
                                                        r.lines.add("✓ فرد " + k2.name + " → " + k2.name + "_files/ (" + n + " ملف)");
                                                    } catch (Throwable th8) {
                                                        th3 = th8;
                                                        th = th3;
                                                        raf.close();
                                                        throw th;
                                                    }
                                                } catch (Io.CancelledException e3) {
                                                    throw e3;
                                                } catch (IOException e4) {
                                                    e = e4;
                                                    r.fail(k2.name + ": " + e.getMessage());
                                                    cancel2 = cancel;
                                                    need = need2;
                                                    raf2 = raf;
                                                    info2 = info;
                                                }
                                            } else {
                                                cancel = c;
                                            }
                                            cancel2 = cancel;
                                            need = need2;
                                            raf2 = raf;
                                            info2 = info;
                                        }
                                    } catch (Throwable th9) {
                                        th3 = th9;
                                        th = th3;
                                        raf.close();
                                        throw th;
                                    }
                                } catch (Throwable th10) {
                                    th2 = th10;
                                    try {
                                        o.close();
                                        throw th2;
                                    } catch (Throwable th11) {
                                        th2.addSuppressed(th11);
                                        throw th2;
                                    }
                                }
                            } catch (Throwable th12) {
                                raf = raf2;
                                th2 = th12;
                            }
                        } catch (Throwable th13) {
                            raf = raf2;
                            th = th13;
                        }
                    }
                } catch (Throwable th14) {
                    th = th14;
                    raf = raf2;
                    th = th;
                    raf.close();
                    throw th;
                }
            }
            raf2.close();
            if (info.comps.isEmpty()) {
                r.fail("لا توجد مكونات في الصورة");
            }
            return r;
        } catch (Throwable th15) {
            th = th15;
            raf = raf2;
        }
    }

    public static File toCpio(File ramdisk, String comp, File cpioOut, Io.Cancel c) throws IOException {
        if (comp.equals("cpio")) {
            return ramdisk;
        }
        if (!comp.equals("gzip") && !comp.equals("lz4")) {
            throw new Io.Unsupported(comp.equals("raw") ? "لا يوجد ضغط معروف ولا توقيع cpio" : "خوارزمية الضغط " + comp + " غير مدعومة في هذا الإصدار");
        }
        boolean ok = false;
        try {
            try {
                InputStream in = new BufferedInputStream(new FileInputStream(ramdisk));
                try {
                    OutputStream o = new BufferedOutputStream(new FileOutputStream(cpioOut));
                    try {
                        if (comp.equals("gzip")) {
                            InputStream g = new GZIPInputStream(in);
                            byte[] b = new byte[Parser.ARGC_LIMIT];
                            while (true) {
                                int n = g.read(b);
                                if (n <= 0) {
                                    break;
                                }
                                if (c != null) {
                                    c.check();
                                }
                                o.write(b, 0, n);
                            }
                        } else {
                            Lz4.decompress(in, o);
                        }
                        ok = true;
                        o.close();
                        in.close();
                        return cpioOut;
                    } finally {
                    }
                } catch (Throwable th) {
                    try {
                        in.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (ZipException e) {
                throw new Io.Corrupt("بيانات gzip في ramdisk تالفة: " + e.getMessage());
            }
        } finally {
            if (!ok) {
                cpioOut.delete();
            }
        }
    }

    public static Object[] ramdiskCpio(File img, Info info, String compName, File cacheDir, Io.Cancel c) throws IOException {
        Comp k = info.comp(compName);
        if (k == null) {
            throw new IOException("لا يوجد مكوّن " + compName);
        }
        if (k.truncated) {
            throw new Io.Corrupt(compName + ": " + k.note, true);
        }
        cacheDir.mkdirs();
        File raw = new File(cacheDir, "ramdisk.raw");
        RandomAccessFile r = new RandomAccessFile(img, "r");
        try {
            OutputStream o = new BufferedOutputStream(new FileOutputStream(raw));
            try {
                copyRange(r, k.off, k.len, o);
                o.close();
                r.close();
                byte[] head = new byte[(int) Math.min(16L, k.len)];
                InputStream in = new FileInputStream(raw);
                try {
                    in.read(head);
                    in.close();
                    String comp = compression(head);
                    File cpio = toCpio(raw, comp, new File(cacheDir, "ramdisk.cpio"), c);
                    return new Object[]{cpio, comp};
                } catch (Throwable th) {
                    try {
                        in.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } finally {
            }
        } catch (Throwable th3) {
            try {
                r.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    static void copyFile(File a, File b) throws IOException {
        InputStream i = new BufferedInputStream(new FileInputStream(a));
        try {
            OutputStream o = new BufferedOutputStream(new FileOutputStream(b));
            try {
                byte[] buf = new byte[1048576];
                while (true) {
                    int n = i.read(buf);
                    if (n <= 0) {
                        o.close();
                        i.close();
                        return;
                    }
                    o.write(buf, 0, n);
                }
            } finally {
            }
        } catch (Throwable th) {
            try {
                i.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static void setCmdline(File src, File dst, String cmdline) throws IOException {
        int off;
        int max;
        Info info = parse(src);
        byte[] cb = cmdline.getBytes(StandardCharsets.UTF_8);
        int off2 = -1;
        int max2 = 0;
        if (info.kind.equals("vendor_boot")) {
            off = 28;
            max = 2048;
        } else {
            int off3 = info.version;
            if (off3 >= 3) {
                off = 44;
                max = 1536;
            } else {
                off = 64;
                max = LogoBin.HEADER_SIZE;
                off2 = 608;
                max2 = 1024;
            }
        }
        if (cb.length > (max - 1) + (off2 >= 0 ? max2 - 1 : 0)) {
            throw new IOException("سطر الأوامر أطول من المسموح (" + ((max - 1) + (off2 >= 0 ? max2 - 1 : 0)) + " بايت)");
        }
        if (src.getCanonicalFile().equals(dst.getCanonicalFile())) {
            throw new IOException("لا يمكن الكتابة فوق الأصل مباشرة");
        }
        Io.checkSpace(dst.getAbsoluteFile().getParentFile(), src.length());
        copyFile(src, dst);
        boolean ok = false;
        try {
            RandomAccessFile r = new RandomAccessFile(dst, "rw");
            try {
                r.seek(off);
                r.write(new byte[max]);
                if (off2 >= 0) {
                    r.seek(off2);
                    r.write(new byte[max2]);
                }
                int first = Math.min(cb.length, max - 1);
                r.seek(off);
                r.write(cb, 0, first);
                if (cb.length > first) {
                    r.seek(off2);
                    r.write(cb, first, cb.length - first);
                }
                ok = true;
                r.close();
                Info chk = parse(dst);
                if (!chk.cmdline.equals(cmdline)) {
                    dst.delete();
                    throw new IOException("فشل التحقق: سطر الأوامر الناتج لا يطابق");
                }
            } finally {
            }
        } finally {
            if (!ok) {
                dst.delete();
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:98:0x0405  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void replaceRamdisk(java.io.File r32, java.io.File r33, java.io.File r34) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 1051
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.BootImg.replaceRamdisk(java.io.File, java.io.File, java.io.File):void");
    }
}
