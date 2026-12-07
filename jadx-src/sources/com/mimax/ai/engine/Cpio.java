package com.mimax.ai.engine;

import com.mimax.ai.engine.Io;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.attribute.FileAttribute;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.mozilla.javascript.Parser;

/* loaded from: classes3.dex */
public final class Cpio {
    private Cpio() {
    }

    public static class Entry {
        public long dataOff;
        long[] hdr = new long[13];
        public long mode;
        public String name;
        public long size;

        public boolean isDir() {
            return (this.mode & 61440) == 16384;
        }

        public boolean isReg() {
            return (this.mode & 61440) == 32768;
        }

        public boolean isLink() {
            return (this.mode & 61440) == 40960;
        }
    }

    static long hex(byte[] h, int i) throws IOException {
        try {
            return Long.parseLong(new String(h, (i * 8) + 6, 8, StandardCharsets.US_ASCII), 16);
        } catch (NumberFormatException e) {
            throw new Io.Corrupt("ترويسة cpio تالفة");
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:34:0x011d, code lost:
    
        if (r8 == false) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x011f, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x0122, code lost:
    
        return r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x012b, code lost:
    
        throw new com.mimax.ai.engine.Io.Corrupt("أرشيف cpio بلا TRAILER (مبتور)", true);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.util.List<com.mimax.ai.engine.Cpio.Entry> index(java.io.File r25) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 312
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Cpio.index(java.io.File):java.util.List");
    }

    public static byte[] read(File f, Entry e, long max) throws IOException {
        if (e.size > max) {
            throw new IOException("الملف كبير (" + Io.human(e.size) + ") للعرض");
        }
        RandomAccessFile r = new RandomAccessFile(f, "r");
        try {
            byte[] b = new byte[(int) e.size];
            r.seek(e.dataOff);
            r.readFully(b);
            r.close();
            return b;
        } catch (Throwable th) {
            try {
                r.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static String linkTarget(File f, Entry e) throws IOException {
        return new String(read(f, e, 4096L), StandardCharsets.UTF_8);
    }

    public static int extractAll(File cpio, File dest, Io.Cancel c) throws IOException {
        byte[] buf;
        Iterator<Entry> it;
        Throwable th;
        List<Entry> idx = index(cpio);
        dest.mkdirs();
        int n = 0;
        RandomAccessFile r = new RandomAccessFile(cpio, "r");
        try {
            byte[] buf2 = new byte[Parser.ARGC_LIMIT];
            Iterator<Entry> it2 = idx.iterator();
            while (it2.hasNext()) {
                Entry e = it2.next();
                if (c != null) {
                    c.check();
                }
                String rel = e.name;
                while (rel.startsWith("./")) {
                    rel = rel.substring(2);
                }
                String rel2 = rel;
                while (rel2.startsWith("/")) {
                    rel2 = rel2.substring(1);
                }
                if (rel2.isEmpty() || rel2.equals(".")) {
                    buf2 = buf2;
                    it2 = it2;
                } else {
                    try {
                        File f = Io.safeChild(dest, rel2);
                        if (e.isDir()) {
                            f.mkdirs();
                            buf = buf2;
                            it = it2;
                        } else if (e.isReg()) {
                            if (f.getParentFile() != null) {
                                f.getParentFile().mkdirs();
                            }
                            OutputStream o = new BufferedOutputStream(new FileOutputStream(f));
                            try {
                                r.seek(e.dataOff);
                                long left = e.size;
                                while (left > 0) {
                                    OutputStream o2 = o;
                                    try {
                                        int k = (int) Math.min(buf2.length, left);
                                        r.readFully(buf2, 0, k);
                                        o = o2;
                                        o.write(buf2, 0, k);
                                        left -= k;
                                        buf2 = buf2;
                                        it2 = it2;
                                    } catch (Throwable th2) {
                                        o = o2;
                                        th = th2;
                                        try {
                                            o.close();
                                            throw th;
                                        } catch (Throwable th3) {
                                            th.addSuppressed(th3);
                                            throw th;
                                        }
                                    }
                                }
                                buf = buf2;
                                it = it2;
                                o.close();
                                n++;
                            } catch (Throwable th4) {
                                th = th4;
                            }
                        } else {
                            buf = buf2;
                            it = it2;
                            if (e.isLink()) {
                                try {
                                    if (f.getParentFile() != null) {
                                        f.getParentFile().mkdirs();
                                    }
                                    Files.createSymbolicLink(f.toPath(), Paths.get(linkTarget(cpio, e), new String[0]), new FileAttribute[0]);
                                } catch (Throwable th5) {
                                }
                            }
                        }
                        buf2 = buf;
                        it2 = it;
                    } catch (Throwable th6) {
                        th = th6;
                        Throwable th7 = th;
                        try {
                            r.close();
                            throw th7;
                        } catch (Throwable th8) {
                            th7.addSuppressed(th8);
                            throw th7;
                        }
                    }
                }
            }
            r.close();
            return n;
        } catch (Throwable th9) {
            th = th9;
        }
    }

    static void pad4(OutputStream o, long n) throws IOException {
        for (long i = 0; i < ((4 - (n & 3)) & 3); i++) {
            o.write(0);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v11 */
    /* JADX WARN: Type inference failed for: r15v12, types: [int] */
    /* JADX WARN: Type inference failed for: r15v20 */
    public static void rewrite(File file, List<Entry> list, Map<String, byte[]> map, Set<String> set, File file2) throws IOException {
        RandomAccessFile randomAccessFile;
        Throwable th;
        RandomAccessFile randomAccessFile2;
        Throwable th2;
        byte[] bArr;
        Iterator<Entry> it;
        RandomAccessFile randomAccessFile3;
        byte[] bArr2;
        long j;
        ?? r15;
        byte[] bArr3;
        Map<String, byte[]> map2 = map;
        Set<String> set2 = set;
        RandomAccessFile randomAccessFile4 = new RandomAccessFile(file, "r");
        try {
        } catch (Throwable th3) {
            th = th3;
        }
        try {
            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file2), Parser.ARGC_LIMIT);
            try {
                try {
                    bArr = new byte[Parser.ARGC_LIMIT];
                    it = list.iterator();
                } catch (Throwable th4) {
                    th = th4;
                    randomAccessFile = randomAccessFile2;
                    try {
                        randomAccessFile.close();
                        throw th;
                    } catch (Throwable th5) {
                        th.addSuppressed(th5);
                        throw th;
                    }
                }
            } catch (Throwable th6) {
                randomAccessFile2 = randomAccessFile4;
                th2 = th6;
            }
            while (true) {
                char c = '\r';
                if (!it.hasNext()) {
                    break;
                }
                Entry next = it.next();
                try {
                    if (set2 != null) {
                        try {
                            if (set2.contains(next.name)) {
                            }
                        } catch (Throwable th7) {
                            th2 = th7;
                            randomAccessFile2 = randomAccessFile4;
                        }
                    }
                    if (bArr2 != null) {
                        bArr3 = bArr2;
                        bufferedOutputStream.write(bArr3);
                        randomAccessFile3 = r15;
                    } else {
                        bArr3 = bArr2;
                        randomAccessFile4.seek(next.dataOff);
                        long j2 = next.size;
                        RandomAccessFile randomAccessFile5 = r15;
                        while (true) {
                            randomAccessFile3 = randomAccessFile5;
                            if (j2 > 0) {
                                byte[] bArr4 = bArr3;
                                int min = (int) Math.min(bArr.length, j2);
                                randomAccessFile4.readFully(bArr, 0, min);
                                bufferedOutputStream.write(bArr, 0, min);
                                RandomAccessFile randomAccessFile6 = randomAccessFile4;
                                j2 -= min;
                                randomAccessFile4 = randomAccessFile6;
                                bArr3 = bArr4;
                                randomAccessFile5 = randomAccessFile6;
                            }
                        }
                        pad4(bufferedOutputStream, j);
                        map2 = map;
                        set2 = set;
                        randomAccessFile4 = randomAccessFile4;
                    }
                    pad4(bufferedOutputStream, j);
                    map2 = map;
                    set2 = set;
                    randomAccessFile4 = randomAccessFile4;
                } catch (Throwable th8) {
                    th2 = th8;
                    randomAccessFile2 = randomAccessFile3;
                }
                byte[] bArr5 = map2 == null ? null : map2.get(next.name);
                if (bArr5 != null) {
                    bArr2 = bArr5;
                    j = bArr5.length;
                } else {
                    bArr2 = bArr5;
                    j = next.size;
                }
                byte[] bytes = (next.name + "\u0000").getBytes(StandardCharsets.UTF_8);
                StringBuilder sb = new StringBuilder("070701");
                r15 = 0;
                while (true) {
                    if (r15 >= c) {
                        break;
                    }
                    sb.append(String.format("%08X", Long.valueOf(r15 == 6 ? j : r15 == 11 ? bytes.length : r15 != 12 ? next.hdr[r15] : 0L)));
                    c = '\r';
                    r15++;
                }
                bufferedOutputStream.write(sb.toString().getBytes(StandardCharsets.US_ASCII));
                bufferedOutputStream.write(bytes);
                pad4(bufferedOutputStream, bytes.length + 110);
                th2 = th8;
                randomAccessFile2 = randomAccessFile3;
                try {
                    bufferedOutputStream.close();
                    throw th2;
                } catch (Throwable th9) {
                    th2.addSuppressed(th9);
                    throw th2;
                }
            }
            randomAccessFile3 = randomAccessFile4;
            byte[] bytes2 = "TRAILER!!!\u0000".getBytes(StandardCharsets.US_ASCII);
            StringBuilder sb2 = new StringBuilder("070701");
            int i = 0;
            while (i < 13) {
                sb2.append(String.format("%08X", Integer.valueOf(i == 4 ? 1 : i == 11 ? bytes2.length : 0)));
                i++;
            }
            bufferedOutputStream.write(sb2.toString().getBytes(StandardCharsets.US_ASCII));
            bufferedOutputStream.write(bytes2);
            pad4(bufferedOutputStream, bytes2.length + 110);
            bufferedOutputStream.close();
            randomAccessFile3.close();
        } catch (Throwable th10) {
            th = th10;
            randomAccessFile = randomAccessFile4;
            th = th;
            randomAccessFile.close();
            throw th;
        }
    }
}
