package com.mimax.ai;

import android.content.Context;
import java.io.File;
import java.io.FileInputStream;
import org.json.JSONObject;

/* loaded from: classes4.dex */
final class L10n {
    private static final String PACK_ID = "language_ar_en";

    private L10n() {
    }

    static boolean packInstalled(Context context) {
        int count;
        if (context == null) {
            return false;
        }
        File manifest = new File(new File(new File(context.getFilesDir(), "extensions"), PACK_ID), "manifest.json");
        if (!manifest.isFile() || manifest.length() <= 0 || manifest.length() > 131072) {
            return false;
        }
        try {
            FileInputStream input = new FileInputStream(manifest);
            try {
                byte[] bytes = new byte[(int) manifest.length()];
                int offset = 0;
                while (offset < bytes.length && (count = input.read(bytes, offset, bytes.length - offset)) >= 0) {
                    offset += count;
                }
                if (offset == bytes.length) {
                    JSONObject json = new JSONObject(new String(bytes, "UTF-8"));
                    boolean equals = PACK_ID.equals(json.optString("id", ""));
                    input.close();
                    return equals;
                }
                input.close();
                return false;
            } finally {
            }
        } catch (Exception e) {
            return false;
        }
    }

    static void clearCache() {
    }
}
