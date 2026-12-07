package com.mimax.ai.engine;

import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.mimax.ai.engine.BootImg;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.Lp;
import com.mimax.ai.engine.Vsrc;
import java.io.File;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes3.dex */
public final class Detect {
    public static final String CORRUPT = "corrupt";
    public static final String INCOMPLETE = "incomplete";
    public static final String UNSUPPORTED = "unsupported";
    public static final String VALID = "valid";

    private Detect() {
    }

    public static class Info {
        public long rawSize;
        public long size;
        public boolean sparse;
        public String kind = "unknown";
        public String label = "غير معروف";
        public String status = Detect.UNSUPPORTED;
        public String detail = "";
        public List<String> evidence = new ArrayList();

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        public String statusAr() {
            char c;
            String str = this.status;
            switch (str.hashCode()) {
                case -1010022050:
                    if (str.equals(Detect.INCOMPLETE)) {
                        c = 2;
                        break;
                    }
                    c = 65535;
                    break;
                case 111972348:
                    if (str.equals(Detect.VALID)) {
                        c = 0;
                        break;
                    }
                    c = 65535;
                    break;
                case 955180557:
                    if (str.equals(Detect.CORRUPT)) {
                        c = 1;
                        break;
                    }
                    c = 65535;
                    break;
                default:
                    c = 65535;
                    break;
            }
            switch (c) {
                case 0:
                    return "صالحة";
                case 1:
                    return "تالفة";
                case 2:
                    return "غير مكتملة (مبتورة)";
                default:
                    return "غير مدعومة";
            }
        }
    }

    static void fail(Info i, IOException e) {
        i.detail = e.getMessage();
        if (!(e instanceof Io.Unsupported)) {
            if (!(e instanceof Io.Corrupt) || !((Io.Corrupt) e).truncated) {
                i.status = CORRUPT;
                return;
            } else {
                i.status = INCOMPLETE;
                return;
            }
        }
        i.status = UNSUPPORTED;
    }

    static void kind(Info i, String k, String label) {
        i.kind = k;
        i.label = label;
    }

    public static Info detect(File f) throws IOException {
        Info i = new Info();
        i.size = f.length();
        if (i.size == 0) {
            i.detail = "الملف فارغ";
            return i;
        }
        Vsrc file = new Vsrc.FileV(f);
        Vsrc s = file;
        try {
            if (Sparse.isSparse(file)) {
                i.sparse = true;
                i.evidence.add("ترويسة Android Sparse (0xED26FF3A) عند الإزاحة 0");
                try {
                    s = Sparse.open(file);
                    i.rawSize = s.size();
                    i.evidence.add("تحقق Sparse نجح؛ الحجم بعد الفك Raw = " + Io.human(s.size()));
                } catch (IOException e) {
                    kind(i, "sparse", "Android Sparse");
                    fail(i, e);
                    file.close();
                    return i;
                }
            } else {
                i.rawSize = i.size;
                i.evidence.add("لا توجد ترويسة Sparse: الملف Raw");
            }
            byte[] head = s.readUpTo(0L, 12288);
            ByteBuffer b = ByteBuffer.wrap(head).order(ByteOrder.LITTLE_ENDIAN);
            ByteBuffer be = ByteBuffer.wrap(head);
            try {
                if (head.length >= 4100 && b.getInt(ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES) == 1634485351) {
                    kind(i, "super", "Super (Android Logical Partitions)");
                    i.evidence.add("توقيع LP Geometry (gDla) عند الإزاحة 4096");
                    Lp.Meta m = Lp.read(s);
                    i.evidence.add("LP Metadata " + m.major + "." + m.minor + " سليمة المجاميع، " + m.parts.size() + " قسم" + (m.usedBackup ? " (من النسخة الاحتياطية)" : ""));
                    i.status = VALID;
                } else if (BootImg.isBoot(head)) {
                    kind(i, "boot", "صورة إقلاع Android (boot/init_boot/recovery)");
                    i.evidence.add("توقيع ANDROID! عند الإزاحة 0");
                    i.status = VALID;
                    if (!i.sparse) {
                        BootImg.Info bi = BootImg.parse(f);
                        i.evidence.add("إصدار الترويسة " + bi.version + "، " + bi.comps.size() + " مكوّن");
                        for (BootImg.Comp c : bi.comps) {
                            if (c.truncated) {
                                i.status = INCOMPLETE;
                                i.detail = c.name + ": " + c.note;
                            }
                        }
                    }
                } else if (BootImg.isVendorBoot(head)) {
                    kind(i, "vendor_boot", "vendor_boot");
                    i.evidence.add("توقيع VNDRBOOT عند الإزاحة 0");
                    i.status = VALID;
                    if (!i.sparse) {
                        BootImg.Info bi2 = BootImg.parse(f);
                        i.evidence.add("إصدار الترويسة " + bi2.version + "، " + bi2.comps.size() + " مكوّن");
                        for (BootImg.Comp c2 : bi2.comps) {
                            if (c2.truncated) {
                                i.status = INCOMPLETE;
                                i.detail = c2.name + ": " + c2.note;
                            }
                        }
                    }
                } else if (head.length >= 1082 && (b.getShort(1080) & 65535) == 61267) {
                    kind(i, "ext4", "نظام ملفات ext2/3/4");
                    i.evidence.add("توقيع ext (0xEF53) في الـ superblock عند الإزاحة 1080");
                    Ext4 e2 = Ext4.open(s);
                    i.evidence.add("حجم الكتلة " + e2.bs + "، " + e2.blocks + " كتلة" + (e2.label.isEmpty() ? "" : "، الاسم: " + e2.label) + (e2.hasMetadataCsum() ? "، metadata_csum" : ""));
                    i.status = VALID;
                } else if (head.length >= 1028 && b.getInt(1024) == -520756766) {
                    kind(i, "erofs", "نظام ملفات EROFS");
                    i.evidence.add("توقيع EROFS (0xE0F5E1E2) عند الإزاحة 1024");
                    i.detail = "تم التعرف عليه لكن استخراج محتوياته غير مدعوم في هذا الإصدار (يمكن حفظ القسم كما هو).";
                } else if (head.length >= 1028 && b.getInt(1024) == -218816496) {
                    kind(i, "f2fs", "نظام ملفات F2FS");
                    i.evidence.add("توقيع F2FS (0xF2F52010) عند الإزاحة 1024");
                    i.detail = "تم التعرف عليه لكن استخراج محتوياته غير مدعوم في هذا الإصدار.";
                } else if (head.length >= 4 && head[0] == 104 && head[1] == 115 && head[2] == 113 && head[3] == 115) {
                    kind(i, "squashfs", "SquashFS");
                    i.evidence.add("توقيع hsqs");
                    i.detail = "تم التعرف عليه لكن استخراجه غير مدعوم.";
                } else if (head.length >= 4 && head[0] == 65 && head[1] == 86 && head[2] == 66 && head[3] == 48) {
                    kind(i, "vbmeta", "vbmeta (Android Verified Boot)");
                    i.evidence.add("توقيع AVB0");
                    i.detail = "صورة تحقق إقلاع؛ لا تحتوي ملفات للاستخراج.";
                } else if (head.length >= 4 && be.getInt(0) == -804389139) {
                    kind(i, "dtb", "Device Tree Blob");
                    i.evidence.add("توقيع FDT");
                    i.detail = "تم التعرف عليه؛ لا يوجد محرك فك لهذه الصيغة.";
                } else if (head.length >= 4 && be.getInt(0) == -675828962) {
                    kind(i, "dtbo", "Device Tree Overlay");
                    i.evidence.add("توقيع DTBO");
                    i.detail = "تم التعرف عليه؛ لا يوجد محرك فك لهذه الصيغة.";
                } else if (head.length >= 4 && head[0] == 67 && head[1] == 114 && head[2] == 65 && head[3] == 85) {
                    kind(i, "payload", "OTA payload.bin");
                    i.evidence.add("توقيع CrAU");
                    i.detail = "حزمة OTA؛ فكها غير مدعوم في هذا الإصدار.";
                } else {
                    i.detail = "نوع الصورة غير معروف أو غير مدعوم";
                    i.evidence.add("لم يطابق أي توقيع معروف في أول 12KB");
                }
            } catch (IOException e3) {
                fail(i, e3);
            }
            file.close();
            if (i.status.equals(UNSUPPORTED) && i.detail.isEmpty()) {
                i.detail = "نوع الصورة غير معروف أو غير مدعوم";
            }
            return i;
        } finally {
        }
    }
}
