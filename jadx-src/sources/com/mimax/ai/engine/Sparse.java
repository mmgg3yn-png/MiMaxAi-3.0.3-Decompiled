package com.mimax.ai.engine;

import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.Vsrc;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes3.dex */
public final class Sparse {
    static final int CRC32 = 51908;
    static final int DONT_CARE = 51907;
    static final int FILL = 51906;
    public static final int MAGIC = -316211398;
    static final int RAW = 51905;

    private Sparse() {
    }

    public static boolean isSparse(Vsrc s) throws IOException {
        return s.size() >= 4 && s.le(0L, 4).getInt(0) == -316211398;
    }

    public static Vsrc.Ext open(Vsrc file) throws IOException {
        long blk;
        long blk2;
        long i;
        Vsrc vsrc;
        Vsrc vsrc2 = file;
        long fsz = file.size();
        if (fsz < 28) {
            throw new Io.Corrupt("ترويسة Sparse مبتورة (الملف أقصر من 28 بايت)", true);
        }
        ByteBuffer h = vsrc2.le(0L, 28);
        if (h.getInt(0) != -316211398) {
            throw new Io.Corrupt("ليست صورة Sparse");
        }
        int major = h.getShort(4) & 65535;
        int fileHdr = h.getShort(8) & 65535;
        int chunkHdr = h.getShort(10) & 65535;
        int i2 = 12;
        long i3 = h.getInt(12) & 4294967295L;
        long totalBlks = h.getInt(16) & 4294967295L;
        long totalChunks = h.getInt(20) & 4294967295L;
        if (major != 1) {
            throw new Io.Unsupported("إصدار Sparse غير مدعوم: " + major);
        }
        if (fileHdr < 28 || chunkHdr < 12) {
            throw new Io.Corrupt("أحجام ترويسة Sparse غير صالحة");
        }
        if (i3 == 0 || i3 % 4 != 0) {
            throw new Io.Corrupt("حجم الكتلة في Sparse غير صالح: " + i3);
        }
        List<Vsrc.Seg> segs = new ArrayList<>();
        long pos = fileHdr;
        long vblocks = 0;
        long totalBlks2 = 0;
        while (totalBlks2 < totalChunks) {
            long i4 = totalBlks2;
            if (chunkHdr + pos > fsz) {
                throw new Io.Corrupt("صورة Sparse مبتورة: ترويسة الجزء " + i4 + " من " + totalChunks + " خارج الملف", true);
            }
            ByteBuffer c = vsrc2.le(pos, i2);
            int type = c.getShort(0) & 65535;
            int fileHdr2 = fileHdr;
            int major2 = major;
            long csz = c.getInt(4) & 4294967295L;
            int chunkHdr2 = chunkHdr;
            long tsz = c.getInt(8) & 4294967295L;
            long fsz2 = fsz;
            if (tsz < chunkHdr2) {
                throw new Io.Corrupt("حجم الجزء " + i4 + " غير صالح");
            }
            long pos2 = pos;
            long pos3 = chunkHdr2;
            long dataLen = tsz - pos3;
            long v = vblocks * i3;
            long len = csz * i3;
            switch (type) {
                case RAW /* 51905 */:
                    blk = i3;
                    blk2 = i4;
                    i = vblocks;
                    vsrc = file;
                    if (dataLen != len) {
                        throw new Io.Corrupt("حجم بيانات الجزء RAW رقم " + blk2 + " لا يطابق عدد كتله");
                    }
                    if (pos2 + tsz > fsz2) {
                        throw new Io.Corrupt("صورة Sparse مبتورة: بيانات الجزء RAW رقم " + blk2 + " ناقصة", true);
                    }
                    segs.add(new Vsrc.Seg(v, len, pos2 + chunkHdr2));
                    break;
                case FILL /* 51906 */:
                    blk = i3;
                    blk2 = i4;
                    if (dataLen != 4) {
                        throw new Io.Corrupt("جزء FILL رقم " + blk2 + " بحجم بيانات غير صحيح");
                    }
                    if (pos2 + tsz > fsz2) {
                        throw new Io.Corrupt("صورة Sparse مبتورة عند جزء FILL رقم " + blk2, true);
                    }
                    i = vblocks;
                    vsrc = file;
                    segs.add(new Vsrc.Seg(v, len, vsrc.le(pos2 + chunkHdr2, 4).getInt(0)));
                    break;
                case DONT_CARE /* 51907 */:
                    blk = i3;
                    blk2 = i4;
                    if (dataLen != 0) {
                        throw new Io.Corrupt("جزء DONT_CARE رقم " + blk2 + " يحتوي بيانات");
                    }
                    segs.add(new Vsrc.Seg(v, len, 0));
                    i = vblocks;
                    vsrc = file;
                    break;
                case CRC32 /* 51908 */:
                    if (dataLen != 4 || csz != 0) {
                        throw new Io.Corrupt("جزء CRC رقم " + i4 + " غير صالح");
                    }
                    blk = i3;
                    blk2 = i4;
                    i = vblocks;
                    vsrc = file;
                    break;
                default:
                    throw new Io.Corrupt("نوع جزء غير معروف 0x" + Integer.toHexString(type) + " عند الجزء " + i4);
            }
            if (type != CRC32) {
                i += csz;
            }
            long pos4 = pos2 + tsz;
            if (pos4 <= fsz2) {
                long j = 1 + blk2;
                chunkHdr = chunkHdr2;
                vsrc2 = vsrc;
                fileHdr = fileHdr2;
                major = major2;
                fsz = fsz2;
                i3 = blk;
                i2 = 12;
                vblocks = i;
                totalBlks2 = j;
                pos = pos4;
            } else {
                throw new Io.Corrupt("صورة Sparse مبتورة", true);
            }
        }
        long vblocks2 = vblocks;
        long blk3 = i3;
        Vsrc vsrc3 = vsrc2;
        if (vblocks2 != totalBlks) {
            throw new Io.Corrupt("مجموع كتل الأجزاء (" + vblocks2 + ") لا يطابق الترويسة (" + totalBlks + ")");
        }
        return new Vsrc.Ext(vsrc3, segs, vblocks2 * blk3);
    }

    public static long toRaw(File in, File out, Io.Progress p, Io.Cancel c) throws IOException {
        if (in.getCanonicalFile().equals(out.getCanonicalFile())) {
            throw new IOException("لا يمكن الكتابة فوق الملف الأصلي");
        }
        Vsrc.FileV fs = new Vsrc.FileV(in);
        boolean ok = false;
        try {
            Vsrc.Ext ex = open(fs);
            File dir = out.getAbsoluteFile().getParentFile();
            if (dir != null) {
                dir.mkdirs();
            }
            Io.checkSpace(dir, ex.size());
            RandomAccessFile raf = new RandomAccessFile(out, "rw");
            try {
                raf.setLength(0L);
                ex.writeTo(raf, 0L, c, p);
                raf.setLength(ex.size());
                raf.close();
                if (out.length() != ex.size()) {
                    throw new IOException("فشل التحقق: حجم الناتج " + out.length() + " لا يطابق المتوقع " + ex.size());
                }
                ok = true;
                return ex.size();
            } finally {
            }
        } finally {
            fs.close();
            if (!ok) {
                out.delete();
            }
        }
    }

    static int classify(byte[] b, int n, int[] fillOut) {
        int w = (b[0] & ByteCode.IMPDEP2) | ((b[1] & ByteCode.IMPDEP2) << 8) | ((b[2] & ByteCode.IMPDEP2) << 16) | ((b[3] & ByteCode.IMPDEP2) << 24);
        for (int i = 4; i < n; i += 4) {
            int x = (b[i] & ByteCode.IMPDEP2) | ((b[i + 1] & ByteCode.IMPDEP2) << 8) | ((b[i + 2] & ByteCode.IMPDEP2) << 16) | ((b[i + 3] & ByteCode.IMPDEP2) << 24);
            if (x != w) {
                return 2;
            }
        }
        fillOut[0] = w;
        return w == 0 ? 0 : 1;
    }

    /* JADX WARN: Code restructure failed: missing block: B:44:0x00a5, code lost:
    
        if (r23 == r10) goto L32;
     */
    /* JADX WARN: Removed duplicated region for block: B:156:0x03be  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x00ae A[Catch: all -> 0x010a, TryCatch #19 {all -> 0x010a, blocks: (B:49:0x005d, B:13:0x0060, B:29:0x00ae, B:31:0x00da, B:33:0x00e4, B:35:0x00fc, B:40:0x00bb, B:46:0x0089, B:63:0x011f), top: B:48:0x005d }] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00b5  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static long fromRaw(java.io.File r44, java.io.File r45, com.mimax.ai.engine.Io.Progress r46, com.mimax.ai.engine.Io.Cancel r47) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 991
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Sparse.fromRaw(java.io.File, java.io.File, com.mimax.ai.engine.Io$Progress, com.mimax.ai.engine.Io$Cancel):long");
    }
}
