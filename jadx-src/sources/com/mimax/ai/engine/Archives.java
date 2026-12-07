package com.mimax.ai.engine;

import com.mimax.ai.engine.Io;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.List;
import java.util.zip.CRC32;
import java.util.zip.GZIPInputStream;
import java.util.zip.GZIPOutputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipException;
import java.util.zip.ZipFile;
import org.mozilla.javascript.Parser;

/* loaded from: classes3.dex */
public final class Archives {

    public static class Item {
        public long crc;
        public boolean dir;
        public String name;
        public long packed;
        public long size;
        public boolean stored;
    }

    public static class Report {
        public long bytes;
        public long dirs;
        public List<String> errors = new ArrayList();
        public long files;
    }

    private Archives() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0025, code lost:
    
        if (r3[2] == 5) goto L18;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean isZip(java.io.File r7) {
        /*
            r0 = 0
            java.io.FileInputStream r1 = new java.io.FileInputStream     // Catch: java.io.IOException -> L37
            r1.<init>(r7)     // Catch: java.io.IOException -> L37
            r2 = 4
            byte[] r3 = new byte[r2]     // Catch: java.lang.Throwable -> L2d
            int r4 = r1.read(r3)     // Catch: java.lang.Throwable -> L2d
            if (r4 != r2) goto L28
            r2 = r3[r0]     // Catch: java.lang.Throwable -> L2d
            r4 = 80
            if (r2 != r4) goto L28
            r2 = 1
            r4 = r3[r2]     // Catch: java.lang.Throwable -> L2d
            r5 = 75
            if (r4 != r5) goto L28
            r4 = 2
            r5 = r3[r4]     // Catch: java.lang.Throwable -> L2d
            r6 = 3
            if (r5 == r6) goto L27
            r4 = r3[r4]     // Catch: java.lang.Throwable -> L2d
            r5 = 5
            if (r4 != r5) goto L28
        L27:
            goto L29
        L28:
            r2 = r0
        L29:
            r1.close()     // Catch: java.io.IOException -> L37
            return r2
        L2d:
            r2 = move-exception
            r1.close()     // Catch: java.lang.Throwable -> L32
            goto L36
        L32:
            r3 = move-exception
            r2.addSuppressed(r3)     // Catch: java.io.IOException -> L37
        L36:
            throw r2     // Catch: java.io.IOException -> L37
        L37:
            r1 = move-exception
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Archives.isZip(java.io.File):boolean");
    }

    public static List<Item> list(File f) throws IOException {
        List<Item> out = new ArrayList<>();
        try {
            ZipFile z = new ZipFile(f, StandardCharsets.UTF_8);
            try {
                Enumeration<? extends ZipEntry> en = z.entries();
                while (en.hasMoreElements()) {
                    ZipEntry e = en.nextElement();
                    Item i = new Item();
                    i.name = e.getName();
                    i.size = e.getSize();
                    i.packed = e.getCompressedSize();
                    i.crc = e.getCrc();
                    i.dir = e.isDirectory();
                    i.stored = e.getMethod() == 0;
                    out.add(i);
                }
                z.close();
                return out;
            } finally {
            }
        } catch (ZipException e2) {
            throw new Io.Corrupt("أرشيف ZIP تالف: " + e2.getMessage());
        }
    }

    public static byte[] read(File f, String name, long max) throws IOException {
        ZipFile z = new ZipFile(f, StandardCharsets.UTF_8);
        try {
            ZipEntry e = z.getEntry(name);
            if (e == null) {
                throw new IOException("المدخل غير موجود: " + name);
            }
            if (e.getSize() > max) {
                throw new IOException("الملف كبير (" + Io.human(e.getSize()) + ") للمعاينة");
            }
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            CRC32 crc = new CRC32();
            InputStream in = z.getInputStream(e);
            try {
                byte[] b = new byte[32768];
                while (true) {
                    int n = in.read(b);
                    if (n <= 0) {
                        break;
                    }
                    bo.write(b, 0, n);
                    crc.update(b, 0, n);
                }
                if (in != null) {
                    in.close();
                }
                if (e.getCrc() != -1 && crc.getValue() != e.getCrc()) {
                    throw new Io.Corrupt("مجموع CRC لا يطابق: " + name);
                }
                byte[] byteArray = bo.toByteArray();
                z.close();
                return byteArray;
            } finally {
            }
        } catch (Throwable th) {
            try {
                z.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static void extractOne(File f, String name, File out) throws IOException {
        ZipFile z = new ZipFile(f, StandardCharsets.UTF_8);
        try {
            ZipEntry e = z.getEntry(name);
            if (e == null) {
                throw new IOException("المدخل غير موجود: " + name);
            }
            copyEntry(z, e, out, null, null);
            z.close();
        } catch (Throwable th) {
            try {
                z.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static long copyEntry(ZipFile z, ZipEntry e, File out, Io.Cancel c, long[] progress) throws IOException {
        if (out.getParentFile() != null) {
            out.getParentFile().mkdirs();
        }
        CRC32 crc = new CRC32();
        long w = 0;
        try {
            InputStream in = z.getInputStream(e);
            try {
                try {
                    try {
                        OutputStream o = new BufferedOutputStream(new FileOutputStream(out));
                        try {
                            byte[] b = new byte[Parser.ARGC_LIMIT];
                            while (true) {
                                int n = in.read(b);
                                if (n <= 0) {
                                    break;
                                }
                                if (c != null) {
                                    c.check();
                                }
                                o.write(b, 0, n);
                                crc.update(b, 0, n);
                                w += n;
                            }
                            if (e.getCrc() != -1 && crc.getValue() != e.getCrc()) {
                                throw new ZipException("مجموع CRC لا يطابق (الملف تالف)");
                            }
                            if (e.getSize() >= 0 && w != e.getSize()) {
                                throw new ZipException("الحجم المفكوك لا يطابق المعلن");
                            }
                            o.close();
                            if (in != null) {
                                in.close();
                            }
                            if (1 == 0) {
                                out.delete();
                            }
                            return w;
                        } finally {
                        }
                    } catch (Throwable th) {
                        th = th;
                        Throwable th2 = th;
                        if (in == null) {
                            throw th2;
                        }
                        try {
                            in.close();
                            throw th2;
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                            throw th2;
                        }
                    }
                } catch (Throwable th4) {
                    th = th4;
                    if (0 == 0) {
                        out.delete();
                    }
                    throw th;
                }
            } catch (Throwable th5) {
                th = th5;
            }
        } catch (Throwable th6) {
            th = th6;
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(11:46|47|(2:49|(5:51|52|53|54|55))|(1:58)|59|60|61|62|63|(6:88|89|90|53|54|55)(11:65|66|67|68|69|70|71|(1:73)|74|75|55)|44) */
    /* JADX WARN: Code restructure failed: missing block: B:92:0x00ed, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:93:0x00ee, code lost:
    
        r17 = r6;
        r0.errors.add(r0.getMessage());
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static com.mimax.ai.engine.Archives.Report extract(java.io.File r18, java.io.File r19, java.util.Set<java.lang.String> r20, com.mimax.ai.engine.Io.Progress r21, com.mimax.ai.engine.Io.Cancel r22) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 311
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Archives.extract(java.io.File, java.io.File, java.util.Set, com.mimax.ai.engine.Io$Progress, com.mimax.ai.engine.Io$Cancel):com.mimax.ai.engine.Archives$Report");
    }

    public static List<String> test(File f) throws IOException {
        List<String> errs = new ArrayList<>();
        try {
            ZipFile z = new ZipFile(f, StandardCharsets.UTF_8);
            try {
                Enumeration<? extends ZipEntry> en = z.entries();
                byte[] b = new byte[Parser.ARGC_LIMIT];
                while (en.hasMoreElements()) {
                    ZipEntry e = en.nextElement();
                    if (!e.isDirectory()) {
                        CRC32 crc = new CRC32();
                        long w = 0;
                        try {
                            InputStream in = z.getInputStream(e);
                            while (true) {
                                try {
                                    int n = in.read(b);
                                    if (n <= 0) {
                                        break;
                                    }
                                    crc.update(b, 0, n);
                                    w += n;
                                } catch (Throwable th) {
                                    if (in != null) {
                                        try {
                                            in.close();
                                        } catch (Throwable th2) {
                                            th.addSuppressed(th2);
                                        }
                                    }
                                    throw th;
                                }
                            }
                            if (e.getCrc() != -1 && crc.getValue() != e.getCrc()) {
                                errs.add(e.getName() + ": CRC لا يطابق");
                            } else if (e.getSize() >= 0 && w != e.getSize()) {
                                errs.add(e.getName() + ": الحجم لا يطابق");
                            }
                            if (in != null) {
                                in.close();
                            }
                        } catch (IOException ex) {
                            errs.add(e.getName() + ": " + ex.getMessage());
                        }
                    }
                }
                z.close();
                return errs;
            } finally {
            }
        } catch (ZipException e2) {
            throw new Io.Corrupt("أرشيف ZIP تالف: " + e2.getMessage());
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:120:0x017e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void rewrite(java.io.File r19, java.util.Map<java.lang.String, byte[]> r20, java.util.Set<java.lang.String> r21, java.io.File r22, com.mimax.ai.engine.Io.Cancel r23) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 398
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Archives.rewrite(java.io.File, java.util.Map, java.util.Set, java.io.File, com.mimax.ai.engine.Io$Cancel):void");
    }

    /* JADX WARN: Code restructure failed: missing block: B:203:0x0058, code lost:
    
        r5.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:204:0x005b, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:205:0x005f, code lost:
    
        return r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:97:0x0240, code lost:
    
        throw new com.mimax.ai.engine.Io.Corrupt("أرشيف tar مبتور أثناء الملف " + r10, true);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static int extractTar(java.io.File r33, boolean r34, java.io.File r35, com.mimax.ai.engine.Io.Cancel r36) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 792
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Archives.extractTar(java.io.File, boolean, java.io.File, com.mimax.ai.engine.Io$Cancel):int");
    }

    static long tarOctal(byte[] h, int off, int len) {
        if ((h[off] & 128) == 0) {
            String s = new String(h, off, len, StandardCharsets.US_ASCII).replace("\u0000", "").trim();
            if (s.isEmpty()) {
                return 0L;
            }
            return Long.parseLong(s, 8);
        }
        long v = h[off] & Byte.MAX_VALUE;
        for (int i = 1; i < len; i++) {
            v = (v << 8) | (h[off + i] & 255);
        }
        return v;
    }

    static long tarSize(byte[] h) {
        return tarOctal(h, 124, 12);
    }

    static void skipN(InputStream in, long n) throws IOException {
        byte[] b = new byte[16384];
        while (n > 0) {
            int r = in.read(b, 0, (int) Math.min(b.length, n));
            if (r < 0) {
                throw new Io.Corrupt("أرشيف tar مبتور", true);
            }
            n -= r;
        }
    }

    public static void gunzip(File in, File out, Io.Cancel c) throws IOException {
        boolean ok = false;
        try {
            try {
                try {
                    InputStream g = new GZIPInputStream(new BufferedInputStream(new FileInputStream(in)));
                    try {
                        OutputStream o = new BufferedOutputStream(new FileOutputStream(out));
                        try {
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
                            ok = true;
                            o.close();
                            g.close();
                        } finally {
                        }
                    } catch (Throwable th) {
                        try {
                            g.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } finally {
                    if (!ok) {
                        out.delete();
                    }
                }
            } catch (EOFException e) {
                throw new Io.Corrupt("بيانات gzip مبتورة", true);
            }
        } catch (ZipException e2) {
            throw new Io.Corrupt("بيانات gzip تالفة: " + e2.getMessage());
        }
    }

    public static void gzip(File in, File out) throws IOException {
        InputStream i = new BufferedInputStream(new FileInputStream(in));
        try {
            OutputStream o = new GZIPOutputStream(new BufferedOutputStream(new FileOutputStream(out)));
            try {
                byte[] b = new byte[Parser.ARGC_LIMIT];
                while (true) {
                    int n = i.read(b);
                    if (n <= 0) {
                        o.close();
                        i.close();
                        return;
                    }
                    o.write(b, 0, n);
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
}
