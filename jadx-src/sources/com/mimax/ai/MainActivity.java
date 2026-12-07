package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DownloadManager;
import android.appwidget.AppWidgetManager;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioRecord;
import android.media.ExifInterface;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.speech.tts.TextToSpeech;
import android.text.Editable;
import android.text.SpannableString;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.style.ForegroundColorSpan;
import android.util.Base64;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.animation.OvershootInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import com.android.apksig.internal.apk.ApkSigningBlockUtils;
import com.mimax.ai.Api;
import com.mimax.ai.MainActivity;
import com.mimax.ai.Models;
import com.mimax.ai.Store;
import com.mimax.ai.engine.Io;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.net.URL;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes4.dex */
public class MainActivity extends Activity {
    static final String DEFAULT_PROMPT = "أنت Mi_Max Ai، مساعد ذكي ودود وعملي. أجب بلغة المستخدم (والعربية افتراضياً) بوضوح وإيجاز، وقدّم خطوات عملية عند الحاجة. عند كتابة كود ضعه داخل كتل كود. إن لم تكن متأكداً من معلومة فقل ذلك بصراحة.";
    static final int REQ_AUD = 2;
    static final int REQ_IMG = 1;
    static final int REQ_STO = 3;
    int AC;
    int BG;
    int ER;
    int LN;
    int MUT;
    int SF;
    int SF2;
    int TX;
    Typeface appFont;
    String attAud;
    int attDur;
    String attImg;
    TextView attInfo;
    Bitmap attThumb;
    Button backBtn;
    Backdrop backdrop;
    boolean busy;
    FrameLayout content;
    Store.Chat cur;
    boolean dark;
    EditText fAudio;
    EditText fModel;
    FileScreen files;
    EditText input;
    ApkInstaller installer;
    TextView lastTv;
    View lens;
    MediaUi media;
    Button micBtn;
    LinearLayout msgBox;
    ScrollView msgScroll;
    FrameLayout navFrame;
    LinearLayout navRow;
    Button newBtn;
    int oBubA;
    int oBubU;
    int oGlass;
    int oNav;
    int oTop;
    String pendingSpeak;
    Rec rec;
    Runnable recTick;
    Button sendBtn;
    int style;
    Theme th;
    TextView title;
    TextToSpeech tts;
    static boolean toSettings = false;
    static boolean reopenLook = false;
    static boolean reopenDev = false;
    static boolean extensionThemeChanged = false;
    static final LinkedHashMap<String, Integer> pend = new LinkedHashMap<>();
    static int devTaps = 0;
    static long devTapT = 0;
    static final String[][] FONTS = {new String[]{"الافتراضي", ""}, new String[]{"Sans Serif", "sans-serif"}, new String[]{"Serif", "serif"}, new String[]{"Monospace", "monospace"}, new String[]{"Casual", "casual"}, new String[]{"Condensed", "sans-serif-condensed"}, new String[]{"Light", "sans-serif-light"}, new String[]{"Medium", "sans-serif-medium"}};
    int ON = -1;
    int curNav = 0;
    boolean lensReady = false;
    final ArrayDeque<Scr> screens = new ArrayDeque<>();
    final Handler ui = new Handler(Looper.getMainLooper());
    Button[] navBtns = new Button[5];
    String tab = "chat";
    String sub = null;
    ArrayList<Store.Chat> chats = new ArrayList<>();
    ArrayList<String> mem = new ArrayList<>();
    String prompt = "";
    boolean[] cancel = {false};
    String draft = "";
    boolean fetchingModels = false;

    interface IntCb {
        void on(int i);
    }

    interface Job {
        void run() throws Exception;
    }

    interface PJob {
        void run(Io.Progress progress) throws Exception;
    }

    interface Txt {
        void on(String str);
    }

    static class Scr {
        final Runnable build;
        final String title;

        Scr(String t, Runnable b) {
            this.title = t;
            this.build = b;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void openScreen(String title, Runnable build) {
        this.screens.push(new Scr(title, build));
        build.run();
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context base) {
        Store.init(base);
        int pct = 100;
        try {
            pct = Integer.parseInt(Store.get("fontScale", "100"));
        } catch (Exception e) {
        }
        if (pct != 100) {
            Configuration c = new Configuration(base.getResources().getConfiguration());
            c.fontScale = (c.fontScale * pct) / 100.0f;
            base = base.createConfigurationContext(c);
        }
        super.attachBaseContext(base);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle b) {
        Store.init(this);
        new ExtensionEngine(this).applyEnabledThemes();
        this.th = Theme.get(Store.theme());
        if (Store.flag("ccOn", false)) {
            this.th = Theme.custom(this.th);
        }
        this.dark = this.th.dark;
        this.style = Store.style();
        loadFont();
        setTheme(this.dark ? android.R.style.Theme.DeviceDefault.NoActionBar : android.R.style.Theme.DeviceDefault.Light.NoActionBar);
        super.onCreate(b);
        colors();
        reload();
        this.media = new MediaUi(this);
        this.files = new FileScreen(this);
        this.installer = new ApkInstaller(this);
        this.installer.register();
        buildRoot();
        if (toSettings) {
            toSettings = false;
            showSettings();
            if (reopenLook) {
                reopenLook = false;
                openSub("look");
            }
            if (reopenDev) {
                reopenDev = false;
                openSub("devopts");
            }
        } else {
            showChat();
        }
        if (getIntent() != null && getIntent().getBooleanExtra("ask_widget", false)) {
            if (this.input != null) {
                this.input.setHint("اكتب سؤالك للذكاء الاصطناعي...");
                this.input.requestFocus();
                this.ui.postDelayed(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda57
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.this.m276lambda$onCreate$0$commimaxaiMainActivity();
                    }
                }, 350L);
            }
            getIntent().removeExtra("ask_widget");
        }
    }

    /* renamed from: lambda$onCreate$0$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m276lambda$onCreate$0$commimaxaiMainActivity() {
        try {
            ((InputMethodManager) getSystemService("input_method")).showSoftInput(this.input, 1);
        } catch (Exception e) {
        }
    }

    private void refreshHomeWidgets() {
        try {
            AppWidgetManager manager = AppWidgetManager.getInstance(this);
            ComponentName search = new ComponentName(this, (Class<?>) SearchWidgetProvider.class);
            ComponentName ask = new ComponentName(this, (Class<?>) AskAiWidgetProvider.class);
            int[] searchIds = manager.getAppWidgetIds(search);
            int[] askIds = manager.getAppWidgetIds(ask);
            Intent si = new Intent(this, (Class<?>) SearchWidgetProvider.class);
            si.setAction("android.appwidget.action.APPWIDGET_UPDATE");
            si.putExtra("appWidgetIds", searchIds);
            sendBroadcast(si);
            Intent ai = new Intent(this, (Class<?>) AskAiWidgetProvider.class);
            ai.setAction("android.appwidget.action.APPWIDGET_UPDATE");
            ai.putExtra("appWidgetIds", askIds);
            sendBroadcast(ai);
        } catch (Exception e) {
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        if (this.tts != null) {
            this.tts.shutdown();
        }
        if (this.media != null) {
            this.media.release();
        }
        if (this.installer != null) {
            this.installer.unregister();
        }
        if (this.rec != null) {
            try {
                this.rec.stop();
            } catch (Exception e) {
            }
        }
    }

    void colors() {
        this.BG = this.th.base;
        this.TX = this.th.tx;
        this.MUT = this.th.mut;
        this.AC = this.th.ac;
        this.ER = this.th.er;
        if (this.style == 1) {
            this.SF = this.th.dark ? 536870911 : -1711276033;
            this.SF2 = this.th.dark ? 872415231 : -855638017;
            this.LN = this.th.dark ? 1442840575 : -1;
        } else if (this.style == 2) {
            int base = this.th.base;
            int acc = this.th.ac;
            int tx = this.th.tx;
            int mu = this.th.mut;
            if (Build.VERSION.SDK_INT >= 31 && Store.flag("dynamic", true)) {
                try {
                    acc = getColor(this.th.dark ? android.R.color.system_accent1_200 : android.R.color.system_accent1_600);
                    boolean z = this.th.dark;
                    int i = android.R.color.system_neutral1_900;
                    base = getColor(z ? 17170472 : android.R.color.system_neutral1_10);
                    if (this.th.dark) {
                        i = android.R.color.system_neutral1_100;
                    }
                    tx = getColor(i);
                    mu = getColor(this.th.dark ? android.R.color.system_neutral2_300 : android.R.color.system_neutral2_700);
                } catch (Throwable th) {
                }
            }
            this.BG = base;
            this.AC = acc;
            this.TX = tx;
            this.MUT = mu;
            this.SF = Theme.mix(base, acc, this.th.dark ? 0.1f : 0.07f);
            this.SF2 = Theme.mix(base, acc, this.th.dark ? 0.2f : 0.16f);
            this.LN = 0;
        } else {
            this.SF = this.th.surface;
            this.SF2 = this.th.surface2;
            this.LN = this.th.line;
        }
        this.ON = Theme.lum(this.AC) > 0.58f ? -15723750 : -1;
        this.oBubU = 0;
        this.oBubA = 0;
        this.oTop = 0;
        this.oNav = 0;
        this.oGlass = 0;
        if (Store.flag("ccOn", false)) {
            this.oBubU = Store.cc("bubU", 0);
            this.oBubA = Store.cc("bubA", 0);
            this.oTop = Store.cc("top", 0);
            this.oNav = Store.cc("nav", 0);
            this.oGlass = Store.cc("glass", 0);
            if (this.style == 1 && this.oGlass != 0) {
                this.SF = this.oGlass;
                this.SF2 = (Math.min(ByteCode.IMPDEP2, ((this.oGlass >>> 24) * 8) / 5) << 24) | (this.oGlass & 16777215);
            }
        }
    }

    void loadFont() {
        this.appFont = null;
        String f = Store.get("fontFam", "");
        try {
            if (f.startsWith("file:")) {
                this.appFont = Typeface.createFromFile(f.substring(5));
            } else if (!f.isEmpty()) {
                this.appFont = Typeface.create(f, 0);
            }
        } catch (Exception e) {
            this.appFont = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: applyFonts, reason: merged with bridge method [inline-methods] */
    public void m261lambda$buildRoot$16$commimaxaiMainActivity(View v) {
        if (this.appFont == null || v == null) {
            return;
        }
        if (v instanceof TextView) {
            TextView t = (TextView) v;
            if (t.getTag(R.id.mm_font) == null) {
                Typeface cur = t.getTypeface();
                t.setTypeface(Typeface.create(this.appFont, cur != null ? cur.getStyle() : 0));
                t.setTag(R.id.mm_font, Boolean.TRUE);
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                m261lambda$buildRoot$16$commimaxaiMainActivity(g.getChildAt(i));
            }
        }
    }

    void reload() {
        this.chats = Store.loadChats();
        this.mem = Store.loadMem();
        this.prompt = Store.prompt();
        this.cur = null;
    }

    int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    Drawable rr(int fill, int r, int stroke) {
        float d = getResources().getDisplayMetrics().density;
        boolean acc = fill == this.AC || fill == this.ER;
        if (this.style == 1) {
            return new Glass(dp(r), fill, acc, this.th.dark, d);
        }
        GradientDrawable g = new GradientDrawable();
        g.setColor(fill);
        if (this.style == 2) {
            g.setCornerRadius(dp(acc ? 100 : Math.min(r + 8, 28)));
        } else {
            g.setCornerRadius(dp(r));
            if (stroke != 0) {
                g.setStroke(dp(1), stroke);
            }
        }
        return g;
    }

    int dialogBg() {
        return Theme.mix(this.BG, -1, this.th.dark ? 0.12f : 0.0f);
    }

    class GB {
        final AlertDialog.Builder b;

        GB(Context c) {
            this.b = new AlertDialog.Builder(c);
        }

        GB setMessage(CharSequence m) {
            this.b.setMessage(m);
            return this;
        }

        GB setTitle(CharSequence t) {
            this.b.setTitle(t);
            return this;
        }

        GB setView(View v) {
            this.b.setView(v);
            return this;
        }

        GB setCancelable(boolean c) {
            this.b.setCancelable(c);
            return this;
        }

        GB setItems(CharSequence[] i, DialogInterface.OnClickListener l) {
            this.b.setItems(i, l);
            return this;
        }

        GB setPositiveButton(CharSequence t, DialogInterface.OnClickListener l) {
            this.b.setPositiveButton(t, l);
            return this;
        }

        GB setNegativeButton(CharSequence t, DialogInterface.OnClickListener l) {
            this.b.setNegativeButton(t, l);
            return this;
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public AlertDialog show() {
            Drawable rr;
            AlertDialog d = this.b.create();
            d.show();
            MainActivity.this.m261lambda$buildRoot$16$commimaxaiMainActivity(d.getWindow().getDecorView());
            if (d.getWindow() != null) {
                Window window = d.getWindow();
                if (MainActivity.this.style == 1) {
                    rr = new Glass(MainActivity.this.dp(26), MainActivity.this.dialogBg(), false, MainActivity.this.th.dark, MainActivity.this.getResources().getDisplayMetrics().density);
                } else {
                    rr = MainActivity.this.rr(MainActivity.this.SF2, 22, MainActivity.this.LN);
                }
                window.setBackgroundDrawable(rr);
            }
            return d;
        }
    }

    TextView tv(String t, int color, float sp) {
        TextView v = new TextView(this);
        v.setText(t);
        v.setTextColor(color);
        v.setTextSize(sp);
        return v;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void toast(String s) {
        Toast.makeText(this, s, 0).show();
    }

    Button flat(String t, View.OnClickListener l) {
        Button b = new Button(this);
        b.setText(t);
        b.setAllCaps(false);
        b.setTextColor(this.TX);
        b.setTextSize(20.0f);
        b.setBackgroundColor(0);
        b.setStateListAnimator(null);
        b.setMinWidth(0);
        b.setMinimumWidth(dp(48));
        b.setOnClickListener(l);
        return b;
    }

    Button btn(String t, int bg, int fg, View.OnClickListener l) {
        Button b = new Button(this);
        b.setText(t);
        b.setAllCaps(false);
        b.setTextColor(fg);
        b.setTextSize(15.0f);
        b.setBackground(rr(bg, 12, 0));
        b.setStateListAnimator(null);
        b.setOnClickListener(l);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, dp(48));
        p.topMargin = dp(8);
        b.setLayoutParams(p);
        return b;
    }

    TextView note(String t) {
        TextView v = tv(t, this.MUT, 13.0f);
        v.setLineSpacing(0.0f, 1.3f);
        v.setPadding(dp(4), dp(4), dp(4), dp(8));
        return v;
    }

    TextView box(String t) {
        TextView v = tv(t, this.TX, 13.5f);
        v.setLineSpacing(0.0f, 1.3f);
        v.setPadding(dp(12), dp(12), dp(12), dp(12));
        v.setBackground(rr((this.AC & 16777215) | 939524096, 14, this.AC));
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
        p.bottomMargin = dp(10);
        v.setLayoutParams(p);
        return v;
    }

    View row(String badge, String t, String s, View.OnClickListener l) {
        LinearLayout r = new LinearLayout(this);
        r.setOrientation(0);
        r.setGravity(16);
        r.setPadding(dp(12), dp(12), dp(12), dp(12));
        r.setBackground(rr(this.SF, 12, this.LN));
        TextView b = tv(badge, this.AC, 12.0f);
        b.setTypeface(Typeface.DEFAULT_BOLD);
        b.setGravity(17);
        b.setBackground(rr(this.SF2, 10, 0));
        r.addView(b, new LinearLayout.LayoutParams(dp(42), dp(42)));
        LinearLayout m = new LinearLayout(this);
        m.setOrientation(1);
        TextView tt = tv(t, this.TX, 15.0f);
        tt.setTypeface(Typeface.DEFAULT_BOLD);
        m.addView(tt);
        if (s != null && !s.isEmpty()) {
            m.addView(tv(s, this.MUT, 12.5f));
        }
        LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        mp.setMarginStart(dp(12));
        r.addView(m, mp);
        if (l != null) {
            r.setOnClickListener(l);
        }
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(-1, -2);
        rp.bottomMargin = dp(8);
        r.setLayoutParams(rp);
        return r;
    }

    TextWatcher watcher(final Txt t) {
        return new TextWatcher() { // from class: com.mimax.ai.MainActivity.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence s, int a, int b, int c) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence s, int a, int b, int c) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable e) {
                t.on(e.toString());
            }
        };
    }

    EditText field(LinearLayout p, String label, String val, boolean pwd, boolean ltr) {
        TextView l = tv(label, this.MUT, 13.0f);
        l.setPadding(0, dp(8), 0, dp(4));
        p.addView(l);
        EditText e = new EditText(this);
        e.setText(val);
        e.setTextColor(this.TX);
        e.setHintTextColor(this.MUT);
        e.setBackground(rr(this.SF, 10, this.LN));
        e.setPadding(dp(12), dp(10), dp(12), dp(10));
        e.setInputType(pwd ? 129 : 1);
        if (ltr) {
            e.setTextDirection(3);
            e.setGravity(19);
        }
        p.addView(e, new LinearLayout.LayoutParams(-1, -2));
        return e;
    }

    View toggle(String t, boolean v, final String key) {
        LinearLayout r = new LinearLayout(this);
        r.setGravity(16);
        r.setPadding(dp(12), dp(8), dp(12), dp(8));
        r.setBackground(rr(this.SF, 12, this.LN));
        TextView l = tv(t, this.TX, 14.0f);
        r.addView(l, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Switch sw = new Switch(this);
        sw.setChecked(v);
        int[][] sts = {new int[]{android.R.attr.state_checked}, new int[0]};
        sw.setThumbTintList(new ColorStateList(sts, new int[]{-1, -1644826}));
        sw.setTrackTintList(new ColorStateList(sts, new int[]{this.AC, 1720223880}));
        sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda95
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                Store.setFlag(key, z);
            }
        });
        r.addView(sw);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
        p.bottomMargin = dp(8);
        r.setLayoutParams(p);
        return r;
    }

    GB gb() {
        return new GB(this);
    }

    void showError(String m) {
        gb().setMessage(m).setPositiveButton("حسناً", null).show();
    }

    void runBg(String msg, final Io.Cancel cancel, final Job job, final Runnable ok) {
        LinearLayout box = new LinearLayout(this);
        box.setGravity(16);
        box.setPadding(dp(22), dp(18), dp(22), dp(10));
        ProgressBar pb = new ProgressBar(this);
        box.addView(pb, new LinearLayout.LayoutParams(dp(36), dp(36)));
        TextView t = tv(msg, this.TX, 14.0f);
        t.setPadding(dp(16), 0, 0, 0);
        box.addView(t, new LinearLayout.LayoutParams(0, -2, 1.0f));
        GB b = gb().setView(box).setCancelable(false);
        if (cancel != null) {
            b.setNegativeButton("إلغاء", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda16
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    Io.Cancel.this.cancelled = true;
                }
            });
        }
        final AlertDialog dlg = b.show();
        new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m315lambda$runBg$4$commimaxaiMainActivity(job, dlg, ok);
            }
        }).start();
    }

    /* renamed from: lambda$runBg$4$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m315lambda$runBg$4$commimaxaiMainActivity(Job job, final AlertDialog dlg, final Runnable ok) {
        String err = null;
        try {
            job.run();
        } catch (Io.CancelledException e) {
            err = "تم إلغاء العملية";
        } catch (Throwable e2) {
            err = e2.getMessage() == null ? e2.toString() : e2.getMessage();
        }
        final String fe = err;
        this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda54
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m314lambda$runBg$3$commimaxaiMainActivity(dlg, fe, ok);
            }
        });
    }

    /* renamed from: lambda$runBg$3$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m314lambda$runBg$3$commimaxaiMainActivity(AlertDialog dlg, String fe, Runnable ok) {
        try {
            dlg.dismiss();
        } catch (Exception e) {
        }
        if (fe != null) {
            showError(fe);
        } else if (ok != null) {
            ok.run();
        }
    }

    void runBgP(final String msg, final Io.Cancel cancel, final PJob job, final Runnable ok) {
        LinearLayout box = new LinearLayout(this);
        box.setGravity(16);
        box.setPadding(dp(22), dp(18), dp(22), dp(10));
        ProgressBar pb = new ProgressBar(this);
        box.addView(pb, new LinearLayout.LayoutParams(dp(36), dp(36)));
        final TextView t = tv(msg, this.TX, 14.0f);
        t.setPadding(dp(16), 0, 0, 0);
        box.addView(t, new LinearLayout.LayoutParams(0, -2, 1.0f));
        GB b = gb().setView(box).setCancelable(false);
        if (cancel != null) {
            b.setNegativeButton("إلغاء", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda13
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    Io.Cancel.this.cancelled = true;
                }
            });
        }
        final AlertDialog dlg = b.show();
        final long[] last = {0};
        new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m318lambda$runBgP$9$commimaxaiMainActivity(job, last, t, msg, dlg, ok);
            }
        }).start();
    }

    /* renamed from: lambda$runBgP$9$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m318lambda$runBgP$9$commimaxaiMainActivity(PJob job, final long[] last, final TextView t, final String msg, final AlertDialog dlg, final Runnable ok) {
        String err = null;
        try {
            job.run(new Io.Progress() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda71
                @Override // com.mimax.ai.engine.Io.Progress
                public final void on(long j, long j2) {
                    MainActivity.this.m316lambda$runBgP$7$commimaxaiMainActivity(last, t, msg, j, j2);
                }
            });
        } catch (Io.CancelledException e) {
            err = "تم إلغاء العملية (لم يُترك أي ناتج ناقص)";
        } catch (Throwable e2) {
            err = e2.getMessage() == null ? e2.toString() : e2.getMessage();
        }
        final String fe = err;
        this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda73
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m317lambda$runBgP$8$commimaxaiMainActivity(dlg, fe, ok);
            }
        });
    }

    /* renamed from: lambda$runBgP$7$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m316lambda$runBgP$7$commimaxaiMainActivity(long[] last, final TextView t, final String msg, long d, long tot) {
        long now = System.currentTimeMillis();
        if (now - last[0] < 300) {
            return;
        }
        last[0] = now;
        final int pct = tot > 0 ? (int) Math.min(100L, (d * 100) / tot) : -1;
        this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda58
            @Override // java.lang.Runnable
            public final void run() {
                t.setText(pct >= 0 ? r2 + " — " + pct + "%" : msg);
            }
        });
    }

    /* renamed from: lambda$runBgP$8$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m317lambda$runBgP$8$commimaxaiMainActivity(AlertDialog dlg, String fe, Runnable ok) {
        try {
            dlg.dismiss();
        } catch (Exception e) {
        }
        if (fe != null) {
            showError(fe);
        } else if (ok != null) {
            ok.run();
        }
    }

    void input(String title, String initial, final Txt cb) {
        final EditText e = new EditText(this);
        e.setText(initial);
        e.setTextColor(this.TX);
        e.setBackground(rr(this.SF, 12, this.LN));
        e.setPadding(dp(12), dp(8), dp(12), dp(8));
        LinearLayout w = new LinearLayout(this);
        w.setPadding(dp(20), dp(8), dp(20), 0);
        w.addView(e, new LinearLayout.LayoutParams(-1, -2));
        gb().setTitle(title).setView(w).setPositiveButton("موافق", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.Txt.this.on(e.getText().toString());
            }
        }).setNegativeButton("إلغاء", null).show();
    }

    Button small(String t, View.OnClickListener l) {
        Button b = new Button(this);
        b.setText(t);
        b.setAllCaps(false);
        b.setTextSize(13.0f);
        b.setTextColor(this.TX);
        b.setMinWidth(0);
        b.setMinimumWidth(0);
        b.setStateListAnimator(null);
        b.setBackground(rr(this.SF2, 14, this.LN));
        b.setOnClickListener(l);
        return b;
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        refreshHomeWidgets();
        if (extensionThemeChanged) {
            extensionThemeChanged = false;
            recreate();
        } else if (this.tab.equals("files") && this.files != null && this.files.pendingPermission) {
            this.files.pendingPermission = false;
            showFiles();
        }
    }

    View toggleCb(String t, boolean v, CompoundButton.OnCheckedChangeListener l) {
        LinearLayout r = new LinearLayout(this);
        r.setGravity(16);
        r.setPadding(dp(12), dp(8), dp(12), dp(8));
        r.setBackground(rr(this.SF, 12, this.LN));
        r.addView(tv(t, this.TX, 14.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        Switch sw = new Switch(this);
        sw.setChecked(v);
        int[][] sts = {new int[]{android.R.attr.state_checked}, new int[0]};
        sw.setThumbTintList(new ColorStateList(sts, new int[]{-1, -1644826}));
        sw.setTrackTintList(new ColorStateList(sts, new int[]{this.AC, 1720223880}));
        sw.setOnCheckedChangeListener(l);
        r.addView(sw);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
        p.bottomMargin = dp(8);
        r.setLayoutParams(p);
        return r;
    }

    void confirm(String msg, final Runnable yes) {
        new GB(this).setMessage(msg).setPositiveButton("تأكيد", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda31
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                yes.run();
            }
        }).setNegativeButton("إلغاء", null).show();
    }

    LinearLayout page() {
        LinearLayout p = new LinearLayout(this);
        p.setOrientation(1);
        p.setPadding(dp(12), dp(12), dp(12), dp(24));
        return p;
    }

    void setPage(LinearLayout p) {
        this.content.removeAllViews();
        ScrollView sv = new ScrollView(this);
        sv.addView(p);
        this.content.addView(sv, new FrameLayout.LayoutParams(-1, -1));
        m261lambda$buildRoot$16$commimaxaiMainActivity(p);
    }

    void header(String t, boolean back, boolean showNew) {
        this.title.setText(t);
        this.backBtn.setVisibility(back ? 0 : 8);
        this.newBtn.setVisibility(showNew ? 0 : 4);
    }

    void selNav(final int idx) {
        this.curNav = idx;
        int i = 0;
        while (i < this.navBtns.length) {
            this.navBtns[i].setTextColor(i == idx ? this.AC : this.MUT);
            this.navBtns[i].setTypeface(i == idx ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
            Button button = this.navBtns[i];
            Drawable drawable = null;
            if (this.style != 1 && i == idx) {
                drawable = rr(this.SF2, 22, 0);
            }
            button.setBackground(drawable);
            i++;
        }
        int i2 = this.style;
        if (i2 != 1 || this.navFrame == null) {
            return;
        }
        this.navFrame.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda60
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m320lambda$selNav$12$commimaxaiMainActivity(idx);
            }
        });
    }

    /* renamed from: lambda$selNav$12$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m320lambda$selNav$12$commimaxaiMainActivity(int idx) {
        lensTo(idx, this.lensReady);
    }

    void lensTo(int idx, boolean animate) {
        if (this.lens == null || this.navBtns[idx].getWidth() == 0) {
            return;
        }
        Button b = this.navBtns[idx];
        int w = b.getWidth() - dp(6);
        int h = this.navRow.getHeight() - dp(4);
        FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) this.lens.getLayoutParams();
        if (lp.width != w || lp.height != h) {
            lp.width = w;
            lp.height = h;
            this.lens.setLayoutParams(lp);
        }
        float tx = this.navRow.getLeft() + b.getLeft() + dp(3);
        this.lens.animate().cancel();
        if (animate) {
            this.lens.animate().translationX(tx).scaleX(1.0f).scaleY(1.0f).setDuration(340L).setInterpolator(new OvershootInterpolator(1.15f)).start();
        } else {
            this.lens.setTranslationX(tx);
            this.lens.setScaleX(1.0f);
            this.lens.setScaleY(1.0f);
        }
        this.lensReady = true;
    }

    int nearestTab(float x) {
        int best = 0;
        float bd = Float.MAX_VALUE;
        for (int i = 0; i < this.navBtns.length; i++) {
            float c = this.navRow.getLeft() + this.navBtns[i].getLeft() + (this.navBtns[i].getWidth() / 2.0f);
            float d = Math.abs(c - x);
            if (d < bd) {
                bd = d;
                best = i;
            }
        }
        return best;
    }

    void lensGrab() {
        if (this.lens == null) {
            return;
        }
        this.lens.animate().cancel();
        this.lens.animate().scaleX(1.18f).scaleY(1.12f).setDuration(160L).start();
    }

    void lensDrag(float x) {
        if (this.lens != null) {
            if (this.navBtns[0].getWidth() == 0) {
                return;
            }
            float minL = Float.MAX_VALUE;
            float maxL = -3.4028235E38f;
            for (Button b : this.navBtns) {
                float l = this.navRow.getLeft() + b.getLeft() + dp(3);
                minL = Math.min(minL, l);
                maxL = Math.max(maxL, l);
            }
            this.lens.setTranslationX(Math.max(minL, Math.min(maxL, x - (this.lens.getWidth() / 2.0f))));
            int n = nearestTab(x);
            int i = 0;
            while (i < this.navBtns.length) {
                this.navBtns[i].setTextColor(i == n ? this.AC : this.MUT);
                i++;
            }
        }
    }

    void lensRelease(float x) {
        int n = nearestTab(x);
        if (n != this.curNav) {
            goTab(n);
        } else {
            lensTo(this.curNav, true);
        }
    }

    void buildRoot() {
        int i;
        float dens = getResources().getDisplayMetrics().density;
        boolean fl = this.style == 1;
        final FrameLayout frameLayout = new FrameLayout(this);
        if (fl) {
            this.backdrop = new Backdrop(this, this.th, Store.flag("motion", true));
            frameLayout.addView(this.backdrop, new FrameLayout.LayoutParams(-1, -1));
        } else {
            frameLayout.setBackgroundColor(this.BG);
        }
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(1);
        root.setLayoutDirection(1);
        root.setFitsSystemWindows(true);
        LinearLayout top = new LinearLayout(this);
        top.setGravity(16);
        if (fl) {
            top.setBackground(rr(this.oTop != 0 ? this.oTop : this.SF2, 26, this.LN));
        } else if (this.style == 0) {
            top.setBackgroundColor(this.oTop != 0 ? this.oTop : this.SF);
        } else if (this.oTop != 0) {
            top.setBackgroundColor(this.oTop);
        }
        this.backBtn = flat("→", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m258lambda$buildRoot$13$commimaxaiMainActivity(view);
            }
        });
        this.title = tv("Mi_Max Ai", this.TX, 17.0f);
        this.title.setTypeface(Typeface.DEFAULT_BOLD);
        this.title.setSingleLine(true);
        this.title.setEllipsize(TextUtils.TruncateAt.END);
        this.title.setPadding(dp(8), 0, dp(8), 0);
        this.newBtn = flat("+", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m259lambda$buildRoot$14$commimaxaiMainActivity(view);
            }
        });
        top.addView(this.backBtn, new LinearLayout.LayoutParams(-2, dp(52)));
        top.addView(this.title, new LinearLayout.LayoutParams(0, -2, 1.0f));
        top.addView(this.newBtn, new LinearLayout.LayoutParams(-2, dp(52)));
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(-1, dp(52));
        if (fl) {
            tp.setMargins(dp(10), dp(8), dp(10), 0);
        }
        root.addView(top, tp);
        if (this.style == 0) {
            View d1 = new View(this);
            d1.setBackgroundColor(this.LN);
            root.addView(d1, new LinearLayout.LayoutParams(-1, dp(1)));
        }
        this.content = new FrameLayout(this);
        root.addView(this.content, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout.LayoutParams mbp = new LinearLayout.LayoutParams(-1, -2);
        if (fl) {
            mbp.setMargins(dp(10), dp(4), dp(10), 0);
        }
        root.addView(this.media.bar(), mbp);
        this.navRow = new LinearLayout(this);
        this.navRow.setPadding(dp(6), dp(4), dp(6), dp(4));
        String[] names = {"المحادثة", "الملفات", "السجل", "التنزيل", "الإعدادات"};
        int i2 = 0;
        for (int i3 = 5; i2 < i3; i3 = 5) {
            final int idx = i2;
            Button b = new Button(this);
            b.setText(names[i2]);
            b.setAllCaps(false);
            b.setTextSize(12.0f);
            b.setPadding(0, 0, 0, 0);
            b.setMinWidth(0);
            b.setMinimumWidth(0);
            b.setBackgroundColor(0);
            b.setStateListAnimator(null);
            b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m260lambda$buildRoot$15$commimaxaiMainActivity(idx, view);
                }
            });
            this.navBtns[i2] = b;
            LinearLayout.LayoutParams np = new LinearLayout.LayoutParams(0, dp(46), 1.0f);
            int dp = dp(1);
            int idx2 = dp(1);
            np.setMargins(dp, 0, idx2, 0);
            this.navRow.addView(b, np);
            i2++;
        }
        LinearLayout.LayoutParams navp = new LinearLayout.LayoutParams(-1, -2);
        if (fl) {
            this.navFrame = new FrameLayout(this) { // from class: com.mimax.ai.MainActivity.2
                float downX;
                boolean dragging;

                @Override // android.view.ViewGroup
                public boolean onInterceptTouchEvent(MotionEvent e) {
                    switch (e.getActionMasked()) {
                        case 0:
                            this.downX = e.getX();
                            this.dragging = false;
                        case 1:
                        default:
                            return false;
                        case 2:
                            if (!this.dragging && Math.abs(e.getX() - this.downX) > MainActivity.this.dp(10)) {
                                this.dragging = true;
                                getParent().requestDisallowInterceptTouchEvent(true);
                                MainActivity.this.lensGrab();
                            }
                            return this.dragging;
                    }
                }

                @Override // android.view.View
                public boolean onTouchEvent(MotionEvent e) {
                    switch (e.getActionMasked()) {
                        case 1:
                            this.dragging = false;
                            MainActivity.this.lensRelease(e.getX());
                            return true;
                        case 2:
                            MainActivity.this.lensDrag(e.getX());
                            return true;
                        case 3:
                            this.dragging = false;
                            MainActivity.this.lensTo(MainActivity.this.curNav, true);
                            return true;
                        default:
                            return this.dragging;
                    }
                }
            };
            this.navFrame.setBackground(rr(this.oNav != 0 ? this.oNav : this.SF2, 30, this.LN));
            this.lens = new View(this);
            this.lens.setBackground(new Glass(dp(24), this.th.dark ? 989855743 : -419430401, false, this.th.dark, dens, 1.9f));
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(10), dp(10));
            lp.gravity = 19;
            this.navFrame.addView(this.lens, lp);
            this.navFrame.addView(this.navRow, new FrameLayout.LayoutParams(-1, -2));
            navp.setMargins(dp(10), dp(4), dp(10), dp(8));
            root.addView(this.navFrame, navp);
            i = -1;
        } else {
            this.navRow.setBackgroundColor(this.oNav != 0 ? this.oNav : this.SF);
            if (this.style == 0) {
                View d2 = new View(this);
                d2.setBackgroundColor(this.LN);
                i = -1;
                root.addView(d2, new LinearLayout.LayoutParams(-1, dp(1)));
            } else {
                i = -1;
            }
            root.addView(this.navRow, navp);
        }
        frameLayout.addView(root, new FrameLayout.LayoutParams(i, i));
        setContentView(frameLayout);
        if (this.appFont != null) {
            frameLayout.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda4
                @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                public final void onGlobalLayout() {
                    MainActivity.this.m261lambda$buildRoot$16$commimaxaiMainActivity(frameLayout);
                }
            });
        }
        int f = 0;
        if (!fl) {
            getWindow().setStatusBarColor(this.oTop != 0 ? this.oTop : this.style == 0 ? this.SF : this.BG);
            getWindow().setNavigationBarColor(this.oNav != 0 ? this.oNav : this.SF);
        } else {
            getWindow().setStatusBarColor(0);
            getWindow().setNavigationBarColor(0);
            f = 1792;
            if (Build.VERSION.SDK_INT >= 29) {
                getWindow().setNavigationBarContrastEnforced(false);
            }
        }
        if (!this.dark) {
            f |= 8208;
        }
        getWindow().getDecorView().setSystemUiVisibility(f);
    }

    /* renamed from: lambda$buildRoot$13$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m258lambda$buildRoot$13$commimaxaiMainActivity(View v) {
        onBackPressed();
    }

    /* renamed from: lambda$buildRoot$14$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m259lambda$buildRoot$14$commimaxaiMainActivity(View v) {
        this.cur = null;
        this.attImg = null;
        this.attAud = null;
        this.attThumb = null;
        showChat();
    }

    /* renamed from: lambda$buildRoot$15$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m260lambda$buildRoot$15$commimaxaiMainActivity(int idx, View v) {
        goTab(idx);
    }

    void goTab(int i) {
        this.sub = null;
        this.screens.clear();
        if (i != 0) {
            if (i != 1) {
                if (i != 2) {
                    if (i != 3) {
                        showSettings();
                        return;
                    } else {
                        showDl();
                        return;
                    }
                }
                showHist();
                return;
            }
            showFiles();
            return;
        }
        showChat();
    }

    void showFiles() {
        this.tab = "files";
        this.sub = null;
        selNav(1);
        this.screens.clear();
        this.files.openRoot();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.screens.size() > 1) {
            this.screens.pop();
            this.screens.peek().build.run();
        } else {
            if (this.sub == null) {
                if (this.tab.equals("chat")) {
                    super.onBackPressed();
                    return;
                } else {
                    showChat();
                    return;
                }
            }
            showSettings();
        }
    }

    void showChat() {
        if (this.input != null) {
            this.draft = this.input.getText().toString();
        }
        this.tab = "chat";
        this.sub = null;
        selNav(0);
        header(this.cur != null ? this.cur.title : "Mi_Max Ai", false, true);
        this.content.removeAllViews();
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        this.msgScroll = new ScrollView(this);
        this.msgBox = new LinearLayout(this);
        this.msgBox.setOrientation(1);
        this.msgBox.setPadding(dp(12), dp(12), dp(12), dp(8));
        this.msgScroll.addView(this.msgBox);
        linearLayout.addView(this.msgScroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.attInfo = tv("", this.TX, 13.0f);
        this.attInfo.setPadding(dp(14), dp(8), dp(14), dp(8));
        this.attInfo.setBackground(rr(this.SF2, 10, 0));
        this.attInfo.setVisibility(8);
        this.attInfo.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda63
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m325lambda$showChat$17$commimaxaiMainActivity(view);
            }
        });
        LinearLayout.LayoutParams ap = new LinearLayout.LayoutParams(-1, -2);
        ap.setMargins(dp(10), dp(4), dp(10), 0);
        linearLayout.addView(this.attInfo, ap);
        LinearLayout bar = new LinearLayout(this);
        bar.setGravity(80);
        bar.setPadding(dp(8), dp(8), dp(8), dp(8));
        Button pic = new Button(this);
        pic.setText("📷");
        pic.setTextSize(18.0f);
        pic.setBackground(rr(this.SF, 22, this.LN));
        pic.setStateListAnimator(null);
        pic.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda64
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m326lambda$showChat$18$commimaxaiMainActivity(view);
            }
        });
        bar.addView(pic, new LinearLayout.LayoutParams(dp(46), dp(46)));
        this.micBtn = new Button(this);
        this.micBtn.setTextSize(18.0f);
        this.micBtn.setStateListAnimator(null);
        this.micBtn.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda65
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m327lambda$showChat$19$commimaxaiMainActivity(view);
            }
        });
        boolean recording = this.rec != null && this.rec.on;
        this.micBtn.setText(recording ? "■" : "🎤");
        this.micBtn.setTextColor(recording ? this.ON : this.TX);
        this.micBtn.setBackground(rr(recording ? this.ER : this.SF, 22, recording ? 0 : this.LN));
        LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(dp(46), dp(46));
        mp.setMarginStart(dp(6));
        bar.addView(this.micBtn, mp);
        this.input = new EditText(this);
        this.input.setHint("اكتب رسالتك…");
        this.input.setHintTextColor(this.MUT);
        this.input.setTextColor(this.TX);
        this.input.setTextSize(15.5f);
        this.input.setBackground(rr(this.SF, 22, this.LN));
        this.input.setPadding(dp(16), dp(10), dp(16), dp(10));
        this.input.setMaxLines(5);
        this.input.setTextDirection(1);
        this.input.setInputType(147457);
        this.input.setText(this.draft);
        LinearLayout.LayoutParams ip = new LinearLayout.LayoutParams(0, -2, 1.0f);
        ip.setMargins(dp(6), 0, dp(6), 0);
        bar.addView(this.input, ip);
        this.sendBtn = new Button(this);
        this.sendBtn.setAllCaps(false);
        this.sendBtn.setTextColor(this.ON);
        this.sendBtn.setText(this.busy ? "إيقاف" : "إرسال");
        this.sendBtn.setBackground(rr(this.AC, 22, 0));
        this.sendBtn.setStateListAnimator(null);
        this.sendBtn.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda66
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m328lambda$showChat$20$commimaxaiMainActivity(view);
            }
        });
        bar.addView(this.sendBtn, new LinearLayout.LayoutParams(-2, dp(46)));
        linearLayout.addView(bar, new LinearLayout.LayoutParams(-1, -2));
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        fillMsgs();
        updateAtt();
    }

    /* renamed from: lambda$showChat$17$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m325lambda$showChat$17$commimaxaiMainActivity(View v) {
        if (this.rec == null || !this.rec.on) {
            this.attImg = null;
            this.attAud = null;
            this.attThumb = null;
            updateAtt();
        }
    }

    /* renamed from: lambda$showChat$18$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m326lambda$showChat$18$commimaxaiMainActivity(View v) {
        pickImage();
    }

    /* renamed from: lambda$showChat$19$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m327lambda$showChat$19$commimaxaiMainActivity(View v) {
        toggleMic();
    }

    /* renamed from: lambda$showChat$20$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m328lambda$showChat$20$commimaxaiMainActivity(View v) {
        send(false);
    }

    /* renamed from: lambda$scrollEnd$21$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m319lambda$scrollEnd$21$commimaxaiMainActivity() {
        this.msgScroll.fullScroll(130);
    }

    void scrollEnd() {
        if (this.msgScroll != null) {
            this.msgScroll.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m319lambda$scrollEnd$21$commimaxaiMainActivity();
                }
            });
        }
    }

    void fillMsgs() {
        this.msgBox.removeAllViews();
        this.lastTv = null;
        if (this.cur == null || this.cur.msgs.isEmpty()) {
            TextView h = tv("", this.TX, 26.0f);
            SpannableString ss = new SpannableString("Mi_Max Ai");
            ss.setSpan(new ForegroundColorSpan(this.AC), 7, 9, 0);
            h.setText(ss);
            h.setTypeface(Typeface.DEFAULT_BOLD);
            h.setGravity(17);
            h.setPadding(0, dp(40), 0, dp(6));
            this.msgBox.addView(h);
            TextView s = tv("اسألني أي شيء، أرسل صورة لأصفها، أو سجّل رسالة صوتية.", this.MUT, 14.0f);
            s.setGravity(17);
            s.setPadding(dp(10), 0, dp(10), dp(20));
            this.msgBox.addView(s);
            String[] chips = {"لخّص لي نصاً", "اشرح لي هذه الصورة", "اكتب لي كوداً", "ترجم إلى الإنجليزية"};
            for (final String c : chips) {
                Button b = new Button(this);
                b.setText(c);
                b.setAllCaps(false);
                b.setTextColor(this.TX);
                b.setTextSize(14.0f);
                b.setBackground(rr(this.SF, 20, this.LN));
                b.setStateListAnimator(null);
                b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda55
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.this.m271lambda$fillMsgs$22$commimaxaiMainActivity(c, view);
                    }
                });
                LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, dp(44));
                p.bottomMargin = dp(8);
                this.msgBox.addView(b, p);
            }
            return;
        }
        int i = 0;
        while (i < this.cur.msgs.size()) {
            bubble(this.cur.msgs.get(i), i == this.cur.msgs.size() - 1);
            i++;
        }
        scrollEnd();
    }

    /* renamed from: lambda$fillMsgs$22$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m271lambda$fillMsgs$22$commimaxaiMainActivity(String c, View v) {
        this.input.setText(c + ": ");
        this.input.setSelection(this.input.length());
        this.input.requestFocus();
    }

    void bubble(final Store.Msg msg, final boolean z) {
        int i;
        int i2;
        boolean equals = msg.r.equals("user");
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(13), dp(10), dp(13), dp(10));
        if (equals) {
            i = this.oBubU != 0 ? this.oBubU : this.AC;
            i2 = 0;
        } else {
            i = this.oBubA != 0 ? this.oBubA : this.SF;
            i2 = this.LN;
        }
        linearLayout.setBackground(rr(i, 16, i2));
        if (msg.img != null) {
            ImageView imageView = new ImageView(this);
            imageView.setImageBitmap(msg.img);
            imageView.setAdjustViewBounds(true);
            imageView.setMaxHeight(dp(150));
            imageView.setMaxWidth(dp(150));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.bottomMargin = dp(6);
            linearLayout.addView(imageView, layoutParams);
        }
        TextView textView = new TextView(this);
        textView.setTextSize(15.5f);
        textView.setLineSpacing(0.0f, 1.25f);
        textView.setTextColor(equals ? this.ON : this.TX);
        textView.setTextDirection(1);
        textView.setMaxWidth((int) (getResources().getDisplayMetrics().widthPixels * 0.85f));
        String str = msg.t;
        CharSequence charSequence = str;
        if (!equals) {
            charSequence = Md.render(str, this.SF2);
        }
        textView.setText(charSequence);
        linearLayout.addView(textView);
        linearLayout.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda36
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return MainActivity.this.m257lambda$bubble$23$commimaxaiMainActivity(msg, z, view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.gravity = equals ? 8388611 : 8388613;
        layoutParams2.bottomMargin = dp(10);
        this.msgBox.addView(linearLayout, layoutParams2);
        this.lastTv = textView;
    }

    /* renamed from: lambda$bubble$23$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ boolean m257lambda$bubble$23$commimaxaiMainActivity(Store.Msg m, boolean last, View v) {
        msgMenu(m, last);
        return true;
    }

    void msgMenu(final Store.Msg m, boolean last) {
        ArrayList<String> items = new ArrayList<>();
        items.add("نسخ");
        if (m.r.equals("assistant")) {
            items.add("استماع");
            if (last) {
                items.add("إعادة الرد");
            }
        }
        final String[] arr = (String[]) items.toArray(new String[0]);
        new GB(this).setItems(arr, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda15
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.m272lambda$msgMenu$24$commimaxaiMainActivity(arr, m, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$msgMenu$24$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m272lambda$msgMenu$24$commimaxaiMainActivity(String[] arr, Store.Msg m, DialogInterface d, int w) {
        String s = arr[w];
        if (!s.equals("نسخ")) {
            if (!s.equals("استماع")) {
                send(true);
                return;
            } else {
                speak(m.t);
                return;
            }
        }
        copy(m.t);
    }

    void copy(String s) {
        ClipboardManager cm = (ClipboardManager) getSystemService("clipboard");
        cm.setPrimaryClip(ClipData.newPlainText("mimax", s));
        toast("تم النسخ");
    }

    void speak(String t) {
        this.pendingSpeak = t.replaceAll("```[\\s\\S]*?```", " ");
        if (this.tts == null) {
            this.tts = new TextToSpeech(this, new TextToSpeech.OnInitListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda41
                @Override // android.speech.tts.TextToSpeech.OnInitListener
                public final void onInit(int i) {
                    MainActivity.this.m357lambda$speak$25$commimaxaiMainActivity(i);
                }
            });
        } else {
            this.tts.speak(this.pendingSpeak, 0, null, "mm");
        }
    }

    /* renamed from: lambda$speak$25$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m357lambda$speak$25$commimaxaiMainActivity(int st) {
        if (st == 0) {
            this.tts.setLanguage(new Locale("ar"));
            this.tts.speak(this.pendingSpeak, 0, null, "mm");
        } else {
            toast("الاستماع غير متاح على هذا الجهاز");
        }
    }

    HashSet<String> toks(String s) {
        HashSet<String> h = new HashSet<>();
        Matcher m = Pattern.compile("[\\p{L}\\p{N}]{3,}").matcher(s.toLowerCase());
        while (m.find()) {
            h.add(m.group());
        }
        return h;
    }

    ArrayList<String> recall(String q) {
        ArrayList<String> out = new ArrayList<>();
        if (!Store.flag("recall", true)) {
            return out;
        }
        HashSet<String> qt = toks(q);
        if (qt.isEmpty()) {
            return out;
        }
        ArrayList<Object[]> sc = new ArrayList<>();
        Iterator<Store.Chat> it = this.chats.iterator();
        while (it.hasNext()) {
            Store.Chat c = it.next();
            if (this.cur == null || !c.id.equals(this.cur.id)) {
                Iterator<Store.Msg> it2 = c.msgs.iterator();
                while (it2.hasNext()) {
                    Store.Msg m = it2.next();
                    HashSet<String> mt = toks(m.t);
                    int n = 0;
                    Iterator<String> it3 = qt.iterator();
                    while (it3.hasNext()) {
                        String w = it3.next();
                        if (mt.contains(w)) {
                            n++;
                        }
                    }
                    if (n >= 2 || (qt.size() <= 2 && n >= 1)) {
                        String tx = m.t.length() > 220 ? m.t.substring(0, 220) : m.t;
                        sc.add(new Object[]{Integer.valueOf(n), "[" + c.title + "] " + (m.r.equals("user") ? "المستخدم" : "المساعد") + ": " + tx});
                    }
                }
            }
        }
        Collections.sort(sc, new Comparator() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda111
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return MainActivity.lambda$recall$26((Object[]) obj, (Object[]) obj2);
            }
        });
        for (int i = 0; i < Math.min(4, sc.size()); i++) {
            out.add((String) sc.get(i)[1]);
        }
        return out;
    }

    static /* synthetic */ int lambda$recall$26(Object[] a, Object[] b) {
        return ((Integer) b[0]).intValue() - ((Integer) a[0]).intValue();
    }

    String buildSystem(String q) {
        StringBuilder s = new StringBuilder(this.prompt.isEmpty() ? DEFAULT_PROMPT : this.prompt);
        s.append("\nالتاريخ الحالي: ").append(new SimpleDateFormat("EEEE d MMMM yyyy", new Locale("ar")).format(new Date())).append(".");
        String u = Store.profileName();
        if (!u.isEmpty()) {
            s.append("\nاسم المستخدم: ").append(u).append(".");
        }
        if (!this.mem.isEmpty()) {
            s.append("\n\nمعلومات محفوظة عن المستخدم (استخدمها عند الصلة فقط ولا تذكرها بلا داعٍ):");
            Iterator<String> it = this.mem.iterator();
            while (it.hasNext()) {
                String m = it.next();
                s.append("\n- ").append(m);
            }
        }
        ArrayList<String> r = recall(q);
        if (!r.isEmpty()) {
            s.append("\n\nمقتطفات من محادثات سابقة قد تفيد:");
            Iterator<String> it2 = r.iterator();
            while (it2.hasNext()) {
                String x = it2.next();
                s.append("\n- ").append(x);
            }
        }
        return s.toString();
    }

    JSONObject jm(String role, Object content) {
        try {
            JSONObject o = new JSONObject();
            o.put("role", role);
            o.put("content", content);
            return o;
        } catch (Exception e) {
            return new JSONObject();
        }
    }

    String cut(String s, int n) {
        return s.length() > n ? s.substring(0, n) : s;
    }

    void extractMem(final String u, final String a) {
        if (Store.flag("autoMem", true)) {
            new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda74
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m270lambda$extractMem$28$commimaxaiMainActivity(u, a);
                }
            }).start();
        }
    }

    /* renamed from: lambda$extractMem$28$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m270lambda$extractMem$28$commimaxaiMainActivity(String u, String a) {
        try {
            JSONArray ms = new JSONArray();
            ms.put(jm("system", "استخرج من الحوار حقائق ثابتة ومفيدة عن المستخدم (اسمه، اهتماماته، تفضيلاته، مشاريعه، لغته). أعد مصفوفة JSON فقط من جمل عربية قصيرة، أو [] إن لم يوجد شيء. لا تُدرج معلومات حساسة مثل الصحة أو المال أو كلمات السر."));
            ms.put(jm("user", "المستخدم: " + cut(u, 800) + "\nالمساعد: " + cut(a, 800)));
            String r = Api.chat(Store.key(), Models.resolve(Store.model()), ms, 0.2d, false, null, null);
            int st = r.indexOf(91);
            int en = r.lastIndexOf(93);
            if (st >= 0 && en >= st) {
                final JSONArray arr = new JSONArray(r.substring(st, en + 1));
                this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda8
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.this.m269lambda$extractMem$27$commimaxaiMainActivity(arr);
                    }
                });
            }
        } catch (Exception e) {
        }
    }

    /* renamed from: lambda$extractMem$27$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m269lambda$extractMem$27$commimaxaiMainActivity(JSONArray arr) {
        boolean ch = false;
        for (int i = 0; i < arr.length() && i < 3; i++) {
            String t = arr.optString(i, "").trim();
            if (t.length() > 3 && !this.mem.contains(t) && this.mem.size() < 100) {
                this.mem.add(t);
                ch = true;
            }
        }
        if (ch) {
            Store.saveMem(this.mem);
        }
    }

    void send(final boolean regen) {
        String str;
        Store.Msg um;
        String text;
        Object content;
        if (this.busy) {
            this.cancel[0] = true;
            return;
        }
        if (Store.key().isEmpty()) {
            toast("أضف مفتاح API أولاً: الإعدادات ← الذكاء الاصطناعي");
            return;
        }
        if (regen) {
            if (this.cur != null && !this.cur.msgs.isEmpty()) {
                if (this.cur.msgs.get(this.cur.msgs.size() - 1).r.equals("assistant")) {
                    this.cur.msgs.remove(this.cur.msgs.size() - 1);
                }
                if (this.cur.msgs.isEmpty()) {
                    return;
                }
                Store.Msg um2 = this.cur.msgs.get(this.cur.msgs.size() - 1);
                um = um2;
                text = um2.t;
            } else {
                return;
            }
        } else {
            String tx = this.input.getText().toString().trim();
            if (tx.isEmpty() && this.attImg == null && this.attAud == null) {
                return;
            }
            if (this.cur == null) {
                this.cur = new Store.Chat();
                this.chats.add(0, this.cur);
                this.cur.title = tx.isEmpty() ? "محادثة" : tx.length() > 40 ? tx.substring(0, 40) : tx;
            }
            if (tx.isEmpty()) {
                str = this.attAud != null ? "[رسالة صوتية]" : "[صورة]";
            } else {
                str = tx;
            }
            Store.Msg um3 = new Store.Msg("user", str);
            um3.img = this.attThumb;
            um = um3;
            text = tx;
        }
        String img = regen ? null : this.attImg;
        String aud = regen ? null : this.attAud;
        final String model = ((img == null && aud == null) || Store.mediaModel().isEmpty()) ? Store.model() : Store.mediaModel();
        final JSONArray msgs = new JSONArray();
        msgs.put(jm("system", buildSystem(um.t)));
        ArrayList<Store.Msg> hist = new ArrayList<>();
        Iterator<Store.Msg> it = this.cur.msgs.iterator();
        while (it.hasNext()) {
            Store.Msg m = it.next();
            if (m != um) {
                hist.add(m);
            }
        }
        for (int i = Math.max(0, hist.size() - 16); i < hist.size(); i++) {
            msgs.put(jm(hist.get(i).r, hist.get(i).t));
        }
        if (img == null && aud == null) {
            content = um.t;
        } else {
            JSONArray jSONArray = new JSONArray();
            try {
                JSONObject t = new JSONObject();
                t.put("type", "text");
                t.put("text", text.isEmpty() ? aud != null ? "استمع إلى الرسالة الصوتية وأجب عليها." : "صف هذه الصورة بالتفصيل." : text);
                jSONArray.put(t);
                if (img != null) {
                    JSONObject p = new JSONObject();
                    p.put("type", "image_url");
                    p.put("image_url", new JSONObject().put("url", img));
                    jSONArray.put(p);
                }
                if (aud != null) {
                    JSONObject p2 = new JSONObject();
                    p2.put("type", "input_audio");
                    p2.put("input_audio", new JSONObject().put("data", aud).put("format", "wav"));
                    jSONArray.put(p2);
                }
            } catch (Exception e) {
            }
            content = jSONArray;
        }
        msgs.put(jm("user", content));
        if (!regen) {
            this.cur.msgs.add(um);
            this.input.setText("");
            this.draft = "";
            this.attImg = null;
            this.attAud = null;
            this.attThumb = null;
        }
        final Store.Msg am = new Store.Msg("assistant", "");
        this.cur.msgs.add(am);
        this.cur.ts = System.currentTimeMillis();
        fillMsgs();
        updateAtt();
        this.title.setText(this.cur.title);
        final TextView tvv = this.lastTv;
        tvv.setText("…");
        this.busy = true;
        this.cancel = new boolean[]{false};
        final boolean[] cn = this.cancel;
        this.sendBtn.setText("إيقاف");
        final boolean stream = Store.flag("stream", true);
        final String key = Store.key();
        final double temp = Store.temp();
        final Store.Msg msg = um;
        new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda59
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m324lambda$send$32$commimaxaiMainActivity(key, model, msgs, temp, stream, am, tvv, cn, regen, msg);
            }
        }).start();
    }

    /* renamed from: lambda$send$32$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m324lambda$send$32$commimaxaiMainActivity(String key, String model, JSONArray fm, double temp, boolean stream, final Store.Msg am, final TextView tvv, final boolean[] cn, final boolean regen, final Store.Msg um) {
        String res;
        String err;
        try {
        } catch (Exception e) {
            e = e;
        }
        try {
            res = Api.chat(key, Models.resolve(model), fm, temp, stream, new Api.Delta() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda90
                @Override // com.mimax.ai.Api.Delta
                public final void on(String str) {
                    MainActivity.this.m322lambda$send$30$commimaxaiMainActivity(am, tvv, str);
                }
            }, cn);
            err = null;
        } catch (Exception e2) {
            e = e2;
            String err2 = e.getMessage();
            if (err2 == null) {
                err2 = "خطأ غير معروف";
            }
            if (err2.contains("النموذج غير موجود")) {
                Store.put("autoModel", "");
            }
            res = "";
            err = err2;
            final String fr = res;
            final String fe = err;
            this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda91
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m323lambda$send$31$commimaxaiMainActivity(fe, am, fr, cn, regen, um);
                }
            });
        }
        final String fr2 = res;
        final String fe2 = err;
        this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda91
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m323lambda$send$31$commimaxaiMainActivity(fe2, am, fr2, cn, regen, um);
            }
        });
    }

    /* renamed from: lambda$send$29$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m321lambda$send$29$commimaxaiMainActivity(Store.Msg am, String full, TextView tvv) {
        am.t = full;
        tvv.setText(Md.render(full, this.SF2));
        scrollEnd();
    }

    /* renamed from: lambda$send$30$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m322lambda$send$30$commimaxaiMainActivity(final Store.Msg am, final TextView tvv, final String full) {
        this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda56
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m321lambda$send$29$commimaxaiMainActivity(am, full, tvv);
            }
        });
    }

    /* renamed from: lambda$send$31$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m323lambda$send$31$commimaxaiMainActivity(String fe, Store.Msg am, String fr, boolean[] cn, boolean regen, Store.Msg um) {
        String str;
        if (fe != null) {
            am.t = (am.t.isEmpty() ? "" : am.t + "\n\n") + "⚠ " + fe;
        } else {
            if (fr.isEmpty()) {
                str = cn[0] ? "(تم الإيقاف)" : "(لا يوجد رد)";
            } else {
                str = fr;
            }
            am.t = str;
        }
        this.busy = false;
        Store.saveChats(this.chats);
        if (this.tab.equals("chat") && this.sub == null) {
            showChat();
        }
        if (fe != null || fr.isEmpty() || regen) {
            return;
        }
        extractMem(um.t, am.t);
    }

    void updateAtt() {
        if (this.attInfo == null) {
            return;
        }
        ArrayList<String> p = new ArrayList<>();
        if (this.attImg != null) {
            p.add("صورة");
        }
        if (this.attAud != null) {
            p.add("رسالة صوتية (" + this.attDur + " ث)");
        }
        if (this.rec != null && this.rec.on) {
            this.attInfo.setText("جارٍ التسجيل… " + ((System.currentTimeMillis() - this.rec.t0) / 1000) + " ث");
            this.attInfo.setVisibility(0);
        } else if (p.isEmpty()) {
            this.attInfo.setVisibility(8);
        } else {
            this.attInfo.setText("المرفقات: " + TextUtils.join(" + ", p) + "  — اضغط للإزالة");
            this.attInfo.setVisibility(0);
        }
    }

    void pickImage() {
        Intent i = new Intent("android.intent.action.GET_CONTENT");
        i.setType("image/*");
        startActivityForResult(Intent.createChooser(i, "اختر صورة"), 1);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int rq, int rs, Intent d) {
        super.onActivityResult(rq, rs, d);
        if (rq == 1 && rs == -1 && d != null && d.getData() != null) {
            final Uri u = d.getData();
            new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda40
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m275lambda$onActivityResult$35$commimaxaiMainActivity(u);
                }
            }).start();
        }
    }

    /* renamed from: lambda$onActivityResult$35$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m275lambda$onActivityResult$35$commimaxaiMainActivity(Uri u) {
        try {
            final Object[] r = loadImage(u);
            this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda75
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m273lambda$onActivityResult$33$commimaxaiMainActivity(r);
                }
            });
        } catch (Exception e) {
            this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda76
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m274lambda$onActivityResult$34$commimaxaiMainActivity();
                }
            });
        }
    }

    /* renamed from: lambda$onActivityResult$33$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m273lambda$onActivityResult$33$commimaxaiMainActivity(Object[] r) {
        this.attImg = (String) r[0];
        this.attThumb = (Bitmap) r[1];
        updateAtt();
    }

    /* renamed from: lambda$onActivityResult$34$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m274lambda$onActivityResult$34$commimaxaiMainActivity() {
        toast("تعذر قراءة الصورة");
    }

    Bitmap scale(Bitmap b, int max) {
        float r = Math.min(1.0f, max / Math.max(b.getWidth(), b.getHeight()));
        return r >= 1.0f ? b : Bitmap.createScaledBitmap(b, Math.round(b.getWidth() * r), Math.round(b.getHeight() * r), true);
    }

    Object[] loadImage(Uri u) throws Exception {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        InputStream in = getContentResolver().openInputStream(u);
        BitmapFactory.decodeStream(in, null, o);
        in.close();
        int s = 1;
        while (Math.max(o.outWidth, o.outHeight) / s > 2560) {
            s *= 2;
        }
        BitmapFactory.Options o2 = new BitmapFactory.Options();
        o2.inSampleSize = s;
        InputStream in2 = getContentResolver().openInputStream(u);
        Bitmap b = BitmapFactory.decodeStream(in2, null, o2);
        in2.close();
        if (b == null) {
            throw new Exception("bad image");
        }
        int rot = 0;
        try {
            InputStream in3 = getContentResolver().openInputStream(u);
            ExifInterface ex = new ExifInterface(in3);
            int ori = ex.getAttributeInt("Orientation", 1);
            in3.close();
            if (ori == 6) {
                rot = 90;
            } else if (ori == 3) {
                rot = 180;
            } else if (ori == 8) {
                rot = 270;
            }
        } catch (Exception e) {
        }
        int rot2 = rot;
        if (rot2 != 0) {
            Matrix mx = new Matrix();
            mx.postRotate(rot2);
            b = Bitmap.createBitmap(b, 0, 0, b.getWidth(), b.getHeight(), mx, true);
        }
        Bitmap big = scale(b, 1280);
        Bitmap th = scale(b, 180);
        ByteArrayOutputStream bo = new ByteArrayOutputStream();
        big.compress(Bitmap.CompressFormat.JPEG, 85, bo);
        return new Object[]{"data:image/jpeg;base64," + Base64.encodeToString(bo.toByteArray(), 2), th};
    }

    static class Rec {
        AudioRecord ar;
        volatile boolean on;
        final ByteArrayOutputStream pcm = new ByteArrayOutputStream();
        long t0;
        Thread th;

        Rec() {
        }

        boolean start() {
            try {
                int min = AudioRecord.getMinBufferSize(16000, 16, 2);
                this.ar = new AudioRecord(1, 16000, 16, 2, Math.max(min, 8192));
                if (this.ar.getState() != 1) {
                    return false;
                }
                this.ar.startRecording();
                this.on = true;
                this.t0 = System.currentTimeMillis();
                this.th = new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$Rec$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        MainActivity.Rec.this.m358lambda$start$0$commimaxaiMainActivity$Rec();
                    }
                });
                this.th.start();
                return true;
            } catch (Exception e) {
                return false;
            }
        }

        /* renamed from: lambda$start$0$com-mimax-ai-MainActivity$Rec, reason: not valid java name */
        /* synthetic */ void m358lambda$start$0$commimaxaiMainActivity$Rec() {
            byte[] b = new byte[ApkSigningBlockUtils.ANDROID_COMMON_PAGE_ALIGNMENT_BYTES];
            while (this.on) {
                int n = this.ar.read(b, 0, b.length);
                if (n > 0) {
                    synchronized (this.pcm) {
                        this.pcm.write(b, 0, n);
                    }
                }
                if (System.currentTimeMillis() - this.t0 > 120000) {
                    this.on = false;
                }
            }
        }

        byte[] stop() {
            byte[] d;
            this.on = false;
            try {
                this.th.join(1500L);
            } catch (Exception e) {
            }
            try {
                this.ar.stop();
                this.ar.release();
            } catch (Exception e2) {
            }
            synchronized (this.pcm) {
                d = this.pcm.toByteArray();
            }
            ByteBuffer bb = ByteBuffer.allocate(d.length + 44).order(ByteOrder.LITTLE_ENDIAN);
            bb.put("RIFF".getBytes());
            bb.putInt(d.length + 36);
            bb.put("WAVE".getBytes());
            bb.put("fmt ".getBytes());
            bb.putInt(16);
            bb.putShort((short) 1);
            bb.putShort((short) 1);
            bb.putInt(16000);
            bb.putInt(32000);
            bb.putShort((short) 2);
            bb.putShort((short) 16);
            bb.put("data".getBytes());
            bb.putInt(d.length);
            bb.put(d);
            return bb.array();
        }
    }

    void toggleMic() {
        if (this.rec != null && this.rec.on) {
            stopRec();
        } else if (checkSelfPermission("android.permission.RECORD_AUDIO") != 0) {
            requestPermissions(new String[]{"android.permission.RECORD_AUDIO"}, 2);
        } else {
            startRec();
        }
    }

    void startRec() {
        this.rec = new Rec();
        if (!this.rec.start()) {
            toast("تعذر بدء التسجيل");
            this.rec = null;
            return;
        }
        this.attAud = null;
        this.micBtn.setText("■");
        this.micBtn.setTextColor(this.ON);
        this.micBtn.setBackground(rr(this.ER, 22, 0));
        this.recTick = new Runnable() { // from class: com.mimax.ai.MainActivity.3
            @Override // java.lang.Runnable
            public void run() {
                if (MainActivity.this.rec == null) {
                    return;
                }
                if (!MainActivity.this.rec.on) {
                    MainActivity.this.stopRec();
                } else {
                    MainActivity.this.updateAtt();
                    MainActivity.this.ui.postDelayed(this, 500L);
                }
            }
        };
        this.ui.post(this.recTick);
    }

    void stopRec() {
        if (this.rec == null) {
            return;
        }
        Rec r = this.rec;
        this.rec = null;
        this.ui.removeCallbacks(this.recTick);
        byte[] wav = r.stop();
        this.attDur = (int) ((System.currentTimeMillis() - r.t0) / 1000);
        if (this.micBtn != null) {
            this.micBtn.setText("🎤");
            this.micBtn.setTextColor(this.TX);
            this.micBtn.setBackground(rr(this.SF, 22, this.LN));
        }
        if (wav == null || wav.length <= 16044) {
            toast("التسجيل قصير جداً");
        } else {
            this.attAud = Base64.encodeToString(wav, 2);
        }
        updateAtt();
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int rq, String[] p, int[] r) {
        super.onRequestPermissionsResult(rq, p, r);
        boolean z = false;
        if (r.length > 0 && r[0] == 0) {
            z = true;
        }
        boolean ok = z;
        if (rq == 2) {
            if (ok) {
                startRec();
            } else {
                toast("لم يتم السماح باستخدام الميكروفون");
            }
        }
        if (rq == 4) {
            showFiles();
        }
    }

    void showHist() {
        this.tab = "hist";
        this.sub = null;
        selNav(2);
        header("سجل المحادثات", false, false);
        LinearLayout p = page();
        EditText s = new EditText(this);
        s.setHint("بحث في المحادثات");
        s.setHintTextColor(this.MUT);
        s.setTextColor(this.TX);
        s.setBackground(rr(this.SF, 10, this.LN));
        s.setPadding(dp(12), dp(10), dp(12), dp(10));
        s.setSingleLine(true);
        p.addView(s, new LinearLayout.LayoutParams(-1, -2));
        final LinearLayout list = new LinearLayout(this);
        list.setOrientation(1);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(12);
        p.addView(list, lp);
        s.addTextChangedListener(watcher(new Txt() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda34
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str) {
                MainActivity.this.m333lambda$showHist$36$commimaxaiMainActivity(list, str);
            }
        }));
        m333lambda$showHist$36$commimaxaiMainActivity(list, "");
        setPage(p);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: drawHist, reason: merged with bridge method [inline-methods] */
    public void m333lambda$showHist$36$commimaxaiMainActivity(LinearLayout list, String q) {
        list.removeAllViews();
        String q2 = q.trim().toLowerCase();
        SimpleDateFormat df = new SimpleDateFormat("d MMM yyyy، h:mm a", new Locale("ar"));
        int n = 0;
        Iterator<Store.Chat> it = this.chats.iterator();
        while (it.hasNext()) {
            final Store.Chat c = it.next();
            boolean ok = q2.isEmpty() || c.title.toLowerCase().contains(q2);
            if (!ok) {
                Iterator<Store.Msg> it2 = c.msgs.iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        break;
                    }
                    Store.Msg m = it2.next();
                    if (m.t.toLowerCase().contains(q2)) {
                        ok = true;
                        break;
                    }
                }
            }
            if (ok) {
                n++;
                View r = row("💬", c.title, c.msgs.size() + " رسالة — " + df.format(new Date(c.ts)), new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda48
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.this.m267lambda$drawHist$37$commimaxaiMainActivity(c, view);
                    }
                });
                r.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda49
                    @Override // android.view.View.OnLongClickListener
                    public final boolean onLongClick(View view) {
                        return MainActivity.this.m268lambda$drawHist$38$commimaxaiMainActivity(c, view);
                    }
                });
                list.addView(r);
            }
        }
        if (n != 0) {
            list.addView(note("اضغط مطولاً على المحادثة لفتح قائمة الخيارات."));
        } else {
            list.addView(note(q2.isEmpty() ? "لا توجد محادثات بعد. اضغط مطولاً على أي محادثة لخيارات الحذف والتصدير." : "لا نتائج"));
        }
    }

    /* renamed from: lambda$drawHist$37$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m267lambda$drawHist$37$commimaxaiMainActivity(Store.Chat c, View v) {
        this.cur = c;
        showChat();
    }

    /* renamed from: lambda$drawHist$38$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ boolean m268lambda$drawHist$38$commimaxaiMainActivity(Store.Chat c, View v) {
        chatMenu(c);
        return true;
    }

    void chatMenu(final Store.Chat c) {
        String[] it = {"فتح", "مشاركة كنص", "حذف"};
        new GB(this).setTitle(c.title).setItems(it, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda7
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.m263lambda$chatMenu$40$commimaxaiMainActivity(c, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$chatMenu$40$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m263lambda$chatMenu$40$commimaxaiMainActivity(final Store.Chat c, DialogInterface d, int w) {
        if (w != 0) {
            if (w == 1) {
                StringBuilder sb = new StringBuilder(c.title).append("\n\n");
                Iterator<Store.Msg> it = c.msgs.iterator();
                while (it.hasNext()) {
                    Store.Msg m = it.next();
                    sb.append(m.r.equals("user") ? "أنا" : "Mi_Max Ai").append(":\n").append(m.t).append("\n\n");
                }
                Intent i = new Intent("android.intent.action.SEND");
                i.setType("text/plain");
                i.putExtra("android.intent.extra.TEXT", sb.toString());
                startActivity(Intent.createChooser(i, "مشاركة"));
                return;
            }
            confirm("حذف هذه المحادثة؟", new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda62
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m262lambda$chatMenu$39$commimaxaiMainActivity(c);
                }
            });
            return;
        }
        this.cur = c;
        showChat();
    }

    /* renamed from: lambda$chatMenu$39$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m262lambda$chatMenu$39$commimaxaiMainActivity(Store.Chat c) {
        Store.markChatDeleted(c.id);
        this.chats.remove(c);
        if (this.cur == c) {
            this.cur = null;
        }
        Store.saveChats(this.chats);
        showHist();
    }

    void showDl() {
        this.tab = "dl";
        this.sub = null;
        selNav(3);
        header("تنزيل الفيديو", false, false);
        LinearLayout p = page();
        p.addView(note("الصق رابط فيديو من تيك توك" + (Store.get("dlApi", "").isEmpty() ? "" : " أو أي موقع يدعمه خادم التنزيل الذي أضفته") + ". حمّل فقط ما يحق لك تنزيله."));
        final EditText u = field(p, "رابط الفيديو", "", false, true);
        final LinearLayout res = new LinearLayout(this);
        res.setOrientation(1);
        p.addView(btn("جلب الفيديو", this.AC, this.ON, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m332lambda$showDl$44$commimaxaiMainActivity(u, res, view);
            }
        }));
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(-1, -2);
        rp.topMargin = dp(12);
        p.addView(res, rp);
        setPage(p);
    }

    /* renamed from: lambda$showDl$44$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m332lambda$showDl$44$commimaxaiMainActivity(EditText u, final LinearLayout res, View v) {
        final String url = u.getText().toString().trim();
        if (!url.startsWith("http")) {
            toast("الصق رابطاً صحيحاً");
            return;
        }
        res.removeAllViews();
        res.addView(note("جارٍ الجلب…"));
        new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda82
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m331lambda$showDl$43$commimaxaiMainActivity(url, res);
            }
        }).start();
    }

    /* renamed from: lambda$showDl$43$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m331lambda$showDl$43$commimaxaiMainActivity(String url, final LinearLayout res) {
        try {
            final Api.Video vd = Api.resolve(url, Store.get("dlApi", ""), Store.get("dlKey", ""));
            this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda92
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m329lambda$showDl$41$commimaxaiMainActivity(res, vd);
                }
            });
        } catch (Exception e) {
            final String m = e.getMessage() == null ? "فشل الجلب" : e.getMessage();
            this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda93
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m330lambda$showDl$42$commimaxaiMainActivity(res, m);
                }
            });
        }
    }

    /* renamed from: lambda$showDl$42$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m330lambda$showDl$42$commimaxaiMainActivity(LinearLayout res, String m) {
        res.removeAllViews();
        res.addView(box(m));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: showVideo, reason: merged with bridge method [inline-methods] */
    public void m329lambda$showDl$41$commimaxaiMainActivity(LinearLayout res, Api.Video vd) {
        res.removeAllViews();
        if (vd.cover != null) {
            final ImageView iv = new ImageView(this);
            iv.setAdjustViewBounds(true);
            iv.setMaxHeight(dp(240));
            final String cu = vd.cover;
            new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda51
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m354lambda$showVideo$46$commimaxaiMainActivity(cu, iv);
                }
            }).start();
            res.addView(iv, new LinearLayout.LayoutParams(-1, -2));
        }
        TextView t = tv(vd.title == null ? "" : vd.title, this.TX, 15.0f);
        t.setPadding(0, dp(8), 0, dp(4));
        res.addView(t);
        Iterator<Api.Item> it = vd.items.iterator();
        while (it.hasNext()) {
            final Api.Item it2 = it.next();
            res.addView(btn("تنزيل: " + it2.label, this.AC, this.ON, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda52
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m355lambda$showVideo$47$commimaxaiMainActivity(it2, view);
                }
            }));
            res.addView(btn("فتح في المتصفح: " + it2.label, this.SF2, this.TX, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda53
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m356lambda$showVideo$48$commimaxaiMainActivity(it2, view);
                }
            }));
        }
    }

    /* renamed from: lambda$showVideo$46$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m354lambda$showVideo$46$commimaxaiMainActivity(String cu, final ImageView iv) {
        try {
            InputStream in = new URL(cu).openStream();
            final Bitmap b = BitmapFactory.decodeStream(in);
            in.close();
            if (b != null) {
                this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda115
                    @Override // java.lang.Runnable
                    public final void run() {
                        iv.setImageBitmap(b);
                    }
                });
            }
        } catch (Exception e) {
        }
    }

    /* renamed from: lambda$showVideo$47$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m355lambda$showVideo$47$commimaxaiMainActivity(Api.Item it, View v) {
        download(it);
    }

    /* renamed from: lambda$showVideo$48$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m356lambda$showVideo$48$commimaxaiMainActivity(Api.Item it, View v) {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(it.url)));
        } catch (Exception e) {
            toast("تعذر فتح الرابط");
        }
    }

    void download(Api.Item it) {
        if (Build.VERSION.SDK_INT < 29 && checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 3);
            toast("اسمح بالتخزين ثم أعد الضغط");
            return;
        }
        try {
            String name = it.file.replaceAll("[\\\\/:*?\"<>|]", "_");
            DownloadManager dm = (DownloadManager) getSystemService("download");
            DownloadManager.Request r = new DownloadManager.Request(Uri.parse(it.url));
            r.setTitle(name);
            r.addRequestHeader("User-Agent", "Mozilla/5.0");
            r.setNotificationVisibility(1);
            r.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, "MiMaxAi/" + name);
            dm.enqueue(r);
            toast("بدأ التنزيل — تجده في Download/MiMaxAi");
        } catch (Exception e) {
            toast("تعذر التنزيل. جرّب فتح الرابط في المتصفح.");
        }
    }

    void showSettings() {
        this.tab = "set";
        this.sub = null;
        selNav(4);
        header("الإعدادات", false, false);
        LinearLayout p = page();
        p.addView(row("USR", "الملف الشخصي", Store.profileName().isEmpty() ? "اسم محلي اختياري" : Store.profileName(), new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m334lambda$showSettings$49$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("API", "الذكاء الاصطناعي", Store.hasCustomKey() ? "تستخدم مفتاحك الخاص" : "يعمل بالمفتاح المدمج", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m335lambda$showSettings$50$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("MDL", "النماذج المجانية", Store.model().isEmpty() ? "اختيار تلقائي" : Store.model(), new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m336lambda$showSettings$51$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("TXT", "البرمبت", "تعليمات تحسّن أسلوب الذكاء الاصطناعي", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda23
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m337lambda$showSettings$52$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("MEM", "الذاكرة", "ما يتذكره عنك (" + this.mem.size() + ")", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m338lambda$showSettings$53$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("DL", "إعدادات التنزيل", "خادم تنزيل لمواقع مثل يوتيوب", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m339lambda$showSettings$54$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("WEB", "المتصفح المدمج", "تصفح المواقع والتنزيلات داخل التطبيق", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m340lambda$showSettings$55$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("WEB+", "اختصارات المواقع", "عرض وإدارة أسماء المواقع المحفوظة في المتصفح", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m341lambda$showSettings$56$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("TERM", "Terminal محلي", "تشغيل pkg وapt وpip وnpm عبر Termux بعد الربط", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m342lambda$showSettings$57$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("AGENT", "AI Agent", "تحليل ملفات مساحة العمل وإنشاء تعديلات بموافقتك", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m343lambda$showSettings$58$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("MT1", "الإضافات وAI Extension Creator", "متجر الإضافات والصلاحيات والتحديث والاستعادة", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda50
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m344lambda$showSettings$59$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("MT1+", "AI Extension Creator", "إنشاء إضافات بالذكاء الاصطناعي", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda61
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m345lambda$showSettings$60$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("LAB", "Device Lab", "فحص ABI وAndroid وADB وقدرات الجهاز", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda72
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m346lambda$showSettings$61$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("IDE", "Developer Studio", "محررات HTML وPython وتحويل المشاريع إلى APK", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda83
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m347lambda$showSettings$62$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("THEME", "Theme Studio", "استيراد وإنشاء ثيمات مستقلة بصيغة .mt_1", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda94
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m348lambda$showSettings$63$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("PC", "اتصال الكمبيوتر", "ADB وFastboot عبر الكمبيوتر على نفس الشبكة", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda105
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m349lambda$showSettings$64$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("BACKUP", "النسخ الاحتياطي", "تصدير واستعادة المحادثات والذاكرة والإعدادات", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda116
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m350lambda$showSettings$65$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("UI", "المظهر", (this.style == 1 ? "زجاج سائل" : this.style == 2 ? "Material 3" : "عادي") + " — " + this.th.nameAr, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m351lambda$showSettings$66$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("DEV", "المطور والشكاوى", "محمد السعيد علي", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m352lambda$showSettings$67$commimaxaiMainActivity(view);
            }
        }));
        if (Store.flag("devOpts", false)) {
            p.addView(row("DEV+", "خيارات المطور", "ألوان مخصصة لكل عنصر", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda20
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m353lambda$showSettings$68$commimaxaiMainActivity(view);
                }
            }));
        }
        setPage(p);
    }

    /* renamed from: lambda$showSettings$49$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m334lambda$showSettings$49$commimaxaiMainActivity(View v) {
        openSub("profile");
    }

    /* renamed from: lambda$showSettings$50$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m335lambda$showSettings$50$commimaxaiMainActivity(View v) {
        openSub("ai");
    }

    /* renamed from: lambda$showSettings$51$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m336lambda$showSettings$51$commimaxaiMainActivity(View v) {
        openSub("models");
    }

    /* renamed from: lambda$showSettings$52$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m337lambda$showSettings$52$commimaxaiMainActivity(View v) {
        openSub("prompt");
    }

    /* renamed from: lambda$showSettings$53$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m338lambda$showSettings$53$commimaxaiMainActivity(View v) {
        openSub("mem");
    }

    /* renamed from: lambda$showSettings$54$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m339lambda$showSettings$54$commimaxaiMainActivity(View v) {
        openSub("dl");
    }

    /* renamed from: lambda$showSettings$55$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m340lambda$showSettings$55$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) BrowserActivity.class));
    }

    /* renamed from: lambda$showSettings$56$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m341lambda$showSettings$56$commimaxaiMainActivity(View v) {
        Intent bi = new Intent(this, (Class<?>) BrowserActivity.class);
        bi.putExtra("manage_shortcuts", true);
        startActivity(bi);
    }

    /* renamed from: lambda$showSettings$57$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m342lambda$showSettings$57$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) TerminalActivity.class));
    }

    /* renamed from: lambda$showSettings$58$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m343lambda$showSettings$58$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) AgentActivity.class));
    }

    /* renamed from: lambda$showSettings$59$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m344lambda$showSettings$59$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) ExtensionManagerActivity.class));
    }

    /* renamed from: lambda$showSettings$60$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m345lambda$showSettings$60$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) ExtensionActivity.class));
    }

    /* renamed from: lambda$showSettings$61$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m346lambda$showSettings$61$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) CapabilityActivity.class));
    }

    /* renamed from: lambda$showSettings$62$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m347lambda$showSettings$62$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) DeveloperStudioActivity.class));
    }

    /* renamed from: lambda$showSettings$63$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m348lambda$showSettings$63$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) ThemeStudioActivity.class));
    }

    /* renamed from: lambda$showSettings$64$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m349lambda$showSettings$64$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) RemotePcActivity.class));
    }

    /* renamed from: lambda$showSettings$65$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m350lambda$showSettings$65$commimaxaiMainActivity(View v) {
        startActivity(new Intent(this, (Class<?>) BackupActivity.class));
    }

    /* renamed from: lambda$showSettings$66$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m351lambda$showSettings$66$commimaxaiMainActivity(View v) {
        openSub("look");
    }

    /* renamed from: lambda$showSettings$67$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m352lambda$showSettings$67$commimaxaiMainActivity(View v) {
        openSub("dev");
    }

    /* renamed from: lambda$showSettings$68$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m353lambda$showSettings$68$commimaxaiMainActivity(View v) {
        openSub("devopts");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    void openSub(String s) {
        char c;
        String t;
        this.sub = s;
        LinearLayout p = page();
        switch (s.hashCode()) {
            case -1068799382:
                if (s.equals("models")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case -979805852:
                if (s.equals("prompt")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -309425751:
                if (s.equals("profile")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 3112:
                if (s.equals("ai")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 3208:
                if (s.equals("dl")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 107989:
                if (s.equals("mem")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 3327647:
                if (s.equals("look")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 1559992757:
                if (s.equals("devopts")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                t = "الملف الشخصي";
                pProfile(p);
                break;
            case 1:
                t = "الذكاء الاصطناعي";
                pAi(p);
                break;
            case 2:
                t = "البرمبت";
                pPrompt(p);
                break;
            case 3:
                t = "الذاكرة";
                pMem(p);
                break;
            case 4:
                t = "إعدادات التنزيل";
                pDl(p);
                break;
            case 5:
                t = "النماذج المجانية";
                pModels(p);
                break;
            case 6:
                t = "المظهر";
                pLook(p);
                break;
            case 7:
                t = "خيارات المطور";
                pDevOpts(p);
                break;
            default:
                t = "المطور والشكاوى";
                pDev(p);
                break;
        }
        header(t, true, false);
        setPage(p);
    }

    void pProfile(LinearLayout p) {
        p.removeAllViews();
        p.addView(note("هذا ملف شخصي محلي اختياري. لا يوجد تسجيل دخول أو حساب سحابي."));
        final EditText displayName = field(p, "الاسم الذي يظهر داخل التطبيق", Store.profileName(), false, false);
        p.addView(btn("حفظ الاسم", this.AC, this.ON, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda84
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m304lambda$pProfile$69$commimaxaiMainActivity(displayName, view);
            }
        }));
        p.addView(note(this.chats.size() + " محادثة — " + this.mem.size() + " عنصر في الذاكرة"));
        p.addView(note("المحادثات والذاكرة والإعدادات محفوظة محلياً على جهازك."));
        p.addView(btn("مسح بيانات التطبيق المحلية", this.SF, this.ER, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda85
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m306lambda$pProfile$71$commimaxaiMainActivity(view);
            }
        }));
    }

    /* renamed from: lambda$pProfile$69$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m304lambda$pProfile$69$commimaxaiMainActivity(EditText displayName, View v) {
        String chosen = displayName.getText().toString().trim();
        Store.setProfileName(chosen);
        toast("تم حفظ الاسم على هذا الجهاز");
    }

    /* renamed from: lambda$pProfile$71$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m306lambda$pProfile$71$commimaxaiMainActivity(View v) {
        confirm("سيتم حذف المحادثات والذاكرة والبرمبت والاسم المحلي فقط. هل تريد المتابعة؟", new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda100
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m305lambda$pProfile$70$commimaxaiMainActivity();
            }
        });
    }

    /* renamed from: lambda$pProfile$70$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m305lambda$pProfile$70$commimaxaiMainActivity() {
        Store.clearLocalData();
        reload();
        showSettings();
    }

    void pAi(LinearLayout p) {
        String str;
        if (Store.hasCustomKey()) {
            str = "تستخدم مفتاحك الخاص حالياً. امسحه من الخانة للعودة إلى المفتاح المدمج.";
        } else {
            str = "التطبيق يعمل مباشرة بمفتاح مدمج ومشفّر بداخله، فلا تحتاج لإدخال شيء. يمكنك اختيارياً إضافة مفتاحك الخاص ليُستخدم بدلاً منه.";
        }
        p.addView(box(str));
        EditText k = field(p, "مفتاحك الخاص (اختياري)", Store.get("key", ""), true, true);
        k.setHint("sk-or-…");
        k.addTextChangedListener(watcher(new Txt() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda44
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str2) {
                Store.put("key", str2.trim());
            }
        }));
        final TextView res = note("");
        p.addView(btn("اختبار الاتصال", this.SF2, this.TX, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda45
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m278lambda$pAi$75$commimaxaiMainActivity(res, view);
            }
        }));
        p.addView(res);
        p.addView(row("MDL", "النموذج الحالي", Store.model().isEmpty() ? "اختيار تلقائي من النماذج المجانية" : Store.model(), new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda46
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m279lambda$pAi$76$commimaxaiMainActivity(view);
            }
        }));
        this.fAudio = field(p, "نموذج الصور والصوت (فارغ = نفس نموذج النص)", Store.mediaModel(), false, true);
        this.fAudio.addTextChangedListener(watcher(new Txt() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda47
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str2) {
                Store.put("mediaModel", str2.trim());
            }
        }));
        final TextView tl = tv("الإبداع (الحرارة): " + Store.temp(), this.MUT, 13.0f);
        tl.setPadding(0, dp(12), 0, dp(4));
        p.addView(tl);
        SeekBar sb = new SeekBar(this);
        sb.setMax(15);
        sb.setProgress((int) Math.round(Store.temp() * 10.0d));
        sb.getProgressDrawable().setTint(this.AC);
        sb.getThumb().setTint(this.AC);
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.mimax.ai.MainActivity.4
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar s, int v, boolean u) {
                Store.put("temp", String.valueOf(v / 10.0d));
                tl.setText("الإبداع (الحرارة): " + (v / 10.0d));
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar s) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar s) {
            }
        });
        p.addView(sb, new LinearLayout.LayoutParams(-1, -2));
        p.addView(new View(this), new LinearLayout.LayoutParams(-1, dp(12)));
        p.addView(toggle("عرض الرد تدريجياً أثناء الكتابة", Store.flag("stream", true), "stream"));
        p.addView(toggle("حفظ المعلومات تلقائياً في الذاكرة", Store.flag("autoMem", true), "autoMem"));
        p.addView(toggle("تذكّر المحادثات السابقة", Store.flag("recall", true), "recall"));
        p.addView(toggle("حركة الخلفية (تُطبَّق عند إعادة فتح التطبيق)", Store.flag("motion", true), "motion"));
        p.addView(note("اختيار نموذج غير مجاني يستهلك من رصيد المفتاح. الحفظ التلقائي للذاكرة يرسل مقطعاً قصيراً من كل حوار إلى النموذج."));
    }

    /* renamed from: lambda$pAi$75$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m278lambda$pAi$75$commimaxaiMainActivity(final TextView res, View v) {
        res.setText("جارٍ الاختبار…");
        new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m277lambda$pAi$74$commimaxaiMainActivity(res);
            }
        }).start();
    }

    /* renamed from: lambda$pAi$74$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m277lambda$pAi$74$commimaxaiMainActivity(final TextView res) {
        String m;
        try {
            m = Api.keyInfo(Store.key());
        } catch (Exception e) {
            m = "فشل: " + e.getMessage();
        }
        final String fm = m;
        this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda67
            @Override // java.lang.Runnable
            public final void run() {
                res.setText(fm);
            }
        });
    }

    /* renamed from: lambda$pAi$76$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m279lambda$pAi$76$commimaxaiMainActivity(View v) {
        openSub("models");
    }

    void pModels(final LinearLayout p) {
        p.removeAllViews();
        p.addView(note("هذه النماذج المجانية المتاحة حالياً على OpenRouter، ومميزات كل نموذج مأخوذة من بيانات الموقع. اختر نموذجاً ويبقى مختاراً حتى تغيّره. قد تفرض النماذج المجانية حدّاً على عدد الطلبات."));
        final List<Models.M> all = Models.load();
        long t0 = 0;
        try {
            t0 = Long.parseLong(Store.get("freeModelsTs", "0"));
        } catch (Exception e) {
        }
        long ts = t0;
        final Runnable refresh = new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda78
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m299lambda$pModels$81$commimaxaiMainActivity(p);
            }
        };
        p.addView(btn(ts == 0 ? "جلب القائمة من الموقع" : "تحديث القائمة (" + all.size() + " نموذج)", this.AC, this.ON, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda79
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                refresh.run();
            }
        }));
        if (all.isEmpty()) {
            p.addView(note("لم تُجلب القائمة بعد. اضغط الزر أعلاه (يلزم اتصال بالإنترنت)."));
            if (ts == 0) {
                refresh.run();
            }
        }
        boolean auto = Store.model().isEmpty();
        p.addView(modelCard("اختيار تلقائي", "يختار التطبيق أفضل نموذج مجاني يدعم الأدوات وبأكبر سياق" + (Store.get("autoModel", "").isEmpty() ? "" : "\nالحالي: " + Store.get("autoModel", "")), "", auto, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda80
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m300lambda$pModels$83$commimaxaiMainActivity(p, view);
            }
        }));
        EditText f = new EditText(this);
        f.setHint("بحث في النماذج");
        f.setHintTextColor(this.MUT);
        f.setTextColor(this.TX);
        f.setBackground(rr(this.SF, 14, this.LN));
        f.setPadding(dp(14), dp(10), dp(14), dp(10));
        f.setSingleLine(true);
        LinearLayout.LayoutParams fp = new LinearLayout.LayoutParams(-1, -2);
        fp.setMargins(0, dp(6), 0, dp(10));
        if (!all.isEmpty()) {
            p.addView(f, fp);
        }
        final LinearLayout listBox = new LinearLayout(this);
        listBox.setOrientation(1);
        p.addView(listBox);
        Txt draw = new Txt() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda81
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str) {
                MainActivity.this.m303lambda$pModels$86$commimaxaiMainActivity(listBox, all, p, str);
            }
        };
        f.addTextChangedListener(watcher(draw));
        draw.on("");
    }

    /* renamed from: lambda$pModels$81$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m299lambda$pModels$81$commimaxaiMainActivity(final LinearLayout p) {
        if (this.fetchingModels) {
            return;
        }
        this.fetchingModels = true;
        toast("جارٍ جلب القائمة…");
        new Thread(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m298lambda$pModels$80$commimaxaiMainActivity(p);
            }
        }).start();
    }

    /* renamed from: lambda$pModels$80$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m298lambda$pModels$80$commimaxaiMainActivity(final LinearLayout p) {
        try {
            List<Models.M> l = Models.parseFree(Api.models());
            if (l.isEmpty()) {
                throw new Exception("لم يرجع الموقع أي نموذج مجاني");
            }
            Models.save(l);
            this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m296lambda$pModels$78$commimaxaiMainActivity(p);
                }
            });
        } catch (Exception e) {
            final String m = String.valueOf(e.getMessage());
            this.ui.post(new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda28
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.m297lambda$pModels$79$commimaxaiMainActivity(m);
                }
            });
        }
    }

    /* renamed from: lambda$pModels$78$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m296lambda$pModels$78$commimaxaiMainActivity(LinearLayout p) {
        this.fetchingModels = false;
        if ("models".equals(this.sub)) {
            pModels(p);
        }
    }

    /* renamed from: lambda$pModels$79$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m297lambda$pModels$79$commimaxaiMainActivity(String m) {
        this.fetchingModels = false;
        toast("تعذر جلب القائمة: " + m);
    }

    /* renamed from: lambda$pModels$83$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m300lambda$pModels$83$commimaxaiMainActivity(LinearLayout p, View v) {
        Store.put("model", "");
        Store.put("autoModel", "");
        toast("تم: اختيار تلقائي");
        pModels(p);
    }

    /* renamed from: lambda$pModels$86$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m303lambda$pModels$86$commimaxaiMainActivity(LinearLayout listBox, List all, final LinearLayout p, String q) {
        listBox.removeAllViews();
        String qq = q.trim().toLowerCase();
        int shown = 0;
        Iterator it = all.iterator();
        while (it.hasNext()) {
            final Models.M m = (Models.M) it.next();
            if (qq.isEmpty() || m.id.toLowerCase().contains(qq) || m.name.toLowerCase().contains(qq)) {
                int shown2 = shown + 1;
                boolean sel = m.id.equals(Store.model());
                listBox.addView(modelCard(m.name, m.id + "\n" + m.desc, Models.features(m), sel, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda68
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        MainActivity.this.m301lambda$pModels$84$commimaxaiMainActivity(m, p, view);
                    }
                }));
                if (m.image || m.audio) {
                    boolean mediaSelected = m.id.equals(Store.mediaModel());
                    listBox.addView(btn((mediaSelected ? "✓ " : "") + "استخدام للصور والصوت", mediaSelected ? this.SF2 : this.SF, mediaSelected ? this.AC : this.TX, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda69
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            MainActivity.this.m302lambda$pModels$85$commimaxaiMainActivity(m, p, view);
                        }
                    }));
                }
                shown = shown2;
            }
        }
        if (shown != 0 || all.isEmpty()) {
            return;
        }
        listBox.addView(note("لا نتائج"));
    }

    /* renamed from: lambda$pModels$84$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m301lambda$pModels$84$commimaxaiMainActivity(Models.M m, LinearLayout p, View v) {
        Store.put("model", m.id);
        Store.setFlag("modelChosen", true);
        toast("تم اختيار: " + m.name);
        pModels(p);
    }

    /* renamed from: lambda$pModels$85$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m302lambda$pModels$85$commimaxaiMainActivity(Models.M m, LinearLayout p, View v) {
        Store.put("mediaModel", m.id);
        toast("تم اختيار نموذج الوسائط: " + m.name);
        pModels(p);
    }

    View modelCard(String name, String sub1, String feats, boolean selected, View.OnClickListener l) {
        LinearLayout c = new LinearLayout(this);
        c.setOrientation(1);
        c.setPadding(dp(14), dp(12), dp(14), dp(12));
        c.setBackground(rr(selected ? this.SF2 : this.SF, 18, this.LN));
        TextView n = tv((selected ? "✓ " : "") + name, selected ? this.AC : this.TX, 15.0f);
        n.setTypeface(Typeface.DEFAULT_BOLD);
        n.setTextDirection(1);
        c.addView(n);
        if (!feats.isEmpty()) {
            TextView ft = tv(feats, this.AC, 12.5f);
            ft.setPadding(0, dp(4), 0, dp(2));
            ft.setLineSpacing(0.0f, 1.2f);
            c.addView(ft);
        }
        TextView d = tv(sub1, this.MUT, 12.0f);
        d.setLineSpacing(0.0f, 1.2f);
        d.setTextDirection(1);
        c.addView(d);
        c.setOnClickListener(l);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = dp(8);
        c.setLayoutParams(lp);
        return c;
    }

    void pFont(LinearLayout p) {
        p.addView(note("الخط"));
        String cur = Store.get("fontFam", "");
        String curName = cur.startsWith("file:") ? "خط مخصص من ملف" : "الافتراضي";
        for (String[] f : FONTS) {
            if (f[1].equals(cur)) {
                curName = f[0];
            }
        }
        p.addView(row("Aa", "نوع الخط", curName, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda86
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m288lambda$pFont$88$commimaxaiMainActivity(view);
            }
        }));
        int pct = 100;
        try {
            pct = Integer.parseInt(Store.get("fontScale", "100"));
        } catch (Exception e) {
        }
        final TextView tl = tv("حجم الخط: " + pct + "%", this.MUT, 13.0f);
        tl.setPadding(0, dp(10), 0, dp(4));
        p.addView(tl);
        SeekBar sb = new SeekBar(this);
        sb.setMax(26);
        sb.setProgress((pct - 70) / 5);
        sb.getProgressDrawable().setTint(this.AC);
        sb.getThumb().setTint(this.AC);
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.mimax.ai.MainActivity.5
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar s, int v, boolean u) {
                tl.setText("حجم الخط: " + ((v * 5) + 70) + "%");
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar s) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar s) {
                Store.put("fontScale", String.valueOf((s.getProgress() * 5) + 70));
                MainActivity.this.applyLook();
            }
        });
        p.addView(sb, new LinearLayout.LayoutParams(-1, -2));
        p.addView(note("يُطبَّق الحجم والنوع على كل التطبيق عند ترك المؤشر."));
    }

    /* renamed from: lambda$pFont$88$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m288lambda$pFont$88$commimaxaiMainActivity(View v) {
        List<String> labels = new ArrayList<>();
        for (String[] f : FONTS) {
            labels.add(f[0]);
        }
        labels.add("خط من ملف (ttf / otf)…");
        gb().setTitle("نوع الخط").setItems((CharSequence[]) labels.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda70
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.m287lambda$pFont$87$commimaxaiMainActivity(dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$pFont$87$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m287lambda$pFont$87$commimaxaiMainActivity(DialogInterface d, int w) {
        if (w >= FONTS.length) {
            pickFontFile();
        } else {
            Store.put("fontFam", FONTS[w][1]);
            applyLook();
        }
    }

    void pickFontFile() {
        final List<File> found = new ArrayList<>();
        File root = Environment.getExternalStorageDirectory();
        File[] dirs = {new File(root, "Download"), new File(root, "Download/Telegram"), new File(root, "Fonts"), new File(root, "Documents"), root};
        for (File d : dirs) {
            File[] l = d.listFiles();
            if (l != null) {
                for (File f : l) {
                    String n = f.getName().toLowerCase();
                    if (f.isFile() && (n.endsWith(".ttf") || n.endsWith(".otf"))) {
                        found.add(f);
                    }
                }
            }
        }
        if (found.isEmpty()) {
            input("مسار ملف الخط (ttf/otf)", root.getPath() + "/Download/", new Txt() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda42
                @Override // com.mimax.ai.MainActivity.Txt
                public final void on(String str) {
                    MainActivity.this.m312lambda$pickFontFile$89$commimaxaiMainActivity(str);
                }
            });
            return;
        }
        String[] names = new String[found.size()];
        for (int i = 0; i < names.length; i++) {
            names[i] = found.get(i).getName();
        }
        gb().setTitle("اختر خطاً").setItems(names, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda43
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                MainActivity.this.m313lambda$pickFontFile$90$commimaxaiMainActivity(found, dialogInterface, i2);
            }
        }).show();
    }

    /* renamed from: lambda$pickFontFile$89$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m312lambda$pickFontFile$89$commimaxaiMainActivity(String s) {
        useFont(new File(s.trim()));
    }

    /* renamed from: lambda$pickFontFile$90$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m313lambda$pickFontFile$90$commimaxaiMainActivity(List found, DialogInterface d, int w) {
        useFont((File) found.get(w));
    }

    void useFont(File f) {
        try {
            Typeface t = Typeface.createFromFile(f);
            if (t == null) {
                throw new Exception("ملف خط غير صالح");
            }
            File dst = new File(getFilesDir(), "font_" + System.currentTimeMillis() + ".ttf");
            ZipScreen.copy(f, dst);
            Store.put("fontFam", "file:" + dst.getPath());
            applyLook();
        } catch (Throwable e) {
            showError("تعذر استخدام الخط: " + (e.getMessage() == null ? "الملف غير صالح أو لا يمكن قراءته" : e.getMessage()));
        }
    }

    static String hexOf(int c) {
        return String.format("#%08X", Integer.valueOf(c));
    }

    Drawable swatch(int c) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(c);
        g.setCornerRadius(dp(10));
        g.setStroke(dp(1), -2004318072);
        return g;
    }

    void pickColor(String title, int initial, final IntCb cb) {
        char c;
        int i;
        float f;
        final float[] hsv = new float[3];
        Color.colorToHSV(initial, hsv);
        final int[] al = {Color.alpha(initial)};
        int i2 = 0;
        final boolean[] lock = {false};
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(1);
        box.setPadding(dp(20), dp(10), dp(20), 0);
        final View prev = new View(this);
        box.addView(prev, new LinearLayout.LayoutParams(-1, dp(56)));
        final EditText hex = new EditText(this);
        hex.setTypeface(Typeface.MONOSPACE);
        hex.setSingleLine(true);
        hex.setTextColor(this.TX);
        hex.setTextDirection(3);
        hex.setTag(R.id.mm_font, Boolean.TRUE);
        box.addView(hex, new LinearLayout.LayoutParams(-1, -2));
        final SeekBar[] bars = new SeekBar[4];
        String[] labs = {"الصبغة", "التشبّع", "السطوع", "الشفافية"};
        int[] max = {360, 100, 100, ByteCode.IMPDEP2};
        int i3 = 4;
        final Runnable upd = new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda108
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m310lambda$pickColor$91$commimaxaiMainActivity(al, hsv, prev, lock, hex);
            }
        };
        int i4 = 0;
        while (i4 < i3) {
            View prev2 = prev;
            final int k = i4;
            TextView l = tv(labs[i4], this.MUT, 12.0f);
            l.setPadding(i2, dp(6), i2, i2);
            box.addView(l);
            SeekBar sb = new SeekBar(this);
            sb.setMax(max[i4]);
            sb.getProgressDrawable().setTint(this.AC);
            sb.getThumb().setTint(this.AC);
            if (i4 == 0) {
                f = hsv[i2];
            } else if (i4 == 1) {
                f = 100.0f * hsv[1];
            } else {
                c = 2;
                i = i4 == 2 ? (int) (100.0f * hsv[2]) : al[i2];
                sb.setProgress(i);
                LinearLayout box2 = box;
                sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.mimax.ai.MainActivity.6
                    @Override // android.widget.SeekBar.OnSeekBarChangeListener
                    public void onProgressChanged(SeekBar s, int v, boolean u) {
                        if (u) {
                            if (k == 0) {
                                hsv[0] = v;
                            } else if (k == 1) {
                                hsv[1] = v / 100.0f;
                            } else if (k == 2) {
                                hsv[2] = v / 100.0f;
                            } else {
                                al[0] = v;
                            }
                            upd.run();
                        }
                    }

                    @Override // android.widget.SeekBar.OnSeekBarChangeListener
                    public void onStartTrackingTouch(SeekBar s) {
                    }

                    @Override // android.widget.SeekBar.OnSeekBarChangeListener
                    public void onStopTrackingTouch(SeekBar s) {
                    }
                });
                bars[i4] = sb;
                box2.addView(sb, new LinearLayout.LayoutParams(-1, -2));
                i4++;
                prev = prev2;
                box = box2;
                i3 = 4;
                i2 = i2;
            }
            i = (int) f;
            c = 2;
            sb.setProgress(i);
            LinearLayout box22 = box;
            sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.mimax.ai.MainActivity.6
                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar s, int v, boolean u) {
                    if (u) {
                        if (k == 0) {
                            hsv[0] = v;
                        } else if (k == 1) {
                            hsv[1] = v / 100.0f;
                        } else if (k == 2) {
                            hsv[2] = v / 100.0f;
                        } else {
                            al[0] = v;
                        }
                        upd.run();
                    }
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStartTrackingTouch(SeekBar s) {
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStopTrackingTouch(SeekBar s) {
                }
            });
            bars[i4] = sb;
            box22.addView(sb, new LinearLayout.LayoutParams(-1, -2));
            i4++;
            prev = prev2;
            box = box22;
            i3 = 4;
            i2 = i2;
        }
        final View prev3 = prev;
        hex.addTextChangedListener(watcher(new Txt() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda109
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str) {
                MainActivity.this.m311lambda$pickColor$92$commimaxaiMainActivity(lock, hsv, al, bars, prev3, str);
            }
        }));
        upd.run();
        gb().setTitle(title).setView(box).setPositiveButton("تطبيق", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda110
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                MainActivity.IntCb.this.on(Color.HSVToColor(al[0], hsv));
            }
        }).setNegativeButton("إلغاء", null).show();
    }

    /* renamed from: lambda$pickColor$91$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m310lambda$pickColor$91$commimaxaiMainActivity(int[] al, float[] hsv, View prev, boolean[] lock, EditText hex) {
        int c = Color.HSVToColor(al[0], hsv);
        prev.setBackground(swatch(c));
        if (!lock[0]) {
            lock[0] = true;
            hex.setText(hexOf(c));
            lock[0] = false;
        }
    }

    /* renamed from: lambda$pickColor$92$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m311lambda$pickColor$92$commimaxaiMainActivity(boolean[] lock, float[] hsv, int[] al, SeekBar[] bars, View prev, String s) {
        if (lock[0]) {
            return;
        }
        String t = s.trim();
        if (t.startsWith("#")) {
            t = t.substring(1);
        }
        try {
            long v = Long.parseLong(t, 16);
            int c = t.length() <= 6 ? (-16777216) | ((int) v) : (int) v;
            if (t.length() == 6 || t.length() == 8) {
                Color.colorToHSV(c, hsv);
                al[0] = Color.alpha(c);
                lock[0] = true;
                bars[0].setProgress((int) hsv[0]);
                bars[1].setProgress((int) (hsv[1] * 100.0f));
                bars[2].setProgress((int) (hsv[2] * 100.0f));
                bars[3].setProgress(al[0]);
                prev.setBackground(swatch(c));
                lock[0] = false;
            }
        } catch (Exception e) {
        }
    }

    View colorRow(final String key, final String label, final int color, boolean elementOverride) {
        LinearLayout r = new LinearLayout(this);
        r.setGravity(16);
        r.setPadding(dp(12), dp(10), dp(12), dp(10));
        r.setBackground(rr(this.SF, 12, this.LN));
        final View sw = new View(this);
        sw.setBackground(swatch(color == 0 ? 0 : color));
        r.addView(sw, new LinearLayout.LayoutParams(dp(36), dp(36)));
        LinearLayout m = new LinearLayout(this);
        m.setOrientation(1);
        m.addView(tv(label, this.TX, 14.0f));
        final TextView hv = tv(color == 0 ? "افتراضي" : hexOf(color), this.MUT, 12.0f);
        m.addView(hv);
        LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        mp.setMarginStart(dp(12));
        r.addView(m, mp);
        r.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda106
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m265lambda$colorRow$95$commimaxaiMainActivity(label, key, color, sw, hv, view);
            }
        });
        if (elementOverride) {
            r.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda107
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return MainActivity.this.m266lambda$colorRow$96$commimaxaiMainActivity(key, sw, hv, view);
                }
            });
        }
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = dp(8);
        r.setLayoutParams(lp);
        return r;
    }

    /* renamed from: lambda$colorRow$95$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m265lambda$colorRow$95$commimaxaiMainActivity(String label, final String key, int color, final View sw, final TextView hv, View v) {
        pickColor(label, pend.containsKey(key) ? pend.get(key).intValue() : color == 0 ? this.AC : color, new IntCb() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda37
            @Override // com.mimax.ai.MainActivity.IntCb
            public final void on(int i) {
                MainActivity.this.m264lambda$colorRow$94$commimaxaiMainActivity(key, sw, hv, i);
            }
        });
    }

    /* renamed from: lambda$colorRow$94$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m264lambda$colorRow$94$commimaxaiMainActivity(String key, View sw, TextView hv, int c) {
        pend.put(key, Integer.valueOf(c));
        sw.setBackground(swatch(c));
        hv.setText(hexOf(c) + " (غير مطبَّق)");
    }

    /* renamed from: lambda$colorRow$96$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ boolean m266lambda$colorRow$96$commimaxaiMainActivity(String key, View sw, TextView hv, View v) {
        pend.put(key, 0);
        sw.setBackground(swatch(0));
        hv.setText("افتراضي (غير مطبَّق)");
        return true;
    }

    void pDevOpts(LinearLayout p) {
        p.addView(note("خيارات متقدمة للمطور. اضغط على أي لون لتغييره ثم «تطبيق وإعادة تحميل». الضغط المطوّل على لون عنصر يعيده للافتراضي."));
        p.addView(toggleCb("تفعيل الألوان المخصصة", Store.flag("ccOn", false), new CompoundButton.OnCheckedChangeListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda96
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                MainActivity.this.m284lambda$pDevOpts$97$commimaxaiMainActivity(compoundButton, z);
            }
        }));
        p.addView(note("ألوان الثيم"));
        String[] keys = {"base", "surface", "surface2", "line", "tx", "mut", "ac", "er", "b0", "b1", "b2", "b3"};
        String[] labels = {"الخلفية", "السطح (البطاقات)", "السطح القوي (الأشرطة والنوافذ)", "الحدود والخطوط", "لون النص", "النص الثانوي", "لون التمييز", "لون الخطأ", "بقعة الضوء 1 (زجاج)", "بقعة الضوء 2", "بقعة الضوء 3", "بقعة الضوء 4"};
        int[] cur = {this.th.base, this.th.surface, this.th.surface2, this.th.line, this.th.tx, this.th.mut, this.th.ac, this.th.er, this.th.blobs[0], this.th.blobs[1], this.th.blobs[2], this.th.blobs[3]};
        for (int i = 0; i < keys.length; i++) {
            p.addView(colorRow(keys[i], labels[i], pend.containsKey(keys[i]) ? pend.get(keys[i]).intValue() : cur[i], false));
        }
        p.addView(note("ألوان عناصر محددة"));
        String[] k2 = {"bubU", "bubA", "top", "nav", "glass"};
        String[] l2 = {"فقاعة رسائلي", "فقاعة ردود الذكاء الاصطناعي", "الشريط العلوي", "الشريط السفلي", "لون الزجاج (للنمط الزجاجي)"};
        for (int i2 = 0; i2 < k2.length; i2++) {
            p.addView(colorRow(k2[i2], l2[i2], pend.containsKey(k2[i2]) ? pend.get(k2[i2]).intValue() : Store.cc(k2[i2], 0), true));
        }
        p.addView(btn("تطبيق وإعادة تحميل", this.AC, this.ON, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda97
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m285lambda$pDevOpts$98$commimaxaiMainActivity(view);
            }
        }));
        p.addView(btn("إعادة ضبط كل الألوان", this.SF2, this.TX, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda98
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m283lambda$pDevOpts$100$commimaxaiMainActivity(view);
            }
        }));
    }

    /* renamed from: lambda$pDevOpts$97$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m284lambda$pDevOpts$97$commimaxaiMainActivity(CompoundButton cb, boolean c) {
        Store.setFlag("ccOn", c);
        applyDev();
    }

    /* renamed from: lambda$pDevOpts$98$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m285lambda$pDevOpts$98$commimaxaiMainActivity(View v) {
        for (Map.Entry<String, Integer> e : pend.entrySet()) {
            Store.setCc(e.getKey(), e.getValue().intValue());
        }
        pend.clear();
        Store.setFlag("ccOn", true);
        applyDev();
    }

    /* renamed from: lambda$pDevOpts$100$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m283lambda$pDevOpts$100$commimaxaiMainActivity(View v) {
        confirm("حذف كل الألوان المخصصة والعودة للثيم؟", new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda77
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m286lambda$pDevOpts$99$commimaxaiMainActivity();
            }
        });
    }

    /* renamed from: lambda$pDevOpts$99$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m286lambda$pDevOpts$99$commimaxaiMainActivity() {
        pend.clear();
        Store.clearCc();
        applyDev();
    }

    void applyDev() {
        toSettings = true;
        reopenDev = true;
        recreate();
    }

    void applyLook() {
        toSettings = true;
        reopenLook = true;
        recreate();
    }

    void pLook(LinearLayout p) {
        p.addView(note("اختر نمط التصميم ثم الثيم. التغيير يُطبَّق فوراً ويبقى محفوظاً."));
        p.addView(toggleCb("الزجاج السائل", this.style == 1, new CompoundButton.OnCheckedChangeListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda9
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                MainActivity.this.m289lambda$pLook$101$commimaxaiMainActivity(compoundButton, z);
            }
        }));
        p.addView(toggleCb("Material 3", this.style == 2, new CompoundButton.OnCheckedChangeListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda10
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                MainActivity.this.m290lambda$pLook$102$commimaxaiMainActivity(compoundButton, z);
            }
        }));
        if (this.style == 2 && Build.VERSION.SDK_INT >= 31) {
            p.addView(toggleCb("ألوان ديناميكية من خلفية الجهاز", Store.flag("dynamic", true), new CompoundButton.OnCheckedChangeListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda12
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    MainActivity.this.m291lambda$pLook$103$commimaxaiMainActivity(compoundButton, z);
                }
            }));
        }
        if (this.style == 1) {
            p.addView(toggle("حركة الخلفية السائلة (عند إعادة فتح التطبيق)", Store.flag("motion", true), "motion"));
            p.addView(note("في الزجاج السائل: اسحب العدسة اللامعة في الشريط السفلي بين التبويبات."));
        }
        p.addView(new View(this), new LinearLayout.LayoutParams(-1, dp(6)));
        pTheme(p);
        pFont(p);
    }

    /* renamed from: lambda$pLook$101$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m289lambda$pLook$101$commimaxaiMainActivity(CompoundButton cb, boolean c) {
        int i;
        if (!c) {
            i = this.style == 1 ? 0 : 1;
            applyLook();
        }
        Store.setStyle(i);
        applyLook();
    }

    /* renamed from: lambda$pLook$102$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m290lambda$pLook$102$commimaxaiMainActivity(CompoundButton cb, boolean c) {
        int i;
        if (!c) {
            i = this.style == 2 ? 0 : 2;
            applyLook();
        }
        Store.setStyle(i);
        applyLook();
    }

    /* renamed from: lambda$pLook$103$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m291lambda$pLook$103$commimaxaiMainActivity(CompoundButton cb, boolean c) {
        Store.setFlag("dynamic", c);
        applyLook();
    }

    void pTheme(LinearLayout linearLayout) {
        linearLayout.addView(note("اختر الثيم. يُطبَّق فوراً على كل التطبيق ويبقى محفوظاً."));
        int i = 0;
        while (i < Theme.ALL.length) {
            final int idx = i;
            Theme t = Theme.ALL[i];
            LinearLayout c = new LinearLayout(this);
            c.setGravity(16);
            c.setPadding(dp(12), dp(12), dp(12), dp(12));
            c.setBackground(rr(i == Store.theme() ? this.SF2 : this.SF, 20, this.LN));
            View sw = new View(this);
            GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{t.blobs[0], t.blobs[1], t.blobs[2], t.blobs[3]});
            g.setCornerRadius(dp(16));
            g.setStroke(dp(2), t.base);
            sw.setBackground(g);
            c.addView(sw, new LinearLayout.LayoutParams(dp(60), dp(60)));
            LinearLayout m = new LinearLayout(this);
            m.setOrientation(1);
            TextView n = tv((i == Store.theme() ? "✓ " : "") + t.nameAr, i == Store.theme() ? this.AC : this.TX, 16.0f);
            n.setTypeface(Typeface.DEFAULT_BOLD);
            m.addView(n);
            m.addView(tv(t.descAr + (t.dark ? " — داكن" : " — فاتح"), this.MUT, 12.5f));
            LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(0, -2, 1.0f);
            mp.setMarginStart(dp(14));
            c.addView(m, mp);
            c.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda99
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m309lambda$pTheme$104$commimaxaiMainActivity(idx, view);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.bottomMargin = dp(10);
            linearLayout.addView(c, lp);
            i++;
        }
    }

    /* renamed from: lambda$pTheme$104$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m309lambda$pTheme$104$commimaxaiMainActivity(int idx, View v) {
        Store.setTheme(idx);
        toSettings = true;
        recreate();
    }

    void pPrompt(LinearLayout p) {
        p.addView(note("اكتب هنا تعليمات تُرسل مع كل محادثة لتحدد شخصية الذكاء الاصطناعي وأسلوبه. اتركها فارغة لاستخدام الافتراضي."));
        String[] names = {"مساعد عام", "مبرمج", "مترجم", "مدرّس"};
        final String[] texts = {DEFAULT_PROMPT, "أنت Mi_Max Ai، مهندس برمجيات خبير. اشرح بإيجاز ثم أعطِ كوداً كاملاً قابلاً للتشغيل داخل كتل كود، ونبّه على الأخطاء الشائعة. أجب بلغة المستخدم.", "أنت Mi_Max Ai، مترجم محترف. ترجم النص بدقة وبأسلوب طبيعي بين العربية والإنجليزية (أو اللغة المطلوبة) دون شرح إلا إذا طُلب.", "أنت Mi_Max Ai، مدرّس صبور. اشرح بخطوات بسيطة مع أمثلة، ثم اطرح سؤالاً قصيراً للتأكد من الفهم. أجب بلغة المستخدم."};
        final EditText e = field(p, "البرمبت", this.prompt, false, false);
        e.setMinLines(8);
        e.setGravity(8388659);
        e.setInputType(131073);
        e.setHint(DEFAULT_PROMPT);
        for (int i = 0; i < names.length; i++) {
            final int idx = i;
            p.addView(btn("قالب: " + names[i], this.SF2, this.TX, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda102
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    e.setText(texts[idx]);
                }
            }));
        }
        int i2 = this.AC;
        p.addView(btn("حفظ", i2, this.ON, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda103
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m307lambda$pPrompt$106$commimaxaiMainActivity(e, view);
            }
        }));
        p.addView(btn("استعادة الافتراضي", this.SF2, this.TX, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda104
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m308lambda$pPrompt$107$commimaxaiMainActivity(e, view);
            }
        }));
    }

    /* renamed from: lambda$pPrompt$106$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m307lambda$pPrompt$106$commimaxaiMainActivity(EditText e, View v) {
        this.prompt = e.getText().toString().trim();
        Store.setPrompt(this.prompt);
        toast("تم الحفظ");
    }

    /* renamed from: lambda$pPrompt$107$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m308lambda$pPrompt$107$commimaxaiMainActivity(EditText e, View v) {
        this.prompt = "";
        Store.setPrompt("");
        e.setText("");
        toast("تمت الاستعادة");
    }

    void pMem(final LinearLayout p) {
        p.removeAllViews();
        p.addView(note("هذه المعلومات تُرسل مع المحادثات ليعرف الذكاء الاصطناعي من أنت. يمكنك إضافتها أو حذفها."));
        final EditText e = field(p, "أضف معلومة", "", false, false);
        e.setHint("مثال: اسمي محمد وأحب البرمجة");
        p.addView(btn("إضافة", this.AC, this.ON, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda112
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m292lambda$pMem$108$commimaxaiMainActivity(e, p, view);
            }
        }));
        if (this.mem.isEmpty()) {
            p.addView(note("الذاكرة فارغة."));
            return;
        }
        Iterator it = new ArrayList(this.mem).iterator();
        while (it.hasNext()) {
            final String m = (String) it.next();
            View r = row("•", m, "اضغط للحذف", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda113
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MainActivity.this.m293lambda$pMem$109$commimaxaiMainActivity(m, p, view);
                }
            });
            p.addView(r);
        }
        p.addView(btn("مسح كل الذاكرة", this.SF, this.ER, new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda114
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m295lambda$pMem$111$commimaxaiMainActivity(p, view);
            }
        }));
    }

    /* renamed from: lambda$pMem$108$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m292lambda$pMem$108$commimaxaiMainActivity(EditText e, LinearLayout p, View v) {
        String t = e.getText().toString().trim();
        if (t.isEmpty()) {
            return;
        }
        this.mem.add(t);
        Store.saveMem(this.mem);
        pMem(p);
    }

    /* renamed from: lambda$pMem$109$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m293lambda$pMem$109$commimaxaiMainActivity(String m, LinearLayout p, View v) {
        this.mem.remove(m);
        Store.saveMem(this.mem);
        pMem(p);
    }

    /* renamed from: lambda$pMem$111$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m295lambda$pMem$111$commimaxaiMainActivity(final LinearLayout p, View v) {
        confirm("مسح كل الذاكرة؟", new Runnable() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda101
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.m294lambda$pMem$110$commimaxaiMainActivity(p);
            }
        });
    }

    /* renamed from: lambda$pMem$110$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m294lambda$pMem$110$commimaxaiMainActivity(LinearLayout p) {
        this.mem.clear();
        Store.saveMem(this.mem);
        pMem(p);
    }

    void pDl(LinearLayout p) {
        p.addView(box("تيك توك يعمل مباشرة. يوتيوب ومواقع أخرى تحتاج خادم تنزيل خارجياً (متوافق مع Cobalt API) لأن الهاتف وحده لا يستطيع تنزيلها."));
        EditText a = field(p, "رابط خادم التنزيل (اختياري)", Store.get("dlApi", ""), false, true);
        a.setHint("https://your-server.example/");
        a.addTextChangedListener(watcher(new Txt() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda32
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str) {
                Store.put("dlApi", str.trim());
            }
        }));
        EditText k = field(p, "مفتاح الخادم (إن وُجد)", Store.get("dlKey", ""), true, true);
        k.addTextChangedListener(watcher(new Txt() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda33
            @Override // com.mimax.ai.MainActivity.Txt
            public final void on(String str) {
                Store.put("dlKey", str.trim());
            }
        }));
    }

    void pDev(LinearLayout p) {
        TextView av = tv("M", this.ON, 34.0f);
        av.setGravity(17);
        av.setTypeface(Typeface.DEFAULT_BOLD);
        av.setBackground(rr(this.AC, 42, 0));
        LinearLayout.LayoutParams ap = new LinearLayout.LayoutParams(dp(84), dp(84));
        ap.gravity = 1;
        ap.topMargin = dp(12);
        p.addView(av, ap);
        TextView n = tv("محمد السعيد علي", this.TX, 20.0f);
        n.setGravity(17);
        n.setTypeface(Typeface.DEFAULT_BOLD);
        n.setPadding(0, dp(10), 0, dp(2));
        p.addView(n);
        TextView s = note("مطوّر Mi_Max Ai");
        s.setGravity(17);
        p.addView(s);
        p.addView(row("MAIL", "للشكاوى والاقتراحات", "mmgg3yn@gmail.com", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda87
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m280lambda$pDev$114$commimaxaiMainActivity(view);
            }
        }));
        p.addView(row("TT", "قناة تيك توك", "@xiaomi_12o", new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda88
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m281lambda$pDev$115$commimaxaiMainActivity(view);
            }
        }));
        TextView ver = note("الإصدار 3.0.0");
        ver.setGravity(17);
        ver.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.MainActivity$$ExternalSyntheticLambda89
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MainActivity.this.m282lambda$pDev$116$commimaxaiMainActivity(view);
            }
        });
        p.addView(ver);
    }

    /* renamed from: lambda$pDev$114$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m280lambda$pDev$114$commimaxaiMainActivity(View v) {
        Intent i = new Intent("android.intent.action.SENDTO", Uri.parse("mailto:mmgg3yn@gmail.com"));
        try {
            startActivity(i);
        } catch (Exception e) {
            toast("لا يوجد تطبيق بريد");
        }
    }

    /* renamed from: lambda$pDev$115$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m281lambda$pDev$115$commimaxaiMainActivity(View v) {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://www.tiktok.com/@xiaomi_12o")));
        } catch (Exception e) {
            toast("تعذر فتح الرابط");
        }
    }

    /* renamed from: lambda$pDev$116$com-mimax-ai-MainActivity, reason: not valid java name */
    /* synthetic */ void m282lambda$pDev$116$commimaxaiMainActivity(View v) {
        long now = System.currentTimeMillis();
        if (now - devTapT > 1500) {
            devTaps = 0;
        }
        devTapT = now;
        int i = devTaps + 1;
        devTaps = i;
        if (i >= 7 && !Store.flag("devOpts", false)) {
            Store.setFlag("devOpts", true);
            toast("خيارات المطور مفعّلة");
        }
    }
}
