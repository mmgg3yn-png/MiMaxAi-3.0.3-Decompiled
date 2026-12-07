package com.mimax.ai;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DownloadManager;
import android.content.ContentValues;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ShortcutInfo;
import android.content.pm.ShortcutManager;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.provider.MediaStore;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.webkit.CookieManager;
import android.webkit.DownloadListener;
import android.webkit.URLUtil;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.mimax.ai.BrowserActivity;
import com.mimax.ai.FastDownloadTask;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.javascript.Parser;

/* loaded from: classes4.dex */
public class BrowserActivity extends Activity {
    private static final String PREF = "mimax_browser";
    private int accentColor;
    private EditText address;
    private int baseColor;
    private FrameLayout browserArea;
    private Runnable downloadRefresh;
    private LinearLayout downloadRows;
    private volatile File fastFile;
    private FastDownloadTask fastTask;
    private volatile Uri fastUri;
    private int mutedColor;
    private ProgressBar progress;
    private LinearLayout root;
    private LinearLayout sideRail;
    private int surfaceColor;
    private LinearLayout tabStrip;
    private int textColor;
    private LinearLayout toolbar;
    private WebView web;
    private final ArrayList<WebView> tabViews = new ArrayList<>();
    private final ArrayList<String> tabTitles = new ArrayList<>();
    private int activeTab = 0;
    private Handler ui = new Handler(Looper.getMainLooper());
    private boolean desktop = false;
    private boolean immersive = false;
    private volatile long fastGot = 0;
    private volatile long fastTotal = -1;
    private volatile String fastState = "";

    private int dp(int n) {
        return Math.round(n * getResources().getDisplayMetrics().density);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toast(String s) {
        Toast.makeText(this, s, 0).show();
    }

    @Override // android.app.Activity
    public void onCreate(Bundle state) {
        super.onCreate(state);
        Store.init(this);
        Theme t = Theme.get(Store.theme());
        if (Store.flag("ccOn", false)) {
            t = Theme.custom(t);
        }
        this.baseColor = t.base;
        this.surfaceColor = t.surface;
        this.textColor = t.tx;
        this.mutedColor = t.mut;
        this.accentColor = t.ac;
        getWindow().setStatusBarColor(this.baseColor);
        getWindow().setNavigationBarColor(this.baseColor);
        this.root = new LinearLayout(this);
        this.root.setOrientation(1);
        this.root.setBackgroundColor(this.baseColor);
        this.toolbar = new LinearLayout(this);
        this.toolbar.setOrientation(1);
        this.toolbar.setPadding(dp(5), dp(3), dp(5), dp(2));
        this.toolbar.setBackgroundColor(this.surfaceColor);
        LinearLayout addressLine = new LinearLayout(this);
        addressLine.setGravity(16);
        this.address = new EditText(this);
        this.address.setSingleLine(true);
        this.address.setTextSize(13.0f);
        this.address.setHint("ابحث أو أدخل رابطاً");
        this.address.setTextColor(this.textColor);
        this.address.setHintTextColor(this.mutedColor);
        this.address.setInputType(17);
        this.address.setPadding(dp(10), 0, dp(8), 0);
        GradientDrawable fieldBg = new GradientDrawable();
        fieldBg.setColor(t.surface2);
        fieldBg.setCornerRadius(dp(12));
        fieldBg.setStroke(dp(1), t.line);
        this.address.setBackground(fieldBg);
        addressLine.addView(this.address, new LinearLayout.LayoutParams(0, dp(40), 1.0f));
        addButton(addressLine, "بحث", new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                BrowserActivity.this.m50lambda$onCreate$0$commimaxaiBrowserActivity();
            }
        }, 48);
        this.toolbar.addView(addressLine);
        this.root.addView(this.toolbar);
        HorizontalScrollView tabScroll = new HorizontalScrollView(this);
        tabScroll.setHorizontalScrollBarEnabled(false);
        this.tabStrip = new LinearLayout(this);
        this.tabStrip.setOrientation(0);
        tabScroll.addView(this.tabStrip);
        this.root.addView(tabScroll, new LinearLayout.LayoutParams(-1, dp(38)));
        this.progress = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        this.progress.setProgressTintList(ColorStateList.valueOf(this.accentColor));
        this.root.addView(this.progress, new LinearLayout.LayoutParams(-1, dp(2)));
        this.browserArea = new FrameLayout(this);
        this.web = createTab(null, true);
        this.sideRail = new LinearLayout(this);
        this.sideRail.setOrientation(1);
        this.sideRail.setGravity(17);
        this.sideRail.setPadding(dp(2), dp(4), dp(2), dp(4));
        this.sideRail.setBackgroundColor(this.surfaceColor);
        addRailButton("‹", new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                BrowserActivity.this.m51lambda$onCreate$1$commimaxaiBrowserActivity();
            }
        });
        addRailButton("›", new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                BrowserActivity.this.m52lambda$onCreate$2$commimaxaiBrowserActivity();
            }
        });
        addRailButton("↻", new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                BrowserActivity.this.m53lambda$onCreate$3$commimaxaiBrowserActivity();
            }
        });
        addRailButton("+", new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                BrowserActivity.this.m54lambda$onCreate$4$commimaxaiBrowserActivity();
            }
        });
        addRailButton("⋮", new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                BrowserActivity.this.showMenu();
            }
        });
        FrameLayout.LayoutParams railParams = new FrameLayout.LayoutParams(dp(42), -2, 21);
        this.browserArea.addView(this.sideRail, railParams);
        this.root.addView(this.browserArea, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        Button back = new Button(this);
        back.setText("رجوع إلى Mi_Max Ai");
        back.setAllCaps(false);
        back.setTextSize(10.0f);
        back.setMinHeight(dp(32));
        back.setPadding(dp(4), 0, dp(4), 0);
        back.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BrowserActivity.this.m55lambda$onCreate$5$commimaxaiBrowserActivity(view);
            }
        });
        back.setTextColor(this.textColor);
        back.setBackgroundColor(this.surfaceColor);
        this.root.addView(back, new LinearLayout.LayoutParams(-1, dp(34)));
        setContentView(this.root);
        AppPalette.apply(this, this.root);
        this.address.setTextColor(this.textColor);
        this.address.setHintTextColor(this.mutedColor);
        if (state != null && state.getStringArray("tabs") != null && state.getStringArray("tabs").length > 0) {
            String[] savedTabs = state.getStringArray("tabs");
            for (int i = 0; i < savedTabs.length; i++) {
                if (i != 0) {
                    createTab(savedTabs[i], false);
                } else if (savedTabs[i] != null && !savedTabs[i].isEmpty()) {
                    this.web.loadUrl(savedTabs[i]);
                }
            }
            int selected = Math.max(0, Math.min(state.getInt("active_tab", 0), this.tabViews.size() - 1));
            switchTab(selected);
        } else if (getIntent() != null && getIntent().getStringExtra("open_url") != null) {
            this.web.loadUrl(getIntent().getStringExtra("open_url"));
        } else {
            this.web.loadUrl("https://www.google.com");
        }
        if (getIntent() != null && getIntent().getBooleanExtra("manage_shortcuts", false)) {
            this.ui.postDelayed(new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda30
                @Override // java.lang.Runnable
                public final void run() {
                    BrowserActivity.this.showSiteShortcuts();
                }
            }, 250L);
            getIntent().removeExtra("manage_shortcuts");
        }
        if (getIntent() != null && getIntent().getBooleanExtra("search_widget", false)) {
            this.address.requestFocus();
            this.ui.postDelayed(new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    BrowserActivity.this.m56lambda$onCreate$6$commimaxaiBrowserActivity();
                }
            }, 400L);
            getIntent().removeExtra("search_widget");
        }
    }

    /* renamed from: lambda$onCreate$1$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m51lambda$onCreate$1$commimaxaiBrowserActivity() {
        if (this.web.canGoBack()) {
            this.web.goBack();
        }
    }

    /* renamed from: lambda$onCreate$2$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m52lambda$onCreate$2$commimaxaiBrowserActivity() {
        if (this.web.canGoForward()) {
            this.web.goForward();
        }
    }

    /* renamed from: lambda$onCreate$3$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m53lambda$onCreate$3$commimaxaiBrowserActivity() {
        this.web.reload();
    }

    /* renamed from: lambda$onCreate$4$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m54lambda$onCreate$4$commimaxaiBrowserActivity() {
        createTab("https://www.google.com", true);
    }

    /* renamed from: lambda$onCreate$5$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m55lambda$onCreate$5$commimaxaiBrowserActivity(View v) {
        finish();
    }

    /* renamed from: lambda$onCreate$6$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m56lambda$onCreate$6$commimaxaiBrowserActivity() {
        ((InputMethodManager) getSystemService("input_method")).showSoftInput(this.address, 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public WebView createTab(String initialUrl, boolean makeActive) {
        WebView view = new WebView(this);
        WebSettings s = view.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setLoadsImagesAutomatically(true);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(true);
        s.setJavaScriptCanOpenWindowsAutomatically(false);
        s.setSupportMultipleWindows(true);
        s.setBuiltInZoomControls(true);
        s.setDisplayZoomControls(false);
        s.setMediaPlaybackRequiresUserGesture(true);
        s.setSafeBrowsingEnabled(true);
        s.setMixedContentMode(1);
        view.setWebViewClient(new WebViewClient() { // from class: com.mimax.ai.BrowserActivity.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) {
                return BrowserActivity.this.handleUrl(r.getUrl().toString());
            }

            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView v, String u) {
                return BrowserActivity.this.handleUrl(u);
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView v, String u) {
                int index = BrowserActivity.this.tabViews.indexOf(v);
                if (index >= 0 && index == BrowserActivity.this.activeTab) {
                    BrowserActivity.this.address.setText(u);
                }
                BrowserActivity.this.saveHistory(u);
                if (index >= 0) {
                    if (BrowserActivity.this.tabTitles.get(index) == null || ((String) BrowserActivity.this.tabTitles.get(index)).equals("علامة جديدة")) {
                        BrowserActivity.this.tabTitles.set(index, "صفحة");
                        BrowserActivity.this.renderTabStrip();
                    }
                }
            }
        });
        view.setWebChromeClient(new WebChromeClient() { // from class: com.mimax.ai.BrowserActivity.2
            @Override // android.webkit.WebChromeClient
            public void onProgressChanged(WebView v, int p) {
                if (v == BrowserActivity.this.web) {
                    BrowserActivity.this.progress.setProgress(p);
                    BrowserActivity.this.progress.setVisibility(p >= 100 ? 8 : 0);
                }
            }

            @Override // android.webkit.WebChromeClient
            public void onReceivedTitle(WebView v, String title) {
                int index = BrowserActivity.this.tabViews.indexOf(v);
                if (index >= 0) {
                    BrowserActivity.this.tabTitles.set(index, (title == null || title.trim().isEmpty()) ? "صفحة" : title);
                    BrowserActivity.this.renderTabStrip();
                }
                if (v == BrowserActivity.this.web) {
                    BrowserActivity.this.setTitle(title == null ? "Mi_Max Browser" : title);
                }
            }

            @Override // android.webkit.WebChromeClient
            public boolean onCreateWindow(WebView v, boolean dialog, boolean gesture, Message resultMsg) {
                WebView child = BrowserActivity.this.createTab(null, true);
                WebView.WebViewTransport transport = (WebView.WebViewTransport) resultMsg.obj;
                transport.setWebView(child);
                resultMsg.sendToTarget();
                return true;
            }
        });
        view.setDownloadListener(new DownloadListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda0
            @Override // android.webkit.DownloadListener
            public final void onDownloadStart(String str, String str2, String str3, String str4, long j) {
                BrowserActivity.this.m47lambda$createTab$7$commimaxaiBrowserActivity(str, str2, str3, str4, j);
            }
        });
        this.tabViews.add(view);
        this.tabTitles.add("علامة جديدة");
        this.browserArea.addView(view, new FrameLayout.LayoutParams(-1, -1));
        if (makeActive || this.web == null) {
            switchTab(this.tabViews.size() - 1);
        }
        if (initialUrl != null && !initialUrl.isEmpty()) {
            view.loadUrl(initialUrl);
        }
        renderTabStrip();
        return view;
    }

    /* renamed from: lambda$createTab$7$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m47lambda$createTab$7$commimaxaiBrowserActivity(String u, String ua, String cd, String mime, long len) {
        download(u, ua, cd, mime);
    }

    private void switchTab(int index) {
        if (index < 0 || index >= this.tabViews.size()) {
            return;
        }
        this.activeTab = index;
        this.web = this.tabViews.get(index);
        int i = 0;
        while (true) {
            int i2 = 0;
            if (i >= this.tabViews.size()) {
                break;
            }
            WebView webView = this.tabViews.get(i);
            if (i != index) {
                i2 = 8;
            }
            webView.setVisibility(i2);
            i++;
        }
        String url = this.web.getUrl();
        this.address.setText(url == null ? "" : url);
        this.progress.setProgress(0);
        this.progress.setVisibility(8);
        setTitle(this.tabTitles.get(index) == null ? "Mi_Max Browser" : this.tabTitles.get(index));
        renderTabStrip();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderTabStrip() {
        if (this.tabStrip == null) {
            return;
        }
        this.tabStrip.removeAllViews();
        int i = 0;
        while (i < this.tabViews.size()) {
            final int index = i;
            LinearLayout item = new LinearLayout(this);
            item.setOrientation(0);
            Button select = new Button(this);
            String title = this.tabTitles.get(i);
            if (title == null || title.trim().isEmpty()) {
                title = "صفحة";
            }
            if (title.length() > 18) {
                title = title.substring(0, 18) + "…";
            }
            select.setText((i == this.activeTab ? "● " : "") + title);
            select.setAllCaps(false);
            select.setTextSize(10.0f);
            select.setMinHeight(dp(34));
            select.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    BrowserActivity.this.m57lambda$renderTabStrip$8$commimaxaiBrowserActivity(index, view);
                }
            });
            item.addView(select, new LinearLayout.LayoutParams(dp(128), dp(36)));
            Button close = new Button(this);
            close.setText("×");
            close.setAllCaps(false);
            close.setTextSize(12.0f);
            close.setMinHeight(dp(34));
            close.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda12
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    BrowserActivity.this.m58lambda$renderTabStrip$9$commimaxaiBrowserActivity(index, view);
                }
            });
            item.addView(close, new LinearLayout.LayoutParams(dp(38), dp(36)));
            this.tabStrip.addView(item);
            i++;
        }
    }

    /* renamed from: lambda$renderTabStrip$8$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m57lambda$renderTabStrip$8$commimaxaiBrowserActivity(int index, View v) {
        switchTab(index);
    }

    /* renamed from: lambda$renderTabStrip$9$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m58lambda$renderTabStrip$9$commimaxaiBrowserActivity(int index, View v) {
        closeTab(index);
    }

    private void closeTab(int index) {
        if (index < 0 || index >= this.tabViews.size()) {
            return;
        }
        if (this.tabViews.size() == 1) {
            this.tabViews.get(0).loadUrl("https://www.google.com");
            return;
        }
        WebView closing = this.tabViews.remove(index);
        this.tabTitles.remove(index);
        this.browserArea.removeView(closing);
        closing.stopLoading();
        closing.destroy();
        if (index < this.activeTab) {
            this.activeTab--;
        } else if (index == this.activeTab) {
            this.activeTab = Math.min(this.activeTab, this.tabViews.size() - 1);
        }
        switchTab(this.activeTab);
    }

    private void addButton(LinearLayout linearLayout, String label, final Runnable run, int width) {
        Button b = new Button(this);
        b.setText(label);
        b.setAllCaps(false);
        b.setTextSize(10.0f);
        b.setMinHeight(dp(36));
        b.setMinimumHeight(dp(36));
        b.setPadding(dp(3), 0, dp(3), 0);
        b.setTextColor(Theme.lum(this.accentColor) > 0.58f ? -15723750 : -1);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(this.accentColor);
        bg.setCornerRadius(dp(10));
        b.setBackground(bg);
        linearLayout.addView(b, new LinearLayout.LayoutParams(dp(width), dp(36)));
        b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                run.run();
            }
        });
    }

    private void addRailButton(String label, final Runnable run) {
        Button b = new Button(this);
        b.setText(label);
        b.setAllCaps(false);
        b.setTextSize(17.0f);
        b.setMinHeight(dp(38));
        b.setMinimumHeight(dp(38));
        b.setPadding(0, 0, 0, 0);
        b.setTextColor(this.textColor);
        b.setBackgroundColor(this.surfaceColor);
        this.sideRail.addView(b, new LinearLayout.LayoutParams(-1, dp(40)));
        b.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                run.run();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean handleUrl(String u) {
        if (u == null) {
            return true;
        }
        if (u.startsWith("http://") || u.startsWith("https://")) {
            return false;
        }
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(u)));
        } catch (Exception e) {
            toast("لا يمكن فتح الرابط");
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: loadAddress, reason: merged with bridge method [inline-methods] */
    public void m50lambda$onCreate$0$commimaxaiBrowserActivity() {
        String q = this.address.getText().toString().trim();
        if (q.isEmpty()) {
            return;
        }
        if (!q.matches("(?i)^https?://.*")) {
            q = q.matches("(?i)^[a-z0-9.-]+\\.[a-z]{2,}(:[0-9]+)?(/.*)?$") ? "https://" + q : "https://www.google.com/search?q=" + Uri.encode(q);
        }
        this.web.loadUrl(q);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMenu() {
        String[] items = new String[11];
        items[0] = "وضع سطح المكتب: " + (this.desktop ? "مفعّل" : "متوقف");
        items[1] = "ملء الشاشة: " + (this.immersive ? "مفعّل" : "متوقف");
        items[2] = "إضافة للمفضلة";
        items[3] = "المفضلة";
        items[4] = "السجل";
        items[5] = "التنزيلات";
        items[6] = "إضافة اختصار للموقع";
        items[7] = "اختصاراتي";
        items[8] = "بحث داخل الصفحة";
        items[9] = "مشاركة الرابط";
        items[10] = "مسح بيانات التصفح";
        new AlertDialog.Builder(this).setTitle("Mi_Max Browser").setItems(items, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda14
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                BrowserActivity.this.m67lambda$showMenu$12$commimaxaiBrowserActivity(dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$showMenu$12$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m67lambda$showMenu$12$commimaxaiBrowserActivity(DialogInterface d, int w) {
        switch (w) {
            case 0:
                this.desktop = !this.desktop;
                applyDesktop();
                toast(this.desktop ? "تم تفعيل وضع سطح المكتب" : "تم إيقاف وضع سطح المكتب");
                break;
            case 1:
                this.immersive = !this.immersive;
                applyImmersive();
                break;
            case 2:
                saveBookmark();
                break;
            case 3:
                showSaved("bookmarks", "المفضلة");
                break;
            case 4:
                showSaved("history", "السجل");
                break;
            case 5:
                showDownloads();
                break;
            case 6:
                createSiteShortcut();
                break;
            case 7:
                showSiteShortcuts();
                break;
            case 8:
                findOnPage();
                break;
            case 9:
                sharePage();
                break;
            case 10:
                clearBrowsingData();
                break;
        }
    }

    private void applyDesktop() {
        Iterator<WebView> it = this.tabViews.iterator();
        while (it.hasNext()) {
            WebView view = it.next();
            WebSettings s = view.getSettings();
            String ua = WebSettings.getDefaultUserAgent(this);
            if (this.desktop) {
                ua = ua.replace("Mobile", "").replace("Android", "X11; Linux x86_64");
                s.setUseWideViewPort(true);
                s.setLoadWithOverviewMode(true);
            } else {
                s.setUseWideViewPort(false);
                s.setLoadWithOverviewMode(false);
            }
            s.setUserAgentString(ua);
            view.reload();
        }
    }

    private void applyImmersive() {
        if (this.immersive) {
            getWindow().getDecorView().setSystemUiVisibility(4102);
        } else {
            getWindow().getDecorView().setSystemUiVisibility(0);
        }
        this.toolbar.setVisibility(this.immersive ? 8 : 0);
        toast(this.immersive ? "ملء الشاشة مفعّل" : "ملء الشاشة متوقف");
    }

    private void saveBookmark() {
        JSONArray a;
        String u = this.web.getUrl();
        if (u == null) {
            return;
        }
        SharedPreferences p = getSharedPreferences(PREF, 0);
        try {
            a = new JSONArray(p.getString("bookmarks", "[]"));
        } catch (Exception e) {
            a = new JSONArray();
        }
        for (int i = 0; i < a.length(); i++) {
            if (u.equals(a.optString(i))) {
                toast("الرابط محفوظ مسبقاً");
                return;
            }
        }
        a.put(u);
        p.edit().putString("bookmarks", a.toString()).apply();
        toast("تمت إضافة الصفحة للمفضلة");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveHistory(String u) {
        JSONArray a;
        if (u != null) {
            if (!u.startsWith("http://") && !u.startsWith("https://")) {
                return;
            }
            SharedPreferences p = getSharedPreferences(PREF, 0);
            try {
                a = new JSONArray(p.getString("history", "[]"));
            } catch (Exception e) {
                a = new JSONArray();
            }
            if (a.length() <= 0 || !u.equals(a.optString(a.length() - 1))) {
                a.put(u);
                while (a.length() > 100) {
                    a.remove(0);
                }
                p.edit().putString("history", a.toString()).apply();
            }
        }
    }

    private void showSaved(final String key, String title) {
        JSONArray a;
        final SharedPreferences p = getSharedPreferences(PREF, 0);
        try {
            a = new JSONArray(p.getString(key, "[]"));
        } catch (Exception e) {
            a = new JSONArray();
        }
        ArrayList<String> values = new ArrayList<>();
        for (int i = a.length() - 1; i >= 0; i--) {
            values.add(a.optString(i));
        }
        if (values.isEmpty()) {
            toast("لا توجد عناصر");
        } else {
            final String[] rows = (String[]) values.toArray(new String[0]);
            new AlertDialog.Builder(this).setTitle(title).setItems(rows, new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda20
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    BrowserActivity.this.m68lambda$showSaved$13$commimaxaiBrowserActivity(rows, dialogInterface, i2);
                }
            }).setNeutralButton("مسح", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda21
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    BrowserActivity.this.m69lambda$showSaved$14$commimaxaiBrowserActivity(p, key, dialogInterface, i2);
                }
            }).show();
        }
    }

    /* renamed from: lambda$showSaved$13$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m68lambda$showSaved$13$commimaxaiBrowserActivity(String[] rows, DialogInterface d, int w) {
        this.web.loadUrl(rows[w]);
    }

    /* renamed from: lambda$showSaved$14$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m69lambda$showSaved$14$commimaxaiBrowserActivity(SharedPreferences p, String key, DialogInterface d, int w) {
        p.edit().remove(key).apply();
        toast("تم المسح");
    }

    private void createSiteShortcut() {
        final String url = this.web.getUrl();
        if (url == null) {
            return;
        }
        final EditText name = new EditText(this);
        name.setSingleLine(true);
        name.setHint("اسم الاختصار");
        String pageTitle = this.web.getTitle();
        name.setText((pageTitle == null || pageTitle.trim().isEmpty()) ? url : pageTitle);
        new AlertDialog.Builder(this).setTitle("اختصار الموقع").setMessage(url).setView(name).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).setPositiveButton("حفظ وتثبيت", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                BrowserActivity.this.m46lambda$createSiteShortcut$15$commimaxaiBrowserActivity(name, url, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$createSiteShortcut$15$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m46lambda$createSiteShortcut$15$commimaxaiBrowserActivity(EditText name, String url, DialogInterface d, int w) {
        JSONArray a;
        String label = name.getText().toString().trim();
        if (label.isEmpty()) {
            toast("اكتب اسم الاختصار");
            return;
        }
        SharedPreferences p = getSharedPreferences(PREF, 0);
        try {
            a = new JSONArray(p.getString("site_shortcuts", "[]"));
        } catch (Exception e) {
            a = new JSONArray();
        }
        try {
            JSONObject o = new JSONObject();
            o.put("name", label);
            o.put("url", url);
            a.put(o);
            p.edit().putString("site_shortcuts", a.toString()).apply();
        } catch (Exception e2) {
        }
        ShortcutManager sm = (ShortcutManager) getSystemService(ShortcutManager.class);
        if (sm != null && sm.isRequestPinShortcutSupported()) {
            Intent launch = new Intent(this, (Class<?>) BrowserActivity.class);
            launch.putExtra("open_url", url);
            ShortcutInfo si = new ShortcutInfo.Builder(this, "site_" + Integer.toHexString(url.hashCode())).setShortLabel(label.length() > 25 ? label.substring(0, 25) : label).setLongLabel(label).setIcon(Icon.createWithResource(this, android.R.drawable.ic_menu_view)).setIntent(launch).build();
            sm.requestPinShortcut(si, null);
        }
        toast("تم حفظ الاختصار في قائمة المتصفح، وطلب تثبيته على الشاشة الرئيسية.");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showSiteShortcuts() {
        JSONArray a;
        SharedPreferences p = getSharedPreferences(PREF, 0);
        try {
            a = new JSONArray(p.getString("site_shortcuts", "[]"));
        } catch (Exception e) {
            a = new JSONArray();
        }
        ArrayList<String> labels = new ArrayList<>();
        final ArrayList<String> urls = new ArrayList<>();
        for (int i = 0; i < a.length(); i++) {
            JSONObject o = a.optJSONObject(i);
            if (o != null) {
                labels.add(o.optString("name"));
                urls.add(o.optString("url"));
            }
        }
        if (labels.isEmpty()) {
            toast("لا توجد اختصارات محفوظة");
        } else {
            new AlertDialog.Builder(this).setTitle("اختصارات المواقع").setItems((CharSequence[]) labels.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda8
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    BrowserActivity.this.m70lambda$showSiteShortcuts$16$commimaxaiBrowserActivity(urls, dialogInterface, i2);
                }
            }).setNeutralButton("إدارة", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda9
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    BrowserActivity.this.m71lambda$showSiteShortcuts$17$commimaxaiBrowserActivity(dialogInterface, i2);
                }
            }).show();
        }
    }

    /* renamed from: lambda$showSiteShortcuts$16$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m70lambda$showSiteShortcuts$16$commimaxaiBrowserActivity(ArrayList urls, DialogInterface d, int w) {
        this.web.loadUrl((String) urls.get(w));
    }

    /* renamed from: lambda$showSiteShortcuts$17$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m71lambda$showSiteShortcuts$17$commimaxaiBrowserActivity(DialogInterface d, int w) {
        manageSiteShortcuts();
    }

    private void manageSiteShortcuts() {
        JSONArray a;
        final SharedPreferences p = getSharedPreferences(PREF, 0);
        try {
            a = new JSONArray(p.getString("site_shortcuts", "[]"));
        } catch (Exception e) {
            a = new JSONArray();
        }
        ArrayList<String> labels = new ArrayList<>();
        for (int i = 0; i < a.length(); i++) {
            JSONObject o = a.optJSONObject(i);
            if (o != null) {
                labels.add(o.optString("name"));
            }
        }
        if (labels.isEmpty()) {
            toast("لا توجد اختصارات");
        } else {
            final JSONArray saved = a;
            new AlertDialog.Builder(this).setTitle("حذف اختصار").setItems((CharSequence[]) labels.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda4
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    BrowserActivity.this.m49lambda$manageSiteShortcuts$18$commimaxaiBrowserActivity(saved, p, dialogInterface, i2);
                }
            }).setNegativeButton("إغلاق", (DialogInterface.OnClickListener) null).show();
        }
    }

    /* renamed from: lambda$manageSiteShortcuts$18$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m49lambda$manageSiteShortcuts$18$commimaxaiBrowserActivity(JSONArray saved, SharedPreferences p, DialogInterface d, int w) {
        saved.remove(w);
        p.edit().putString("site_shortcuts", saved.toString()).apply();
        toast("تم حذف الاختصار من القائمة المحفوظة");
    }

    private void showDownloads() {
        final DownloadManager dm = (DownloadManager) getSystemService("download");
        LinearLayout panel = new LinearLayout(this);
        panel.setOrientation(1);
        panel.setPadding(dp(10), dp(8), dp(10), dp(8));
        panel.setBackgroundColor(this.surfaceColor);
        TextView heading = new TextView(this);
        heading.setText("مدير التنزيلات");
        heading.setTextSize(18.0f);
        heading.setTextColor(this.textColor);
        heading.setPadding(0, 0, 0, dp(6));
        panel.addView(heading);
        TextView note = new TextView(this);
        note.setText("التنزيل السريع يستخدم حتى 4 اتصالات متوازية عندما يسمح الخادم بطلبات Range، ويتحول تلقائياً لاتصال واحد عند عدم الدعم.");
        note.setTextSize(10.0f);
        note.setTextColor(this.mutedColor);
        panel.addView(note);
        ScrollView scroll = new ScrollView(this);
        this.downloadRows = new LinearLayout(this);
        this.downloadRows.setOrientation(1);
        scroll.addView(this.downloadRows);
        panel.addView(scroll, new LinearLayout.LayoutParams(-1, dp(420)));
        final AlertDialog dialog = new AlertDialog.Builder(this).setView(panel).setPositiveButton("إغلاق", (DialogInterface.OnClickListener) null).create();
        final Runnable refresh = new Runnable() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                BrowserActivity.this.m64lambda$showDownloads$24$commimaxaiBrowserActivity(dialog, dm);
            }
        };
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                BrowserActivity.this.m65lambda$showDownloads$25$commimaxaiBrowserActivity(dialogInterface);
            }
        });
        dialog.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda7
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                BrowserActivity.this.m66lambda$showDownloads$26$commimaxaiBrowserActivity(refresh, dialog, dialogInterface);
            }
        });
        dialog.show();
    }

    /* renamed from: lambda$showDownloads$24$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m64lambda$showDownloads$24$commimaxaiBrowserActivity(AlertDialog dialog, DownloadManager dm) {
        String str;
        DownloadManager.Query q;
        Cursor cur;
        long id;
        int pct;
        String state;
        final DownloadManager downloadManager = dm;
        if (dialog.isShowing()) {
            this.downloadRows.removeAllViews();
            DownloadManager.Query q2 = new DownloadManager.Query();
            Cursor cur2 = downloadManager.query(q2);
            int count = 0;
            String str2 = "غير معروف";
            int i = 8;
            if (cur2 == null) {
                str = "غير معروف";
            } else {
                while (cur2.moveToNext()) {
                    int count2 = count + 1;
                    long id2 = cur2.getLong(cur2.getColumnIndexOrThrow("_id"));
                    String name = cur2.getString(cur2.getColumnIndexOrThrow("title"));
                    int st = cur2.getInt(cur2.getColumnIndexOrThrow("status"));
                    final String sourceUrl = cur2.getString(cur2.getColumnIndexOrThrow("uri"));
                    long got = cur2.getLong(cur2.getColumnIndexOrThrow("bytes_so_far"));
                    long total = cur2.getLong(cur2.getColumnIndexOrThrow("total_size"));
                    if (total > 0) {
                        q = q2;
                        cur = cur2;
                        id = id2;
                        pct = (int) Math.min(100L, (got * 100) / total);
                    } else {
                        q = q2;
                        cur = cur2;
                        id = id2;
                        pct = 0;
                    }
                    if (st == i) {
                        state = "اكتمل";
                    } else {
                        state = st == 16 ? "فشل" : st == 4 ? "متوقف مؤقتاً" : "ينزّل الآن";
                    }
                    LinearLayout linearLayout = new LinearLayout(this);
                    linearLayout.setOrientation(1);
                    String str3 = str2;
                    linearLayout.setPadding(dp(9), dp(6), dp(9), dp(6));
                    GradientDrawable cardBg = new GradientDrawable();
                    cardBg.setColor(tint(this.surfaceColor, this.accentColor, 0.1f));
                    cardBg.setCornerRadius(dp(12));
                    linearLayout.setBackground(cardBg);
                    TextView title = new TextView(this);
                    title.setText(name + "  •  " + state);
                    title.setTextColor(this.textColor);
                    title.setTextSize(13.0f);
                    linearLayout.addView(title);
                    TextView size = new TextView(this);
                    size.setText(formatBytes(got) + " / " + (total > 0 ? formatBytes(total) : str3) + "  •  " + pct + "%");
                    size.setTextColor(this.mutedColor);
                    size.setTextSize(11.0f);
                    linearLayout.addView(size);
                    ProgressBar bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
                    bar.setMax(100);
                    bar.setProgress(pct);
                    bar.setProgressTintList(ColorStateList.valueOf(this.accentColor));
                    int pct2 = dp(5);
                    linearLayout.addView(bar, new LinearLayout.LayoutParams(-1, pct2));
                    LinearLayout actions = new LinearLayout(this);
                    actions.setGravity(5);
                    Button open = new Button(this);
                    open.setText("فتح");
                    open.setTextSize(10.0f);
                    open.setMinHeight(dp(32));
                    final long id3 = id;
                    open.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda15
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            BrowserActivity.this.m59lambda$showDownloads$19$commimaxaiBrowserActivity(downloadManager, id3, view);
                        }
                    });
                    open.setEnabled(st == 8);
                    actions.addView(open);
                    if (st == 16 && sourceUrl != null) {
                        Button retry = new Button(this);
                        retry.setText("إعادة المحاولة");
                        retry.setTextSize(10.0f);
                        retry.setMinHeight(dp(32));
                        retry.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda16
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                BrowserActivity.this.m60lambda$showDownloads$20$commimaxaiBrowserActivity(sourceUrl, view);
                            }
                        });
                        actions.addView(retry);
                    }
                    Button cancel = new Button(this);
                    cancel.setText("إلغاء / حذف");
                    cancel.setTextSize(10.0f);
                    cancel.setMinHeight(dp(32));
                    cancel.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda17
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            BrowserActivity.this.m61lambda$showDownloads$21$commimaxaiBrowserActivity(downloadManager, id3, view);
                        }
                    });
                    actions.addView(cancel);
                    linearLayout.addView(actions);
                    LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(-1, -2);
                    cp.bottomMargin = dp(7);
                    this.downloadRows.addView(linearLayout, cp);
                    downloadManager = dm;
                    q2 = q;
                    cur2 = cur;
                    count = count2;
                    str2 = str3;
                    i = 8;
                }
                str = str2;
                cur2.close();
            }
            if (this.fastTask != null || this.fastFile != null) {
                LinearLayout linearLayout2 = new LinearLayout(this);
                linearLayout2.setOrientation(1);
                linearLayout2.setPadding(dp(9), dp(6), dp(9), dp(6));
                GradientDrawable fastBg = new GradientDrawable();
                fastBg.setColor(tint(this.surfaceColor, this.accentColor, 0.16f));
                fastBg.setCornerRadius(dp(12));
                linearLayout2.setBackground(fastBg);
                TextView ft = new TextView(this);
                ft.setText("تنزيل سريع • " + (this.fastState.isEmpty() ? "قيد التجهيز" : this.fastState));
                ft.setTextColor(this.textColor);
                ft.setTextSize(13.0f);
                linearLayout2.addView(ft);
                TextView fs = new TextView(this);
                fs.setText(formatBytes(this.fastGot) + " / " + (this.fastTotal > 0 ? formatBytes(this.fastTotal) : str));
                fs.setTextColor(this.mutedColor);
                fs.setTextSize(11.0f);
                linearLayout2.addView(fs);
                ProgressBar fp = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
                fp.setMax(100);
                fp.setProgress(this.fastTotal > 0 ? (int) Math.min(100L, (this.fastGot * 100) / this.fastTotal) : 0);
                fp.setProgressTintList(ColorStateList.valueOf(this.accentColor));
                linearLayout2.addView(fp, new LinearLayout.LayoutParams(-1, dp(5)));
                LinearLayout fa = new LinearLayout(this);
                fa.setGravity(5);
                if (this.fastUri != null) {
                    Button fo = new Button(this);
                    fo.setText("فتح");
                    fo.setTextSize(10.0f);
                    fo.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda18
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            BrowserActivity.this.m62lambda$showDownloads$22$commimaxaiBrowserActivity(view);
                        }
                    });
                    fa.addView(fo);
                }
                if (this.fastTask != null && this.fastState.startsWith("ينزّل")) {
                    Button fc = new Button(this);
                    fc.setText("إلغاء");
                    fc.setTextSize(10.0f);
                    fc.setOnClickListener(new View.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda19
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            BrowserActivity.this.m63lambda$showDownloads$23$commimaxaiBrowserActivity(view);
                        }
                    });
                    fa.addView(fc);
                }
                linearLayout2.addView(fa);
                LinearLayout.LayoutParams fpLp = new LinearLayout.LayoutParams(-1, -2);
                fpLp.bottomMargin = dp(7);
                this.downloadRows.addView(linearLayout2, 0, fpLp);
            }
            if (count == 0) {
                TextView empty = new TextView(this);
                empty.setText("لا توجد تنزيلات حالياً");
                empty.setTextColor(this.mutedColor);
                empty.setPadding(dp(8), dp(18), dp(8), dp(18));
                this.downloadRows.addView(empty);
            }
        }
    }

    /* renamed from: lambda$showDownloads$19$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m59lambda$showDownloads$19$commimaxaiBrowserActivity(DownloadManager dm, long id, View v) {
        openDownload(dm, id);
    }

    /* renamed from: lambda$showDownloads$20$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m60lambda$showDownloads$20$commimaxaiBrowserActivity(String sourceUrl, View v) {
        retryDownload(sourceUrl);
    }

    /* renamed from: lambda$showDownloads$21$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m61lambda$showDownloads$21$commimaxaiBrowserActivity(DownloadManager dm, long id, View v) {
        dm.remove(id);
        toast("تم إلغاء التنزيل وحذفه");
    }

    /* renamed from: lambda$showDownloads$22$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m62lambda$showDownloads$22$commimaxaiBrowserActivity(View v) {
        openFastDownload();
    }

    /* renamed from: lambda$showDownloads$23$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m63lambda$showDownloads$23$commimaxaiBrowserActivity(View v) {
        this.fastTask.cancel();
        this.fastTask = null;
        this.fastState = "أُلغي";
        toast("تم إلغاء التنزيل السريع");
    }

    /* renamed from: lambda$showDownloads$25$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m65lambda$showDownloads$25$commimaxaiBrowserActivity(DialogInterface d) {
        this.ui.removeCallbacks(this.downloadRefresh);
    }

    /* renamed from: lambda$showDownloads$26$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m66lambda$showDownloads$26$commimaxaiBrowserActivity(final Runnable refresh, final AlertDialog dialog, DialogInterface d) {
        this.downloadRefresh = new Runnable() { // from class: com.mimax.ai.BrowserActivity.3
            @Override // java.lang.Runnable
            public void run() {
                refresh.run();
                if (dialog.isShowing()) {
                    BrowserActivity.this.ui.postDelayed(this, 1000L);
                }
            }
        };
        this.downloadRefresh.run();
    }

    private int tint(int base, int accent, float amount) {
        return Theme.mix(base, accent, amount);
    }

    private String formatBytes(long n) {
        return n < 0 ? "غير معروف" : n < 1024 ? n + " B" : n < 1048576 ? String.format(Locale.US, "%.1f KB", Double.valueOf(n / 1024.0d)) : n < 1073741824 ? String.format(Locale.US, "%.1f MB", Double.valueOf(n / 1048576.0d)) : String.format(Locale.US, "%.2f GB", Double.valueOf(n / 1.073741824E9d));
    }

    private void openDownload(DownloadManager dm, long id) {
        DownloadManager.Query q = new DownloadManager.Query().setFilterById(id);
        Cursor c = dm.query(q);
        if (c == null) {
            return;
        }
        try {
            if (c.moveToFirst()) {
                int st = c.getInt(c.getColumnIndexOrThrow("status"));
                String path = c.getString(c.getColumnIndexOrThrow("local_uri"));
                if (st == 8 && path != null) {
                    Uri uri = Uri.parse(path);
                    String mime = getContentResolver().getType(uri);
                    if (mime == null) {
                        mime = "*/*";
                    }
                    try {
                        startActivity(new Intent("android.intent.action.VIEW").setDataAndType(uri, mime).addFlags(1));
                    } catch (Exception e) {
                        toast("لا يوجد تطبيق لفتح هذا الملف");
                    }
                } else {
                    toast("الملف لم يكتمل تنزيله");
                }
            }
        } finally {
            c.close();
        }
    }

    private void findOnPage() {
        final EditText q = new EditText(this);
        q.setSingleLine(true);
        q.setHint("النص المطلوب");
        new AlertDialog.Builder(this).setTitle("بحث داخل الصفحة").setView(q).setPositiveButton("بحث", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda3
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                BrowserActivity.this.m48lambda$findOnPage$27$commimaxaiBrowserActivity(q, dialogInterface, i);
            }
        }).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$findOnPage$27$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m48lambda$findOnPage$27$commimaxaiBrowserActivity(EditText q, DialogInterface d, int w) {
        this.web.findAllAsync(q.getText().toString());
    }

    private void sharePage() {
        String u = this.web.getUrl();
        if (u == null) {
            return;
        }
        Intent i = new Intent("android.intent.action.SEND");
        i.setType("text/plain");
        i.putExtra("android.intent.extra.TEXT", u);
        startActivity(Intent.createChooser(i, "مشاركة الرابط"));
    }

    private void clearBrowsingData() {
        new AlertDialog.Builder(this).setTitle("مسح بيانات التصفح").setMessage("سيتم مسح السجل والكوكيز وذاكرة الصفحات المؤقتة. لن تُحذف الملفات التي نزّلتها.").setPositiveButton("مسح", new DialogInterface.OnClickListener() { // from class: com.mimax.ai.BrowserActivity$$ExternalSyntheticLambda23
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                BrowserActivity.this.m45lambda$clearBrowsingData$28$commimaxaiBrowserActivity(dialogInterface, i);
            }
        }).setNegativeButton("إلغاء", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$clearBrowsingData$28$com-mimax-ai-BrowserActivity, reason: not valid java name */
    /* synthetic */ void m45lambda$clearBrowsingData$28$commimaxaiBrowserActivity(DialogInterface d, int w) {
        this.web.clearCache(true);
        this.web.clearHistory();
        CookieManager.getInstance().removeAllCookies(null);
        getSharedPreferences(PREF, 0).edit().remove("history").apply();
        toast("تم مسح بيانات التصفح");
    }

    private void retryDownload(String url) {
        try {
            DownloadManager.Request r = new DownloadManager.Request(Uri.parse(url));
            String name = URLUtil.guessFileName(url, null, null);
            r.setTitle(name);
            r.setDescription("Mi_Max Ai Browser • إعادة المحاولة");
            r.setNotificationVisibility(1);
            r.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, "MiMaxAi/" + name);
            r.setAllowedOverMetered(true);
            r.setAllowedOverRoaming(false);
            ((DownloadManager) getSystemService("download")).enqueue(r);
            toast("بدأت إعادة التنزيل");
        } catch (Exception e) {
            toast("تعذرت إعادة المحاولة");
        }
    }

    private void download(String url, String ua, String disposition, String mime) {
        if (this.fastTask != null && this.fastState.startsWith("ينزّل")) {
            toast("يوجد تنزيل سريع جارٍ حالياً");
            return;
        }
        try {
            String name = URLUtil.guessFileName(url, disposition, mime);
            String cookie = CookieManager.getInstance().getCookie(url);
            String referer = this.web == null ? null : this.web.getUrl();
            this.fastGot = 0L;
            this.fastTotal = -1L;
            this.fastUri = null;
            this.fastFile = null;
            this.fastState = "ينزّل • تجهيز الاتصالات";
            this.fastTask = new FastDownloadTask(this, url, ua, cookie, referer, name, new AnonymousClass4(name, mime));
            this.fastTask.start();
            toast("بدأ التنزيل السريع");
        } catch (Exception e) {
            this.fastTask = null;
            toast("تعذر بدء التنزيل");
        }
    }

    /* renamed from: com.mimax.ai.BrowserActivity$4, reason: invalid class name */
    class AnonymousClass4 implements FastDownloadTask.Listener {
        final /* synthetic */ String val$mime;
        final /* synthetic */ String val$name;

        AnonymousClass4(String str, String str2) {
            this.val$name = str;
            this.val$mime = str2;
        }

        @Override // com.mimax.ai.FastDownloadTask.Listener
        public void onProgress(long got, long total, int connections) {
            BrowserActivity.this.fastGot = got;
            BrowserActivity.this.fastTotal = total;
            BrowserActivity.this.fastState = "ينزّل • " + connections + " اتصالات";
        }

        @Override // com.mimax.ai.FastDownloadTask.Listener
        public void onComplete(final File file) {
            Handler handler = BrowserActivity.this.ui;
            final String str = this.val$name;
            final String str2 = this.val$mime;
            handler.post(new Runnable() { // from class: com.mimax.ai.BrowserActivity$4$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    BrowserActivity.AnonymousClass4.this.m72lambda$onComplete$0$commimaxaiBrowserActivity$4(file, str, str2);
                }
            });
        }

        /* renamed from: lambda$onComplete$0$com-mimax-ai-BrowserActivity$4, reason: not valid java name */
        /* synthetic */ void m72lambda$onComplete$0$commimaxaiBrowserActivity$4(File file, String name, String mime) {
            BrowserActivity.this.fastFile = file;
            try {
                BrowserActivity.this.fastUri = BrowserActivity.this.publishFastFile(file, name, mime);
                BrowserActivity.this.fastState = "اكتمل";
                BrowserActivity.this.toast("اكتمل التنزيل السريع: " + name);
            } catch (Exception e) {
                BrowserActivity.this.fastState = "اكتمل داخل مجلد التطبيق";
                BrowserActivity.this.toast("اكتمل التنزيل، لكن تعذر نقله إلى مجلد Downloads");
            }
            BrowserActivity.this.fastTask = null;
        }

        /* renamed from: lambda$onError$1$com-mimax-ai-BrowserActivity$4, reason: not valid java name */
        /* synthetic */ void m73lambda$onError$1$commimaxaiBrowserActivity$4(String message) {
            BrowserActivity.this.fastState = "فشل";
            BrowserActivity.this.fastTask = null;
            BrowserActivity.this.toast("فشل التنزيل السريع: " + message);
        }

        @Override // com.mimax.ai.FastDownloadTask.Listener
        public void onError(final String message) {
            BrowserActivity.this.ui.post(new Runnable() { // from class: com.mimax.ai.BrowserActivity$4$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    BrowserActivity.AnonymousClass4.this.m73lambda$onError$1$commimaxaiBrowserActivity$4(message);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Uri publishFastFile(File file, String name, String mime) throws Exception {
        if (Build.VERSION.SDK_INT >= 29) {
            ContentValues values = new ContentValues();
            values.put("_display_name", name);
            values.put("mime_type", mime == null ? "application/octet-stream" : mime);
            values.put("relative_path", Environment.DIRECTORY_DOWNLOADS + "/MiMaxAi");
            values.put("is_pending", (Integer) 1);
            Uri uri = getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values);
            if (uri == null) {
                throw new Exception("تعذر إنشاء ملف التنزيل");
            }
            OutputStream out = getContentResolver().openOutputStream(uri);
            try {
                FileInputStream in = new FileInputStream(file);
                try {
                    if (out == null) {
                        throw new Exception("تعذر حفظ الملف");
                    }
                    byte[] b = new byte[Parser.ARGC_LIMIT];
                    while (true) {
                        int n = in.read(b);
                        if (n == -1) {
                            break;
                        }
                        out.write(b, 0, n);
                    }
                    in.close();
                    if (out != null) {
                        out.close();
                    }
                    ContentValues done = new ContentValues();
                    done.put("is_pending", (Integer) 0);
                    getContentResolver().update(uri, done, null, null);
                    return uri;
                } finally {
                }
            } catch (Throwable th) {
                if (out != null) {
                    try {
                        out.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
        return Uri.fromFile(file);
    }

    private void openFastDownload() {
        if (this.fastUri == null) {
            toast("الملف غير جاهز للفتح");
            return;
        }
        try {
            String type = getContentResolver().getType(this.fastUri);
            if (type == null) {
                type = "*/*";
            }
            startActivity(new Intent("android.intent.action.VIEW").setDataAndType(this.fastUri, type).addFlags(1));
        } catch (Exception e) {
            toast("لا يوجد تطبيق مناسب لفتح الملف");
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle b) {
        super.onSaveInstanceState(b);
        String[] urls = new String[this.tabViews.size()];
        for (int i = 0; i < this.tabViews.size(); i++) {
            urls[i] = this.tabViews.get(i).getUrl();
        }
        b.putStringArray("tabs", urls);
        b.putInt("active_tab", this.activeTab);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (!this.immersive) {
            if (this.web == null || !this.web.canGoBack()) {
                if (this.tabViews.size() <= 1) {
                    super.onBackPressed();
                    return;
                } else {
                    closeTab(this.activeTab);
                    return;
                }
            }
            this.web.goBack();
            return;
        }
        this.immersive = false;
        applyImmersive();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        if (this.downloadRefresh != null) {
            this.ui.removeCallbacks(this.downloadRefresh);
        }
        Iterator it = new ArrayList(this.tabViews).iterator();
        while (it.hasNext()) {
            WebView view = (WebView) it.next();
            view.stopLoading();
            view.destroy();
        }
        this.tabViews.clear();
        this.tabTitles.clear();
        super.onDestroy();
    }
}
