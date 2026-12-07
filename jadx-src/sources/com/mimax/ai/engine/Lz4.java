package com.mimax.ai.engine;

import com.mimax.ai.engine.Io;
import java.io.IOException;
import java.io.InputStream;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes3.dex */
public final class Lz4 {
    public static final int FRAME_MAGIC = 407708164;
    public static final int LEGACY_MAGIC = 407642370;

    private Lz4() {
    }

    static int decodeBlock(byte[] src, int token, int send, byte[] dst, int dp, int dmax) throws IOException {
        while (token < send) {
            int s = token + 1;
            int token2 = src[token] & ByteCode.IMPDEP2;
            int lit = token2 >>> 4;
            if (lit == 15) {
                while (s < send) {
                    int sp = s + 1;
                    int s2 = src[s] & ByteCode.IMPDEP2;
                    lit += s2;
                    if (s2 != 255) {
                        s = sp;
                    } else {
                        s = sp;
                    }
                }
                throw new Io.Corrupt("كتلة LZ4 تالفة");
            }
            if (s + lit > send || dp + lit > dmax) {
                throw new Io.Corrupt("كتلة LZ4 تالفة (literals)");
            }
            System.arraycopy(src, s, dst, dp, lit);
            int sp2 = s + lit;
            dp += lit;
            if (sp2 >= send) {
                break;
            }
            if (sp2 + 2 > send) {
                throw new Io.Corrupt("كتلة LZ4 تالفة (offset)");
            }
            int off = (src[sp2] & ByteCode.IMPDEP2) | ((src[sp2 + 1] & ByteCode.IMPDEP2) << 8);
            int s3 = sp2 + 2;
            if (off == 0 || off > dp) {
                throw new Io.Corrupt("كتلة LZ4 تالفة (offset غير صالح)");
            }
            int ml = token2 & 15;
            if (ml == 15) {
                while (s3 < send) {
                    int sp3 = s3 + 1;
                    int s4 = src[s3] & ByteCode.IMPDEP2;
                    ml += s4;
                    if (s4 != 255) {
                        s3 = sp3;
                    } else {
                        s3 = sp3;
                    }
                }
                throw new Io.Corrupt("كتلة LZ4 تالفة");
            }
            int ml2 = ml + 4;
            if (dp + ml2 > dmax) {
                throw new Io.Corrupt("كتلة LZ4 تالفة (match)");
            }
            for (int i = 0; i < ml2; i++) {
                dst[dp] = dst[dp - off];
                dp++;
            }
            token = s3;
        }
        return dp;
    }

    static int u32(InputStream in, boolean eofOk) throws IOException {
        int b0 = in.read();
        if (b0 < 0) {
            if (eofOk) {
                return -2;
            }
            throw new Io.Corrupt("بيانات LZ4 مبتورة", true);
        }
        int b1 = in.read();
        int b2 = in.read();
        int b3 = in.read();
        if ((b1 | b2 | b3) < 0) {
            throw new Io.Corrupt("بيانات LZ4 مبتورة", true);
        }
        return (b1 << 8) | b0 | (b2 << 16) | (b3 << 24);
    }

    static void full(InputStream in, byte[] b, int n) throws IOException {
        int o = 0;
        while (o < n) {
            int r = in.read(b, o, n - o);
            if (r < 0) {
                throw new Io.Corrupt("بيانات LZ4 مبتورة", true);
            }
            o += r;
        }
    }

    public static boolean isLz4(byte[] h) {
        if (h.length < 4) {
            return false;
        }
        int m = (h[0] & 255) | ((h[1] & 255) << 8) | ((h[2] & 255) << 16) | ((h[3] & 255) << 24);
        return m == 407708164 || m == 407642370;
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0040, code lost:
    
        throw new com.mimax.ai.engine.Io.Corrupt("حجم كتلة LZ4 Legacy غير صالح");
     */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v2, types: [boolean, int] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void decompress(java.io.InputStream r25, java.io.OutputStream r26) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 356
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.engine.Lz4.decompress(java.io.InputStream, java.io.OutputStream):void");
    }
}
