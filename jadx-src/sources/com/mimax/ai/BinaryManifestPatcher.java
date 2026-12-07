package com.mimax.ai;

import java.io.ByteArrayOutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes4.dex */
final class BinaryManifestPatcher {
    private BinaryManifestPatcher() {
    }

    static byte[] patch(byte[] xml, String packageName, String label) throws Exception {
        if (xml == null || xml.length < 8) {
            throw new Exception("AndroidManifest.xml غير صالح");
        }
        ByteBuffer input = ByteBuffer.wrap(xml).order(ByteOrder.LITTLE_ENDIAN);
        int total = input.getInt(4);
        if (total != xml.length) {
            throw new Exception("حجم AndroidManifest.xml غير متطابق");
        }
        ByteArrayOutputStream out = new ByteArrayOutputStream(xml.length + 256);
        out.write(xml, 0, 8);
        int pos = 8;
        boolean patched = false;
        while (pos + 8 <= xml.length) {
            int type = u16(input, pos);
            long chunkSizeLong = u32(input, pos + 4);
            if (chunkSizeLong < 8 || chunkSizeLong > xml.length - pos) {
                throw new Exception("بنية Manifest غير صالحة");
            }
            int chunkSize = (int) chunkSizeLong;
            if (type == 1) {
                byte[] chunk = new byte[chunkSize];
                System.arraycopy(xml, pos, chunk, 0, chunkSize);
                out.write(patchStringPool(chunk, packageName, label));
                patched = true;
            } else {
                out.write(xml, pos, chunkSize);
            }
            pos += chunkSize;
        }
        if (!patched || pos != xml.length) {
            throw new Exception("تعذر تعديل بيانات Manifest");
        }
        byte[] result = out.toByteArray();
        ByteBuffer.wrap(result).order(ByteOrder.LITTLE_ENDIAN).putInt(4, result.length);
        return result;
    }

    private static byte[] patchStringPool(byte[] chunk, String packageName, String label) throws Exception {
        ByteBuffer b = ByteBuffer.wrap(chunk).order(ByteOrder.LITTLE_ENDIAN);
        int headerSize = u16(b, 2);
        int stringCount = (int) u32(b, 8);
        int styleCount = (int) u32(b, 12);
        int flags = (int) u32(b, 16);
        int stringsStart = (int) u32(b, 20);
        if (headerSize < 28 || styleCount != 0 || stringCount < 1 || stringsStart < (stringCount * 4) + headerSize || stringsStart > chunk.length) {
            throw new Exception("نوع StringPool غير مدعوم لتغيير اسم الحزمة");
        }
        boolean utf8 = (flags & 256) != 0;
        String[] strings = new String[stringCount];
        boolean packageFound = false;
        for (int i = 0; i < stringCount; i++) {
            int offset = (int) u32(b, (i * 4) + headerSize);
            int at = stringsStart + offset;
            strings[i] = utf8 ? readUtf8(chunk, at) : readUtf16(chunk, at);
            if ("com.mimax.localrunner.html".equals(strings[i]) || "com.mimax.localrunner.python".equals(strings[i])) {
                strings[i] = packageName;
                packageFound = true;
            } else if ("MiMax Local Project".equals(strings[i])) {
                strings[i] = label;
            }
        }
        ByteArrayOutputStream stringData = new ByteArrayOutputStream();
        int[] offsets = new int[stringCount];
        for (int i2 = 0; i2 < stringCount; i2++) {
            offsets[i2] = stringData.size();
            if (utf8) {
                writeUtf8(stringData, strings[i2]);
            } else {
                writeUtf16(stringData, strings[i2]);
            }
        }
        int i3 = stringCount * 4;
        int newStringsStart = i3 + headerSize;
        int newSize = stringData.size() + newStringsStart;
        while ((newSize & 3) != 0) {
            newSize++;
        }
        ByteBuffer out = ByteBuffer.allocate(newSize).order(ByteOrder.LITTLE_ENDIAN);
        out.putShort((short) 1);
        out.putShort((short) headerSize);
        out.putInt(newSize);
        out.putInt(stringCount);
        out.putInt(0);
        out.putInt(flags);
        out.putInt(newStringsStart);
        out.putInt(0);
        int length = offsets.length;
        int i4 = 0;
        while (i4 < length) {
            out.putInt(offsets[i4]);
            i4++;
            headerSize = headerSize;
        }
        out.position(newStringsStart);
        out.put(stringData.toByteArray());
        if (!packageFound) {
            throw new Exception("لم يتم العثور على اسم الحزمة الأصلي داخل Manifest");
        }
        return out.array();
    }

    private static String readUtf8(byte[] data, int p) throws Exception {
        int[] a = readLen8(data, p);
        int i = a[0];
        int p2 = a[1];
        int[] c = readLen8(data, p2);
        int byteLen = c[0];
        int p3 = c[1];
        if (byteLen < 0 || p3 + byteLen >= data.length) {
            throw new Exception("StringPool UTF-8 غير صالح");
        }
        return new String(data, p3, byteLen, StandardCharsets.UTF_8);
    }

    private static int[] readLen8(byte[] d, int p) throws Exception {
        if (p >= d.length) {
            throw new Exception("StringPool مبتور");
        }
        int p2 = p + 1;
        int x = d[p] & ByteCode.IMPDEP2;
        if ((x & 128) == 0) {
            return new int[]{x, p2};
        }
        if (p2 >= d.length) {
            throw new Exception("StringPool مبتور");
        }
        return new int[]{(d[p2] & ByteCode.IMPDEP2) | ((x & 127) << 8), p2 + 1};
    }

    private static String readUtf16(byte[] d, int p) throws Exception {
        if (p + 2 > d.length) {
            throw new Exception("StringPool مبتور");
        }
        int n = u16(ByteBuffer.wrap(d).order(ByteOrder.LITTLE_ENDIAN), p);
        int p2 = p + 2;
        if ((32768 & n) != 0) {
            if (p2 + 2 > d.length) {
                throw new Exception("StringPool مبتور");
            }
            n = ((n & 32767) << 16) | u16(ByteBuffer.wrap(d).order(ByteOrder.LITTLE_ENDIAN), p2);
            p2 += 2;
        }
        if (n < 0 || (n * 2) + p2 > d.length) {
            throw new Exception("StringPool UTF-16 غير صالح");
        }
        return new String(d, p2, n * 2, StandardCharsets.UTF_16LE);
    }

    private static void writeUtf8(ByteArrayOutputStream out, String s) {
        byte[] bytes = s.getBytes(StandardCharsets.UTF_8);
        writeLen8(out, s.length());
        writeLen8(out, bytes.length);
        out.write(bytes, 0, bytes.length);
        out.write(0);
    }

    private static void writeLen8(ByteArrayOutputStream out, int n) {
        if (n > 127) {
            out.write((127 & (n >> 8)) | 128);
            out.write(n & ByteCode.IMPDEP2);
        } else {
            out.write(n);
        }
    }

    private static void writeUtf16(ByteArrayOutputStream out, String s) {
        int n = s.length();
        if (n > 32767) {
            out.write((32767 & (n >> 16)) | 128);
            out.write((n >> 8) & ByteCode.IMPDEP2);
            out.write(n & ByteCode.IMPDEP2);
        } else {
            out.write(n & ByteCode.IMPDEP2);
            out.write((n >> 8) & ByteCode.IMPDEP2);
        }
        byte[] bytes = s.getBytes(StandardCharsets.UTF_16LE);
        out.write(bytes, 0, bytes.length);
        out.write(0);
        out.write(0);
    }

    private static int u16(ByteBuffer b, int p) {
        return b.getShort(p) & 65535;
    }

    private static long u32(ByteBuffer b, int p) {
        return b.getInt(p) & 4294967295L;
    }
}
