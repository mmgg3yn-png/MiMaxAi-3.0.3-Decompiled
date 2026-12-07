package org.mozilla.javascript;

import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.util.Enumeration;
import java.util.jar.Attributes;
import java.util.jar.Manifest;

/* loaded from: classes.dex */
public class ImplementationVersion {
    private static final ImplementationVersion version = new ImplementationVersion();
    private String versionString;

    public static String get() {
        return version.versionString;
    }

    private ImplementationVersion() {
        InputStream is;
        Attributes attrs;
        try {
            Enumeration<URL> urls = ImplementationVersion.class.getClassLoader().getResources("META-INF/MANIFEST.MF");
            while (urls.hasMoreElements()) {
                URL metaUrl = urls.nextElement();
                try {
                    is = metaUrl.openStream();
                    try {
                        Manifest mf = new Manifest(is);
                        attrs = mf.getMainAttributes();
                    } finally {
                    }
                } catch (IOException e) {
                }
                if ("Mozilla Rhino".equals(attrs.getValue("Implementation-Title"))) {
                    StringBuilder buf = new StringBuilder(23);
                    buf.append("Rhino ").append(attrs.getValue("Implementation-Version"));
                    String builtDate = attrs.getValue("Built-Date");
                    if (builtDate != null) {
                        buf.append(' ').append(builtDate.replaceAll("-", " "));
                    }
                    this.versionString = buf.toString();
                    if (is != null) {
                        is.close();
                        return;
                    }
                    return;
                }
                if (is != null) {
                    is.close();
                }
            }
            this.versionString = "Rhino Snapshot";
        } catch (IOException e2) {
        }
    }
}
