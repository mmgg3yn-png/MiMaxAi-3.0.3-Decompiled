package com.mimax.ai;

import android.content.Context;
import android.security.keystore.KeyGenParameterSpec;
import com.android.apksig.ApkSigner;
import com.android.apksig.apk.ApkUtils;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.security.PrivateKey;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import javax.security.auth.x500.X500Principal;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.javascript.Parser;

/* loaded from: classes4.dex */
public final class LocalApkBuilder {
    private static final String KEY_ALIAS = "mimax-local-project-signing-v1";

    private LocalApkBuilder() {
    }

    public static File build(Context context, File project, boolean html, String title, String packageName, File iconFile) throws Exception {
        Throwable th;
        Throwable th2;
        Throwable th3;
        ZipOutputStream output;
        Throwable th4;
        Enumeration<? extends ZipEntry> entries;
        byte[] buffer;
        File template;
        File unsigned;
        Enumeration<? extends ZipEntry> entries2;
        InputStream in;
        String name;
        if (project == null || !project.isDirectory()) {
            throw new Exception("مجلد المشروع غير موجود");
        }
        if (packageName != null && packageName.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*){1,7}")) {
            File main = new File(project, html ? "main.html" : "main.py");
            if (!main.isFile()) {
                throw new Exception(html ? "ملف main.html غير موجود" : "ملف main.py غير موجود");
            }
            String runnerAsset = html ? "local_runner_html.apk" : "local_runner_python.apk";
            File template2 = new File(context.getCacheDir(), runnerAsset);
            InputStream in2 = context.getAssets().open(runnerAsset);
            try {
                FileOutputStream out = new FileOutputStream(template2);
                try {
                    copy(in2, out);
                    out.close();
                    if (in2 != null) {
                        in2.close();
                    }
                    File unsigned2 = new File(context.getCacheDir(), "mimax-local-unsigned.apk");
                    File signed = new File(context.getCacheDir(), safeName(project.getName()) + (html ? "-html.apk" : "-python.apk"));
                    if (unsigned2.exists()) {
                        unsigned2.delete();
                    }
                    if (signed.exists()) {
                        signed.delete();
                    }
                    ZipFile source = new ZipFile(template2);
                    try {
                        CountingOutputStream counted = new CountingOutputStream(new FileOutputStream(unsigned2));
                        try {
                            output = new ZipOutputStream(counted);
                            try {
                                entries = source.entries();
                                buffer = new byte[16384];
                            } catch (Throwable th5) {
                                th4 = th5;
                            }
                            while (true) {
                                String runnerAsset2 = runnerAsset;
                                template = template2;
                                unsigned = unsigned2;
                                if (!entries.hasMoreElements()) {
                                    break;
                                }
                                try {
                                    ZipEntry entry = entries.nextElement();
                                    String name2 = entry.getName();
                                    if (name2.startsWith("META-INF/") || name2.equals("assets/app-config.json")) {
                                        runnerAsset = runnerAsset2;
                                        template2 = template;
                                        unsigned2 = unsigned;
                                    } else if (name2.startsWith("assets/site/") || name2.equals("assets/python-source.js")) {
                                        runnerAsset = runnerAsset2;
                                        template2 = template;
                                        unsigned2 = unsigned;
                                    } else if (name2.equals("assets/app-icon.png")) {
                                        runnerAsset = runnerAsset2;
                                        template2 = template;
                                        unsigned2 = unsigned;
                                    } else {
                                        ZipEntry copy = new ZipEntry(name2);
                                        if (ApkUtils.ANDROID_MANIFEST_ZIP_ENTRY_NAME.equals(name2)) {
                                            InputStream in3 = source.getInputStream(entry);
                                            try {
                                                byte[] raw = readAll(in3);
                                                if (in3 != null) {
                                                    in3.close();
                                                }
                                                if (title != null && !title.trim().isEmpty()) {
                                                    name = title.trim();
                                                    byte[] patched = BinaryManifestPatcher.patch(raw, packageName, name);
                                                    addBytes(output, name2, patched);
                                                    entries2 = entries;
                                                }
                                                name = project.getName();
                                                byte[] patched2 = BinaryManifestPatcher.patch(raw, packageName, name);
                                                addBytes(output, name2, patched2);
                                                entries2 = entries;
                                            } catch (Throwable th6) {
                                                if (in3 == null) {
                                                    throw th6;
                                                }
                                                try {
                                                    in3.close();
                                                    throw th6;
                                                } catch (Throwable th7) {
                                                    th6.addSuppressed(th7);
                                                    throw th6;
                                                }
                                            }
                                        } else {
                                            entries2 = entries;
                                            if ("resources.arsc".equals(name2)) {
                                                in = source.getInputStream(entry);
                                                try {
                                                    byte[] raw2 = readAll(in);
                                                    if (in != null) {
                                                        in.close();
                                                    }
                                                    CRC32 crc = new CRC32();
                                                    crc.update(raw2);
                                                    copy.setMethod(0);
                                                    copy.setSize(raw2.length);
                                                    copy.setCompressedSize(raw2.length);
                                                    copy.setCrc(crc.getValue());
                                                    copy.setExtra(alignmentExtra(counted.getCount(), name2));
                                                    output.putNextEntry(copy);
                                                    output.write(raw2);
                                                } finally {
                                                }
                                            } else {
                                                output.putNextEntry(copy);
                                                in = source.getInputStream(entry);
                                                while (true) {
                                                    try {
                                                        int n = in.read(buffer);
                                                        if (n == -1) {
                                                            break;
                                                        }
                                                        output.write(buffer, 0, n);
                                                    } finally {
                                                    }
                                                }
                                                if (in != null) {
                                                    in.close();
                                                }
                                            }
                                        }
                                        output.closeEntry();
                                        runnerAsset = runnerAsset2;
                                        template2 = template;
                                        unsigned2 = unsigned;
                                        entries = entries2;
                                    }
                                } catch (Throwable th8) {
                                    th4 = th8;
                                }
                                try {
                                    try {
                                        output.close();
                                        throw th4;
                                    } catch (Throwable th9) {
                                        th4.addSuppressed(th9);
                                        throw th4;
                                    }
                                } catch (Throwable th10) {
                                    th3 = th10;
                                    try {
                                        try {
                                            counted.close();
                                            throw th3;
                                        } catch (Throwable th11) {
                                            th3.addSuppressed(th11);
                                            throw th3;
                                        }
                                    } catch (Throwable th12) {
                                        th2 = th12;
                                        try {
                                            source.close();
                                            throw th2;
                                        } catch (Throwable th13) {
                                            th2.addSuppressed(th13);
                                            throw th2;
                                        }
                                    }
                                }
                            }
                        } catch (Throwable th14) {
                            th3 = th14;
                        }
                        try {
                            JSONObject config = new JSONObject();
                            config.put("type", html ? "html" : "python");
                            config.put("title", title == null ? project.getName() : title);
                            config.put("package", packageName);
                            addBytes(output, "assets/app-config.json", config.toString().getBytes(StandardCharsets.UTF_8));
                            if (iconFile != null && iconFile.isFile()) {
                                addFile(output, "assets/app-icon.png", iconFile);
                            }
                            if (html) {
                                ArrayList<File> files = new ArrayList<>();
                                collect(project, files);
                                Iterator<File> it = files.iterator();
                                while (it.hasNext()) {
                                    File file = it.next();
                                    String relative = project.toURI().relativize(file.toURI()).getPath();
                                    if (relative != null && !relative.isEmpty() && !relative.startsWith("../")) {
                                        addFile(output, "assets/site/" + relative, file);
                                    }
                                }
                            } else {
                                String sourceCode = readText(main, 2097152);
                                File requirements = new File(project, "requirements.txt");
                                JSONArray reqs = new JSONArray();
                                if (requirements.isFile()) {
                                    String[] lines = readText(requirements, Parser.ARGC_LIMIT).split("\\r?\\n");
                                    for (String str : lines) {
                                        String line = str.trim();
                                        if (!line.isEmpty() && !line.startsWith("#") && !line.startsWith("-") && line.matches("[A-Za-z0-9_.-]+([<>=!~].*)?")) {
                                            reqs.put(line);
                                        }
                                    }
                                }
                                String js = "window.MIMAX_PYTHON_SOURCE=" + JSONObject.quote(sourceCode) + ";window.MIMAX_PYTHON_REQUIREMENTS=" + reqs.toString() + ";";
                                addBytes(output, "assets/python-source.js", js.getBytes(StandardCharsets.UTF_8));
                            }
                            try {
                                output.close();
                                try {
                                    counted.close();
                                    source.close();
                                    try {
                                        sign(context, unsigned, signed);
                                        unsigned.delete();
                                        template.delete();
                                        if (!signed.isFile() || signed.length() < 4096) {
                                            throw new Exception("ملف APK الناتج غير صالح");
                                        }
                                        return signed;
                                    } catch (Throwable th15) {
                                        unsigned.delete();
                                        template.delete();
                                        throw th15;
                                    }
                                } catch (Throwable th16) {
                                    th2 = th16;
                                    source.close();
                                    throw th2;
                                }
                            } catch (Throwable th17) {
                                th3 = th17;
                                counted.close();
                                throw th3;
                            }
                        } catch (Throwable th18) {
                            th4 = th18;
                        }
                    } catch (Throwable th19) {
                        th2 = th19;
                    }
                } catch (Throwable th20) {
                    try {
                        try {
                            out.close();
                            throw th20;
                        } catch (Throwable th21) {
                            th20.addSuppressed(th21);
                            throw th20;
                        }
                    } catch (Throwable th22) {
                        th = th22;
                        if (in2 == null) {
                            throw th;
                        }
                        try {
                            in2.close();
                            throw th;
                        } catch (Throwable th23) {
                            th.addSuppressed(th23);
                            throw th;
                        }
                    }
                }
            } catch (Throwable th24) {
                th = th24;
            }
        } else {
            throw new Exception("اسم الحزمة غير صالح");
        }
    }

    private static void sign(Context context, File input, File output) throws Exception {
        ensureSigningKey();
        KeyStore store = KeyStore.getInstance("AndroidKeyStore");
        store.load(null);
        PrivateKey key = (PrivateKey) store.getKey(KEY_ALIAS, null);
        X509Certificate cert = (X509Certificate) store.getCertificate(KEY_ALIAS);
        if (key == null || cert == null) {
            throw new Exception("تعذر تجهيز مفتاح توقيع APK المحلي");
        }
        ApkSigner.SignerConfig signer = new ApkSigner.SignerConfig.Builder("mimax-local", key, Collections.singletonList(cert)).build();
        new ApkSigner.Builder((List<ApkSigner.SignerConfig>) Collections.singletonList(signer)).setInputApk(input).setOutputApk(output).setV1SigningEnabled(true).setV2SigningEnabled(true).setV3SigningEnabled(true).build().sign();
    }

    private static void ensureSigningKey() throws Exception {
        KeyStore store = KeyStore.getInstance("AndroidKeyStore");
        store.load(null);
        if (store.containsAlias(KEY_ALIAS)) {
            return;
        }
        long now = System.currentTimeMillis();
        KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA", "AndroidKeyStore");
        KeyGenParameterSpec spec = new KeyGenParameterSpec.Builder(KEY_ALIAS, 12).setKeySize(2048).setDigests("SHA-256", "SHA-512").setSignaturePaddings("PKCS1").setCertificateSubject(new X500Principal("CN=MiMax Local Project")).setCertificateSerialNumber(BigInteger.ONE).setCertificateNotBefore(new Date(now - 86400000)).setCertificateNotAfter(new Date(315360000000L + now)).build();
        generator.initialize(spec);
        generator.generateKeyPair();
    }

    private static byte[] readAll(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        copy(in, out);
        return out.toByteArray();
    }

    private static byte[] alignmentExtra(long localHeaderOffset, String entryName) {
        int nameLength = entryName.getBytes(StandardCharsets.UTF_8).length;
        long dataStartWithoutExtra = 30 + localHeaderOffset + nameLength;
        int padding = (int) (3 & (4 - (dataStartWithoutExtra & 3)));
        if (padding == 0) {
            return null;
        }
        byte[] extra = new byte[padding + 4];
        extra[0] = 53;
        extra[1] = -39;
        extra[2] = (byte) padding;
        extra[3] = 0;
        return extra;
    }

    private static final class CountingOutputStream extends FilterOutputStream {
        private long count;

        CountingOutputStream(OutputStream out) {
            super(out);
        }

        long getCount() {
            return this.count;
        }

        @Override // java.io.FilterOutputStream, java.io.OutputStream
        public void write(int b) throws IOException {
            this.out.write(b);
            this.count++;
        }

        @Override // java.io.FilterOutputStream, java.io.OutputStream
        public void write(byte[] b, int off, int len) throws IOException {
            this.out.write(b, off, len);
            this.count += len;
        }
    }

    private static void addFile(ZipOutputStream zip, String name, File file) throws Exception {
        zip.putNextEntry(new ZipEntry(name));
        InputStream in = new FileInputStream(file);
        try {
            copy(in, zip);
            in.close();
            zip.closeEntry();
        } catch (Throwable th) {
            try {
                in.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static void addBytes(ZipOutputStream zip, String name, byte[] data) throws Exception {
        zip.putNextEntry(new ZipEntry(name));
        zip.write(data);
        zip.closeEntry();
    }

    private static void collect(File dir, ArrayList<File> result) {
        File[] children = dir.listFiles();
        if (children == null) {
            return;
        }
        for (File child : children) {
            if (child.isDirectory()) {
                collect(child, result);
            } else if (child.isFile()) {
                result.add(child);
            }
        }
    }

    private static String readText(File file, int maxBytes) throws Exception {
        if (file.length() > maxBytes) {
            throw new Exception(file.getName() + " أكبر من الحد المسموح");
        }
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        InputStream in = new FileInputStream(file);
        try {
            copy(in, out);
            in.close();
            return out.toString("UTF-8");
        } catch (Throwable th) {
            try {
                in.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static void copy(InputStream in, OutputStream out) throws Exception {
        byte[] buffer = new byte[16384];
        while (true) {
            int n = in.read(buffer);
            if (n == -1) {
                return;
            } else {
                out.write(buffer, 0, n);
            }
        }
    }

    private static String safeName(String value) {
        String safe = value == null ? "project" : value.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9_-]", "_");
        return safe.length() == 0 ? "project" : safe;
    }
}
