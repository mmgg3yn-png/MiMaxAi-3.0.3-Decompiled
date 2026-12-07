package com.mimax.ai.engine;

import com.mimax.ai.engine.Fetch;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.Tools;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.function.Predicate;
import java.util.zip.GZIPInputStream;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes3.dex */
public final class Tools {
    public final File root;

    public static class Item {
        public String files;
        public String name;
        public String source;
        public long time;
    }

    public Tools(File root) {
        this.root = root;
        new File(root, "bin").mkdirs();
        new File(root, "pkg").mkdirs();
    }

    public File bin() {
        return new File(this.root, "bin");
    }

    File reg() {
        return new File(this.root, "registry.txt");
    }

    public List<Item> list() {
        List<Item> out = new ArrayList<>();
        if (!reg().isFile()) {
            return out;
        }
        for (String l : Files.readAllLines(reg().toPath(), StandardCharsets.UTF_8)) {
            String[] p = l.split("\t", -1);
            if (p.length >= 4) {
                Item i = new Item();
                i.name = p[0];
                i.source = p[1];
                i.files = p[3];
                try {
                    i.time = Long.parseLong(p[2]);
                } catch (NumberFormatException e) {
                    i.time = 0L;
                }
                out.add(i);
            }
        }
        return out;
    }

    void save(List<Item> l) throws IOException {
        StringBuilder sb = new StringBuilder();
        for (Item i : l) {
            sb.append(i.name).append('\t').append(i.source).append('\t').append(i.time).append('\t').append(i.files).append('\n');
        }
        Files.write(reg().toPath(), sb.toString().getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
    }

    static String clean(String n) {
        String s = n.replaceAll("[^A-Za-z0-9._+-]", "_");
        while (s.startsWith(".")) {
            s = s.substring(1);
        }
        if (s.isEmpty()) {
            throw new IllegalArgumentException("اسم الأداة غير صالح");
        }
        return s;
    }

    static byte[] head(File f, int n) throws IOException {
        InputStream in = new FileInputStream(f);
        try {
            byte[] b = new byte[n];
            int o = 0;
            while (o < n) {
                int r = in.read(b, o, n - o);
                if (r <= 0) {
                    break;
                }
                o += r;
            }
            byte[] copyOf = Arrays.copyOf(b, o);
            in.close();
            return copyOf;
        } catch (Throwable th) {
            try {
                in.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static String kindOf(File f) throws IOException {
        byte[] h = head(f, LogoBin.HEADER_SIZE);
        if (h.length >= 4 && h[0] == Byte.MAX_VALUE && h[1] == 69 && h[2] == 76 && h[3] == 70) {
            return "elf";
        }
        if (h.length >= 2 && h[0] == 35 && h[1] == 33) {
            return "script";
        }
        if (h.length >= 4 && h[0] == 80 && h[1] == 75 && (h[2] == 3 || h[2] == 5)) {
            return "zip";
        }
        if (h.length >= 262 && new String(h, 257, 5, StandardCharsets.US_ASCII).equals("ustar")) {
            return "tar";
        }
        if (h.length >= 2 && (h[0] & 255) == 31 && (h[1] & 255) == 139) {
            try {
                InputStream g = new GZIPInputStream(new FileInputStream(f));
                try {
                    byte[] t = new byte[LogoBin.HEADER_SIZE];
                    int o = 0;
                    while (o < 512) {
                        int r = g.read(t, o, 512 - o);
                        if (r <= 0) {
                            break;
                        }
                        o += r;
                    }
                    if (o >= 262) {
                        if (new String(t, 257, 5, StandardCharsets.US_ASCII).equals("ustar")) {
                            g.close();
                            return "targz";
                        }
                    }
                    g.close();
                    return "gz";
                } finally {
                }
            } catch (IOException e) {
                return "gz";
            }
        }
        return "unknown";
    }

    public static String elfArch(File f) throws IOException {
        byte[] h = head(f, 20);
        if (h.length < 20) {
            return null;
        }
        int m = (h[18] & 255) | ((h[19] & 255) << 8);
        switch (m) {
            case 3:
                break;
            case 40:
                break;
            case 62:
                break;
            case ByteCode.INVOKESPECIAL /* 183 */:
                break;
        }
        return null;
    }

    static String shPath() {
        return new File("/system/bin/sh").exists() ? "/system/bin/sh" : "/bin/sh";
    }

    static String sanitizeFile(String n) {
        return n.replaceAll("[^A-Za-z0-9._+-]", "_");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public String installFile(File f, String name, String source, String[] abis, Io.Cancel c) throws IOException {
        final String nm;
        String kind;
        List<String> files;
        String summary;
        nm = clean(name);
        kind = kindOf(f);
        files = new ArrayList<>();
        switch (kind) {
            case "elf":
                String arch = elfArch(f);
                if (arch != null && abis != null && !Arrays.asList(abis).contains(arch)) {
                    throw new IOException("الملف مبني لمعمارية " + arch + " والجهاز يدعم: " + String.join(", ", abis));
                }
                File dst = new File(bin(), nm);
                Files.copy(f.toPath(), dst.toPath(), StandardCopyOption.REPLACE_EXISTING);
                dst.setExecutable(true, false);
                files.add(nm);
                String summary2 = "تم تثبيت الملف التنفيذي «" + nm + "»" + (arch != null ? " (" + arch + ")" : "");
                summary = summary2;
                break;
            case "script":
                File dst2 = new File(bin(), nm);
                Files.copy(f.toPath(), dst2.toPath(), StandardCopyOption.REPLACE_EXISTING);
                dst2.setExecutable(true, false);
                files.add(nm);
                summary = "تم تثبيت السكربت «" + nm + "»";
                break;
            case "gz":
                File tmp = new File(this.root, "tmp_" + System.nanoTime());
                try {
                    Archives.gunzip(f, tmp, c);
                    return installFile(tmp, name, source, abis, c);
                } finally {
                    tmp.delete();
                }
            case "zip":
            case "tar":
            case "targz":
                File dst3 = new File(this.root, "pkg/" + nm);
                deleteRec(dst3);
                dst3.mkdirs();
                if (kind.equals("zip")) {
                    Archives.extract(f, dst3, null, null, c);
                } else {
                    Archives.extractTar(f, kind.equals("targz"), dst3, c);
                }
                link(dst3, files, abis);
                if (!files.isEmpty()) {
                    summary = "تم تثبيت الحزمة «" + nm + "» وأضيفت الأوامر: " + String.join(", ", files);
                    break;
                } else {
                    summary = "فُكّت الحزمة في pkg/" + nm + " لكن لم أجد ملفات تنفيذية في bin/ أو ELF";
                    break;
                }
            default:
                throw new IOException("نوع الملف غير مدعوم: ليس ELF ولا سكربت ولا zip/tar.gz");
        }
        List<Item> all = list();
        all.removeIf(new Predicate() { // from class: com.mimax.ai.engine.Tools$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                boolean equals;
                equals = ((Tools.Item) obj).name.equals(nm);
                return equals;
            }
        });
        Item it = new Item();
        it.name = nm;
        it.source = source == null ? f.getName() : source;
        it.time = System.currentTimeMillis();
        it.files = String.join(",", files);
        all.add(it);
        save(all);
        return summary;
    }

    void link(File dir, List<String> files, String[] abis) throws IOException {
        String a;
        String[] strArr = abis;
        File[] l = dir.listFiles();
        if (l == null) {
            return;
        }
        int length = l.length;
        boolean z = false;
        int i = 0;
        while (i < length) {
            File x = l[i];
            if (!Files.isSymbolicLink(x.toPath())) {
                if (x.isDirectory()) {
                    link(x, files, strArr);
                } else {
                    String pn = x.getParentFile().getName();
                    boolean inBin = (pn.equals("bin") || pn.equals("sbin")) ? true : z;
                    boolean elf = "elf".equals(kindOf(x));
                    if ((inBin || elf) && (!elf || (a = elfArch(x)) == null || strArr == null || Arrays.asList(abis).contains(a))) {
                        x.setExecutable(true, z);
                        String nm = sanitizeFile(x.getName());
                        File lk = new File(bin(), nm);
                        lk.delete();
                        z = false;
                        Files.write(lk.toPath(), ("#!" + shPath() + "\nexec \"" + x.getAbsolutePath().replace("\"", "\\\"") + "\" \"$@\"\n").getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
                        lk.setExecutable(true, false);
                        if (!files.contains(nm)) {
                            files.add(nm);
                        }
                    }
                }
            }
            i++;
            strArr = abis;
        }
    }

    public String installUrl(String url, String name, String[] abis, Fetch.Opts o, Io.Progress p, Io.Cancel c) throws IOException {
        Fetch.Info info = Fetch.probe(url, o);
        String nm = (name == null || name.trim().isEmpty()) ? info.name.replaceAll("(?i)\\.(tar\\.gz|tgz|zip|gz|tar|bin|exe)$", "") : name.trim();
        File tmp = new File(this.root, "dl_" + System.nanoTime());
        try {
            Fetch.download(url, tmp, o, p, c);
            return installFile(tmp, nm, url, abis, c);
        } finally {
            Fetch.discard(tmp);
            tmp.delete();
        }
    }

    public void remove(String name) throws IOException {
        List<Item> all = list();
        Item found = null;
        for (Item i : all) {
            if (i.name.equals(name)) {
                found = i;
            }
        }
        if (found == null) {
            throw new IOException("الأداة غير مثبتة: " + name);
        }
        for (String f : found.files.split(",")) {
            if (!f.isEmpty()) {
                new File(bin(), f).delete();
            }
        }
        deleteRec(new File(this.root, "pkg/" + found.name));
        all.remove(found);
        save(all);
    }

    static void deleteRec(File f) {
        File[] l = f.listFiles();
        if (l != null && !Files.isSymbolicLink(f.toPath())) {
            for (File x : l) {
                deleteRec(x);
            }
        }
        f.delete();
    }
}
