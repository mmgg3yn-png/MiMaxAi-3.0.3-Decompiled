package com.mimax.ai.engine;

import com.mimax.ai.engine.Io;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.Iterator;
import java.util.Map;
import java.util.TreeMap;

/* loaded from: classes3.dex */
public final class HexFile implements Closeable {
    private final RandomAccessFile raf;
    public final long size;

    public HexFile(File f) throws IOException {
        this.raf = new RandomAccessFile(f, "r");
        this.size = this.raf.length();
    }

    public synchronized byte[] read(long off, int len) throws IOException {
        byte[] b;
        if (off >= 0) {
            if (off <= this.size) {
                int n = (int) Math.min(len, this.size - off);
                b = new byte[Math.max(0, n)];
                this.raf.seek(off);
                this.raf.readFully(b);
            }
        }
        throw new IOException("إزاحة خارج الملف");
        return b;
    }

    public long find(byte[] pat, long from, Io.Progress p, Io.Cancel c) throws IOException {
        if (pat.length == 0) {
            return -1L;
        }
        byte[] buf = new byte[pat.length + 1048576];
        long pos = Math.max(0L, from);
        while (pos < this.size) {
            if (c != null) {
                c.check();
            }
            int n = (int) Math.min(buf.length, this.size - pos);
            synchronized (this) {
                this.raf.seek(pos);
                this.raf.readFully(buf, 0, n);
            }
            for (int i = 0; pat.length + i <= n; i++) {
                int j = 0;
                while (j < pat.length && buf[i + j] == pat[j]) {
                    j++;
                }
                if (j == pat.length) {
                    return i + pos;
                }
            }
            int i2 = buf.length;
            if (n < i2) {
                break;
            }
            pos += 1048576;
            if (p != null) {
                p.on(pos, this.size);
            }
        }
        return -1L;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.raf.close();
    }

    public static byte[] parseHex(String s) throws IOException {
        String h = s.replaceAll("(?i)0x", "").replaceAll("[\\s,:-]", "");
        if (h.isEmpty() || h.length() % 2 != 0 || !h.matches("[0-9a-fA-F]+")) {
            throw new IOException("تسلسل سداسي عشري غير صالح: " + s);
        }
        byte[] b = new byte[h.length() / 2];
        for (int i = 0; i < b.length; i++) {
            b[i] = (byte) Integer.parseInt(h.substring(i * 2, (i * 2) + 2), 16);
        }
        return b;
    }

    public static byte[] textBytes(String s) {
        return s.getBytes(StandardCharsets.UTF_8);
    }

    public static String hex(byte[] b, int off, int len) {
        StringBuilder sb = new StringBuilder();
        for (int i = off; i < off + len; i++) {
            sb.append(String.format("%02X", Byte.valueOf(b[i])));
        }
        return sb.toString();
    }

    public static void saveCopy(File src, File dst, Map<Long, Byte> changes, Io.Progress p, Io.Cancel c) throws IOException {
        InputStream in;
        Throwable th;
        boolean ok;
        Throwable th2;
        if (src.getCanonicalFile().equals(dst.getCanonicalFile())) {
            throw new IOException("لا يمكن الكتابة فوق الأصل مباشرة");
        }
        long size = src.length();
        Iterator<Long> it = changes.keySet().iterator();
        while (it.hasNext()) {
            long k = it.next().longValue();
            if (k < 0 || k >= size) {
                throw new IOException("تعديل خارج حدود الملف عند " + k);
            }
        }
        Io.checkSpace(dst.getAbsoluteFile().getParentFile(), size);
        boolean ok2 = false;
        TreeMap<Long, Byte> ch = new TreeMap<>(changes);
        try {
            in = new BufferedInputStream(new FileInputStream(src), 1048576);
        } catch (Throwable th3) {
            th = th3;
        }
        try {
            try {
            } catch (Throwable th4) {
                th = th4;
            }
            try {
                OutputStream o = new BufferedOutputStream(new FileOutputStream(dst), 1048576);
                try {
                    byte[] b = new byte[1048576];
                    long pos = 0;
                    while (true) {
                        int n = in.read(b);
                        if (n <= 0) {
                            break;
                        }
                        if (c != null) {
                            try {
                                c.check();
                            } catch (Throwable th5) {
                                ok = ok2;
                                th2 = th5;
                                try {
                                    try {
                                        o.close();
                                        throw th2;
                                    } catch (Throwable th6) {
                                        th2.addSuppressed(th6);
                                        throw th2;
                                    }
                                } catch (Throwable th7) {
                                    th = th7;
                                    ok2 = ok;
                                    try {
                                        in.close();
                                        throw th;
                                    } catch (Throwable th8) {
                                        th.addSuppressed(th8);
                                        throw th;
                                    }
                                }
                            }
                        }
                        ok = ok2;
                        try {
                            for (Map.Entry<Long, Byte> e : ch.subMap(Long.valueOf(pos), Long.valueOf(n + pos)).entrySet()) {
                                b[(int) (e.getKey().longValue() - pos)] = e.getValue().byteValue();
                            }
                            o.write(b, 0, n);
                            pos += n;
                            if (p != null) {
                                p.on(pos, size);
                            }
                            ok2 = ok;
                        } catch (Throwable th9) {
                            th2 = th9;
                            o.close();
                            throw th2;
                        }
                    }
                    ok2 = true;
                    try {
                        o.close();
                        in.close();
                        if (1 == 0) {
                            dst.delete();
                        }
                        if (dst.length() == size) {
                            return;
                        }
                        dst.delete();
                        throw new IOException("فشل التحقق: حجم الناتج لا يطابق");
                    } catch (Throwable th10) {
                        th = th10;
                        in.close();
                        throw th;
                    }
                } catch (Throwable th11) {
                    ok = ok2;
                    th2 = th11;
                }
            } catch (Throwable th12) {
                th = th12;
                th = th;
                in.close();
                throw th;
            }
        } catch (Throwable th13) {
            th = th13;
            if (!ok2) {
                dst.delete();
            }
            throw th;
        }
    }

    public static void applyInPlace(File f, Map<Long, Byte> changes, boolean backup) throws IOException {
        long size = f.length();
        Iterator<Long> it = changes.keySet().iterator();
        while (it.hasNext()) {
            long k = it.next().longValue();
            if (k < 0 || k >= size) {
                throw new IOException("تعديل خارج حدود الملف عند " + k);
            }
        }
        if (backup) {
            File bak = new File(f.getPath() + ".bak");
            if (!bak.exists()) {
                Io.checkSpace(f.getAbsoluteFile().getParentFile(), size);
                InputStream in = new FileInputStream(f);
                try {
                    OutputStream o = new FileOutputStream(bak);
                    try {
                        byte[] b = new byte[1048576];
                        while (true) {
                            int n = in.read(b);
                            if (n <= 0) {
                                break;
                            } else {
                                o.write(b, 0, n);
                            }
                        }
                        o.close();
                        in.close();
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
            }
        }
        RandomAccessFile r = new RandomAccessFile(f, "rw");
        try {
            for (Map.Entry<Long, Byte> e : new TreeMap(changes).entrySet()) {
                r.seek(e.getKey().longValue());
                r.write(e.getValue().byteValue());
            }
            r.close();
        } catch (Throwable th3) {
            try {
                r.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }
}
