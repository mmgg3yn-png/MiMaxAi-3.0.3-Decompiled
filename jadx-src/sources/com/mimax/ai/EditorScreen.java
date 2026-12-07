package com.mimax.ai;

import android.content.DialogInterface;
import android.graphics.Typeface;
import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.mimax.ai.EditorScreen;
import com.mimax.ai.MainActivity;
import com.mimax.ai.engine.Io;
import java.nio.charset.Charset;

/* loaded from: classes4.dex */
class EditorScreen {
    static final String[] CS = {"UTF-8", "windows-1256", "ISO-8859-1", "UTF-16LE"};
    static final int MAX = 2097152;

    interface Saver {
        void save(byte[] bArr) throws Exception;
    }

    EditorScreen() {
    }

    static void open(final MainActivity a, final String title, final byte[] data, final boolean editable, final Saver saver) {
        if (data.length > MAX) {
            a.showError("الملف كبير (" + Io.human(data.length) + ") للتحرير النصي. الحد 2MB.");
            return;
        }
        boolean bin = false;
        int i = 0;
        while (true) {
            if (i >= Math.min(data.length, 8000)) {
                break;
            }
            if (data[i] == 0) {
                bin = true;
                break;
            }
            i++;
        }
        if (bin) {
            a.confirm("الملف يبدو ثنائياً وليس نصاً عادياً. فتحه كنص قد يعرض رموزاً غريبة، وحفظه قد يفسده. المتابعة؟", new Runnable() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    r0.openScreen(r1, new Runnable() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda7
                        @Override // java.lang.Runnable
                        public final void run() {
                            EditorScreen.build(MainActivity.this, r2, r3, r4, r5);
                        }
                    });
                }
            });
        } else {
            a.openScreen(title, new Runnable() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    EditorScreen.build(MainActivity.this, title, data, editable, saver);
                }
            });
        }
    }

    static String decode(byte[] d, String cs) {
        try {
            return new String(d, Charset.forName(cs));
        } catch (Exception e) {
            return new String(d);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void build(final MainActivity a, String title, final byte[] data, boolean editable, final Saver saver) {
        a.header(title, true, false);
        a.content.removeAllViews();
        LinearLayout linearLayout = new LinearLayout(a);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(a.dp(10), a.dp(8), a.dp(10), a.dp(8));
        final String[] cs = {"UTF-8"};
        final EditText ed = new EditText(a);
        ed.setTypeface(Typeface.MONOSPACE);
        ed.setTag(R.id.mm_font, Boolean.TRUE);
        ed.setTextSize(13.0f);
        ed.setTextColor(a.TX);
        ed.setGravity(51);
        ed.setTextDirection(1);
        ed.setInputType(655361);
        ed.setBackground(a.rr(a.SF, 14, a.LN));
        ed.setPadding(a.dp(10), a.dp(8), a.dp(10), a.dp(8));
        ed.setText(decode(data, cs[0]));
        if (!editable) {
            ed.setKeyListener(null);
            ed.setTextIsSelectable(true);
        }
        LinearLayout tool = new LinearLayout(a);
        tool.setGravity(16);
        final EditText q = new EditText(a);
        q.setHint("بحث");
        q.setHintTextColor(a.MUT);
        q.setTextColor(a.TX);
        q.setSingleLine(true);
        q.setTextSize(13.0f);
        q.setBackground(a.rr(a.SF, 14, a.LN));
        q.setPadding(a.dp(10), a.dp(6), a.dp(10), a.dp(6));
        tool.addView(q, new LinearLayout.LayoutParams(0, a.dp(40), 1.0f));
        tool.addView(a.small("التالي", new View.OnClickListener() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                EditorScreen.lambda$build$3(ed, q, a, view);
            }
        }), new LinearLayout.LayoutParams(-2, a.dp(40)));
        tool.addView(a.small("الترميز", new View.OnClickListener() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                r0.gb().setTitle("ترميز النص").setItems(EditorScreen.CS, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda8
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        EditorScreen.lambda$build$4(r1, r2, r3, r4, dialogInterface, i);
                    }
                }).show();
            }
        }), new LinearLayout.LayoutParams(-2, a.dp(40)));
        if (editable && saver != null) {
            tool.addView(a.small("حفظ", new View.OnClickListener() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    EditorScreen.lambda$build$8(ed, cs, a, saver, view);
                }
            }), new LinearLayout.LayoutParams(-2, a.dp(40)));
        }
        linearLayout.addView(tool, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout.LayoutParams ep = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        ep.topMargin = a.dp(8);
        linearLayout.addView(ed, ep);
        a.content.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
    }

    static /* synthetic */ void lambda$build$3(EditText ed, EditText q, MainActivity a, View v) {
        String t = ed.getText().toString();
        String s = q.getText().toString();
        if (s.isEmpty()) {
            return;
        }
        int i = t.indexOf(s, ed.getSelectionEnd());
        if (i < 0) {
            i = t.indexOf(s);
        }
        if (i < 0) {
            a.toast("لا توجد نتائج");
        } else {
            ed.requestFocus();
            ed.setSelection(i, s.length() + i);
        }
    }

    static /* synthetic */ void lambda$build$4(String[] cs, EditText ed, byte[] data, MainActivity a, DialogInterface d0, int w) {
        cs[0] = CS[w];
        ed.setText(decode(data, cs[0]));
        a.toast("إعادة قراءة الأصل بترميز " + cs[0] + " (تُفقد التعديلات غير المحفوظة)");
    }

    static /* synthetic */ void lambda$build$8(EditText ed, String[] cs, final MainActivity a, final Saver saver, View v) {
        final byte[] out = ed.getText().toString().getBytes(Charset.forName(cs[0]));
        a.runBg("جارٍ الحفظ…", null, new MainActivity.Job() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda5
            @Override // com.mimax.ai.MainActivity.Job
            public final void run() {
                EditorScreen.Saver.this.save(out);
            }
        }, new Runnable() { // from class: com.mimax.ai.EditorScreen$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.toast("تم الحفظ");
            }
        });
    }
}
