package com.mimax.ai.engine;

import com.mimax.ai.engine.Io;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import java.util.List;

/* loaded from: classes3.dex */
public abstract class Vsrc implements Closeable {
    public abstract void readAt(long j, byte[] bArr, int i, int i2) throws IOException;

    public abstract long size();

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
    }

    public byte[] read(long off, int len) throws IOException {
        byte[] b = new byte[len];
        readAt(off, b, 0, len);
        return b;
    }

    public byte[] readUpTo(long off, int len) throws IOException {
        long n = Math.min(len, size() - off);
        return n <= 0 ? new byte[0] : read(off, (int) n);
    }

    public ByteBuffer le(long off, int len) throws IOException {
        return ByteBuffer.wrap(read(off, len)).order(ByteOrder.LITTLE_ENDIAN);
    }

    public static class FileV extends Vsrc {
        private final RandomAccessFile raf;
        private final long size;

        public FileV(File f) throws IOException {
            this.raf = new RandomAccessFile(f, "r");
            this.size = this.raf.length();
        }

        @Override // com.mimax.ai.engine.Vsrc
        public long size() {
            return this.size;
        }

        @Override // com.mimax.ai.engine.Vsrc
        public synchronized void readAt(long off, byte[] b, int bo, int len) throws IOException {
            if (off >= 0 && len >= 0) {
                if (len + off <= this.size) {
                    this.raf.seek(off);
                    this.raf.readFully(b, bo, len);
                }
            }
            throw new Io.Corrupt("قراءة خارج حدود الملف (الإزاحة " + off + "، الطول " + len + ") — الصورة مبتورة أو تالفة", true);
        }

        @Override // com.mimax.ai.engine.Vsrc, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.raf.close();
        }
    }

    public static class Seg {
        public final int fill;
        public final long len;
        public final long src;
        public final long v;
        public final boolean zero;

        public Seg(long v, long len, long src) {
            this.v = v;
            this.len = len;
            this.src = src;
            this.zero = false;
            this.fill = 0;
        }

        public Seg(long v, long len, int fill) {
            this.v = v;
            this.len = len;
            this.src = -1L;
            this.zero = true;
            this.fill = fill;
        }
    }

    public static class Ext extends Vsrc {
        public final Vsrc parent;
        public final List<Seg> segs;
        private final long size;

        public Ext(Vsrc parent, List<Seg> segs, long size) {
            this.parent = parent;
            this.segs = segs;
            this.size = size;
        }

        @Override // com.mimax.ai.engine.Vsrc
        public long size() {
            return this.size;
        }

        private int find(long off) {
            int lo = 0;
            int hi = this.segs.size() - 1;
            while (lo <= hi) {
                int mid = (lo + hi) >>> 1;
                Seg g = this.segs.get(mid);
                if (off < g.v) {
                    hi = mid - 1;
                } else {
                    if (off < g.v + g.len) {
                        return mid;
                    }
                    lo = mid + 1;
                }
            }
            return -(lo + 1);
        }

        @Override // com.mimax.ai.engine.Vsrc
        public void readAt(long off, byte[] b, int bo, int len) throws IOException {
            int n;
            int n2;
            if (off < 0 || len < 0 || len + off > this.size) {
                throw new Io.Corrupt("قراءة خارج حدود المصدر الافتراضي (الإزاحة " + off + "، الطول " + len + ")", true);
            }
            int bo2 = bo;
            long off2 = off;
            int len2 = len;
            while (len2 > 0) {
                int i = find(off2);
                if (i < 0) {
                    int ins = (-i) - 1;
                    long next = ins < this.segs.size() ? this.segs.get(ins).v : this.size;
                    n2 = (int) Math.min(len2, next - off2);
                    Arrays.fill(b, bo2, bo2 + n2, (byte) 0);
                } else {
                    Seg g = this.segs.get(i);
                    long rel = off2 - g.v;
                    int n3 = (int) Math.min(len2, g.len - rel);
                    if (g.zero) {
                        if (g.fill == 0) {
                            Arrays.fill(b, bo2, bo2 + n3, (byte) 0);
                            n = n3;
                        } else {
                            for (int k = 0; k < n3; k++) {
                                b[bo2 + k] = (byte) (g.fill >>> (((int) ((k + rel) & 3)) * 8));
                            }
                            n = n3;
                        }
                    } else {
                        n = n3;
                        this.parent.readAt(g.src + rel, b, bo2, n3);
                    }
                    n2 = n;
                }
                off2 += n2;
                bo2 += n2;
                len2 -= n2;
            }
        }

        /* JADX WARN: Incorrect condition in loop: B:14:0x0086 */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void writeTo(java.io.RandomAccessFile r20, long r21, com.mimax.ai.engine.Io.Cancel r23, com.mimax.ai.engine.Io.Progress r24) throws java.io.IOException {
            /*
                Method dump skipped, instructions count: 212
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Vsrc.Ext.writeTo(java.io.RandomAccessFile, long, com.mimax.ai.engine.Io$Cancel, com.mimax.ai.engine.Io$Progress):void");
        }
    }
}
