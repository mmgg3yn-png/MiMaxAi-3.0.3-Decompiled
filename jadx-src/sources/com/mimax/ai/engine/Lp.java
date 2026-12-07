package com.mimax.ai.engine;

import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.Vsrc;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* loaded from: classes3.dex */
public final class Lp {
    public static final int GEO_MAGIC = 1634485351;
    static final int GEO_SIZE = 4096;
    public static final int META_MAGIC = 1095520359;
    static final int RESERVED = 4096;

    public static class Group {
        public long maxSize;
        public String name;
    }

    public static class Part {
        public int attrs;
        public int group;
        public String name;
        public List<Vsrc.Seg> segs = new ArrayList();
        public long size;
    }

    private Lp() {
    }

    public static class Meta {
        long be;
        public long blockDeviceSize;
        long bn;
        long bo;
        public long deviceSize;
        long ee;
        long en;
        long eo;
        public long firstLogicalSector;
        long ge;
        byte[] geometry;
        long gn;
        long go;
        byte[] header;
        public int logicalBlockSize;
        public int major;
        public long maxSize;
        public int minor;
        long pe;
        long pn;
        long po;
        public int slotCount;
        byte[] tables;
        public boolean usedBackup;
        public List<Part> parts = new ArrayList();
        public List<Group> groups = new ArrayList();

        public long totalSize() {
            long t = 0;
            for (Part p : this.parts) {
                t += p.size;
            }
            return t;
        }
    }

    public static boolean hasGeometry(Vsrc s) {
        try {
            if (s.size() >= 4100) {
                return s.le(4096L, 4).getInt(0) == 1634485351;
            }
            return false;
        } catch (IOException e) {
            return false;
        }
    }

    static byte[] sha256(byte[] b) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(b);
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }

    static boolean checksumOk(byte[] data, int csumOff) {
        byte[] stored = Arrays.copyOfRange(data, csumOff, csumOff + 32);
        byte[] copy = (byte[]) data.clone();
        Arrays.fill(copy, csumOff, csumOff + 32, (byte) 0);
        return Arrays.equals(stored, sha256(copy));
    }

    public static Meta read(Vsrc s) throws IOException {
        String primErr;
        Meta m;
        long size = s.size();
        if (size < 12800) {
            throw new Io.Corrupt("الملف أصغر من أن يحتوي بيانات LP Metadata", true);
        }
        byte[] geoBytes = null;
        int i = 2;
        long[] jArr = {4096, 8192};
        int i2 = 0;
        String geoErr = null;
        int i3 = 0;
        ByteBuffer geo = null;
        while (i3 < i) {
            long off = jArr[i3];
            try {
                ByteBuffer g = s.le(off, 52);
                if (g.getInt(i2) != 1634485351) {
                    geoErr = "توقيع Geometry غير موجود";
                } else {
                    int ssz = g.getInt(4);
                    if (ssz >= 52 && ssz <= 4096) {
                        if (checksumOk(s.read(off, ssz), 8)) {
                            geo = g;
                            geoBytes = s.read(off, ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES);
                            break;
                        }
                        geoErr = "مجموع التحقق لـ Geometry غير صحيح";
                    }
                    geoErr = "حجم Geometry غير صالح";
                }
            } catch (Io.Corrupt e) {
                geoErr = e.getMessage();
            }
            i3++;
            i = 2;
            i2 = 0;
        }
        if (geo == null) {
            throw new Io.Corrupt("بيانات LP Geometry تالفة: " + geoErr);
        }
        long maxSize = geo.getInt(40) & 4294967295L;
        int slots = geo.getInt(44);
        int lbs = geo.getInt(48);
        if (maxSize < 512 || maxSize % 512 != 0 || slots < 1 || slots > 16) {
            throw new Io.Corrupt("قيم Geometry غير منطقية (max=" + maxSize + ", slots=" + slots + ")");
        }
        byte[] geoBytes2 = geoBytes;
        long backup = size - (slots * maxSize);
        Meta m2 = null;
        try {
            m2 = readMeta(s, 12288L, maxSize);
            primErr = null;
        } catch (Io.Unsupported e2) {
            throw e2;
        } catch (IOException e3) {
            String primErr2 = e3.getMessage();
            primErr = primErr2;
        }
        if (m2 == null) {
            try {
                Meta m3 = readMeta(s, backup, maxSize);
                try {
                    m3.usedBackup = true;
                    m = m3;
                } catch (Io.Unsupported e4) {
                    throw e4;
                } catch (IOException e5) {
                    e = e5;
                    throw new Io.Corrupt("LP Metadata تالفة. الأساسية: " + primErr + " — الاحتياطية: " + e.getMessage(), (e instanceof Io.Corrupt) && ((Io.Corrupt) e).truncated);
                }
            } catch (Io.Unsupported e6) {
                throw e6;
            } catch (IOException e7) {
                e = e7;
            }
        } else {
            m = m2;
        }
        m.slotCount = slots;
        m.maxSize = maxSize;
        m.deviceSize = size;
        m.logicalBlockSize = lbs <= 0 ? ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES : lbs;
        m.geometry = geoBytes2;
        if (m.blockDeviceSize > size) {
            throw new Io.Corrupt("الملف (" + size + " بايت) أقصر من حجم super المعلن في Metadata (" + m.blockDeviceSize + " بايت) — الصورة مبتورة", true);
        }
        return m;
    }

    static Meta readMeta(Vsrc s, long off, long maxSize) throws IOException {
        ByteBuffer T;
        if (off < 0 || off + 128 > s.size()) {
            throw new Io.Corrupt("موضع Metadata خارج الملف", true);
        }
        ByteBuffer h = s.le(off, 128);
        if (h.getInt(0) != 1095520359) {
            throw new Io.Corrupt("توقيع LP Metadata غير موجود عند الإزاحة " + off);
        }
        int major = h.getShort(4) & 65535;
        int minor = 65535 & h.getShort(6);
        if (major != 10) {
            throw new Io.Unsupported("إصدار LP Metadata غير مدعوم: " + major + "." + minor);
        }
        long hs = h.getInt(8) & 4294967295L;
        long ts = h.getInt(44) & 4294967295L;
        if (hs < 128 || hs > 4096 || ts > maxSize) {
            throw new Io.Corrupt("أحجام ترويسة Metadata غير صالحة");
        }
        byte[] hdr = s.read(off, (int) hs);
        if (checksumOk(hdr, 12)) {
            byte[] tables = s.read(off + hs, (int) ts);
            if (!Arrays.equals(Arrays.copyOfRange(hdr, 48, 80), sha256(tables))) {
                throw new Io.Corrupt("مجموع التحقق لجداول Metadata غير صحيح");
            }
            ByteBuffer H = ByteBuffer.wrap(hdr).order(ByteOrder.LITTLE_ENDIAN);
            ByteBuffer T2 = ByteBuffer.wrap(tables).order(ByteOrder.LITTLE_ENDIAN);
            Meta m = new Meta();
            m.header = hdr;
            m.tables = tables;
            m.major = major;
            m.minor = minor;
            m.po = H.getInt(80) & 4294967295L;
            m.pn = H.getInt(84) & 4294967295L;
            m.pe = H.getInt(88) & 4294967295L;
            m.eo = H.getInt(92) & 4294967295L;
            m.en = H.getInt(96) & 4294967295L;
            m.ee = H.getInt(100) & 4294967295L;
            m.go = H.getInt(104) & 4294967295L;
            m.gn = H.getInt(108) & 4294967295L;
            m.ge = H.getInt(112) & 4294967295L;
            m.bo = H.getInt(116) & 4294967295L;
            m.bn = H.getInt(120) & 4294967295L;
            m.be = H.getInt(124) & 4294967295L;
            if (m.pe >= 52 && m.ee >= 24) {
                if ((m.gn <= 0 || m.ge >= 48) && (m.bn <= 0 || m.be >= 64)) {
                    if (m.po + (m.pn * m.pe) > ts || m.eo + (m.en * m.ee) > ts || m.go + (m.gn * m.ge) > ts || m.bo + (m.bn * m.be) > ts) {
                        throw new Io.Corrupt("جداول Metadata تتجاوز حجمها");
                    }
                    if (m.bn >= 1) {
                        m.firstLogicalSector = T2.getLong((int) m.bo);
                        m.blockDeviceSize = T2.getLong(((int) m.bo) + 16);
                    }
                    for (long i = 0; i < m.gn; i++) {
                        int o = (int) (m.go + (m.ge * i));
                        Group g = new Group();
                        g.name = Io.cstr(tables, o, 36);
                        g.maxSize = T2.getLong(o + 40);
                        m.groups.add(g);
                    }
                    long i2 = 0;
                    while (i2 < m.pn) {
                        int o2 = (int) (m.po + (m.pe * i2));
                        Part p = new Part();
                        p.name = Io.cstr(tables, o2, 36);
                        p.attrs = T2.getInt(o2 + 36);
                        p.group = T2.getInt(o2 + 48);
                        long first = T2.getInt(o2 + 40) & 4294967295L;
                        long ts2 = ts;
                        long num = T2.getInt(o2 + 44) & 4294967295L;
                        ByteBuffer h2 = h;
                        if (first + num > m.en) {
                            throw new Io.Corrupt("فهرس امتدادات القسم " + p.name + " خارج الجدول");
                        }
                        long v = 0;
                        long j = 0;
                        while (j < num) {
                            long num2 = num;
                            byte[] hdr2 = hdr;
                            byte[] tables2 = tables;
                            int x = (int) (m.eo + ((first + j) * m.ee));
                            long sectors = T2.getLong(x);
                            long target = T2.getLong(x + 12);
                            long len = sectors * 512;
                            int type = T2.getInt(x + 8);
                            int srcDev = T2.getInt(x + 20);
                            if (type != 0) {
                                T = T2;
                                if (type != 1) {
                                    throw new Io.Unsupported("نوع امتداد غير معروف (" + type + ") في القسم " + p.name);
                                }
                                p.segs.add(new Vsrc.Seg(v, len, 0));
                            } else {
                                if (srcDev != 0) {
                                    throw new Io.Unsupported("القسم " + p.name + " يستخدم جهاز كتل إضافياً (super موزع على عدة أجهزة) — غير مدعوم");
                                }
                                long src = target * 512;
                                if (src + len > s.size()) {
                                    throw new Io.Corrupt("امتداد القسم " + p.name + " يتجاوز نهاية الملف — الصورة مبتورة", true);
                                }
                                p.segs.add(new Vsrc.Seg(v, len, src));
                                T = T2;
                            }
                            v += len;
                            j++;
                            T2 = T;
                            num = num2;
                            hdr = hdr2;
                            tables = tables2;
                        }
                        p.size = v;
                        m.parts.add(p);
                        i2++;
                        ts = ts2;
                        h = h2;
                    }
                    return m;
                }
            }
            throw new Io.Corrupt("أحجام مدخلات الجداول غير صالحة");
        }
        throw new Io.Corrupt("مجموع التحقق لترويسة Metadata غير صحيح");
    }

    public static Vsrc.Ext open(Vsrc dev, Part p) {
        return new Vsrc.Ext(dev, p.segs, p.size);
    }

    public static long extract(Vsrc dev, Part p, File out, Io.Progress pr, Io.Cancel c) throws IOException {
        File dir = out.getAbsoluteFile().getParentFile();
        if (dir != null) {
            dir.mkdirs();
        }
        Io.checkSpace(dir, p.size);
        boolean ok = false;
        try {
            RandomAccessFile raf = new RandomAccessFile(out, "rw");
            try {
                raf.setLength(0L);
                open(dev, p).writeTo(raf, 0L, c, pr);
                raf.setLength(p.size);
                ok = true;
                raf.close();
                if (out.length() != p.size) {
                    out.delete();
                    throw new IOException("فشل التحقق: حجم القسم " + p.name + " الناتج " + out.length() + " لا يطابق " + p.size);
                }
                return p.size;
            } finally {
            }
        } finally {
            if (!ok) {
                out.delete();
            }
        }
    }

    static long align(long n, long a) {
        return (((n + a) - 1) / a) * a;
    }

    public static long newSize(Meta m, Part p, File repl) {
        return repl == null ? p.size : align(repl.length(), m.logicalBlockSize);
    }

    /* JADX WARN: Code restructure failed: missing block: B:288:0x0695, code lost:
    
        throw new java.io.IOException("فشل التحقق: بيانات القسم " + r10.parts.get(r8).name + " لا تطابق الملف البديل");
     */
    /* JADX WARN: Code restructure failed: missing block: B:290:0x0696, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:291:0x0697, code lost:
    
        r5 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:293:0x06ac, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:295:?, code lost:
    
        throw r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:296:0x06b0, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:298:0x06b2, code lost:
    
        r5.addSuppressed(r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:299:0x06b5, code lost:
    
        throw r5;
     */
    /* JADX WARN: Removed duplicated region for block: B:125:0x077b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static long repack(com.mimax.ai.engine.Vsrc r54, com.mimax.ai.engine.Lp.Meta r55, java.util.Map<java.lang.String, java.io.File> r56, java.io.File r57, final com.mimax.ai.engine.Io.Progress r58, com.mimax.ai.engine.Io.Cancel r59) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 2023
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Lp.repack(com.mimax.ai.engine.Vsrc, com.mimax.ai.engine.Lp$Meta, java.util.Map, java.io.File, com.mimax.ai.engine.Io$Progress, com.mimax.ai.engine.Io$Cancel):long");
    }

    static /* synthetic */ void lambda$repack$0(Io.Progress p, long base, long tot, long d, long t) {
        if (p != null) {
            p.on(base + d, tot);
        }
    }
}
