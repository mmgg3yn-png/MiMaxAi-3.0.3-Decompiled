package com.mimax.ai.engine;

import com.mimax.ai.engine.Ext4;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.Vsrc;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes3.dex */
public final class Ext4Edit {
    static final int[] T = new int[256];

    interface Patch {
        void apply(ByteBuffer byteBuffer, byte[] bArr);
    }

    private Ext4Edit() {
    }

    static {
        for (int i = 0; i < 256; i++) {
            int c = i;
            for (int k = 0; k < 8; k++) {
                c = (c & 1) != 0 ? (c >>> 1) ^ (-2097792136) : c >>> 1;
            }
            T[i] = c;
        }
    }

    public static int crc32c(int crc, byte[] b, int off, int len) {
        for (int i = off; i < off + len; i++) {
            crc = T[(b[i] ^ crc) & ByteCode.IMPDEP2] ^ (crc >>> 8);
        }
        return crc;
    }

    static int le32(long v) {
        return (int) v;
    }

    static void fixCsum(Ext4 e, long ino, byte[] raw) {
        if (e.hasMetadataCsum()) {
            ByteBuffer d = ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN);
            boolean hi = raw.length > 128 && (d.getShort(128) & 65535) >= 4;
            raw[124] = 0;
            raw[125] = 0;
            if (hi) {
                raw[130] = 0;
                raw[131] = 0;
            }
            byte[] n4 = ByteBuffer.allocate(4).order(ByteOrder.LITTLE_ENDIAN).putInt(le32(ino)).array();
            byte[] g4 = ByteBuffer.allocate(4).order(ByteOrder.LITTLE_ENDIAN).putInt(d.getInt(100)).array();
            int crc = crc32c(e.csumSeed, n4, 0, 4);
            int crc2 = crc32c(crc, g4, 0, 4);
            int crc3 = raw.length;
            int crc4 = crc32c(crc2, raw, 0, crc3);
            raw[124] = (byte) crc4;
            raw[125] = (byte) (crc4 >>> 8);
            if (hi) {
                raw[130] = (byte) (crc4 >>> 16);
                raw[131] = (byte) (crc4 >>> 24);
            }
        }
    }

    static long capacity(List<Ext4.Run> runs, int bs) throws IOException {
        long expect = 0;
        long cap = 0;
        for (Ext4.Run r : runs) {
            if (r.zero) {
                throw new Io.Unsupported("الملف يحتوي كتلاً محجوزة غير مهيأة (preallocated) — غير مدعوم للتعديل");
            }
            if (r.lb != expect) {
                throw new Io.Unsupported("الملف متناثر (فيه فجوات) — غير مدعوم للتعديل");
            }
            expect += r.len;
            cap += r.len * bs;
        }
        return cap;
    }

    public static long capacityOf(File img, String path) throws IOException {
        Vsrc.FileV v = new Vsrc.FileV(img);
        try {
            Ext4 e = Ext4.open(v);
            Ext4.Node n = e.lookup(path);
            if (!n.isReg()) {
                throw new IOException("ليس ملفاً عادياً: " + path);
            }
            long capacity = capacity(e.runs(n), e.bs);
            v.close();
            return capacity;
        } catch (Throwable th) {
            try {
                v.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static void replaceContent(File img, String path, byte[] data) throws IOException {
        Throwable th;
        Vsrc.FileV v = new Vsrc.FileV(img);
        try {
            RandomAccessFile rw = new RandomAccessFile(img, "rw");
            try {
                Ext4 e = Ext4.open(v);
                Ext4.Node n = e.lookup(path);
                try {
                    if (!n.isReg()) {
                        throw new IOException("ليس ملفاً عادياً: " + path);
                    }
                    List<Ext4.Run> runs = e.runs(n);
                    long cap = capacity(runs, e.bs);
                    if (data.length > cap) {
                        throw new Io.Unsupported("الملف الجديد (" + data.length + " بايت) أكبر من المساحة المخصصة للملف (" + cap + " بايت). المدعوم حالياً: بنفس الحجم أو أقل. الإضافة تتطلب تخصيص كتل جديدة.");
                    }
                    long pos = 0;
                    Iterator<Ext4.Run> it = runs.iterator();
                    while (it.hasNext()) {
                        Ext4.Run r = it.next();
                        Iterator<Ext4.Run> it2 = it;
                        long cap2 = cap;
                        long bytes = r.len * e.bs;
                        long take = Math.min(bytes, data.length - pos);
                        if (take > 0) {
                            long bytes2 = r.pb;
                            rw.seek(bytes2 * e.bs);
                            rw.write(data, (int) pos, (int) take);
                            pos += take;
                        }
                        it = it2;
                        cap = cap2;
                    }
                    long tail = data.length % e.bs == 0 ? 0L : e.bs - (data.length % e.bs);
                    if (tail > 0) {
                        try {
                            long lblk = data.length / e.bs;
                            long phys = -1;
                            for (Ext4.Run r2 : runs) {
                                List<Ext4.Run> runs2 = runs;
                                long pos2 = pos;
                                long pos3 = r2.lb;
                                if (lblk >= pos3 && lblk < r2.lb + r2.len) {
                                    phys = ((r2.pb + (lblk - r2.lb)) * e.bs) + (data.length % e.bs);
                                }
                                runs = runs2;
                                pos = pos2;
                            }
                            if (phys >= 0) {
                                rw.seek(phys);
                                rw.write(new byte[(int) tail]);
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            Throwable th3 = th;
                            try {
                                try {
                                    rw.close();
                                    throw th3;
                                } catch (Throwable th4) {
                                    th = th4;
                                    th = th;
                                    try {
                                        v.close();
                                        throw th;
                                    } catch (Throwable th5) {
                                        th.addSuppressed(th5);
                                        throw th;
                                    }
                                }
                            } catch (Throwable th6) {
                                th3.addSuppressed(th6);
                                throw th3;
                            }
                        }
                    }
                    byte[] raw = (byte[]) n.raw.clone();
                    ByteBuffer d = ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN);
                    d.putInt(4, (int) (data.length & 4294967295L));
                    d.putInt(108, (int) (data.length >>> 32));
                    fixCsum(e, n.ino, raw);
                    rw.seek(e.inodePos(n.ino));
                    rw.write(raw);
                    try {
                        rw.close();
                        v.close();
                        Vsrc.FileV v2 = new Vsrc.FileV(img);
                        try {
                            Ext4 e2 = Ext4.open(v2);
                            try {
                                Ext4.Node n2 = e2.lookup(path);
                                byte[] back = e2.content(n2).read(0L, (int) n2.size);
                                if (n2.size != data.length || !Arrays.equals(back, data)) {
                                    throw new IOException("فشل التحقق بعد الكتابة: المحتوى لا يطابق");
                                }
                                v2.close();
                            } catch (Throwable th7) {
                                th = th7;
                                Throwable th8 = th;
                                try {
                                    v2.close();
                                    throw th8;
                                } catch (Throwable th9) {
                                    th8.addSuppressed(th9);
                                    throw th8;
                                }
                            }
                        } catch (Throwable th10) {
                            th = th10;
                        }
                    } catch (Throwable th11) {
                        th = th11;
                        th = th;
                        v.close();
                        throw th;
                    }
                } catch (Throwable th12) {
                    th = th12;
                }
            } catch (Throwable th13) {
                th = th13;
            }
        } catch (Throwable th14) {
            th = th14;
        }
    }

    public static void setMode(File img, String path, final int perm) throws IOException {
        patchInode(img, path, new Patch() { // from class: com.mimax.ai.engine.Ext4Edit$$ExternalSyntheticLambda0
            @Override // com.mimax.ai.engine.Ext4Edit.Patch
            public final void apply(ByteBuffer byteBuffer, byte[] bArr) {
                Ext4Edit.lambda$setMode$0(perm, byteBuffer, bArr);
            }
        });
    }

    static /* synthetic */ void lambda$setMode$0(int perm, ByteBuffer d, byte[] raw) {
        int old = d.getShort(0) & 65535;
        d.putShort(0, (short) ((61440 & old) | (perm & 4095)));
    }

    public static void setOwner(File img, String path, final int uid, final int gid) throws IOException {
        patchInode(img, path, new Patch() { // from class: com.mimax.ai.engine.Ext4Edit$$ExternalSyntheticLambda1
            @Override // com.mimax.ai.engine.Ext4Edit.Patch
            public final void apply(ByteBuffer byteBuffer, byte[] bArr) {
                Ext4Edit.lambda$setOwner$1(uid, gid, byteBuffer, bArr);
            }
        });
    }

    static /* synthetic */ void lambda$setOwner$1(int uid, int gid, ByteBuffer d, byte[] raw) {
        d.putShort(2, (short) uid);
        d.putShort(120, (short) (uid >>> 16));
        d.putShort(24, (short) gid);
        d.putShort(122, (short) (gid >>> 16));
    }

    static void patchInode(File img, String path, Patch p) throws IOException {
        Vsrc.FileV v = new Vsrc.FileV(img);
        try {
            RandomAccessFile rw = new RandomAccessFile(img, "rw");
            try {
                Ext4 e = Ext4.open(v);
                Ext4.Node n = e.lookup(path);
                byte[] raw = (byte[]) n.raw.clone();
                p.apply(ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN), raw);
                fixCsum(e, n.ino, raw);
                rw.seek(e.inodePos(n.ino));
                rw.write(raw);
                rw.close();
                v.close();
            } finally {
            }
        } catch (Throwable th) {
            try {
                v.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }
}
