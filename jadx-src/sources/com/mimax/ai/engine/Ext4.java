package com.mimax.ai.engine;

import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.mimax.ai.engine.Ext4;
import com.mimax.ai.engine.Io;
import com.mimax.ai.engine.Vsrc;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Paths;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.mozilla.classfile.ByteCode;
import org.mozilla.javascript.Parser;

/* loaded from: classes3.dex */
public final class Ext4 {
    static final int[] BAD = {1, 8, 16, 256, ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES, 32768, Parser.ARGC_LIMIT};
    static final String[] BAD_NAMES = {"compression", "journal_dev", "meta_bg", "mmp", "dirdata", "inline_data", "encrypt"};
    public long blocks;
    public int bs;
    public int compat;
    public int csumSeed;
    public int dsz;
    public long firstData;
    public long gdtBlock;
    public int incompat;
    public long inodes;
    public long ipg;
    public boolean is64;
    public int isz;
    public int roCompat;
    final Vsrc src;
    public String label = "";
    public byte[] uuid = new byte[16];

    public static class Entry {
        public int ftype;
        public long ino;
        public String name;
    }

    public static class Run {
        public long lb;
        public long len;
        public long pb;
        public boolean zero;
    }

    public static class Stats {
        public long bytes;
        public long dirs;
        public long files;
        public long links;
        public long special;
    }

    public static class Node {
        public int flags;
        public int gid;
        public byte[] iblock;
        public long ino;
        public int mode;
        public long mtime;
        public byte[] raw;
        public long size;
        public int uid;

        public boolean isDir() {
            return (this.mode & 61440) == 16384;
        }

        public boolean isReg() {
            return (this.mode & 61440) == 32768;
        }

        public boolean isLink() {
            return (this.mode & 61440) == 40960;
        }
    }

    public static class Report {
        public long bytes;
        public long dirs;
        public List<String> errors = new ArrayList();
        public long files;
        public long links;
        public long special;
        public long symlinkManifest;

        public boolean ok() {
            return this.errors.isEmpty();
        }
    }

    private Ext4(Vsrc s) {
        this.src = s;
    }

    public static boolean looksLikeExt(Vsrc s) {
        try {
            if (s.size() >= 2048) {
                return (s.le(1080L, 2).getShort(0) & 65535) == 61267;
            }
            return false;
        } catch (IOException e) {
            return false;
        }
    }

    public boolean hasMetadataCsum() {
        return (this.roCompat & 1024) != 0;
    }

    public static Ext4 open(Vsrc s) throws IOException {
        ByteBuffer b;
        long j;
        if (s.size() >= 2048) {
            ByteBuffer b2 = s.le(1024L, 1024);
            if ((b2.getShort(56) & 65535) == 61267) {
                Ext4 e = new Ext4(s);
                long logBs = b2.getInt(24) & 4294967295L;
                if (logBs > 6) {
                    throw new Io.Corrupt("حجم كتلة ext4 غير صالح");
                }
                e.bs = 1024 << ((int) logBs);
                e.ipg = b2.getInt(40) & 4294967295L;
                long bpg = b2.getInt(32) & 4294967295L;
                e.firstData = b2.getInt(20) & 4294967295L;
                e.inodes = b2.getInt(0) & 4294967295L;
                long rev = b2.getInt(76) & 4294967295L;
                e.isz = rev == 0 ? 128 : b2.getShort(88) & 65535;
                e.compat = b2.getInt(92);
                e.incompat = b2.getInt(96);
                e.roCompat = b2.getInt(100);
                e.is64 = (e.incompat & 128) != 0;
                e.dsz = e.is64 ? 65535 & b2.getShort(ByteCode.IMPDEP1) : 32;
                long j2 = b2.getInt(4) & 4294967295L;
                if (e.is64) {
                    b = b2;
                    j = (b2.getInt(336) & 4294967295L) << 32;
                } else {
                    b = b2;
                    j = 0;
                }
                e.blocks = j2 + j;
                e.label = Io.cstr(b.array(), 120, 16);
                System.arraycopy(b.array(), 104, e.uuid, 0, 16);
                e.csumSeed = (e.incompat & 8192) != 0 ? b.getInt(624) : Ext4Edit.crc32c(-1, e.uuid, 0, 16);
                StringBuilder bad = new StringBuilder();
                for (int i = 0; i < BAD.length; i++) {
                    if ((e.incompat & BAD[i]) != 0) {
                        bad.append(bad.length() > 0 ? ", " : "").append(BAD_NAMES[i]);
                    }
                }
                int i2 = bad.length();
                if (i2 > 0) {
                    throw new Io.Unsupported("نظام الملفات يستخدم ميزات ext4 غير مدعومة: " + ((Object) bad));
                }
                if (e.ipg == 0 || bpg == 0 || e.isz < 128 || e.isz > e.bs || (e.isz & (e.isz - 1)) != 0 || ((e.is64 && e.dsz < 64) || e.inodes == 0 || e.blocks == 0)) {
                    throw new Io.Corrupt("ترويسة ext4 تحتوي قيماً غير منطقية");
                }
                if (e.blocks * e.bs > s.size()) {
                    throw new Io.Corrupt("الصورة أقصر (" + s.size() + ") من حجم نظام الملفات المعلن (" + (e.blocks * e.bs) + ") — مبتورة", true);
                }
                e.gdtBlock = e.firstData + 1;
                return e;
            }
            throw new Io.Corrupt("توقيع ext4 غير موجود");
        }
        throw new Io.Corrupt("الملف أصغر من أن يكون ext4", true);
    }

    public long inodePos(long n) throws IOException {
        if (n < 1 || n > this.inodes) {
            throw new Io.Corrupt("رقم inode خارج النطاق: " + n);
        }
        long g = (n - 1) / this.ipg;
        long idx = (n - 1) % this.ipg;
        ByteBuffer gd = this.src.le((this.gdtBlock * this.bs) + (this.dsz * g), this.dsz);
        long tbl = (gd.getInt(8) & 4294967295L) + (this.is64 ? (4294967295L & gd.getInt(40)) << 32 : 0L);
        return (this.bs * tbl) + (this.isz * idx);
    }

    public Node inode(long n) throws IOException {
        byte[] raw = this.src.read(inodePos(n), this.isz);
        ByteBuffer d = ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN);
        Node nd = new Node();
        nd.ino = n;
        nd.raw = raw;
        nd.mode = d.getShort(0) & 65535;
        nd.size = ((nd.mode & 61440) == 32768 ? (d.getInt(108) & 4294967295L) << 32 : 0L) | (d.getInt(4) & 4294967295L);
        nd.mtime = d.getInt(16) & 4294967295L;
        nd.flags = d.getInt(32);
        nd.uid = (d.getShort(2) & 65535) | ((d.getShort(120) & 65535) << 16);
        nd.gid = ((65535 & d.getShort(122)) << 16) | (d.getShort(24) & 65535);
        nd.iblock = new byte[60];
        System.arraycopy(raw, 40, nd.iblock, 0, 60);
        return nd;
    }

    void walk(byte[] data, int base, List<Run> out, int depth) throws IOException {
        int n;
        int dep;
        char c;
        ByteBuffer d = ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
        if ((d.getShort(base) & 65535) != 62218) {
            throw new Io.Corrupt("شجرة extents تالفة (توقيع خاطئ)");
        }
        int n2 = d.getShort(base + 2) & 65535;
        int dep2 = d.getShort(base + 6) & 65535;
        if (depth > 5) {
            throw new Io.Corrupt("عمق شجرة extents غير منطقي");
        }
        if (base + 12 + (n2 * 12) > data.length) {
            throw new Io.Corrupt("عدد مدخلات extents يتجاوز الكتلة");
        }
        int i = 0;
        while (i < n2) {
            int o = base + 12 + (i * 12);
            if (dep2 == 0) {
                Run r = new Run();
                dep = dep2;
                r.lb = d.getInt(o) & 4294967295L;
                int len = d.getShort(o + 4) & 65535;
                if (len > 32768) {
                    r.zero = true;
                    len -= 32768;
                }
                r.len = len;
                n = n2;
                r.pb = (d.getInt(o + 8) & 4294967295L) | ((d.getShort(o + 6) & 65535) << 32);
                out.add(r);
                c = 65535;
            } else {
                n = n2;
                dep = dep2;
                c = 65535;
                long leaf = (d.getInt(o + 4) & 4294967295L) | ((d.getShort(o + 8) & 65535) << 32);
                walk(this.src.read(this.bs * leaf, this.bs), 0, out, depth + 1);
            }
            i++;
            n2 = n;
            dep2 = dep;
        }
    }

    void mapBlocks(Node nd, List<Run> out) throws IOException {
        ByteBuffer p = ByteBuffer.wrap(nd.iblock).order(ByteOrder.LITTLE_ENDIAN);
        long nb = ((nd.size + this.bs) - 1) / this.bs;
        long[] lb = {0};
        for (int i = 0; i < 12 && lb[0] < nb; i++) {
            long j = lb[0];
            lb[0] = j + 1;
            addBlk(out, j, p.getInt(i * 4) & 4294967295L);
        }
        for (int lvl = 1; lvl <= 3; lvl++) {
            indirect(p.getInt((lvl + 11) * 4) & 4294967295L, lvl, lb, nb, out);
        }
    }

    void indirect(long blk, int lvl, long[] lb, long nb, List<Run> out) throws IOException {
        if (lb[0] >= nb) {
            return;
        }
        long per = this.bs / 4;
        if (blk == 0) {
            long span = 1;
            for (int i = 0; i < lvl; i++) {
                span *= per;
            }
            lb[0] = lb[0] + span;
            return;
        }
        ByteBuffer d = ByteBuffer.wrap(this.src.read(this.bs * blk, this.bs)).order(ByteOrder.LITTLE_ENDIAN);
        for (int i2 = 0; i2 < per && lb[0] < nb; i2++) {
            long p = d.getInt(i2 * 4) & 4294967295L;
            if (lvl == 1) {
                long j = lb[0];
                lb[0] = 1 + j;
                addBlk(out, j, p);
            } else {
                indirect(p, lvl - 1, lb, nb, out);
            }
        }
    }

    static void addBlk(List<Run> out, long lb, long pb) {
        if (pb == 0) {
            return;
        }
        if (!out.isEmpty()) {
            Run l = out.get(out.size() - 1);
            if (l.lb + l.len == lb && l.pb + l.len == pb && !l.zero) {
                l.len++;
                return;
            }
        }
        Run r = new Run();
        r.lb = lb;
        r.len = 1L;
        r.pb = pb;
        out.add(r);
    }

    public List<Run> runs(Node nd) throws IOException {
        if ((nd.flags & 268435456) != 0) {
            throw new Io.Unsupported("الملف يستخدم inline-data (غير مدعوم)");
        }
        List<Run> runs = new ArrayList<>();
        if ((nd.flags & 524288) != 0) {
            walk(nd.iblock, 0, runs, 0);
        } else {
            mapBlocks(nd, runs);
        }
        runs.sort(new Comparator() { // from class: com.mimax.ai.engine.Ext4$$ExternalSyntheticLambda1
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Long.compare(((Ext4.Run) obj).lb, ((Ext4.Run) obj2).lb);
                return compare;
            }
        });
        return runs;
    }

    public Vsrc.Ext content(Node nd) throws IOException {
        List<Vsrc.Seg> segs = new ArrayList<>();
        Iterator<Run> it = runs(nd).iterator();
        while (it.hasNext()) {
            Run r = it.next();
            long v = r.lb * this.bs;
            long len = r.len * this.bs;
            if (v < nd.size) {
                if (r.zero) {
                    segs.add(new Vsrc.Seg(v, len, 0));
                } else {
                    if ((r.pb + r.len) * this.bs > this.src.size()) {
                        throw new Io.Corrupt("امتداد ملف خارج حدود الصورة (inode " + nd.ino + ") — الصورة تالفة أو مبتورة", true);
                    }
                    segs.add(new Vsrc.Seg(v, len, r.pb * this.bs));
                    it = it;
                }
            }
        }
        return new Vsrc.Ext(this.src, segs, nd.size);
    }

    public List<Entry> list(Node dir) throws IOException {
        if (!dir.isDir()) {
            throw new IOException("ليس مجلداً");
        }
        if (dir.size > 268435456) {
            throw new Io.Corrupt("حجم المجلد غير منطقي");
        }
        byte[] data = content(dir).read(0L, (int) dir.size);
        ByteBuffer b = ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
        List<Entry> out = new ArrayList<>();
        int o = 0;
        while (o + 8 <= data.length) {
            long ino = b.getInt(o) & 4294967295L;
            int rec = b.getShort(o + 4) & 65535;
            int nl = data[o + 6] & 255;
            if (rec < 8 || (rec & 3) != 0 || o + rec > data.length || nl + 8 > rec) {
                throw new Io.Corrupt("مدخلات المجلد (inode " + dir.ino + ") تالفة عند الإزاحة " + o);
            }
            if (ino != 0) {
                Entry e = new Entry();
                e.ino = ino;
                e.name = new String(data, o + 8, nl, StandardCharsets.UTF_8);
                e.ftype = data[o + 7] & 255;
                if (!e.name.equals(".") && !e.name.equals("..")) {
                    out.add(e);
                }
            }
            o += rec;
        }
        return out;
    }

    public String readLink(Node nd) throws IOException {
        return (nd.size >= 60 || (nd.flags & 524288) != 0) ? new String(content(nd).read(0L, (int) nd.size), StandardCharsets.UTF_8) : Io.cstr(nd.iblock, 0, (int) nd.size);
    }

    public Node root() throws IOException {
        Node r = inode(2L);
        if (!r.isDir()) {
            throw new Io.Corrupt("inode الجذر (2) ليس مجلداً");
        }
        return r;
    }

    public Node lookup(String path) throws IOException {
        Node cur = root();
        for (String part : path.split("/")) {
            if (!part.isEmpty()) {
                Node next = null;
                Iterator<Entry> it = list(cur).iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    Entry e = it.next();
                    if (e.name.equals(part)) {
                        next = inode(e.ino);
                        break;
                    }
                }
                if (next == null) {
                    throw new IOException("المسار غير موجود: " + path);
                }
                cur = next;
            }
        }
        return cur;
    }

    public Stats scan(Io.Cancel c) throws IOException {
        Stats s = new Stats();
        scanDir(root(), s, new HashSet(), c);
        return s;
    }

    void scanDir(Node d, Stats s, Set<Long> path, Io.Cancel c) throws IOException {
        if (!path.add(Long.valueOf(d.ino))) {
            throw new Io.Corrupt("حلقة في بنية المجلدات (inode " + d.ino + ")");
        }
        s.dirs++;
        for (Entry e : list(d)) {
            if (c != null) {
                c.check();
            }
            Node n = inode(e.ino);
            if (n.isDir()) {
                scanDir(n, s, path, c);
            } else if (n.isReg()) {
                s.files++;
                s.bytes += n.size;
            } else if (n.isLink()) {
                s.links++;
            } else {
                s.special++;
            }
        }
        path.remove(Long.valueOf(d.ino));
    }

    public Report extractAll(File dest, Io.Progress p, Io.Cancel c) throws IOException {
        Stats st = scan(c);
        dest.mkdirs();
        Io.checkSpace(dest, st.bytes);
        Report r = new Report();
        long[] done = {0};
        List<String> manifest = new ArrayList<>();
        extractDir(root(), dest, "", r, st.bytes, done, p, c, new HashSet(), manifest);
        if (!manifest.isEmpty()) {
            Files.write(new File(dest, "_symlinks.txt").toPath(), String.join("\n", manifest).getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
        }
        if (r.errors.isEmpty() && (r.files != st.files || r.bytes != st.bytes)) {
            r.errors.add("عدم تطابق الإجماليات: المتوقع " + st.files + " ملف/" + st.bytes + " بايت، الفعلي " + r.files + "/" + r.bytes);
        }
        return r;
    }

    public Report extractPath(String path, File dest, Io.Cancel c) throws IOException {
        Node n = lookup(path);
        Report r = new Report();
        dest.mkdirs();
        List<String> manifest = new ArrayList<>();
        if (n.isDir()) {
            extractDir(n, new File(dest, (path.equals("/") || path.isEmpty()) ? "root" : new File(path).getName()), "", r, 0L, new long[]{0}, null, c, new HashSet(), manifest);
            return r;
        }
        File f = new File(dest, new File(path).getName());
        RandomAccessFile raf = new RandomAccessFile(f, "rw");
        try {
            raf.setLength(0L);
            try {
                content(n).writeTo(raf, 0L, c, null);
                raf.setLength(n.size);
                raf.close();
                r.files = 1L;
                r.bytes = n.size;
                return r;
            } catch (Throwable th) {
                th = th;
                Throwable th2 = th;
                try {
                    raf.close();
                    throw th2;
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                    throw th2;
                }
            }
        } catch (Throwable th4) {
            th = th4;
        }
    }

    void extractDir(Node d, File out, String rel, Report r, final long total, long[] done, final Io.Progress p, Io.Cancel c, Set<Long> path, List<String> manifest) throws IOException {
        String relPath;
        String relPath2;
        if (!path.add(Long.valueOf(d.ino))) {
            throw new Io.Corrupt("حلقة في بنية المجلدات (inode " + d.ino + ")");
        }
        r.dirs++;
        out.mkdirs();
        for (Entry e : list(d)) {
            if (c != null) {
                c.check();
            }
            String nm = e.name;
            String relPath3 = rel + "/" + nm;
            try {
            } catch (Io.CancelledException ce) {
                throw ce;
            } catch (IOException e2) {
                ex = e2;
                relPath = relPath3;
            }
            if (nm.isEmpty() || nm.equals(".") || nm.equals("..") || nm.indexOf(47) >= 0 || nm.indexOf(0) >= 0) {
                relPath = relPath3;
                throw new IOException("اسم غير صالح");
            }
            File f = Io.safeChild(out, nm);
            Node n = inode(e.ino);
            if (n.isDir()) {
                relPath2 = relPath3;
                try {
                    extractDir(n, f, relPath3, r, total, done, p, c, path, manifest);
                } catch (Io.CancelledException ce2) {
                    throw ce2;
                } catch (IOException e3) {
                    ex = e3;
                    relPath = relPath2;
                    r.errors.add(relPath + ": " + ex.getMessage());
                }
            } else {
                relPath2 = relPath3;
                try {
                    if (n.isReg()) {
                        Vsrc.Ext ex = content(n);
                        RandomAccessFile raf = new RandomAccessFile(f, "rw");
                        try {
                            raf.setLength(0L);
                            final long base = done[0];
                            ex.writeTo(raf, 0L, c, new Io.Progress() { // from class: com.mimax.ai.engine.Ext4$$ExternalSyntheticLambda0
                                @Override // com.mimax.ai.engine.Io.Progress
                                public final void on(long j, long j2) {
                                    Ext4.lambda$extractDir$1(Io.Progress.this, base, total, j, j2);
                                }
                            });
                            raf.setLength(n.size);
                            raf.close();
                            if (f.length() != n.size) {
                                throw new IOException("حجم الملف الناتج " + f.length() + " ≠ " + n.size);
                            }
                            done[0] = done[0] + n.size;
                            r.files++;
                            r.bytes += n.size;
                            f.setLastModified(n.mtime * 1000);
                        } finally {
                        }
                    } else if (n.isLink()) {
                        String target = readLink(n);
                        try {
                            Files.createSymbolicLink(f.toPath(), Paths.get(target, new String[0]), new FileAttribute[0]);
                            r.links++;
                        } catch (Throwable th) {
                            relPath = relPath2;
                            try {
                            } catch (Io.CancelledException ce3) {
                                throw ce3;
                            } catch (IOException e4) {
                                ex = e4;
                                r.errors.add(relPath + ": " + ex.getMessage());
                            }
                            try {
                                manifest.add(relPath + " -> " + target);
                                r.symlinkManifest++;
                            } catch (Io.CancelledException ce4) {
                                throw ce4;
                            } catch (IOException e5) {
                                ex = e5;
                                r.errors.add(relPath + ": " + ex.getMessage());
                            }
                        }
                    } else {
                        r.special++;
                    }
                } catch (Io.CancelledException ce5) {
                    throw ce5;
                } catch (IOException e6) {
                    ex = e6;
                    relPath = relPath2;
                }
            }
        }
        path.remove(Long.valueOf(d.ino));
    }

    static /* synthetic */ void lambda$extractDir$1(Io.Progress p, long base, long total, long dn, long tt) {
        if (p != null) {
            p.on(base + dn, total);
        }
    }
}
