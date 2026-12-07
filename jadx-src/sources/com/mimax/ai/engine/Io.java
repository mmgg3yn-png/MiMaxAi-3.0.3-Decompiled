package com.mimax.ai.engine;

import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/* loaded from: classes3.dex */
public final class Io {

    public interface Progress {
        void on(long j, long j2);
    }

    private Io() {
    }

    public static class Cancel {
        public volatile boolean cancelled;

        public void check() throws CancelledException {
            if (this.cancelled) {
                throw new CancelledException();
            }
        }
    }

    public static class CancelledException extends IOException {
        public CancelledException() {
            super("تم إلغاء العملية");
        }
    }

    public static class Corrupt extends IOException {
        public final boolean truncated;

        public Corrupt(String m) {
            this(m, false);
        }

        public Corrupt(String m, boolean truncated) {
            super(m);
            this.truncated = truncated;
        }
    }

    public static class Unsupported extends IOException {
        public Unsupported(String m) {
            super(m);
        }
    }

    public static class FileSource implements Closeable {
        private final RandomAccessFile raf;
        public final long size;

        public FileSource(File f) throws IOException {
            this.raf = new RandomAccessFile(f, "r");
            this.size = this.raf.length();
        }

        public synchronized void readAt(long off, byte[] b, int bo, int len) throws IOException {
            if (off >= 0 && len >= 0) {
                if (len + off <= this.size) {
                    this.raf.seek(off);
                    this.raf.readFully(b, bo, len);
                }
            }
            throw new Corrupt("قراءة خارج حدود الملف (الإزاحة " + off + "، الطول " + len + ") — الملف مبتور أو تالف", true);
        }

        public byte[] read(long off, int len) throws IOException {
            byte[] b = new byte[len];
            readAt(off, b, 0, len);
            return b;
        }

        public byte[] readUpTo(long off, int len) throws IOException {
            long n = Math.min(len, this.size - off);
            return n <= 0 ? new byte[0] : read(off, (int) n);
        }

        public ByteBuffer le(long off, int len) throws IOException {
            return ByteBuffer.wrap(read(off, len)).order(ByteOrder.LITTLE_ENDIAN);
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.raf.close();
        }
    }

    public static void checkSpace(File dirOrFile, long need) throws IOException {
        File d = dirOrFile;
        while (d != null && !d.exists()) {
            d = d.getParentFile();
        }
        if (d == null) {
            return;
        }
        long free = d.getUsableSpace();
        long margin = Math.max(8388608L, need / 100);
        if (free < need + margin) {
            throw new IOException("مساحة التخزين غير كافية: المطلوب نحو " + human(need + margin) + " والمتاح " + human(free));
        }
    }

    public static String human(long n) {
        if (n < 1024) {
            return n + " B";
        }
        String[] u = {"KB", "MB", "GB", "TB"};
        double v = n;
        int i = -1;
        do {
            v /= 1024.0d;
            i++;
            if (v < 1024.0d) {
                break;
            }
        } while (i < 3);
        return String.format(Locale.US, "%.1f %s", Double.valueOf(v), u[i]);
    }

    public static File safeChild(File root, String rel) throws IOException {
        if (rel == null || rel.isEmpty() || rel.indexOf(0) >= 0) {
            throw new IOException("اسم ملف غير صالح");
        }
        File f = new File(root, rel.replace('\\', '/'));
        String rp = root.getCanonicalPath();
        String p = f.getCanonicalPath();
        if (!p.equals(rp) && !p.startsWith(rp + File.separator)) {
            throw new IOException("تم رفض مسار يخرج من مجلد الوجهة: " + rel);
        }
        return f;
    }

    public static String cstr(byte[] b, int off, int max) {
        int e = off;
        while (e < off + max && e < b.length && b[e] != 0) {
            e++;
        }
        return new String(b, off, e - off, StandardCharsets.UTF_8);
    }
}
