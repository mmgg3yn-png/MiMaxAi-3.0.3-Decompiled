package com.mimax.ai;

import android.app.Activity;
import android.app.ProgressDialog;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes4.dex */
public class LogoBinExtractorActivity extends Activity {
    private static final int HEADER_SIZE = 512;
    private static final int PART_MAGIC = 1485313672;
    private static final int PICK_INPUT = 9301;
    private static final int PICK_OUTPUT = 9302;
    private Button export;
    private ProgressDialog progress;
    private String report = "";
    private File resultZip;
    private TextView status;

    private static final class Part {
        int align;
        int dataOffset;
        int dataSize;
        int listEnd;
        String name;

        private Part() {
        }
    }

    private static final class Item {
        byte[] bytes;
        int height;
        String name;
        boolean png;
        int width;

        private Item() {
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Theme th = Theme.get(Store.theme());
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(1);
        page.setPadding(dp(16), dp(14), dp(16), dp(16));
        page.setBackgroundColor(th.base);
        TextView title = new TextView(this);
        title.setText("Logo.bin Extractor");
        title.setTextColor(th.tx);
        title.setTextSize(22.0f);
        page.addView(title);
        TextView description = new TextView(this);
        description.setText("استخراج صور MediaTek من logo.bin وحفظ الصور المعروفة بصيغة PNG، والبيانات ذات الأبعاد غير المعروفة بصيغة RGBA. الأداة للقراءة والاستخراج فقط ولا تفلّش أي شيء.");
        description.setTextColor(th.mut);
        description.setTextSize(14.0f);
        description.setPadding(0, dp(8), 0, dp(12));
        page.addView(description);
        Button choose = new Button(this);
        choose.setText("اختيار ملف logo.bin");
        choose.setAllCaps(false);
        page.addView(choose, new LinearLayout.LayoutParams(-1, dp(50)));
        choose.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.LogoBinExtractorActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LogoBinExtractorActivity.this.m254lambda$onCreate$0$commimaxaiLogoBinExtractorActivity(view);
            }
        });
        this.status = new TextView(this);
        this.status.setText("اختر ملف logo.bin للبدء.");
        this.status.setTextColor(th.tx);
        this.status.setTextSize(14.0f);
        this.status.setPadding(0, dp(14), 0, dp(14));
        page.addView(this.status, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.export = new Button(this);
        this.export.setText("حفظ ملف ZIP المستخرج");
        this.export.setAllCaps(false);
        this.export.setEnabled(false);
        page.addView(this.export, new LinearLayout.LayoutParams(-1, dp(50)));
        this.export.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.LogoBinExtractorActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LogoBinExtractorActivity.this.m255lambda$onCreate$1$commimaxaiLogoBinExtractorActivity(view);
            }
        });
        Button back = new Button(this);
        back.setText("رجوع");
        back.setAllCaps(false);
        page.addView(back, new LinearLayout.LayoutParams(-1, dp(44)));
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.LogoBinExtractorActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LogoBinExtractorActivity.this.m256lambda$onCreate$2$commimaxaiLogoBinExtractorActivity(view);
            }
        });
        setContentView(page);
        String inputPath = getIntent().getStringExtra("input_path");
        if (inputPath != null && !inputPath.trim().isEmpty()) {
            File input = new File(inputPath);
            if (!input.isFile() || !input.canRead()) {
                this.status.setText("تعذر فتح الملف المحدد من مدير الملفات.");
            } else {
                extract(Uri.fromFile(input));
            }
        }
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-LogoBinExtractorActivity, reason: not valid java name */
    /* synthetic */ void m254lambda$onCreate$0$commimaxaiLogoBinExtractorActivity(View v) {
        pickInput();
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-LogoBinExtractorActivity, reason: not valid java name */
    /* synthetic */ void m255lambda$onCreate$1$commimaxaiLogoBinExtractorActivity(View v) {
        saveZip();
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-LogoBinExtractorActivity, reason: not valid java name */
    /* synthetic */ void m256lambda$onCreate$2$commimaxaiLogoBinExtractorActivity(View v) {
        finish();
    }

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    private void pickInput() {
        Intent i = new Intent("android.intent.action.OPEN_DOCUMENT");
        i.setType("*/*");
        i.addCategory("android.intent.category.OPENABLE");
        startActivityForResult(i, PICK_INPUT);
    }

    private void saveZip() {
        if (this.resultZip == null || !this.resultZip.isFile()) {
            return;
        }
        Intent i = new Intent("android.intent.action.CREATE_DOCUMENT");
        i.addCategory("android.intent.category.OPENABLE");
        i.setType("application/zip");
        i.putExtra("android.intent.extra.TITLE", "logo_bin_extracted.zip");
        startActivityForResult(i, PICK_OUTPUT);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (result != -1 || data == null || data.getData() == null) {
            return;
        }
        if (request != PICK_INPUT) {
            if (request == PICK_OUTPUT) {
                copyZip(data.getData());
                return;
            }
            return;
        }
        extract(data.getData());
    }

    private void extract(final Uri uri) {
        this.progress = ProgressDialog.show(this, "Logo.bin", "جارٍ فحص الملف واستخراج الصور…", true, false);
        new Thread(new Runnable() { // from class: com.mimax.ai.LogoBinExtractorActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                LogoBinExtractorActivity.this.m253lambda$extract$5$commimaxaiLogoBinExtractorActivity(uri);
            }
        }).start();
    }

    /* renamed from: lambda$extract$5$com-mimax-ai-LogoBinExtractorActivity, reason: not valid java name */
    /* synthetic */ void m253lambda$extract$5$commimaxaiLogoBinExtractorActivity(Uri uri) {
        try {
            File work = new File(getExternalFilesDir(null), "logo_bin_extractor");
            if (!work.exists() && !work.mkdirs()) {
                throw new Exception("تعذر إنشاء مجلد العمل.");
            }
            File zip = new File(work, "logo_bin_extracted.zip");
            final ArrayList<Item> items = parseAndExtract(uri);
            StringBuilder log = new StringBuilder();
            int pngs = 0;
            int raw = 0;
            ZipOutputStream out = new ZipOutputStream(new FileOutputStream(zip));
            try {
                Iterator<Item> it = items.iterator();
                while (it.hasNext()) {
                    Item item = it.next();
                    out.putNextEntry(new ZipEntry(item.name));
                    out.write(item.bytes);
                    out.closeEntry();
                    if (item.png) {
                        pngs++;
                    } else {
                        raw++;
                    }
                    log.append(item.name).append("  •  ").append(item.bytes.length).append(" bytes\n");
                }
                out.putNextEntry(new ZipEntry("README_AR.txt"));
                out.write(("Mi_Max Ai - Logo.bin Extractor\nPNG files are decoded from BGRA32 where dimensions are known.\nRGBA files contain raw BGRA pixel bytes when dimensions are unknown.\nThis tool only extracts data; it does not flash or modify a device.\n\n" + ((Object) log)).getBytes("UTF-8"));
                out.closeEntry();
                out.close();
                this.resultZip = zip;
                final String finalText = "اكتمل الاستخراج.\nعدد الأجزاء: " + items.size() + "\nصور PNG: " + pngs + "\nملفات RGBA غير المعروفة الأبعاد: " + raw + "\n\nمحتويات الأرشيف:\n" + ((Object) log);
                runOnUiThread(new Runnable() { // from class: com.mimax.ai.LogoBinExtractorActivity$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        LogoBinExtractorActivity.this.m251lambda$extract$3$commimaxaiLogoBinExtractorActivity(finalText, items);
                    }
                });
            } finally {
            }
        } catch (Throwable e) {
            runOnUiThread(new Runnable() { // from class: com.mimax.ai.LogoBinExtractorActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    LogoBinExtractorActivity.this.m252lambda$extract$4$commimaxaiLogoBinExtractorActivity(e);
                }
            });
        }
    }

    /* renamed from: lambda$extract$3$com-mimax-ai-LogoBinExtractorActivity, reason: not valid java name */
    /* synthetic */ void m251lambda$extract$3$commimaxaiLogoBinExtractorActivity(String finalText, ArrayList items) {
        this.progress.dismiss();
        this.status.setText(finalText);
        this.export.setEnabled(true);
        Toast.makeText(this, "تم استخراج " + items.size() + " جزءاً", 1).show();
    }

    /* renamed from: lambda$extract$4$com-mimax-ai-LogoBinExtractorActivity, reason: not valid java name */
    /* synthetic */ void m252lambda$extract$4$commimaxaiLogoBinExtractorActivity(Throwable e) {
        if (this.progress != null) {
            this.progress.dismiss();
        }
        this.status.setText("فشل الاستخراج: " + (e.getMessage() == null ? e.toString() : e.getMessage()));
        this.export.setEnabled(false);
    }

    /* JADX WARN: Code restructure failed: missing block: B:114:0x01a1, code lost:
    
        r6 = r7;
     */
    /* JADX WARN: Code restructure failed: missing block: B:116:0x01a6, code lost:
    
        r0 = r6.toByteArray();
     */
    /* JADX WARN: Code restructure failed: missing block: B:119:0x01aa, code lost:
    
        r6.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:120:0x01ad, code lost:
    
        r0.close();
        r4 = new com.mimax.ai.LogoBinExtractorActivity.Item(null);
        r5 = dimensions(r0.length);
     */
    /* JADX WARN: Code restructure failed: missing block: B:121:0x01bb, code lost:
    
        if (r5 == null) goto L89;
     */
    /* JADX WARN: Code restructure failed: missing block: B:122:0x01bd, code lost:
    
        r21 = r9;
        r29 = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:123:0x01d5, code lost:
    
        if (r0.length != ((r5[0] * r5[1]) * 4)) goto L90;
     */
    /* JADX WARN: Code restructure failed: missing block: B:124:0x01d7, code lost:
    
        r4.name = java.lang.String.format(java.util.Locale.US, "%02d_%dx%d.png", java.lang.Integer.valueOf(r3), java.lang.Integer.valueOf(r5[0]), java.lang.Integer.valueOf(r5[1]));
        r4.bytes = toPng(r0, r5[0], r5[1]);
        r4.png = true;
        r4.width = r5[0];
        r4.height = r5[1];
     */
    /* JADX WARN: Code restructure failed: missing block: B:126:0x0230, code lost:
    
        r0.add(r4);
        r3 = r3 + 1;
        r4 = r16;
        r5 = r19;
        r9 = r21;
        r6 = r23;
        r18 = r28;
        r10 = r29;
     */
    /* JADX WARN: Code restructure failed: missing block: B:127:0x0214, code lost:
    
        r4.name = java.lang.String.format(java.util.Locale.US, "%02d_%dbytes.rgba", java.lang.Integer.valueOf(r3), java.lang.Integer.valueOf(r0.length));
        r4.bytes = r0;
        r4.png = false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:129:0x020e, code lost:
    
        r21 = r9;
        r29 = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:131:0x0245, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:132:0x0246, code lost:
    
        r4 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:133:0x0250, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:134:0x0251, code lost:
    
        r4 = r0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.util.ArrayList<com.mimax.ai.LogoBinExtractorActivity.Item> parseAndExtract(android.net.Uri r31) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 795
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.LogoBinExtractorActivity.parseAndExtract(android.net.Uri):java.util.ArrayList");
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x0100, code lost:
    
        if (r1.isEmpty() != false) goto L43;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0102, code lost:
    
        return r1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x010a, code lost:
    
        throw new java.lang.Exception("لم يتم العثور على أقسام MTK.");
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.util.ArrayList<com.mimax.ai.LogoBinExtractorActivity.Part> parseParts(byte[] r24) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 267
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mimax.ai.LogoBinExtractorActivity.parseParts(byte[]):java.util.ArrayList");
    }

    private int[] dimensions(int bytes) {
        Map<Integer, int[]> m = new HashMap<>();
        m.put(18432000, new int[]{1440, 3200});
        m.put(17971200, new int[]{1440, 3120});
        m.put(17510400, new int[]{1440, 3040});
        m.put(17049600, new int[]{1440, 2960});
        m.put(16588800, new int[]{1440, 2880});
        m.put(14745600, new int[]{1440, 2560});
        m.put(13234560, new int[]{1220, 2712});
        m.put(10886400, new int[]{1080, 2520});
        m.put(10627200, new int[]{1080, 2460});
        m.put(10402560, new int[]{1080, 2408});
        m.put(10368000, new int[]{1080, 2400});
        m.put(10108800, new int[]{1080, 2340});
        m.put(9936000, new int[]{1080, 2300});
        m.put(9849600, new int[]{1080, 2280});
        m.put(9331200, new int[]{1080, 2160});
        m.put(8294400, new int[]{1080, 1920});
        m.put(4608000, new int[]{720, 1600});
        m.put(4492800, new int[]{720, 1560});
        m.put(4377600, new int[]{720, 1520});
        m.put(4147200, new int[]{720, 1440});
        m.put(3686400, new int[]{720, 1280});
        m.put(249200, new int[]{ByteCode.GETSTATIC, 350});
        m.put(49444, new int[]{263, 47});
        m.put(36864, new int[]{72, 128});
        m.put(15984, new int[]{54, 74});
        m.put(14592, new int[]{57, 64});
        m.put(11520, new int[]{45, 64});
        m.put(7056, new int[]{42, 42});
        m.put(2104, new int[]{263, 2});
        return m.get(Integer.valueOf(bytes));
    }

    private byte[] toPng(byte[] bgra, int width, int height) throws Exception {
        int pixels = width * height;
        int[] argb = new int[pixels];
        int i = 0;
        int p = 0;
        while (i < pixels) {
            int b = bgra[p] & 255;
            int g = bgra[p + 1] & 255;
            int r = bgra[p + 2] & 255;
            int a = bgra[p + 3] & 255;
            argb[i] = (a << 24) | (r << 16) | (g << 8) | b;
            i++;
            p += 4;
        }
        Bitmap bitmap = Bitmap.createBitmap(argb, width, height, Bitmap.Config.ARGB_8888);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        if (!bitmap.compress(Bitmap.CompressFormat.PNG, 100, out)) {
            throw new Exception("تعذر إنشاء PNG.");
        }
        bitmap.recycle();
        return out.toByteArray();
    }

    private void copyZip(Uri destination) {
        try {
            InputStream in = new FileInputStream(this.resultZip);
            try {
                OutputStream out = getContentResolver().openOutputStream(destination);
                try {
                    if (out == null) {
                        throw new Exception("تعذر فتح وجهة الحفظ.");
                    }
                    byte[] b = new byte[16384];
                    while (true) {
                        int n = in.read(b);
                        if (n == -1) {
                            break;
                        } else {
                            out.write(b, 0, n);
                        }
                    }
                    Toast.makeText(this, "تم حفظ أرشيف الصور.", 1).show();
                    if (out != null) {
                        out.close();
                    }
                    in.close();
                } finally {
                }
            } finally {
            }
        } catch (Exception e) {
            Toast.makeText(this, "فشل الحفظ: " + e.getMessage(), 1).show();
        }
    }
}
