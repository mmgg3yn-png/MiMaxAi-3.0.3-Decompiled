package com.mimax.ai.engine;

import com.mimax.ai.engine.Io;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.MessageDigest;

/* loaded from: classes3.dex */
public final class Hashes {
    public static final String[] ALGOS = {"MD5", "SHA-1", "SHA-256", "SHA-512"};

    private Hashes() {
    }

    public static String[] all(File f, Io.Progress p, Io.Cancel c) throws IOException {
        int i;
        MessageDigest[] md = new MessageDigest[ALGOS.length];
        for (int i2 = 0; i2 < md.length; i2++) {
            try {
                md[i2] = MessageDigest.getInstance(ALGOS[i2]);
            } catch (Exception e) {
                throw new IOException("خوارزمية غير مدعومة");
            }
        }
        long total = f.length();
        long done = 0;
        InputStream in = new FileInputStream(f);
        try {
            byte[] b = new byte[262144];
            while (true) {
                int n = in.read(b);
                i = 0;
                if (n <= 0) {
                    break;
                }
                if (c != null) {
                    c.check();
                }
                for (MessageDigest m : md) {
                    m.update(b, 0, n);
                }
                done += n;
                if (p != null) {
                    p.on(done, total);
                }
            }
            in.close();
            String[] out = new String[md.length];
            int i3 = 0;
            while (i3 < md.length) {
                StringBuilder sb = new StringBuilder();
                byte[] digest = md[i3].digest();
                int length = digest.length;
                for (int i4 = i; i4 < length; i4++) {
                    byte x = digest[i4];
                    sb.append(String.format("%02x", Byte.valueOf(x)));
                }
                out[i3] = sb.toString();
                i3++;
                i = 0;
            }
            return out;
        } finally {
        }
    }
}
