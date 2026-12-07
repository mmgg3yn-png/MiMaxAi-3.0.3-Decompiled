.class public Lcom/mimax/ai/BrowserActivity;
.super Landroid/app/Activity;
.source "BrowserActivity.java"


# static fields
.field private static final PREF:Ljava/lang/String; = "mimax_browser"


# instance fields
.field private accentColor:I

.field private activeTab:I

.field private address:Landroid/widget/EditText;

.field private baseColor:I

.field private browserArea:Landroid/widget/FrameLayout;

.field private desktop:Z

.field private downloadRefresh:Ljava/lang/Runnable;

.field private downloadRows:Landroid/widget/LinearLayout;

.field private volatile fastFile:Ljava/io/File;

.field private volatile fastGot:J

.field private volatile fastState:Ljava/lang/String;

.field private fastTask:Lcom/mimax/ai/FastDownloadTask;

.field private volatile fastTotal:J

.field private volatile fastUri:Landroid/net/Uri;

.field private immersive:Z

.field private mutedColor:I

.field private progress:Landroid/widget/ProgressBar;

.field private root:Landroid/widget/LinearLayout;

.field private sideRail:Landroid/widget/LinearLayout;

.field private surfaceColor:I

.field private tabStrip:Landroid/widget/LinearLayout;

.field private final tabTitles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final tabViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field

.field private textColor:I

.field private toolbar:Landroid/widget/LinearLayout;

.field private ui:Landroid/os/Handler;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$cnxSxZpQwU5PM2wjNj0FOIV4e7w(Lcom/mimax/ai/BrowserActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->showSiteShortcuts()V

    return-void
.end method

.method public static synthetic $r8$lambda$zlLUtx9bjt1b-BxQvOu3T5nSsI8(Lcom/mimax/ai/BrowserActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->showMenu()V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabTitles:Ljava/util/ArrayList;

    .line 59
    const/4 v0, 0x0

    iput v0, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    .line 60
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/mimax/ai/BrowserActivity;->ui:Landroid/os/Handler;

    .line 63
    iput-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->desktop:Z

    iput-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    .line 65
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mimax/ai/BrowserActivity;->fastGot:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/mimax/ai/BrowserActivity;->fastTotal:J

    .line 66
    const-string v0, ""

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastState:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 50
    invoke-direct {p0, p1}, Lcom/mimax/ai/BrowserActivity;->handleUrl(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/mimax/ai/BrowserActivity;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;

    .line 50
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/mimax/ai/BrowserActivity;J)J
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # J

    .line 50
    iput-wide p1, p0, Lcom/mimax/ai/BrowserActivity;->fastGot:J

    return-wide p1
.end method

.method static synthetic access$1102(Lcom/mimax/ai/BrowserActivity;J)J
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # J

    .line 50
    iput-wide p1, p0, Lcom/mimax/ai/BrowserActivity;->fastTotal:J

    return-wide p1
.end method

.method static synthetic access$1202(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 50
    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity;->fastState:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/mimax/ai/BrowserActivity;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;

    .line 50
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->ui:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1402(Lcom/mimax/ai/BrowserActivity;Lcom/mimax/ai/FastDownloadTask;)Lcom/mimax/ai/FastDownloadTask;
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Lcom/mimax/ai/FastDownloadTask;

    .line 50
    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 50
    invoke-direct {p0, p1}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1602(Lcom/mimax/ai/BrowserActivity;Ljava/io/File;)Ljava/io/File;
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Ljava/io/File;

    .line 50
    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity;->fastFile:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$1702(Lcom/mimax/ai/BrowserActivity;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Landroid/net/Uri;

    .line 50
    iput-object p1, p0, Lcom/mimax/ai/BrowserActivity;->fastUri:Landroid/net/Uri;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/mimax/ai/BrowserActivity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Ljava/io/File;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/mimax/ai/BrowserActivity;->publishFastFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/mimax/ai/BrowserActivity;)I
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;

    .line 50
    iget v0, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    return v0
.end method

.method static synthetic access$300(Lcom/mimax/ai/BrowserActivity;)Landroid/widget/EditText;
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;

    .line 50
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$400(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 50
    invoke-direct {p0, p1}, Lcom/mimax/ai/BrowserActivity;->saveHistory(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/mimax/ai/BrowserActivity;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;

    .line 50
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabTitles:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$600(Lcom/mimax/ai/BrowserActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;

    .line 50
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->renderTabStrip()V

    return-void
.end method

.method static synthetic access$700(Lcom/mimax/ai/BrowserActivity;)Landroid/webkit/WebView;
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;

    .line 50
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$800(Lcom/mimax/ai/BrowserActivity;)Landroid/widget/ProgressBar;
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;

    .line 50
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->progress:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$900(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;Z)Landroid/webkit/WebView;
    .locals 1
    .param p0, "x0"    # Lcom/mimax/ai/BrowserActivity;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Z

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/mimax/ai/BrowserActivity;->createTab(Ljava/lang/String;Z)Landroid/webkit/WebView;

    move-result-object v0

    return-object v0
.end method

.method private addButton(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;I)V
    .locals 5
    .param p1, "row"    # Landroid/widget/LinearLayout;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "run"    # Ljava/lang/Runnable;
    .param p4, "width"    # I

    .line 239
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 240
    const/16 v2, 0x24

    invoke-direct {p0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setMinimumHeight(I)V

    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v4, v1, v3, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 241
    iget v1, p0, Lcom/mimax/ai/BrowserActivity;->accentColor:I

    invoke-static {v1}, Lcom/mimax/ai/Theme;->lum(I)F

    move-result v1

    const v3, 0x3f147ae1    # 0.58f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_0

    const v1, -0xefece6

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 242
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v1, "bg":Landroid/graphics/drawable/GradientDrawable;
    iget v3, p0, Lcom/mimax/ai/BrowserActivity;->accentColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 243
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p4}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v2

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p3}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda13;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    return-void
.end method

.method private addRailButton(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 5
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "run"    # Ljava/lang/Runnable;

    .line 246
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 247
    const/16 v2, 0x26

    invoke-direct {p0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 248
    iget v1, p0, Lcom/mimax/ai/BrowserActivity;->textColor:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget v1, p0, Lcom/mimax/ai/BrowserActivity;->surfaceColor:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 249
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->sideRail:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x28

    invoke-direct {p0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p2}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    return-void
.end method

.method private applyDesktop()V
    .locals 7

    .line 284
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    .line 285
    .local v1, "view":Landroid/webkit/WebView;
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    .line 286
    .local v2, "s":Landroid/webkit/WebSettings;
    invoke-static {p0}, Landroid/webkit/WebSettings;->getDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 287
    .local v3, "ua":Ljava/lang/String;
    iget-boolean v4, p0, Lcom/mimax/ai/BrowserActivity;->desktop:Z

    if-eqz v4, :cond_0

    .line 288
    const-string v4, "Mobile"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Android"

    const-string v6, "X11; Linux x86_64"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 289
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    goto :goto_1

    .line 291
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 293
    :goto_1
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/webkit/WebView;->reload()V

    .line 294
    .end local v1    # "view":Landroid/webkit/WebView;
    .end local v2    # "s":Landroid/webkit/WebSettings;
    .end local v3    # "ua":Ljava/lang/String;
    goto :goto_0

    .line 295
    :cond_1
    return-void
.end method

.method private applyImmersive()V
    .locals 3

    .line 297
    iget-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x1006

    invoke-virtual {v0, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    goto :goto_0

    .line 298
    :cond_0
    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 299
    :goto_0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->toolbar:Landroid/widget/LinearLayout;

    iget-boolean v2, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    if-eqz v2, :cond_1

    const/16 v1, 0x8

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 300
    iget-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    if-eqz v0, :cond_2

    const-string v0, "\u0645\u0644\u0621 \u0627\u0644\u0634\u0627\u0634\u0629 \u0645\u0641\u0639\u0651\u0644"

    goto :goto_1

    :cond_2
    const-string v0, "\u0645\u0644\u0621 \u0627\u0644\u0634\u0627\u0634\u0629 \u0645\u062a\u0648\u0642\u0641"

    :goto_1
    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 301
    return-void
.end method

.method private clearBrowsingData()V
    .locals 3

    .line 454
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0645\u0633\u062d \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0635\u0641\u062d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0633\u064a\u062a\u0645 \u0645\u0633\u062d \u0627\u0644\u0633\u062c\u0644 \u0648\u0627\u0644\u0643\u0648\u0643\u064a\u0632 \u0648\u0630\u0627\u0643\u0631\u0629 \u0627\u0644\u0635\u0641\u062d\u0627\u062a \u0627\u0644\u0645\u0624\u0642\u062a\u0629. \u0644\u0646 \u062a\u064f\u062d\u0630\u0641 \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0627\u0644\u062a\u064a \u0646\u0632\u0651\u0644\u062a\u0647\u0627."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda23;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    .line 455
    const-string v2, "\u0645\u0633\u062d"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 458
    const-string v1, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 459
    return-void
.end method

.method private closeTab(I)V
    .locals 4
    .param p1, "index"    # I

    .line 227
    if-ltz p1, :cond_4

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    const-string v1, "https://www.google.com"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    .line 229
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 230
    .local v0, "closing":Landroid/webkit/WebView;
    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->tabTitles:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 231
    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->browserArea:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 232
    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 233
    iget v2, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    if-ge p1, v2, :cond_2

    iget v2, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    goto :goto_0

    .line 234
    :cond_2
    iget v2, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    if-ne p1, v2, :cond_3

    iget v2, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    iget-object v3, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    .line 235
    :cond_3
    :goto_0
    iget v1, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    invoke-direct {p0, v1}, Lcom/mimax/ai/BrowserActivity;->switchTab(I)V

    .line 236
    return-void

    .line 227
    .end local v0    # "closing":Landroid/webkit/WebView;
    :cond_4
    :goto_1
    return-void
.end method

.method private createSiteShortcut()V
    .locals 6

    .line 327
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    .local v0, "url":Ljava/lang/String;
    if-nez v0, :cond_0

    return-void

    .line 328
    :cond_0
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .local v1, "name":Landroid/widget/EditText;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v2, "\u0627\u0633\u0645 \u0627\u0644\u0627\u062e\u062a\u0635\u0627\u0631"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 329
    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getTitle()Ljava/lang/String;

    move-result-object v2

    .local v2, "pageTitle":Ljava/lang/String;
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move-object v3, v2

    goto :goto_1

    :cond_2
    :goto_0
    move-object v3, v0

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 330
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0627\u062e\u062a\u0635\u0627\u0631 \u0627\u0644\u0645\u0648\u0642\u0639"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 331
    const-string v4, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0, v1, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/BrowserActivity;Landroid/widget/EditText;Ljava/lang/String;)V

    const-string v5, "\u062d\u0641\u0638 \u0648\u062a\u062b\u0628\u064a\u062a"

    invoke-virtual {v3, v5, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 347
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 348
    return-void
.end method

.method private createTab(Ljava/lang/String;Z)Landroid/webkit/WebView;
    .locals 6
    .param p1, "initialUrl"    # Ljava/lang/String;
    .param p2, "makeActive"    # Z

    .line 142
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 143
    .local v0, "view":Landroid/webkit/WebView;
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 144
    .local v1, "s":Landroid/webkit/WebSettings;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 145
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 146
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 147
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 148
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setSafeBrowsingEnabled(Z)V

    .line 149
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 150
    new-instance v3, Lcom/mimax/ai/BrowserActivity$1;

    invoke-direct {v3, p0}, Lcom/mimax/ai/BrowserActivity$1;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 163
    new-instance v3, Lcom/mimax/ai/BrowserActivity$2;

    invoke-direct {v3, p0}, Lcom/mimax/ai/BrowserActivity$2;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 183
    new-instance v3, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 184
    iget-object v3, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v3, p0, Lcom/mimax/ai/BrowserActivity;->tabTitles:Ljava/util/ArrayList;

    const-string v4, "\u0639\u0644\u0627\u0645\u0629 \u062c\u062f\u064a\u062f\u0629"

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 185
    iget-object v3, p0, Lcom/mimax/ai/BrowserActivity;->browserArea:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    if-nez p2, :cond_0

    iget-object v3, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    if-nez v3, :cond_1

    :cond_0
    iget-object v3, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-direct {p0, v3}, Lcom/mimax/ai/BrowserActivity;->switchTab(I)V

    .line 187
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 188
    :cond_2
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->renderTabStrip()V

    .line 189
    return-object v0
.end method

.method private download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "ua"    # Ljava/lang/String;
    .param p3, "disposition"    # Ljava/lang/String;
    .param p4, "mime"    # Ljava/lang/String;

    .line 473
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastState:Ljava/lang/String;

    const-string v1, "\u064a\u0646\u0632\u0651\u0644"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u064a\u0648\u062c\u062f \u062a\u0646\u0632\u064a\u0644 \u0633\u0631\u064a\u0639 \u062c\u0627\u0631\u064d \u062d\u0627\u0644\u064a\u0627\u064b"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 475
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1, p3, p4}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 476
    .local v1, "name":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 477
    .local v6, "cookie":Ljava/lang/String;
    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    if-nez v2, :cond_1

    move-object v7, v0

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v2

    move-object v7, v2

    .line 478
    .local v7, "referer":Ljava/lang/String;
    :goto_0
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/mimax/ai/BrowserActivity;->fastGot:J

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/mimax/ai/BrowserActivity;->fastTotal:J

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastUri:Landroid/net/Uri;

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastFile:Ljava/io/File;

    const-string v2, "\u064a\u0646\u0632\u0651\u0644 \u2022 \u062a\u062c\u0647\u064a\u0632 \u0627\u0644\u0627\u062a\u0635\u0627\u0644\u0627\u062a"

    iput-object v2, p0, Lcom/mimax/ai/BrowserActivity;->fastState:Ljava/lang/String;

    .line 479
    new-instance v10, Lcom/mimax/ai/FastDownloadTask;

    new-instance v9, Lcom/mimax/ai/BrowserActivity$4;

    invoke-direct {v9, p0, v1, p4}, Lcom/mimax/ai/BrowserActivity$4;-><init>(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v10

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v8, v1

    invoke-direct/range {v2 .. v9}, Lcom/mimax/ai/FastDownloadTask;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/FastDownloadTask$Listener;)V

    iput-object v10, p0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    .line 495
    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    invoke-virtual {v2}, Lcom/mimax/ai/FastDownloadTask;->start()V

    const-string v2, "\u0628\u062f\u0623 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u0633\u0631\u064a\u0639"

    invoke-direct {p0, v2}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 496
    .end local v1    # "name":Ljava/lang/String;
    .end local v6    # "cookie":Ljava/lang/String;
    .end local v7    # "referer":Ljava/lang/String;
    goto :goto_1

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    const-string v0, "\u062a\u0639\u0630\u0631 \u0628\u062f\u0621 \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 497
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 70
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private findOnPage()V
    .locals 4

    .line 445
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .local v0, "q":Landroid/widget/EditText;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v1, "\u0627\u0644\u0646\u0635 \u0627\u0644\u0645\u0637\u0644\u0648\u0628"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 446
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0628\u062d\u062b \u062f\u0627\u062e\u0644 \u0627\u0644\u0635\u0641\u062d\u0629"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/BrowserActivity;Landroid/widget/EditText;)V

    const-string v3, "\u0628\u062d\u062b"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 447
    return-void
.end method

.method private formatBytes(J)Ljava/lang/String;
    .locals 5
    .param p1, "n"    # J

    .line 426
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    const-string v0, "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    return-object v0

    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v0, p1, v0

    if-gez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " B"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 427
    :cond_1
    const-wide/32 v0, 0x100000

    cmp-long v0, p1, v0

    if-gez v0, :cond_2

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v1, p1

    const-wide/high16 v3, 0x4090000000000000L    # 1024.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f KB"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 428
    :cond_2
    const-wide/32 v0, 0x40000000

    cmp-long v0, p1, v0

    if-gez v0, :cond_3

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v1, p1

    const-wide/high16 v3, 0x4130000000000000L    # 1048576.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f MB"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 429
    :cond_3
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v1, p1

    const-wide/high16 v3, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.2f GB"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private handleUrl(Ljava/lang/String;)Z
    .locals 4
    .param p1, "u"    # Ljava/lang/String;

    .line 252
    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 253
    :cond_0
    const-string v1, "http://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 254
    :cond_1
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Lcom/mimax/ai/BrowserActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0641\u062a\u062d \u0627\u0644\u0631\u0627\u0628\u0637"

    invoke-direct {p0, v2}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 255
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return v0

    .line 253
    :cond_2
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$addButton$10(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0
    .param p0, "run"    # Ljava/lang/Runnable;
    .param p1, "v"    # Landroid/view/View;

    .line 243
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$addRailButton$11(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0
    .param p0, "run"    # Ljava/lang/Runnable;
    .param p1, "v"    # Landroid/view/View;

    .line 249
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private loadAddress()V
    .locals 3

    .line 258
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .local v0, "q":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 259
    :cond_0
    const-string v1, "(?i)^https?://.*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 260
    const-string v1, "(?i)^[a-z0-9.-]+\\.[a-z]{2,}(:[0-9]+)?(/.*)?$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 261
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.google.com/search?q="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 262
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 263
    return-void
.end method

.method private manageSiteShortcuts()V
    .locals 7

    .line 359
    const-string v0, "mimax_browser"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/BrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 360
    .local v0, "p":Landroid/content/SharedPreferences;
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "site_shortcuts"

    const-string v4, "[]"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v2, "a":Lorg/json/JSONArray;
    goto :goto_0

    .end local v2    # "a":Lorg/json/JSONArray;
    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    move-object v2, v3

    .line 361
    .local v2, "a":Lorg/json/JSONArray;
    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .local v3, "labels":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .local v5, "o":Lorg/json/JSONObject;
    if-eqz v5, :cond_0

    const-string v6, "name"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .end local v5    # "o":Lorg/json/JSONObject;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 362
    .end local v4    # "i":I
    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0627\u062e\u062a\u0635\u0627\u0631\u0627\u062a"

    invoke-direct {p0, v1}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 363
    :cond_2
    move-object v4, v2

    .line 364
    .local v4, "saved":Lorg/json/JSONArray;
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v6, "\u062d\u0630\u0641 \u0627\u062e\u062a\u0635\u0627\u0631"

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v6, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0, v4, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/BrowserActivity;Lorg/json/JSONArray;Landroid/content/SharedPreferences;)V

    invoke-virtual {v5, v1, v6}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 366
    const-string v5, "\u0625\u063a\u0644\u0627\u0642"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 367
    return-void
.end method

.method private openDownload(Landroid/app/DownloadManager;J)V
    .locals 9
    .param p1, "dm"    # Landroid/app/DownloadManager;
    .param p2, "id"    # J

    .line 432
    new-instance v0, Landroid/app/DownloadManager$Query;

    invoke-direct {v0}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v1, 0x1

    new-array v2, v1, [J

    const/4 v3, 0x0

    aput-wide p2, v2, v3

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v0

    .local v0, "q":Landroid/app/DownloadManager$Query;
    invoke-virtual {p1, v0}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v2

    .line 433
    .local v2, "c":Landroid/database/Cursor;
    if-nez v2, :cond_0

    return-void

    .line 434
    :cond_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 435
    const-string v3, "status"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 436
    .local v3, "st":I
    const-string v4, "local_uri"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 437
    .local v4, "path":Ljava/lang/String;
    const/16 v5, 0x8

    if-ne v3, v5, :cond_2

    if-eqz v4, :cond_2

    .line 438
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .local v5, "uri":Landroid/net/Uri;
    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v6

    .local v6, "mime":Ljava/lang/String;
    if-nez v6, :cond_1

    const-string v7, "*/*"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v6, v7

    .line 439
    :cond_1
    :try_start_1
    new-instance v7, Landroid/content/Intent;

    const-string v8, "android.intent.action.VIEW"

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v6}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v7

    invoke-virtual {v7, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mimax/ai/BrowserActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 440
    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    :try_start_2
    const-string v7, "\u0644\u0627 \u064a\u0648\u062c\u062f \u062a\u0637\u0628\u064a\u0642 \u0644\u0641\u062a\u062d \u0647\u0630\u0627 \u0627\u0644\u0645\u0644\u0641"

    invoke-direct {p0, v7}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 441
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v5    # "uri":Landroid/net/Uri;
    .end local v6    # "mime":Ljava/lang/String;
    :cond_2
    const-string v1, "\u0627\u0644\u0645\u0644\u0641 \u0644\u0645 \u064a\u0643\u062a\u0645\u0644 \u062a\u0646\u0632\u064a\u0644\u0647"

    invoke-direct {p0, v1}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    nop

    .line 442
    .end local v3    # "st":I
    .end local v4    # "path":Ljava/lang/String;
    :cond_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 443
    return-void

    .line 442
    :catchall_0
    move-exception v1

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw v1
.end method

.method private openFastDownload()V
    .locals 3

    .line 516
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastUri:Landroid/net/Uri;

    if-nez v0, :cond_0

    const-string v0, "\u0627\u0644\u0645\u0644\u0641 \u063a\u064a\u0631 \u062c\u0627\u0647\u0632 \u0644\u0644\u0641\u062a\u062d"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 517
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->fastUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .local v0, "type":Ljava/lang/String;
    if-nez v0, :cond_1

    const-string v1, "*/*"

    move-object v0, v1

    .line 518
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->fastUri:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mimax/ai/BrowserActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 519
    .end local v0    # "type":Ljava/lang/String;
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "\u0644\u0627 \u064a\u0648\u062c\u062f \u062a\u0637\u0628\u064a\u0642 \u0645\u0646\u0627\u0633\u0628 \u0644\u0641\u062a\u062d \u0627\u0644\u0645\u0644\u0641"

    invoke-direct {p0, v1}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 520
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private publishFastFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .locals 10
    .param p1, "file"    # Ljava/io/File;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "mime"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 499
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_6

    .line 500
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    if-nez p3, :cond_0

    const-string v1, "application/octet-stream"

    goto :goto_0

    :cond_0
    move-object v1, p3

    :goto_0
    const-string v2, "mime_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/MiMaxAi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "relative_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 503
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_pending"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 504
    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v3, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 505
    .local v1, "uri":Landroid/net/Uri;
    if-eqz v1, :cond_5

    .line 506
    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3

    .local v3, "out":Ljava/io/OutputStream;
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 507
    .local v4, "in":Ljava/io/FileInputStream;
    if-eqz v3, :cond_3

    .line 508
    const/high16 v5, 0x10000

    :try_start_1
    new-array v5, v5, [B

    .local v5, "b":[B
    :goto_1
    invoke-virtual {v4, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    const/4 v8, -0x1

    const/4 v9, 0x0

    if-eq v6, v8, :cond_1

    invoke-virtual {v3, v5, v9, v7}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 509
    .end local v5    # "b":[B
    .end local v7    # "n":I
    :cond_1
    :try_start_2
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .end local v4    # "in":Ljava/io/FileInputStream;
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 510
    .end local v3    # "out":Ljava/io/OutputStream;
    :cond_2
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .local v3, "done":Landroid/content/ContentValues;
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 511
    return-object v1

    .line 506
    .local v3, "out":Ljava/io/OutputStream;
    .restart local v4    # "in":Ljava/io/FileInputStream;
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 507
    :cond_3
    :try_start_3
    new-instance v2, Ljava/lang/Exception;

    const-string v5, "\u062a\u0639\u0630\u0631 \u062d\u0641\u0638 \u0627\u0644\u0645\u0644\u0641"

    invoke-direct {v2, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v0    # "values":Landroid/content/ContentValues;
    .end local v1    # "uri":Landroid/net/Uri;
    .end local v3    # "out":Ljava/io/OutputStream;
    .end local v4    # "in":Ljava/io/FileInputStream;
    .end local p1    # "file":Ljava/io/File;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "mime":Ljava/lang/String;
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 506
    .restart local v0    # "values":Landroid/content/ContentValues;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v3    # "out":Ljava/io/OutputStream;
    .restart local v4    # "in":Ljava/io/FileInputStream;
    .restart local p1    # "file":Ljava/io/File;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "mime":Ljava/lang/String;
    :goto_2
    :try_start_4
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v5

    :try_start_5
    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "values":Landroid/content/ContentValues;
    .end local v1    # "uri":Landroid/net/Uri;
    .end local v3    # "out":Ljava/io/OutputStream;
    .end local p1    # "file":Ljava/io/File;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "mime":Ljava/lang/String;
    :goto_3
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .end local v4    # "in":Ljava/io/FileInputStream;
    .restart local v0    # "values":Landroid/content/ContentValues;
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v3    # "out":Ljava/io/OutputStream;
    .restart local p1    # "file":Ljava/io/File;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "mime":Ljava/lang/String;
    :catchall_2
    move-exception v2

    if-eqz v3, :cond_4

    :try_start_6
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v4

    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_4
    throw v2

    .line 505
    .end local v3    # "out":Ljava/io/OutputStream;
    :cond_5
    new-instance v2, Ljava/lang/Exception;

    const-string v3, "\u062a\u0639\u0630\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u0644\u0641 \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 513
    .end local v0    # "values":Landroid/content/ContentValues;
    .end local v1    # "uri":Landroid/net/Uri;
    :cond_6
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method private renderTabStrip()V
    .locals 11

    .line 204
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabStrip:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 206
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 207
    move v1, v0

    .line 208
    .local v1, "index":I
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 209
    .local v2, "item":Landroid/widget/LinearLayout;
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 210
    new-instance v4, Landroid/widget/Button;

    invoke-direct {v4, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 211
    .local v4, "select":Landroid/widget/Button;
    iget-object v5, p0, Lcom/mimax/ai/BrowserActivity;->tabTitles:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 212
    .local v5, "title":Ljava/lang/String;
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    :cond_1
    const-string v5, "\u0635\u0641\u062d\u0629"

    .line 213
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x12

    if-le v6, v7, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\u2026"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 214
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    if-ne v0, v7, :cond_4

    const-string v7, "\u25cf "

    goto :goto_1

    :cond_4
    const-string v7, ""

    :goto_1
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 215
    invoke-virtual {v4, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v6, 0x22

    invoke-direct {p0, v6}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setMinHeight(I)V

    .line 216
    new-instance v7, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda10;

    invoke-direct {v7, p0, v1}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/BrowserActivity;I)V

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x80

    invoke-direct {p0, v8}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v8

    const/16 v9, 0x24

    invoke-direct {p0, v9}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v7, "close":Landroid/widget/Button;
    const-string v8, "\u00d7"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 219
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setTextSize(F)V

    invoke-direct {p0, v6}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setMinHeight(I)V

    .line 220
    new-instance v3, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0, v1}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/BrowserActivity;I)V

    invoke-virtual {v7, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x26

    invoke-direct {p0, v6}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v9}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v8

    invoke-direct {v3, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    iget-object v3, p0, Lcom/mimax/ai/BrowserActivity;->tabStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 206
    .end local v1    # "index":I
    .end local v2    # "item":Landroid/widget/LinearLayout;
    .end local v4    # "select":Landroid/widget/Button;
    .end local v5    # "title":Ljava/lang/String;
    .end local v7    # "close":Landroid/widget/Button;
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 224
    .end local v0    # "i":I
    :cond_5
    return-void
.end method

.method private retryDownload(Ljava/lang/String;)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;

    .line 462
    :try_start_0
    new-instance v0, Landroid/app/DownloadManager$Request;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 463
    .local v0, "r":Landroid/app/DownloadManager$Request;
    const/4 v1, 0x0

    invoke-static {p1, v1, v1}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 464
    .local v1, "name":Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    const-string v2, "Mi_Max Ai Browser \u2022 \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629"

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 465
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 466
    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MiMaxAi/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/app/DownloadManager$Request;->setDestinationInExternalPublicDir(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 467
    invoke-virtual {v0, v2}, Landroid/app/DownloadManager$Request;->setAllowedOverMetered(Z)Landroid/app/DownloadManager$Request;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager$Request;->setAllowedOverRoaming(Z)Landroid/app/DownloadManager$Request;

    .line 468
    const-string v2, "download"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/BrowserActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/DownloadManager;

    invoke-virtual {v2, v0}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    .line 469
    const-string v2, "\u0628\u062f\u0623\u062a \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    invoke-direct {p0, v2}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 470
    .end local v0    # "r":Landroid/app/DownloadManager$Request;
    .end local v1    # "name":Ljava/lang/String;
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "\u062a\u0639\u0630\u0631\u062a \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629"

    invoke-direct {p0, v1}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 471
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private saveBookmark()V
    .locals 6

    .line 303
    const-string v0, "bookmarks"

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    .local v1, "u":Ljava/lang/String;
    if-nez v1, :cond_0

    return-void

    .line 304
    :cond_0
    const-string v2, "mimax_browser"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/mimax/ai/BrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 305
    .local v2, "p":Landroid/content/SharedPreferences;
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    const-string v4, "[]"

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v3, "a":Lorg/json/JSONArray;
    goto :goto_0

    .end local v3    # "a":Lorg/json/JSONArray;
    :catch_0
    move-exception v3

    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    move-object v3, v4

    .line 306
    .local v3, "a":Lorg/json/JSONArray;
    :goto_0
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v0, "\u0627\u0644\u0631\u0627\u0628\u0637 \u0645\u062d\u0641\u0648\u0638 \u0645\u0633\u0628\u0642\u0627\u064b"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 307
    .end local v4    # "i":I
    :cond_2
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "\u062a\u0645\u062a \u0625\u0636\u0627\u0641\u0629 \u0627\u0644\u0635\u0641\u062d\u0629 \u0644\u0644\u0645\u0641\u0636\u0644\u0629"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 308
    return-void
.end method

.method private saveHistory(Ljava/lang/String;)V
    .locals 6
    .param p1, "u"    # Ljava/lang/String;

    .line 310
    const-string v0, "history"

    if-eqz p1, :cond_3

    const-string v1, "http://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 311
    :cond_0
    const-string v1, "mimax_browser"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/mimax/ai/BrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 312
    .local v1, "p":Landroid/content/SharedPreferences;
    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    const-string v4, "[]"

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v3, "a":Lorg/json/JSONArray;
    goto :goto_0

    .end local v3    # "a":Lorg/json/JSONArray;
    :catch_0
    move-exception v3

    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    move-object v3, v4

    .line 313
    .local v3, "a":Lorg/json/JSONArray;
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-void

    .line 314
    :cond_1
    invoke-virtual {v3, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/16 v5, 0x64

    if-le v4, v5, :cond_2

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    goto :goto_1

    .line 315
    :cond_2
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 316
    return-void

    .line 310
    .end local v1    # "p":Landroid/content/SharedPreferences;
    .end local v3    # "a":Lorg/json/JSONArray;
    :cond_3
    :goto_2
    return-void
.end method

.method private sharePage()V
    .locals 3

    .line 449
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    .local v0, "u":Ljava/lang/String;
    if-nez v0, :cond_0

    return-void

    .line 450
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .local v1, "i":Landroid/content/Intent;
    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 451
    const-string v2, "\u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0631\u0627\u0628\u0637"

    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mimax/ai/BrowserActivity;->startActivity(Landroid/content/Intent;)V

    .line 452
    return-void
.end method

.method private showDownloads()V
    .locals 8

    .line 370
    const-string v0, "download"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/BrowserActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    .line 371
    .local v0, "dm":Landroid/app/DownloadManager;
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v1, "panel":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v3, p0, Lcom/mimax/ai/BrowserActivity;->surfaceColor:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 372
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v3, "heading":Landroid/widget/TextView;
    const-string v4, "\u0645\u062f\u064a\u0631 \u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    iget v4, p0, Lcom/mimax/ai/BrowserActivity;->textColor:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v5, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 373
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v4, "note":Landroid/widget/TextView;
    const-string v5, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u0633\u0631\u064a\u0639 \u064a\u0633\u062a\u062e\u062f\u0645 \u062d\u062a\u0649 4 \u0627\u062a\u0635\u0627\u0644\u0627\u062a \u0645\u062a\u0648\u0627\u0632\u064a\u0629 \u0639\u0646\u062f\u0645\u0627 \u064a\u0633\u0645\u062d \u0627\u0644\u062e\u0627\u062f\u0645 \u0628\u0637\u0644\u0628\u0627\u062a Range\u060c \u0648\u064a\u062a\u062d\u0648\u0644 \u062a\u0644\u0642\u0627\u0626\u064a\u0627\u064b \u0644\u0627\u062a\u0635\u0627\u0644 \u0648\u0627\u062d\u062f \u0639\u0646\u062f \u0639\u062f\u0645 \u0627\u0644\u062f\u0639\u0645."

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    iget v5, p0, Lcom/mimax/ai/BrowserActivity;->mutedColor:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 374
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .local v5, "scroll":Landroid/widget/ScrollView;
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/mimax/ai/BrowserActivity;->downloadRows:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/mimax/ai/BrowserActivity;->downloadRows:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->downloadRows:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 375
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x1a4

    invoke-direct {p0, v6}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 376
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v6, "\u0625\u063a\u0644\u0627\u0642"

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 377
    .local v2, "dialog":Landroid/app/AlertDialog;
    new-instance v6, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0, v2, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/BrowserActivity;Landroid/app/AlertDialog;Landroid/app/DownloadManager;)V

    .line 420
    .local v6, "refresh":Ljava/lang/Runnable;
    new-instance v7, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    invoke-virtual {v2, v7}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 421
    new-instance v7, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;

    invoke-direct {v7, p0, v6, v2}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/BrowserActivity;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v7}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 422
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 423
    return-void
.end method

.method private showMenu()V
    .locals 5

    .line 265
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0648\u0636\u0639 \u0633\u0637\u062d \u0627\u0644\u0645\u0643\u062a\u0628: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mimax/ai/BrowserActivity;->desktop:Z

    const-string v3, "\u0645\u0641\u0639\u0651\u0644"

    const-string v4, "\u0645\u062a\u0648\u0642\u0641"

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    move-object v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0645\u0644\u0621 \u0627\u0644\u0634\u0627\u0634\u0629: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v3, v4

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, "\u0625\u0636\u0627\u0641\u0629 \u0644\u0644\u0645\u0641\u0636\u0644\u0629"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\u0627\u0644\u0645\u0641\u0636\u0644\u0629"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\u0627\u0644\u0633\u062c\u0644"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u0625\u0636\u0627\u0641\u0629 \u0627\u062e\u062a\u0635\u0627\u0631 \u0644\u0644\u0645\u0648\u0642\u0639"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u0627\u062e\u062a\u0635\u0627\u0631\u0627\u062a\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0628\u062d\u062b \u062f\u0627\u062e\u0644 \u0627\u0644\u0635\u0641\u062d\u0629"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0631\u0627\u0628\u0637"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "\u0645\u0633\u062d \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0635\u0641\u062d"

    aput-object v2, v0, v1

    .line 267
    .local v0, "items":[Ljava/lang/String;
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Mi_Max Browser"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 281
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 282
    return-void
.end method

.method private showSaved(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/String;

    .line 318
    const-string v0, "mimax_browser"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/BrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 319
    .local v0, "p":Landroid/content/SharedPreferences;
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "[]"

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v2, "a":Lorg/json/JSONArray;
    goto :goto_0

    .end local v2    # "a":Lorg/json/JSONArray;
    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    move-object v2, v3

    .line 320
    .local v2, "a":Lorg/json/JSONArray;
    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .local v3, "values":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .local v4, "i":I
    :goto_1
    if-ltz v4, :cond_0

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    .line 321
    .end local v4    # "i":I
    :cond_0
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0639\u0646\u0627\u0635\u0631"

    invoke-direct {p0, v1}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 322
    :cond_1
    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 323
    .local v1, "rows":[Ljava/lang/String;
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda20;

    invoke-direct {v5, p0, v1}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda20;-><init>(Lcom/mimax/ai/BrowserActivity;[Ljava/lang/String;)V

    invoke-virtual {v4, v1, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda21;

    invoke-direct {v5, p0, v0, p1}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda21;-><init>(Lcom/mimax/ai/BrowserActivity;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 324
    const-string v6, "\u0645\u0633\u062d"

    invoke-virtual {v4, v6, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 325
    return-void
.end method

.method private showSiteShortcuts()V
    .locals 8

    .line 350
    const-string v0, "mimax_browser"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/BrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 351
    .local v0, "p":Landroid/content/SharedPreferences;
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "site_shortcuts"

    const-string v4, "[]"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v2, "a":Lorg/json/JSONArray;
    goto :goto_0

    .end local v2    # "a":Lorg/json/JSONArray;
    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    move-object v2, v3

    .line 352
    .local v2, "a":Lorg/json/JSONArray;
    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .local v3, "labels":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 353
    .local v4, "urls":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_1

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .local v6, "o":Lorg/json/JSONObject;
    if-eqz v6, :cond_0

    const-string v7, "name"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v7, "url"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .end local v6    # "o":Lorg/json/JSONObject;
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 354
    .end local v5    # "i":I
    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v1, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0627\u062e\u062a\u0635\u0627\u0631\u0627\u062a \u0645\u062d\u0641\u0648\u0638\u0629"

    invoke-direct {p0, v1}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 355
    :cond_2
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v6, "\u0627\u062e\u062a\u0635\u0627\u0631\u0627\u062a \u0627\u0644\u0645\u0648\u0627\u0642\u0639"

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v6, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0, v4}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/BrowserActivity;Ljava/util/ArrayList;)V

    invoke-virtual {v5, v1, v6}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v5, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda9;

    invoke-direct {v5, p0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    .line 356
    const-string v6, "\u0625\u062f\u0627\u0631\u0629"

    invoke-virtual {v1, v6, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 357
    return-void
.end method

.method private switchTab(I)V
    .locals 5
    .param p1, "index"    # I

    .line 193
    if-ltz p1, :cond_5

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_4

    .line 194
    :cond_0
    iput p1, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    .line 195
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    if-ne v0, p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 196
    .end local v0    # "i":I
    :cond_2
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 197
    .local v0, "url":Ljava/lang/String;
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    if-nez v0, :cond_3

    const-string v4, ""

    goto :goto_2

    :cond_3
    move-object v4, v0

    :goto_2
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 198
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 199
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->tabTitles:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_4

    const-string v1, "Mi_Max Browser"

    goto :goto_3

    :cond_4
    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->tabTitles:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    :goto_3
    invoke-virtual {p0, v1}, Lcom/mimax/ai/BrowserActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 200
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->renderTabStrip()V

    .line 201
    return-void

    .line 193
    .end local v0    # "url":Ljava/lang/String;
    :cond_5
    :goto_4
    return-void
.end method

.method private tint(IIF)I
    .locals 1
    .param p1, "base"    # I
    .param p2, "accent"    # I
    .param p3, "amount"    # F

    .line 424
    invoke-static {p1, p2, p3}, Lcom/mimax/ai/Theme;->mix(IIF)I

    move-result v0

    return v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 71
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$clearBrowsingData$28$com-mimax-ai-BrowserActivity(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 456
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/CookieManager;->removeAllCookies(Landroid/webkit/ValueCallback;)V

    .line 457
    const-string v0, "mimax_browser"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/BrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "history"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "\u062a\u0645 \u0645\u0633\u062d \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0635\u0641\u062d"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 458
    return-void
.end method

.method synthetic lambda$createSiteShortcut$15$com-mimax-ai-BrowserActivity(Landroid/widget/EditText;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 9
    .param p1, "name"    # Landroid/widget/EditText;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 332
    const-string v0, "site_shortcuts"

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .local v1, "label":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v0, "\u0627\u0643\u062a\u0628 \u0627\u0633\u0645 \u0627\u0644\u0627\u062e\u062a\u0635\u0627\u0631"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 333
    :cond_0
    const-string v2, "mimax_browser"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/mimax/ai/BrowserActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 334
    .local v2, "p":Landroid/content/SharedPreferences;
    :try_start_0
    new-instance v4, Lorg/json/JSONArray;

    const-string v5, "[]"

    invoke-interface {v2, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v4, "a":Lorg/json/JSONArray;
    goto :goto_0

    .end local v4    # "a":Lorg/json/JSONArray;
    :catch_0
    move-exception v4

    .local v4, "e":Ljava/lang/Exception;
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    move-object v4, v5

    .line 335
    .local v4, "a":Lorg/json/JSONArray;
    :goto_0
    :try_start_1
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .local v5, "o":Lorg/json/JSONObject;
    const-string v6, "name"

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "url"

    invoke-virtual {v5, v6, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-virtual {v4}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v0, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .end local v5    # "o":Lorg/json/JSONObject;
    goto :goto_1

    :catch_1
    move-exception v0

    .line 336
    :goto_1
    nop

    .line 337
    const-class v0, Landroid/content/pm/ShortcutManager;

    invoke-virtual {p0, v0}, Lcom/mimax/ai/BrowserActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ShortcutManager;

    .line 338
    .local v0, "sm":Landroid/content/pm/ShortcutManager;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/content/pm/ShortcutManager;->isRequestPinShortcutSupported()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 339
    new-instance v5, Landroid/content/Intent;

    const-class v6, Lcom/mimax/ai/BrowserActivity;

    invoke-direct {v5, p0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .local v5, "launch":Landroid/content/Intent;
    const-string v6, "open_url"

    invoke-virtual {v5, v6, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 340
    new-instance v6, Landroid/content/pm/ShortcutInfo$Builder;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "site_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, p0, v7}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 341
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x19

    if-le v7, v8, :cond_1

    invoke-virtual {v1, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_1
    move-object v3, v1

    :goto_2
    invoke-virtual {v6, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v3

    .line 342
    const v6, 0x1080057

    invoke-static {p0, v6}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object v3

    .line 343
    .local v3, "si":Landroid/content/pm/ShortcutInfo;
    const/4 v6, 0x0

    invoke-virtual {v0, v3, v6}, Landroid/content/pm/ShortcutManager;->requestPinShortcut(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z

    .line 346
    .end local v0    # "sm":Landroid/content/pm/ShortcutManager;
    .end local v3    # "si":Landroid/content/pm/ShortcutInfo;
    .end local v5    # "launch":Landroid/content/Intent;
    :cond_2
    const-string v0, "\u062a\u0645 \u062d\u0641\u0638 \u0627\u0644\u0627\u062e\u062a\u0635\u0627\u0631 \u0641\u064a \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0645\u062a\u0635\u0641\u062d\u060c \u0648\u0637\u0644\u0628 \u062a\u062b\u0628\u064a\u062a\u0647 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629."

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 347
    return-void
.end method

.method synthetic lambda$createTab$7$com-mimax-ai-BrowserActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0
    .param p1, "u"    # Ljava/lang/String;
    .param p2, "ua"    # Ljava/lang/String;
    .param p3, "cd"    # Ljava/lang/String;
    .param p4, "mime"    # Ljava/lang/String;
    .param p5, "len"    # J

    .line 183
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimax/ai/BrowserActivity;->download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$findOnPage$27$com-mimax-ai-BrowserActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "q"    # Landroid/widget/EditText;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 446
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->findAllAsync(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$manageSiteShortcuts$18$com-mimax-ai-BrowserActivity(Lorg/json/JSONArray;Landroid/content/SharedPreferences;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "saved"    # Lorg/json/JSONArray;
    .param p2, "p"    # Landroid/content/SharedPreferences;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 365
    invoke-virtual {p1, p4}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "site_shortcuts"

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "\u062a\u0645 \u062d\u0630\u0641 \u0627\u0644\u0627\u062e\u062a\u0635\u0627\u0631 \u0645\u0646 \u0627\u0644\u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0645\u062d\u0641\u0648\u0638\u0629"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 366
    return-void
.end method

.method synthetic lambda$onCreate$0$com-mimax-ai-BrowserActivity()V
    .locals 0

    .line 91
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->loadAddress()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-mimax-ai-BrowserActivity()V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$2$com-mimax-ai-BrowserActivity()V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoForward()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goForward()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$3$com-mimax-ai-BrowserActivity()V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->reload()V

    return-void
.end method

.method synthetic lambda$onCreate$4$com-mimax-ai-BrowserActivity()V
    .locals 2

    .line 110
    const-string v0, "https://www.google.com"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/mimax/ai/BrowserActivity;->createTab(Ljava/lang/String;Z)Landroid/webkit/WebView;

    return-void
.end method

.method synthetic lambda$onCreate$5$com-mimax-ai-BrowserActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 116
    invoke-virtual {p0}, Lcom/mimax/ai/BrowserActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$6$com-mimax-ai-BrowserActivity()V
    .locals 3

    .line 136
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/BrowserActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    .line 137
    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 136
    return-void
.end method

.method synthetic lambda$renderTabStrip$8$com-mimax-ai-BrowserActivity(ILandroid/view/View;)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "v"    # Landroid/view/View;

    .line 216
    invoke-direct {p0, p1}, Lcom/mimax/ai/BrowserActivity;->switchTab(I)V

    return-void
.end method

.method synthetic lambda$renderTabStrip$9$com-mimax-ai-BrowserActivity(ILandroid/view/View;)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "v"    # Landroid/view/View;

    .line 220
    invoke-direct {p0, p1}, Lcom/mimax/ai/BrowserActivity;->closeTab(I)V

    return-void
.end method

.method synthetic lambda$showDownloads$19$com-mimax-ai-BrowserActivity(Landroid/app/DownloadManager;JLandroid/view/View;)V
    .locals 0
    .param p1, "dm"    # Landroid/app/DownloadManager;
    .param p2, "id"    # J
    .param p4, "v"    # Landroid/view/View;

    .line 399
    invoke-direct {p0, p1, p2, p3}, Lcom/mimax/ai/BrowserActivity;->openDownload(Landroid/app/DownloadManager;J)V

    return-void
.end method

.method synthetic lambda$showDownloads$20$com-mimax-ai-BrowserActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0
    .param p1, "sourceUrl"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 401
    invoke-direct {p0, p1}, Lcom/mimax/ai/BrowserActivity;->retryDownload(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showDownloads$21$com-mimax-ai-BrowserActivity(Landroid/app/DownloadManager;JLandroid/view/View;)V
    .locals 2
    .param p1, "dm"    # Landroid/app/DownloadManager;
    .param p2, "id"    # J
    .param p4, "v"    # Landroid/view/View;

    .line 402
    const/4 v0, 0x1

    new-array v0, v0, [J

    const/4 v1, 0x0

    aput-wide p2, v0, v1

    invoke-virtual {p1, v0}, Landroid/app/DownloadManager;->remove([J)I

    const-string v0, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0648\u062d\u0630\u0641\u0647"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showDownloads$22$com-mimax-ai-BrowserActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 414
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->openFastDownload()V

    return-void
.end method

.method synthetic lambda$showDownloads$23$com-mimax-ai-BrowserActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 415
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    invoke-virtual {v0}, Lcom/mimax/ai/FastDownloadTask;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    const-string v0, "\u0623\u064f\u0644\u063a\u064a"

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->fastState:Ljava/lang/String;

    const-string v0, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u0633\u0631\u064a\u0639"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showDownloads$24$com-mimax-ai-BrowserActivity(Landroid/app/AlertDialog;Landroid/app/DownloadManager;)V
    .locals 35
    .param p1, "dialog"    # Landroid/app/AlertDialog;
    .param p2, "dm"    # Landroid/app/DownloadManager;

    .line 378
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 379
    :cond_0
    iget-object v2, v0, Lcom/mimax/ai/BrowserActivity;->downloadRows:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 380
    new-instance v2, Landroid/app/DownloadManager$Query;

    invoke-direct {v2}, Landroid/app/DownloadManager$Query;-><init>()V

    .local v2, "q":Landroid/app/DownloadManager$Query;
    invoke-virtual {v1, v2}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v3

    .line 381
    .local v3, "cur":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 382
    .local v4, "count":I
    const-string v9, "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    const-string v10, " / "

    const/16 v15, 0x8

    const-wide/16 v16, 0x0

    if-eqz v3, :cond_9

    .line 383
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v18

    if-eqz v18, :cond_8

    .line 384
    add-int/lit8 v4, v4, 0x1

    .line 385
    const-string v8, "_id"

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 386
    .local v11, "id":J
    const-string v8, "title"

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 387
    .local v8, "name":Ljava/lang/String;
    const-string v5, "status"

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 388
    .local v5, "st":I
    const-string v6, "uri"

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 389
    .local v6, "sourceUrl":Ljava/lang/String;
    const-string v7, "bytes_so_far"

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    .line 390
    .local v13, "got":J
    const-string v7, "total_size"

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    move-object/from16 v21, v6

    .end local v6    # "sourceUrl":Ljava/lang/String;
    .local v21, "sourceUrl":Ljava/lang/String;
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 391
    .local v6, "total":J
    cmp-long v22, v6, v16

    if-lez v22, :cond_1

    move-object/from16 v22, v2

    move-object/from16 v23, v3

    const-wide/16 v2, 0x64

    .end local v2    # "q":Landroid/app/DownloadManager$Query;
    .end local v3    # "cur":Landroid/database/Cursor;
    .local v22, "q":Landroid/app/DownloadManager$Query;
    .local v23, "cur":Landroid/database/Cursor;
    mul-long v19, v13, v2

    move-wide/from16 v24, v11

    .end local v11    # "id":J
    .local v24, "id":J
    div-long v11, v19, v6

    invoke-static {v2, v3, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    long-to-int v2, v11

    goto :goto_1

    .end local v22    # "q":Landroid/app/DownloadManager$Query;
    .end local v23    # "cur":Landroid/database/Cursor;
    .end local v24    # "id":J
    .restart local v2    # "q":Landroid/app/DownloadManager$Query;
    .restart local v3    # "cur":Landroid/database/Cursor;
    .restart local v11    # "id":J
    :cond_1
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move-wide/from16 v24, v11

    .end local v2    # "q":Landroid/app/DownloadManager$Query;
    .end local v3    # "cur":Landroid/database/Cursor;
    .end local v11    # "id":J
    .restart local v22    # "q":Landroid/app/DownloadManager$Query;
    .restart local v23    # "cur":Landroid/database/Cursor;
    .restart local v24    # "id":J
    const/4 v2, 0x0

    .line 392
    .local v2, "pct":I
    :goto_1
    const/16 v3, 0x10

    if-ne v5, v15, :cond_2

    const-string v11, "\u0627\u0643\u062a\u0645\u0644"

    goto :goto_2

    :cond_2
    if-ne v5, v3, :cond_3

    const-string v11, "\u0641\u0634\u0644"

    goto :goto_2

    :cond_3
    const/4 v11, 0x4

    if-ne v5, v11, :cond_4

    const-string v11, "\u0645\u062a\u0648\u0642\u0641 \u0645\u0624\u0642\u062a\u0627\u064b"

    goto :goto_2

    :cond_4
    const-string v11, "\u064a\u0646\u0632\u0651\u0644 \u0627\u0644\u0622\u0646"

    .line 393
    .local v11, "state":Ljava/lang/String;
    :goto_2
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .local v12, "card":Landroid/widget/LinearLayout;
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x9

    invoke-direct {v0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v15

    move/from16 v27, v4

    move-object/from16 v28, v9

    const/4 v4, 0x6

    .end local v4    # "count":I
    .local v27, "count":I
    invoke-direct {v0, v4}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v9

    move/from16 v29, v5

    .end local v5    # "st":I
    .local v29, "st":I
    invoke-direct {v0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    invoke-virtual {v12, v15, v9, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 394
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v3, "cardBg":Landroid/graphics/drawable/GradientDrawable;
    iget v4, v0, Lcom/mimax/ai/BrowserActivity;->surfaceColor:I

    iget v5, v0, Lcom/mimax/ai/BrowserActivity;->accentColor:I

    const v9, 0x3dcccccd    # 0.1f

    invoke-direct {v0, v4, v5, v9}, Lcom/mimax/ai/BrowserActivity;->tint(IIF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v4, 0xc

    invoke-direct {v0, v4}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v5

    int-to-float v4, v5

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 395
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v4, "title":Landroid/widget/TextView;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, "  \u2022  "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v0, Lcom/mimax/ai/BrowserActivity;->textColor:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 396
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v5, "size":Landroid/widget/TextView;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v30, v3

    .end local v3    # "cardBg":Landroid/graphics/drawable/GradientDrawable;
    .local v30, "cardBg":Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v0, v13, v14}, Lcom/mimax/ai/BrowserActivity;->formatBytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    cmp-long v15, v6, v16

    if-lez v15, :cond_5

    invoke-direct {v0, v6, v7}, Lcom/mimax/ai/BrowserActivity;->formatBytes(J)Ljava/lang/String;

    move-result-object v15

    goto :goto_3

    :cond_5
    move-object/from16 v15, v28

    :goto_3
    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, "%"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v0, Lcom/mimax/ai/BrowserActivity;->mutedColor:I

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    new-instance v3, Landroid/widget/ProgressBar;

    const v9, 0x1010078

    const/4 v15, 0x0

    invoke-direct {v3, v0, v15, v9}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v9, 0x64

    .local v3, "bar":Landroid/widget/ProgressBar;
    invoke-virtual {v3, v9}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-virtual {v3, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget v9, v0, Lcom/mimax/ai/BrowserActivity;->accentColor:I

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v31, v2

    const/4 v15, 0x5

    .end local v2    # "pct":I
    .local v31, "pct":I
    invoke-direct {v0, v15}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v2

    const/4 v15, -0x1

    invoke-direct {v9, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x5

    .local v2, "actions":Landroid/widget/LinearLayout;
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 399
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v9, "open":Landroid/widget/Button;
    const-string v15, "\u0641\u062a\u062d"

    invoke-virtual {v9, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v9, v15}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v15, 0x20

    move-object/from16 v32, v3

    .end local v3    # "bar":Landroid/widget/ProgressBar;
    .local v32, "bar":Landroid/widget/ProgressBar;
    invoke-direct {v0, v15}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    invoke-virtual {v9, v3}, Landroid/widget/Button;->setMinHeight(I)V

    new-instance v3, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda15;

    move-object/from16 v33, v4

    move-object/from16 v34, v5

    move-wide/from16 v4, v24

    .end local v5    # "size":Landroid/widget/TextView;
    .end local v24    # "id":J
    .local v4, "id":J
    .local v33, "title":Landroid/widget/TextView;
    .local v34, "size":Landroid/widget/TextView;
    invoke-direct {v3, v0, v1, v4, v5}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/BrowserActivity;Landroid/app/DownloadManager;J)V

    invoke-virtual {v9, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 400
    move/from16 v3, v29

    const/16 v15, 0x8

    .end local v29    # "st":I
    .local v3, "st":I
    if-ne v3, v15, :cond_6

    const/4 v15, 0x1

    goto :goto_4

    :cond_6
    const/4 v15, 0x0

    :goto_4
    invoke-virtual {v9, v15}, Landroid/widget/Button;->setEnabled(Z)V

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 401
    const/16 v15, 0x10

    if-ne v3, v15, :cond_7

    if-eqz v21, :cond_7

    new-instance v15, Landroid/widget/Button;

    invoke-direct {v15, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move/from16 v29, v3

    .end local v3    # "st":I
    .local v15, "retry":Landroid/widget/Button;
    .restart local v29    # "st":I
    const-string v3, "\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629"

    invoke-virtual {v15, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v15, v3}, Landroid/widget/Button;->setTextSize(F)V

    move-wide/from16 v25, v6

    const/16 v3, 0x20

    .end local v6    # "total":J
    .local v25, "total":J
    invoke-direct {v0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v6

    invoke-virtual {v15, v6}, Landroid/widget/Button;->setMinHeight(I)V

    new-instance v3, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda16;

    move-object/from16 v6, v21

    .end local v21    # "sourceUrl":Ljava/lang/String;
    .local v6, "sourceUrl":Ljava/lang/String;
    invoke-direct {v3, v0, v6}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda16;-><init>(Lcom/mimax/ai/BrowserActivity;Ljava/lang/String;)V

    invoke-virtual {v15, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_5

    .end local v15    # "retry":Landroid/widget/Button;
    .end local v25    # "total":J
    .end local v29    # "st":I
    .restart local v3    # "st":I
    .local v6, "total":J
    .restart local v21    # "sourceUrl":Ljava/lang/String;
    :cond_7
    move/from16 v29, v3

    move-wide/from16 v25, v6

    move-object/from16 v6, v21

    .line 402
    .end local v3    # "st":I
    .end local v21    # "sourceUrl":Ljava/lang/String;
    .local v6, "sourceUrl":Ljava/lang/String;
    .restart local v25    # "total":J
    .restart local v29    # "st":I
    :goto_5
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v3, "cancel":Landroid/widget/Button;
    const-string v7, "\u0625\u0644\u063a\u0627\u0621 / \u062d\u0630\u0641"

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v7, 0x20

    invoke-direct {v0, v7}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setMinHeight(I)V

    new-instance v7, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;

    invoke-direct {v7, v0, v1, v4, v5}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda17;-><init>(Lcom/mimax/ai/BrowserActivity;Landroid/app/DownloadManager;J)V

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 403
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/4 v1, -0x1

    invoke-direct {v7, v1, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v1, v7

    .local v1, "cp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, 0x7

    invoke-direct {v0, v7}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v7, v0, Lcom/mimax/ai/BrowserActivity;->downloadRows:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    .end local v1    # "cp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v2    # "actions":Landroid/widget/LinearLayout;
    .end local v3    # "cancel":Landroid/widget/Button;
    .end local v4    # "id":J
    .end local v6    # "sourceUrl":Ljava/lang/String;
    .end local v8    # "name":Ljava/lang/String;
    .end local v9    # "open":Landroid/widget/Button;
    .end local v11    # "state":Ljava/lang/String;
    .end local v12    # "card":Landroid/widget/LinearLayout;
    .end local v13    # "got":J
    .end local v25    # "total":J
    .end local v29    # "st":I
    .end local v30    # "cardBg":Landroid/graphics/drawable/GradientDrawable;
    .end local v31    # "pct":I
    .end local v32    # "bar":Landroid/widget/ProgressBar;
    .end local v33    # "title":Landroid/widget/TextView;
    .end local v34    # "size":Landroid/widget/TextView;
    move-object/from16 v1, p2

    move-object/from16 v2, v22

    move-object/from16 v3, v23

    move/from16 v4, v27

    move-object/from16 v9, v28

    const/16 v15, 0x8

    goto/16 :goto_0

    .line 405
    .end local v22    # "q":Landroid/app/DownloadManager$Query;
    .end local v23    # "cur":Landroid/database/Cursor;
    .end local v27    # "count":I
    .local v2, "q":Landroid/app/DownloadManager$Query;
    .local v3, "cur":Landroid/database/Cursor;
    .local v4, "count":I
    :cond_8
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move-object/from16 v28, v9

    .end local v2    # "q":Landroid/app/DownloadManager$Query;
    .end local v3    # "cur":Landroid/database/Cursor;
    .restart local v22    # "q":Landroid/app/DownloadManager$Query;
    .restart local v23    # "cur":Landroid/database/Cursor;
    invoke-interface/range {v23 .. v23}, Landroid/database/Cursor;->close()V

    goto :goto_6

    .line 382
    .end local v22    # "q":Landroid/app/DownloadManager$Query;
    .end local v23    # "cur":Landroid/database/Cursor;
    .restart local v2    # "q":Landroid/app/DownloadManager$Query;
    .restart local v3    # "cur":Landroid/database/Cursor;
    :cond_9
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move-object/from16 v28, v9

    .line 407
    .end local v2    # "q":Landroid/app/DownloadManager$Query;
    .end local v3    # "cur":Landroid/database/Cursor;
    .restart local v22    # "q":Landroid/app/DownloadManager$Query;
    .restart local v23    # "cur":Landroid/database/Cursor;
    :goto_6
    iget-object v1, v0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    if-nez v1, :cond_a

    iget-object v1, v0, Lcom/mimax/ai/BrowserActivity;->fastFile:Ljava/io/File;

    if-eqz v1, :cond_10

    .line 408
    :cond_a
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .local v1, "fastCard":Landroid/widget/LinearLayout;
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x9

    invoke-direct {v0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v5}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v6, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 409
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v2, "fastBg":Landroid/graphics/drawable/GradientDrawable;
    iget v3, v0, Lcom/mimax/ai/BrowserActivity;->surfaceColor:I

    iget v5, v0, Lcom/mimax/ai/BrowserActivity;->accentColor:I

    const v6, 0x3e23d70a    # 0.16f

    invoke-direct {v0, v3, v5, v6}, Lcom/mimax/ai/BrowserActivity;->tint(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0xc

    invoke-direct {v0, v3}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 410
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v3, "ft":Landroid/widget/TextView;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u062a\u0646\u0632\u064a\u0644 \u0633\u0631\u064a\u0639 \u2022 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->fastState:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_b

    const-string v6, "\u0642\u064a\u062f \u0627\u0644\u062a\u062c\u0647\u064a\u0632"

    goto :goto_7

    :cond_b
    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->fastState:Ljava/lang/String;

    :goto_7
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v0, Lcom/mimax/ai/BrowserActivity;->textColor:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 411
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v5, "fs":Landroid/widget/TextView;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v7, v0, Lcom/mimax/ai/BrowserActivity;->fastGot:J

    invoke-direct {v0, v7, v8}, Lcom/mimax/ai/BrowserActivity;->formatBytes(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v7, v0, Lcom/mimax/ai/BrowserActivity;->fastTotal:J

    cmp-long v7, v7, v16

    if-lez v7, :cond_c

    iget-wide v7, v0, Lcom/mimax/ai/BrowserActivity;->fastTotal:J

    invoke-direct {v0, v7, v8}, Lcom/mimax/ai/BrowserActivity;->formatBytes(J)Ljava/lang/String;

    move-result-object v9

    goto :goto_8

    :cond_c
    move-object/from16 v9, v28

    :goto_8
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, v0, Lcom/mimax/ai/BrowserActivity;->mutedColor:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    new-instance v6, Landroid/widget/ProgressBar;

    const v7, 0x1010078

    const/4 v8, 0x0

    invoke-direct {v6, v0, v8, v7}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v7, 0x64

    .local v6, "fp":Landroid/widget/ProgressBar;
    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-wide v7, v0, Lcom/mimax/ai/BrowserActivity;->fastTotal:J

    cmp-long v7, v7, v16

    if-lez v7, :cond_d

    iget-wide v7, v0, Lcom/mimax/ai/BrowserActivity;->fastGot:J

    const-wide/16 v9, 0x64

    mul-long/2addr v7, v9

    iget-wide v11, v0, Lcom/mimax/ai/BrowserActivity;->fastTotal:J

    div-long/2addr v7, v11

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    goto :goto_9

    :cond_d
    const/4 v7, 0x0

    :goto_9
    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget v7, v0, Lcom/mimax/ai/BrowserActivity;->accentColor:I

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x5

    invoke-direct {v0, v8}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v7, "fa":Landroid/widget/LinearLayout;
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 414
    iget-object v8, v0, Lcom/mimax/ai/BrowserActivity;->fastUri:Landroid/net/Uri;

    if-eqz v8, :cond_e

    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v8, "fo":Landroid/widget/Button;
    const-string v9, "\u0641\u062a\u062d"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41200000    # 10.0f

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextSize(F)V

    new-instance v9, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda18;

    invoke-direct {v9, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda18;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 415
    .end local v8    # "fo":Landroid/widget/Button;
    :cond_e
    iget-object v8, v0, Lcom/mimax/ai/BrowserActivity;->fastTask:Lcom/mimax/ai/FastDownloadTask;

    if-eqz v8, :cond_f

    iget-object v8, v0, Lcom/mimax/ai/BrowserActivity;->fastState:Ljava/lang/String;

    const-string v9, "\u064a\u0646\u0632\u0651\u0644"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_f

    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v8, "fc":Landroid/widget/Button;
    const-string v9, "\u0625\u0644\u063a\u0627\u0621"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41200000    # 10.0f

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextSize(F)V

    new-instance v9, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda19;

    invoke-direct {v9, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda19;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 416
    .end local v8    # "fc":Landroid/widget/Button;
    :cond_f
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x1

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .local v8, "fpLp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v9, 0x7

    invoke-direct {v0, v9}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v9, v0, Lcom/mimax/ai/BrowserActivity;->downloadRows:Landroid/widget/LinearLayout;

    const/4 v10, 0x0

    invoke-virtual {v9, v1, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 418
    .end local v1    # "fastCard":Landroid/widget/LinearLayout;
    .end local v2    # "fastBg":Landroid/graphics/drawable/GradientDrawable;
    .end local v3    # "ft":Landroid/widget/TextView;
    .end local v5    # "fs":Landroid/widget/TextView;
    .end local v6    # "fp":Landroid/widget/ProgressBar;
    .end local v7    # "fa":Landroid/widget/LinearLayout;
    .end local v8    # "fpLp":Landroid/widget/LinearLayout$LayoutParams;
    :cond_10
    if-nez v4, :cond_11

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v1, "empty":Landroid/widget/TextView;
    const-string v2, "\u0644\u0627 \u062a\u0648\u062c\u062f \u062a\u0646\u0632\u064a\u0644\u0627\u062a \u062d\u0627\u0644\u064a\u0627\u064b"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v0, Lcom/mimax/ai/BrowserActivity;->mutedColor:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v2, 0x8

    invoke-direct {v0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v3

    const/16 v5, 0x12

    invoke-direct {v0, v5}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v2}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v5}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v6, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, v0, Lcom/mimax/ai/BrowserActivity;->downloadRows:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 419
    .end local v1    # "empty":Landroid/widget/TextView;
    :cond_11
    return-void
.end method

.method synthetic lambda$showDownloads$25$com-mimax-ai-BrowserActivity(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "d"    # Landroid/content/DialogInterface;

    .line 420
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->downloadRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showDownloads$26$com-mimax-ai-BrowserActivity(Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 1
    .param p1, "refresh"    # Ljava/lang/Runnable;
    .param p2, "dialog"    # Landroid/app/AlertDialog;
    .param p3, "d"    # Landroid/content/DialogInterface;

    .line 421
    new-instance v0, Lcom/mimax/ai/BrowserActivity$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/mimax/ai/BrowserActivity$3;-><init>(Lcom/mimax/ai/BrowserActivity;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V

    iput-object v0, p0, Lcom/mimax/ai/BrowserActivity;->downloadRefresh:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->downloadRefresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$showMenu$12$com-mimax-ai-BrowserActivity(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 268
    packed-switch p2, :pswitch_data_0

    goto :goto_1

    .line 279
    :pswitch_0
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->clearBrowsingData()V

    goto :goto_1

    .line 278
    :pswitch_1
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->sharePage()V

    goto :goto_1

    .line 277
    :pswitch_2
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->findOnPage()V

    goto :goto_1

    .line 276
    :pswitch_3
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->showSiteShortcuts()V

    goto :goto_1

    .line 275
    :pswitch_4
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->createSiteShortcut()V

    goto :goto_1

    .line 274
    :pswitch_5
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->showDownloads()V

    goto :goto_1

    .line 273
    :pswitch_6
    const-string v0, "history"

    const-string v1, "\u0627\u0644\u0633\u062c\u0644"

    invoke-direct {p0, v0, v1}, Lcom/mimax/ai/BrowserActivity;->showSaved(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 272
    :pswitch_7
    const-string v0, "bookmarks"

    const-string v1, "\u0627\u0644\u0645\u0641\u0636\u0644\u0629"

    invoke-direct {p0, v0, v1}, Lcom/mimax/ai/BrowserActivity;->showSaved(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 271
    :pswitch_8
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->saveBookmark()V

    goto :goto_1

    .line 270
    :pswitch_9
    iget-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->applyImmersive()V

    goto :goto_1

    .line 269
    :pswitch_a
    iget-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->desktop:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->desktop:Z

    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->applyDesktop()V

    iget-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->desktop:Z

    if-eqz v0, :cond_0

    const-string v0, "\u062a\u0645 \u062a\u0641\u0639\u064a\u0644 \u0648\u0636\u0639 \u0633\u0637\u062d \u0627\u0644\u0645\u0643\u062a\u0628"

    goto :goto_0

    :cond_0
    const-string v0, "\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0648\u0636\u0639 \u0633\u0637\u062d \u0627\u0644\u0645\u0643\u062a\u0628"

    :goto_0
    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    .line 281
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method synthetic lambda$showSaved$13$com-mimax-ai-BrowserActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "rows"    # [Ljava/lang/String;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 323
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    aget-object v1, p1, p3

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSaved$14$com-mimax-ai-BrowserActivity(Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "p"    # Landroid/content/SharedPreferences;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 324
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "\u062a\u0645 \u0627\u0644\u0645\u0633\u062d"

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSiteShortcuts$16$com-mimax-ai-BrowserActivity(Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "urls"    # Ljava/util/ArrayList;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 355
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSiteShortcuts$17$com-mimax-ai-BrowserActivity(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 356
    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->manageSiteShortcuts()V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 528
    iget-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/BrowserActivity;->immersive:Z

    invoke-direct {p0}, Lcom/mimax/ai/BrowserActivity;->applyImmersive()V

    goto :goto_0

    .line 529
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    .line 530
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    iget v0, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    invoke-direct {p0, v0}, Lcom/mimax/ai/BrowserActivity;->closeTab(I)V

    goto :goto_0

    .line 531
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 532
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 16
    .param p1, "state"    # Landroid/os/Bundle;

    .line 74
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 75
    invoke-static/range {p0 .. p0}, Lcom/mimax/ai/Store;->init(Landroid/content/Context;)V

    .line 76
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v2

    invoke-static {v2}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v2

    .line 77
    .local v2, "t":Lcom/mimax/ai/Theme;
    const-string v3, "ccOn"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Lcom/mimax/ai/Theme;->custom(Lcom/mimax/ai/Theme;)Lcom/mimax/ai/Theme;

    move-result-object v2

    .line 78
    :cond_0
    iget v3, v2, Lcom/mimax/ai/Theme;->base:I

    iput v3, v0, Lcom/mimax/ai/BrowserActivity;->baseColor:I

    iget v3, v2, Lcom/mimax/ai/Theme;->surface:I

    iput v3, v0, Lcom/mimax/ai/BrowserActivity;->surfaceColor:I

    iget v3, v2, Lcom/mimax/ai/Theme;->tx:I

    iput v3, v0, Lcom/mimax/ai/BrowserActivity;->textColor:I

    iget v3, v2, Lcom/mimax/ai/Theme;->mut:I

    iput v3, v0, Lcom/mimax/ai/BrowserActivity;->mutedColor:I

    iget v3, v2, Lcom/mimax/ai/Theme;->ac:I

    iput v3, v0, Lcom/mimax/ai/BrowserActivity;->accentColor:I

    .line 79
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    iget v5, v0, Lcom/mimax/ai/BrowserActivity;->baseColor:I

    invoke-virtual {v3, v5}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    iget v5, v0, Lcom/mimax/ai/BrowserActivity;->baseColor:I

    invoke-virtual {v3, v5}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 80
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    iget v6, v0, Lcom/mimax/ai/BrowserActivity;->baseColor:I

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 81
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/mimax/ai/BrowserActivity;->toolbar:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/mimax/ai/BrowserActivity;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 82
    iget-object v3, v0, Lcom/mimax/ai/BrowserActivity;->toolbar:Landroid/widget/LinearLayout;

    const/4 v6, 0x5

    invoke-direct {v0, v6}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x3

    invoke-direct {v0, v8}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v6

    const/4 v9, 0x2

    invoke-direct {v0, v9}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v10

    invoke-virtual {v3, v7, v8, v6, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v3, v0, Lcom/mimax/ai/BrowserActivity;->toolbar:Landroid/widget/LinearLayout;

    iget v6, v0, Lcom/mimax/ai/BrowserActivity;->surfaceColor:I

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 83
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .local v3, "addressLine":Landroid/widget/LinearLayout;
    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 84
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 85
    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    const-string v7, "\u0627\u0628\u062d\u062b \u0623\u0648 \u0623\u062f\u062e\u0644 \u0631\u0627\u0628\u0637\u0627\u064b"

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    iget v7, v0, Lcom/mimax/ai/BrowserActivity;->textColor:I

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    iget v7, v0, Lcom/mimax/ai/BrowserActivity;->mutedColor:I

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 86
    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 87
    iget-object v6, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    const/16 v8, 0xa

    invoke-direct {v0, v8}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v8

    const/16 v10, 0x8

    invoke-direct {v0, v10}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v10

    invoke-virtual {v6, v8, v4, v10, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 88
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .local v6, "fieldBg":Landroid/graphics/drawable/GradientDrawable;
    iget v8, v2, Lcom/mimax/ai/Theme;->surface2:I

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v8, 0xc

    invoke-direct {v0, v8}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-direct {v0, v5}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v8

    iget v10, v2, Lcom/mimax/ai/Theme;->line:I

    invoke-virtual {v6, v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 89
    iget-object v8, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    invoke-virtual {v8, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 90
    iget-object v8, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x28

    invoke-direct {v0, v11}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    new-instance v8, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda22;

    invoke-direct {v8, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda22;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    const/16 v10, 0x30

    const-string v11, "\u0628\u062d\u062b"

    invoke-direct {v0, v3, v11, v8, v10}, Lcom/mimax/ai/BrowserActivity;->addButton(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;I)V

    .line 92
    iget-object v8, v0, Lcom/mimax/ai/BrowserActivity;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    iget-object v8, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/mimax/ai/BrowserActivity;->toolbar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    new-instance v8, Landroid/widget/HorizontalScrollView;

    invoke-direct {v8, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 95
    .local v8, "tabScroll":Landroid/widget/HorizontalScrollView;
    invoke-virtual {v8, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 96
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lcom/mimax/ai/BrowserActivity;->tabStrip:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/mimax/ai/BrowserActivity;->tabStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    iget-object v10, v0, Lcom/mimax/ai/BrowserActivity;->tabStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v10}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 98
    iget-object v10, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x26

    invoke-direct {v0, v13}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v13

    const/4 v14, -0x1

    invoke-direct {v11, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v10, Landroid/widget/ProgressBar;

    const v11, 0x1010078

    const/4 v13, 0x0

    invoke-direct {v10, v0, v13, v11}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v10, v0, Lcom/mimax/ai/BrowserActivity;->progress:Landroid/widget/ProgressBar;

    .line 100
    iget-object v10, v0, Lcom/mimax/ai/BrowserActivity;->progress:Landroid/widget/ProgressBar;

    iget v11, v0, Lcom/mimax/ai/BrowserActivity;->accentColor:I

    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 101
    iget-object v10, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/mimax/ai/BrowserActivity;->progress:Landroid/widget/ProgressBar;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v4

    invoke-direct {v15, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/mimax/ai/BrowserActivity;->browserArea:Landroid/widget/FrameLayout;

    .line 103
    invoke-direct {v0, v13, v5}, Lcom/mimax/ai/BrowserActivity;->createTab(Ljava/lang/String;Z)Landroid/webkit/WebView;

    move-result-object v4

    iput-object v4, v0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    .line 104
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/mimax/ai/BrowserActivity;->sideRail:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/mimax/ai/BrowserActivity;->sideRail:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    iget-object v4, v0, Lcom/mimax/ai/BrowserActivity;->sideRail:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v4, v0, Lcom/mimax/ai/BrowserActivity;->sideRail:Landroid/widget/LinearLayout;

    invoke-direct {v0, v9}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v7

    const/4 v10, 0x4

    invoke-direct {v0, v10}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v10}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v13

    invoke-virtual {v4, v7, v11, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 106
    iget-object v4, v0, Lcom/mimax/ai/BrowserActivity;->sideRail:Landroid/widget/LinearLayout;

    iget v7, v0, Lcom/mimax/ai/BrowserActivity;->surfaceColor:I

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 107
    new-instance v4, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda24;

    invoke-direct {v4, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda24;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    const-string v7, "\u2039"

    invoke-direct {v0, v7, v4}, Lcom/mimax/ai/BrowserActivity;->addRailButton(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 108
    new-instance v4, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda25;

    invoke-direct {v4, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda25;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    const-string v7, "\u203a"

    invoke-direct {v0, v7, v4}, Lcom/mimax/ai/BrowserActivity;->addRailButton(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 109
    new-instance v4, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda26;

    invoke-direct {v4, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda26;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    const-string v7, "\u21bb"

    invoke-direct {v0, v7, v4}, Lcom/mimax/ai/BrowserActivity;->addRailButton(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 110
    new-instance v4, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda27;

    invoke-direct {v4, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda27;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    const-string v7, "+"

    invoke-direct {v0, v7, v4}, Lcom/mimax/ai/BrowserActivity;->addRailButton(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 111
    new-instance v4, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda28;

    invoke-direct {v4, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda28;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    const-string v7, "\u22ee"

    invoke-direct {v0, v7, v4}, Lcom/mimax/ai/BrowserActivity;->addRailButton(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 112
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x2a

    invoke-direct {v0, v7}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v7

    const/4 v9, -0x2

    const/16 v11, 0x15

    invoke-direct {v4, v7, v9, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 113
    .local v4, "railParams":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v7, v0, Lcom/mimax/ai/BrowserActivity;->browserArea:Landroid/widget/FrameLayout;

    iget-object v9, v0, Lcom/mimax/ai/BrowserActivity;->sideRail:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v9, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    iget-object v7, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/mimax/ai/BrowserActivity;->browserArea:Landroid/widget/FrameLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x0

    invoke-direct {v11, v14, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .local v7, "back":Landroid/widget/Button;
    const-string v9, "\u0631\u062c\u0648\u0639 \u0625\u0644\u0649 Mi_Max Ai"

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v7, v13}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v9, 0x41200000    # 10.0f

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setTextSize(F)V

    .line 116
    const/16 v9, 0x20

    invoke-direct {v0, v9}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {v0, v10}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v10}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v10

    invoke-virtual {v7, v9, v13, v10, v13}, Landroid/widget/Button;->setPadding(IIII)V

    new-instance v9, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda29;

    invoke-direct {v9, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda29;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget v9, v0, Lcom/mimax/ai/BrowserActivity;->textColor:I

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setTextColor(I)V

    iget v9, v0, Lcom/mimax/ai/BrowserActivity;->surfaceColor:I

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 118
    iget-object v9, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x22

    invoke-direct {v0, v11}, Lcom/mimax/ai/BrowserActivity;->dp(I)I

    move-result v11

    invoke-direct {v10, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    iget-object v9, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Lcom/mimax/ai/BrowserActivity;->setContentView(Landroid/view/View;)V

    .line 120
    iget-object v9, v0, Lcom/mimax/ai/BrowserActivity;->root:Landroid/widget/LinearLayout;

    invoke-static {v0, v9}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    .line 122
    iget-object v9, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    iget v10, v0, Lcom/mimax/ai/BrowserActivity;->textColor:I

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v9, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    iget v10, v0, Lcom/mimax/ai/BrowserActivity;->mutedColor:I

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 123
    if-eqz v1, :cond_4

    const-string v9, "tabs"

    invoke-virtual {v1, v9}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_4

    invoke-virtual {v1, v9}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    array-length v10, v10

    if-lez v10, :cond_4

    .line 124
    invoke-virtual {v1, v9}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 125
    .local v9, "savedTabs":[Ljava/lang/String;
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_0
    array-length v11, v9

    if-ge v10, v11, :cond_3

    .line 126
    if-nez v10, :cond_2

    aget-object v11, v9, v10

    if-eqz v11, :cond_1

    aget-object v11, v9, v10

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1

    iget-object v11, v0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    aget-object v12, v9, v10

    invoke-virtual {v11, v12}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_1
    const/4 v12, 0x0

    goto :goto_1

    .line 127
    :cond_2
    aget-object v11, v9, v10

    const/4 v12, 0x0

    invoke-direct {v0, v11, v12}, Lcom/mimax/ai/BrowserActivity;->createTab(Ljava/lang/String;Z)Landroid/webkit/WebView;

    .line 125
    :goto_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_3
    const/4 v12, 0x0

    .line 129
    .end local v10    # "i":I
    const-string v10, "active_tab"

    invoke-virtual {v1, v10, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    iget-object v11, v0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    sub-int/2addr v11, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 130
    .local v5, "selected":I
    invoke-direct {v0, v5}, Lcom/mimax/ai/BrowserActivity;->switchTab(I)V

    .line 131
    .end local v5    # "selected":I
    .end local v9    # "savedTabs":[Ljava/lang/String;
    goto :goto_2

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v9, "open_url"

    invoke-virtual {v5, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5

    iget-object v5, v0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_2

    .line 132
    :cond_5
    iget-object v5, v0, Lcom/mimax/ai/BrowserActivity;->web:Landroid/webkit/WebView;

    const-string v9, "https://www.google.com"

    invoke-virtual {v5, v9}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 133
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v9, "manage_shortcuts"

    const/4 v10, 0x0

    invoke-virtual {v5, v9, v10}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_6

    iget-object v5, v0, Lcom/mimax/ai/BrowserActivity;->ui:Landroid/os/Handler;

    new-instance v10, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda30;

    invoke-direct {v10, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda30;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    const-wide/16 v11, 0xfa

    invoke-virtual {v5, v10, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v9}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 134
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-eqz v5, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v9, "search_widget"

    const/4 v10, 0x0

    invoke-virtual {v5, v9, v10}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 135
    iget-object v5, v0, Lcom/mimax/ai/BrowserActivity;->address:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->requestFocus()Z

    .line 136
    iget-object v5, v0, Lcom/mimax/ai/BrowserActivity;->ui:Landroid/os/Handler;

    new-instance v10, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda1;

    invoke-direct {v10, v0}, Lcom/mimax/ai/BrowserActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/BrowserActivity;)V

    const-wide/16 v11, 0x190

    invoke-virtual {v5, v10, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 138
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v9}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 140
    :cond_7
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 534
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->downloadRefresh:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->downloadRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 535
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    .local v1, "view":Landroid/webkit/WebView;
    invoke-virtual {v1}, Landroid/webkit/WebView;->stopLoading()V

    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V

    .end local v1    # "view":Landroid/webkit/WebView;
    goto :goto_0

    .line 536
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabTitles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 537
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 538
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "b"    # Landroid/os/Bundle;

    .line 522
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 523
    iget-object v0, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 524
    .local v0, "urls":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/mimax/ai/BrowserActivity;->tabViews:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 525
    .end local v1    # "i":I
    :cond_0
    const-string v1, "tabs"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    const-string v1, "active_tab"

    iget v2, p0, Lcom/mimax/ai/BrowserActivity;->activeTab:I

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 526
    return-void
.end method
