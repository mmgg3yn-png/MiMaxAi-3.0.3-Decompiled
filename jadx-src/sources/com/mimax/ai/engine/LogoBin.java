package com.mimax.ai.engine;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.mimax.ai.engine.Io;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.DeflaterOutputStream;
import java.util.zip.InflaterInputStream;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes3.dex */
public final class LogoBin {
    public static final int HEADER_SIZE = 512;
    public static final int MAGIC = -2011789224;
    private static final long MAX_INFLATED = 33554432;
    private static final Pattern NAME = Pattern.compile("^logo_(\\d{3,})_(bgrale|bgrabe|rgbale|rgbabe|rgb565le|rgb565be)\\.png$", 2);
    private static final Pattern RAW = Pattern.compile("^logo_(\\d{3,})\\.raw\\.z$", 2);

    public static final class Info {
        public long blockSize;
        public int count;
        public long fileSize;
        public String type;
    }

    private LogoBin() {
    }

    private static final class Parsed {
        List<Long> ends;
        Info info;
        List<Long> offsets;

        private Parsed() {
            this.offsets = new ArrayList();
            this.ends = new ArrayList();
        }
    }

    public static boolean looksLike(File f) {
        boolean z;
        try {
            RandomAccessFile r = new RandomAccessFile(f, "r");
            try {
                if (r.length() >= 520) {
                    if (r.readInt() == -2011789224) {
                        z = true;
                        r.close();
                        return z;
                    }
                }
                z = false;
                r.close();
                return z;
            } finally {
            }
        } catch (Exception e) {
            return false;
        }
    }

    public static Info inspect(File f) throws IOException {
        return parse(f).info;
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x00de, code lost:
    
        throw new com.mimax.ai.engine.Io.Corrupt("إزاحة صورة غير صالحة عند العنصر " + (r0 + 1));
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static com.mimax.ai.engine.LogoBin.Parsed parse(java.io.File r28) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 466
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.LogoBin.parse(java.io.File):com.mimax.ai.engine.LogoBin$Parsed");
    }

    private static long readU32LE(RandomAccessFile r) throws IOException {
        int a = r.read();
        int b = r.read();
        int c = r.read();
        int d = r.read();
        if ((a | b | c | d) < 0) {
            throw new IOException("ترويسة مبتورة");
        }
        return (a & 255) | ((b & 255) << 8) | ((c & 255) << 16) | ((255 & d) << 24);
    }

    public static File extract(File source, File outDir, String mode, Io.Cancel cancel, Io.Progress progress) throws IOException {
        Parsed p = parse(source);
        if (!outDir.exists() && !outDir.mkdirs()) {
            throw new IOException("تعذر إنشاء مجلد الاستخراج");
        }
        Io.checkSpace(outDir, p.info.blockSize);
        String color = normalizeMode(mode);
        RandomAccessFile r = new RandomAccessFile(source, "r");
        try {
            long total = p.info.count;
            long done = 0;
            for (int i = 0; i < p.info.count; i++) {
                if (cancel != null) {
                    cancel.check();
                }
                long start = p.offsets.get(i).longValue() + 512;
                long len = p.ends.get(i).longValue() - p.offsets.get(i).longValue();
                if (len <= 0 || len > 2147483647L) {
                    throw new Io.Corrupt("حجم بيانات الصورة غير صالح: " + (i + 1));
                }
                byte[] blob = new byte[(int) len];
                r.seek(start);
                r.readFully(blob);
                File raw = new File(outDir, String.format(Locale.US, "logo_%03d.raw.z", Integer.valueOf(i + 1)));
                FileOutputStream o = new FileOutputStream(raw);
                try {
                    o.write(blob);
                    o.close();
                    try {
                        byte[] pixels = inflate(blob);
                        int bpp = color.startsWith("rgb565") ? 2 : 4;
                        int[] wh = guessDimensions(pixels.length, bpp);
                        if (wh != null) {
                            try {
                                Bitmap bitmap = toBitmap(pixels, wh[0], wh[1], color);
                                try {
                                    File png = new File(outDir, String.format(Locale.US, "logo_%03d_%s.png", Integer.valueOf(i + 1), color));
                                    try {
                                        FileOutputStream o2 = new FileOutputStream(png);
                                        try {
                                            if (!bitmap.compress(Bitmap.CompressFormat.PNG, 100, o2)) {
                                                throw new IOException("فشل حفظ PNG");
                                            }
                                            try {
                                                o2.close();
                                                bitmap.recycle();
                                            } catch (Throwable th) {
                                                th = th;
                                                bitmap.recycle();
                                                throw th;
                                            }
                                        } catch (Throwable th2) {
                                            try {
                                                try {
                                                    o2.close();
                                                } catch (Throwable th3) {
                                                    th2.addSuppressed(th3);
                                                }
                                                throw th2;
                                            } catch (Throwable th4) {
                                                th = th4;
                                                bitmap.recycle();
                                                throw th;
                                            }
                                        }
                                    } catch (Throwable th5) {
                                        th = th5;
                                    }
                                } catch (Exception e) {
                                }
                            } catch (Exception e2) {
                            }
                        }
                    } catch (Exception e3) {
                    }
                    done++;
                    if (progress != null) {
                        progress.on(done, total);
                    }
                } finally {
                }
            }
            r.close();
            String manifest = "Mi_Max Ai logo.bin project\nsource=" + source.getName() + "\ncount=" + p.info.count + "\nmode=" + color + "\nblockSize=" + p.info.blockSize + "\n";
            FileOutputStream o3 = new FileOutputStream(new File(outDir, "logo_project.txt"));
            try {
                o3.write(manifest.getBytes(StandardCharsets.UTF_8));
                o3.close();
                return outDir;
            } finally {
            }
        } finally {
        }
    }

    private static byte[] inflate(byte[] blob) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        InflaterInputStream in = new InflaterInputStream(new BufferedInputStream(new ByteArrayInputStream(blob)));
        try {
            byte[] b = new byte[32768];
            while (true) {
                int n = in.read(b);
                if (n <= 0) {
                    in.close();
                    return out.toByteArray();
                }
                if (out.size() + n > MAX_INFLATED) {
                    throw new IOException("حجم الصورة بعد فك الضغط يتجاوز الحد الآمن");
                }
                out.write(b, 0, n);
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

    private static int[] guessDimensions(int bytes, int bpp) {
        int[][] known;
        long pixels;
        if (bytes <= 0 || bytes % bpp != 0) {
            return null;
        }
        int[][] known2 = {new int[]{720, 1600}, new int[]{720, 1560}, new int[]{720, 1520}, new int[]{720, 1440}, new int[]{720, 1280}, new int[]{1080, 2400}, new int[]{1080, 2340}, new int[]{1080, 2280}, new int[]{1080, 2160}, new int[]{1080, 1920}, new int[]{1440, 3200}, new int[]{1440, 3040}, new int[]{1440, 2960}, new int[]{1440, 2880}, new int[]{1440, 2560}, new int[]{480, 854}, new int[]{480, 800}, new int[]{540, 960}, new int[]{600, 1024}, new int[]{640, 1136}, new int[]{750, 1334}, new int[]{28, 28}, new int[]{36, 50}, new int[]{50, 36}, new int[]{30, 60}, new int[]{60, 30}, new int[]{40, 45}, new int[]{45, 40}, new int[]{56, 14}, new int[]{14, 56}, new int[]{7, 112}, new int[]{112, 7}};
        for (int[] d : known2) {
            if (d[0] * d[1] * bpp == bytes) {
                return d;
            }
        }
        long pixels2 = bytes / bpp;
        int bestW = 0;
        int bestH = 0;
        int w = 1;
        while (w * w <= pixels2 && w <= 8192) {
            if (pixels2 % w != 0) {
                known = known2;
                pixels = pixels2;
            } else {
                long h = pixels2 / w;
                if (h > 32768) {
                    known = known2;
                    pixels = pixels2;
                } else {
                    int ww = w;
                    int hh = (int) h;
                    if (hh <= ww) {
                        known = known2;
                        pixels = pixels2;
                    } else {
                        known = known2;
                        pixels = pixels2;
                        double ratio = hh / ww;
                        if (ratio >= 1.5d && ratio <= 2.5d) {
                            bestW = ww;
                            bestH = hh;
                        }
                    }
                }
            }
            w++;
            known2 = known;
            pixels2 = pixels;
        }
        if (bestW == 0) {
            return null;
        }
        return new int[]{bestW, bestH};
    }

    private static Bitmap toBitmap(byte[] data, int width, int height, String mode) {
        int i;
        int i2;
        int n = width * height;
        int[] colors = new int[n];
        if (mode.startsWith("rgb565")) {
            int i3 = 0;
            int p = 0;
            while (i3 < n) {
                if (mode.endsWith("le")) {
                    i = data[p] & 255;
                    i2 = (data[p + 1] & 255) << 8;
                } else {
                    i = (data[p] & 255) << 8;
                    i2 = data[p + 1] & 255;
                }
                int v = i | i2;
                int rr = (((v >> 11) & 31) * ByteCode.IMPDEP2) / 31;
                int gg = (((v >> 5) & 63) * ByteCode.IMPDEP2) / 63;
                int bb = ((v & 31) * ByteCode.IMPDEP2) / 31;
                colors[i3] = (rr << 16) | (-16777216) | (gg << 8) | bb;
                i3++;
                p += 2;
            }
        } else {
            int i4 = 0;
            int p2 = 0;
            while (i4 < n) {
                int c0 = data[p2] & 255;
                int c1 = data[p2 + 1] & 255;
                int c2 = data[p2 + 2] & 255;
                int c3 = data[p2 + 3] & 255;
                int rr2 = mode.startsWith("bgr") ? c2 : c0;
                int bb2 = mode.startsWith("bgr") ? c0 : c2;
                colors[i4] = (c3 << 24) | (rr2 << 16) | (c1 << 8) | bb2;
                i4++;
                p2 += 4;
            }
        }
        Bitmap bm = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        bm.setPixels(colors, 0, width, 0, 0, width, height);
        return bm;
    }

    private static byte[] fromBitmap(Bitmap src, String mode) throws IOException {
        Bitmap bm = src.getConfig() == Bitmap.Config.ARGB_8888 ? src : src.copy(Bitmap.Config.ARGB_8888, false);
        int w = bm.getWidth();
        int h = bm.getHeight();
        if (w * h > 16777216) {
            throw new IOException("الصورة كبيرة جداً لإعادة التجميع");
        }
        int[] colors = new int[w * h];
        bm.getPixels(colors, 0, w, 0, 0, w, h);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        for (int c : colors) {
            int a = (c >>> 24) & ByteCode.IMPDEP2;
            int r = (c >>> 16) & ByteCode.IMPDEP2;
            int g = (c >>> 8) & ByteCode.IMPDEP2;
            int b = c & ByteCode.IMPDEP2;
            if (mode.startsWith("rgb565")) {
                int v = (((r * 31) / ByteCode.IMPDEP2) << 11) | (((g * 63) / ByteCode.IMPDEP2) << 5) | ((b * 31) / ByteCode.IMPDEP2);
                if (mode.endsWith("le")) {
                    out.write(v & ByteCode.IMPDEP2);
                    out.write((v >>> 8) & ByteCode.IMPDEP2);
                } else {
                    out.write((v >>> 8) & ByteCode.IMPDEP2);
                    out.write(v & ByteCode.IMPDEP2);
                }
            } else {
                if (mode.startsWith("bgr")) {
                    out.write(b);
                    out.write(g);
                    out.write(r);
                } else {
                    out.write(r);
                    out.write(g);
                    out.write(b);
                }
                out.write(a);
            }
        }
        if (bm != src) {
            bm.recycle();
        }
        return out.toByteArray();
    }

    private static String normalizeMode(String mode) {
        String m = mode == null ? "bgrale" : mode.toLowerCase(Locale.ROOT);
        if (!m.matches("bgrale|bgrabe|rgbale|rgbabe|rgb565le|rgb565be")) {
            return "bgrale";
        }
        return m;
    }

    public static boolean isProject(File dir) {
        File[] files;
        if (dir == null || !dir.isDirectory() || (files = dir.listFiles()) == null) {
            return false;
        }
        for (File f : files) {
            if (f.getName().equals("logo_project.txt") || RAW.matcher(f.getName()).matches()) {
                return true;
            }
        }
        return false;
    }

    public static File repack(File projectDir, File output) throws IOException {
        BufferedOutputStream out;
        Throwable th;
        if (!isProject(projectDir)) {
            throw new IOException("المجلد ليس مشروع logo.bin مفكوكاً بواسطة Mi_Max Ai");
        }
        File[] files = projectDir.listFiles();
        if (files == null) {
            throw new IOException("تعذر قراءة مجلد المشروع");
        }
        int max = 0;
        for (File f : files) {
            Matcher m = RAW.matcher(f.getName());
            if (m.matches()) {
                max = Math.max(max, Integer.parseInt(m.group(1)));
            }
            Matcher p = NAME.matcher(f.getName());
            if (p.matches()) {
                max = Math.max(max, Integer.parseInt(p.group(1)));
            }
        }
        if (max < 1 || max > 4096) {
            throw new IOException("لا توجد صور قابلة لإعادة التجميع");
        }
        List<byte[]> blobs = new ArrayList<>();
        for (int id = 1; id <= max; id++) {
            String prefix = String.format(Locale.US, "logo_%03d", Integer.valueOf(id));
            File raw = null;
            File png = null;
            for (File f2 : files) {
                if (f2.getName().startsWith(prefix + "_") && f2.getName().toLowerCase(Locale.ROOT).endsWith(".png")) {
                    png = f2;
                }
                if (f2.getName().equals(prefix + ".raw.z")) {
                    raw = f2;
                }
            }
            if (png != null) {
                Matcher m2 = NAME.matcher(png.getName());
                if (!m2.matches()) {
                    throw new IOException("اسم صورة غير صالح: " + png.getName());
                }
                Bitmap bm = BitmapFactory.decodeFile(png.getPath());
                if (bm == null) {
                    throw new IOException("تعذر قراءة الصورة: " + png.getName());
                }
                String mode = normalizeMode(m2.group(2));
                try {
                    byte[] pixels = fromBitmap(bm, mode);
                    bm.recycle();
                    blobs.add(deflate(pixels));
                } catch (Throwable th2) {
                    bm.recycle();
                    throw th2;
                }
            } else if (raw != null) {
                blobs.add(readAll(raw));
            } else {
                throw new IOException("الصورة رقم " + id + " مفقودة؛ أعد ملف PNG أو raw.z الخاص بها");
            }
        }
        long blockSize = (blobs.size() * 4) + 8;
        for (byte[] b : blobs) {
            blockSize += b.length;
        }
        if (blockSize > 4294967295L) {
            throw new IOException("حجم logo.bin الناتج يتجاوز حد الصيغة");
        }
        Io.checkSpace(output.getAbsoluteFile().getParentFile(), 512 + blockSize);
        File tmp = new File(output.getPath() + ".tmp");
        try {
            out = new BufferedOutputStream(new FileOutputStream(tmp));
        } catch (Throwable th3) {
            th = th3;
        }
        try {
            try {
                writeU32BE(out, -2011789224L);
                writeU32LE(out, blockSize);
                byte[] type = new byte[32];
                byte[] logo = "LOGO".getBytes(StandardCharsets.US_ASCII);
                System.arraycopy(logo, 0, type, 0, logo.length);
                out.write(type);
                for (int i = 0; i < 472; i++) {
                    try {
                        out.write(ByteCode.IMPDEP2);
                    } catch (Throwable th4) {
                        th = th4;
                        try {
                            out.close();
                            throw th;
                        } catch (Throwable th5) {
                            th.addSuppressed(th5);
                            throw th;
                        }
                    }
                }
                writeU32LE(out, blobs.size());
                writeU32LE(out, blockSize);
                long offset = (blobs.size() * 4) + 8;
                for (Iterator<byte[]> it = blobs.iterator(); it.hasNext(); it = it) {
                    byte[] b2 = it.next();
                    writeU32LE(out, offset);
                    offset += b2.length;
                    max = max;
                }
            } catch (Throwable th6) {
                th = th6;
            }
            try {
                for (byte[] b3 : blobs) {
                    out.write(b3);
                }
                out.close();
                if (1 == 0) {
                    tmp.delete();
                }
                if (output.exists() && !output.delete()) {
                    tmp.delete();
                    throw new IOException("تعذر استبدال الملف الناتج");
                }
                if (!tmp.renameTo(output)) {
                    tmp.delete();
                    throw new IOException("تعذر حفظ logo.bin الناتج");
                }
                inspect(output);
                return output;
            } catch (Throwable th7) {
                th = th7;
                out.close();
                throw th;
            }
        } catch (Throwable th8) {
            th = th8;
            if (0 == 0) {
                tmp.delete();
            }
            throw th;
        }
    }

    private static byte[] deflate(byte[] input) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        DeflaterOutputStream d = new DeflaterOutputStream(out);
        try {
            d.write(input);
            d.close();
            return out.toByteArray();
        } catch (Throwable th) {
            try {
                d.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static byte[] readAll(File f) throws IOException {
        int n;
        if (f.length() > 2147483647L) {
            throw new IOException("ملف صورة خام أكبر من الحد");
        }
        byte[] b = new byte[(int) f.length()];
        FileInputStream in = new FileInputStream(f);
        int o = 0;
        while (o < b.length && (n = in.read(b, o, b.length - o)) > 0) {
            try {
                o += n;
            } catch (Throwable th) {
                try {
                    in.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        if (o != b.length) {
            throw new IOException("ملف صورة خام مبتور");
        }
        in.close();
        return b;
    }

    private static void writeU32LE(OutputStream out, long v) throws IOException {
        out.write(((int) v) & ByteCode.IMPDEP2);
        out.write(((int) (v >>> 8)) & ByteCode.IMPDEP2);
        out.write(((int) (v >>> 16)) & ByteCode.IMPDEP2);
        out.write(((int) (v >>> 24)) & ByteCode.IMPDEP2);
    }

    private static void writeU32BE(OutputStream out, long v) throws IOException {
        out.write(((int) (v >>> 24)) & ByteCode.IMPDEP2);
        out.write(((int) (v >>> 16)) & ByteCode.IMPDEP2);
        out.write(((int) (v >>> 8)) & ByteCode.IMPDEP2);
        out.write(((int) v) & ByteCode.IMPDEP2);
    }
}
