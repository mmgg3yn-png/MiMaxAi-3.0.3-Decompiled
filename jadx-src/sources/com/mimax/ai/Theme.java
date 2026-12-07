package com.mimax.ai;

import org.mozilla.classfile.ByteCode;

/* loaded from: classes4.dex */
public final class Theme {
    public static final Theme[] ALL = {new Theme("basic", "الأساسي", "رمادي داكن مع برتقالي — مثل النسخة الأولى", true, -15395046, -14736858, -14012876, -13420481, -1249293, -6774355, -38400, -38037, 0.7f, -9751536, -13946046, -11916776, -14730678), new Theme("amoled", "أسود نقي", "AMOLED: خلفية سوداء كاملة", true, -16777216, -15921904, -15198180, -14277077, -1184272, -7434600, -7686920, -881790, 0.4f, -14996918, -14017718, -15582662, -15066598), new Theme("slate", "الضباب", "رمادي مزرق هادئ", true, -15657444, -15064791, -14472138, -13682106, -1643535, -7365203, -8411447, -1739917, 0.75f, -13677981, -12956066, -14008750, -12099473), new Theme("forest", "الغابة", "أخضر مريمي ناعم", true, -15788782, -15195876, -14603226, -13747404, -1773848, -7165797, -8407398, -1739917, 0.75f, -13809092, -12887481, -14005686, -11904454), new Theme("dusk", "الغسق", "بنفسجي رمادي دافئ", true, -15396326, -14738649, -14080973, -13160636, -1382672, -6054989, -5005861, -1739917, 0.75f, -12700840, -11912614, -13682086, -10864054), new Theme("sand", "الرمل", "فاتح دافئ هادئ", false, -790552, -1, -1383206, -2502204, -14014944, -8753052, -4889315, -4179669, 0.9f, -1649220, -2563376, -1322816, -3089178)};
    public final int ac;
    public final int base;
    public final int[] blobs;
    public final boolean dark;
    public final String descAr;
    public final int er;
    public final float glow;
    public final String id;
    public final int line;
    public final int mut;
    public final String nameAr;
    public final int surface;
    public final int surface2;
    public final int tx;

    private Theme(String id, String nameAr, String descAr, boolean dark, int base, int surface, int surface2, int line, int tx, int mut, int ac, int er, float glow, int... blobs) {
        this.id = id;
        this.nameAr = nameAr;
        this.descAr = descAr;
        this.dark = dark;
        this.base = base;
        this.surface = surface;
        this.surface2 = surface2;
        this.line = line;
        this.tx = tx;
        this.mut = mut;
        this.ac = ac;
        this.er = er;
        this.glow = glow;
        this.blobs = blobs;
    }

    public static Theme custom(Theme b) {
        int base = Store.cc("base", b.base);
        int surface = Store.cc("surface", b.surface);
        int surface2 = Store.cc("surface2", b.surface2);
        int line = Store.cc("line", b.line);
        int tx = Store.cc("tx", b.tx);
        int mut = Store.cc("mut", b.mut);
        int ac = Store.cc("ac", b.ac);
        int er = Store.cc("er", b.er);
        return new Theme("custom", "مخصص", "ألوان مخصصة", lum(base) < 0.5f, base, surface, surface2, line, tx, mut, ac, er, b.glow, Store.cc("b0", b.blobs[0]), Store.cc("b1", b.blobs[1]), Store.cc("b2", b.blobs[2]), Store.cc("b3", b.blobs[3]));
    }

    public static Theme get(int i) {
        return ALL[(i < 0 || i >= ALL.length) ? 0 : i];
    }

    public static int mix(int a, int b, float t) {
        int r = (int) ((((a >> 16) & ByteCode.IMPDEP2) * (1.0f - t)) + (((b >> 16) & ByteCode.IMPDEP2) * t));
        int g = (int) ((((a >> 8) & ByteCode.IMPDEP2) * (1.0f - t)) + (((b >> 8) & ByteCode.IMPDEP2) * t));
        int bl = (int) (((a & ByteCode.IMPDEP2) * (1.0f - t)) + ((b & ByteCode.IMPDEP2) * t));
        return (-16777216) | (r << 16) | (g << 8) | bl;
    }

    public static float lum(int c) {
        return (((((c >> 16) & ByteCode.IMPDEP2) * 0.299f) + (((c >> 8) & ByteCode.IMPDEP2) * 0.587f)) + ((c & ByteCode.IMPDEP2) * 0.114f)) / 255.0f;
    }
}
