package org.mozilla.javascript.tools;

import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLConnection;
import org.mozilla.javascript.Kit;
import org.mozilla.javascript.commonjs.module.provider.ParsedContentType;

/* loaded from: classes.dex */
public class SourceReader {
    public static URL toUrl(String path) {
        if (path.indexOf(58) >= 2) {
            try {
                return new URL(path);
            } catch (MalformedURLException e) {
                return null;
            }
        }
        return null;
    }

    public static Object readFileOrUrl(String path, boolean convertToString, String defaultEncoding) throws IOException {
        String contentType;
        int capacityHint;
        URL url = toUrl(path);
        InputStream is = null;
        String encoding = null;
        try {
            if (url == null) {
                try {
                    File file = new File(path);
                    contentType = null;
                    capacityHint = (int) file.length();
                    is = new FileInputStream(file);
                } catch (Throwable th) {
                    th = th;
                    if (is != null) {
                        is.close();
                    }
                    throw th;
                }
            } else {
                URLConnection uc = url.openConnection();
                is = uc.getInputStream();
                if (convertToString) {
                    ParsedContentType pct = new ParsedContentType(uc.getContentType());
                    String contentType2 = pct.getContentType();
                    contentType = pct.getEncoding();
                    encoding = contentType2;
                } else {
                    contentType = null;
                }
                capacityHint = uc.getContentLength();
                if (capacityHint > 1048576) {
                    capacityHint = -1;
                }
            }
            if (capacityHint <= 0) {
                capacityHint = ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES;
            }
            byte[] data = Kit.readStream(is, capacityHint);
            if (is != null) {
                is.close();
            }
            if (!convertToString) {
                return data;
            }
            if (contentType == null) {
                if (data.length > 3 && data[0] == -1 && data[1] == -2 && data[2] == 0 && data[3] == 0) {
                    contentType = "UTF-32LE";
                } else if (data.length > 3 && data[0] == 0 && data[1] == 0 && data[2] == -2 && data[3] == -1) {
                    contentType = "UTF-32BE";
                } else if (data.length > 2 && data[0] == -17 && data[1] == -69 && data[2] == -65) {
                    contentType = "UTF-8";
                } else if (data.length > 1 && data[0] == -1 && data[1] == -2) {
                    contentType = "UTF-16LE";
                } else if (data.length > 1 && data[0] == -2 && data[1] == -1) {
                    contentType = "UTF-16BE";
                } else {
                    contentType = defaultEncoding;
                    if (contentType == null) {
                        if (url == null) {
                            contentType = System.getProperty("file.encoding");
                        } else if (encoding != null && encoding.startsWith("application/")) {
                            contentType = "UTF-8";
                        } else {
                            contentType = "US-ASCII";
                        }
                    }
                }
            }
            String strResult = new String(data, contentType);
            if (strResult.length() > 0 && strResult.charAt(0) == 65279) {
                strResult = strResult.substring(1);
            }
            Object result = strResult;
            return result;
        } catch (Throwable th2) {
            th = th2;
        }
    }
}
