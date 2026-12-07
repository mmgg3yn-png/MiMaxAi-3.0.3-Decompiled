.class public Lcom/mimax/ai/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimax/ai/MainActivity$Scr;,
        Lcom/mimax/ai/MainActivity$Rec;,
        Lcom/mimax/ai/MainActivity$Txt;,
        Lcom/mimax/ai/MainActivity$GB;,
        Lcom/mimax/ai/MainActivity$Job;,
        Lcom/mimax/ai/MainActivity$PJob;,
        Lcom/mimax/ai/MainActivity$IntCb;
    }
.end annotation


# static fields
.field static final DEFAULT_PROMPT:Ljava/lang/String; = "\u0623\u0646\u062a Mi_Max Ai\u060c \u0645\u0633\u0627\u0639\u062f \u0630\u0643\u064a \u0648\u062f\u0648\u062f \u0648\u0639\u0645\u0644\u064a. \u0623\u062c\u0628 \u0628\u0644\u063a\u0629 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645 (\u0648\u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0627\u0641\u062a\u0631\u0627\u0636\u064a\u0627\u064b) \u0628\u0648\u0636\u0648\u062d \u0648\u0625\u064a\u062c\u0627\u0632\u060c \u0648\u0642\u062f\u0651\u0645 \u062e\u0637\u0648\u0627\u062a \u0639\u0645\u0644\u064a\u0629 \u0639\u0646\u062f \u0627\u0644\u062d\u0627\u062c\u0629. \u0639\u0646\u062f \u0643\u062a\u0627\u0628\u0629 \u0643\u0648\u062f \u0636\u0639\u0647 \u062f\u0627\u062e\u0644 \u0643\u062a\u0644 \u0643\u0648\u062f. \u0625\u0646 \u0644\u0645 \u062a\u0643\u0646 \u0645\u062a\u0623\u0643\u062f\u0627\u064b \u0645\u0646 \u0645\u0639\u0644\u0648\u0645\u0629 \u0641\u0642\u0644 \u0630\u0644\u0643 \u0628\u0635\u0631\u0627\u062d\u0629."

.field static final FONTS:[[Ljava/lang/String;

.field static final REQ_AUD:I = 0x2

.field static final REQ_IMG:I = 0x1

.field static final REQ_STO:I = 0x3

.field static devTapT:J

.field static devTaps:I

.field static extensionThemeChanged:Z

.field static final pend:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static reopenDev:Z

.field static reopenLook:Z

.field static toSettings:Z


# instance fields
.field AC:I

.field BG:I

.field ER:I

.field LN:I

.field MUT:I

.field ON:I

.field SF:I

.field SF2:I

.field TX:I

.field appFont:Landroid/graphics/Typeface;

.field attAud:Ljava/lang/String;

.field attDur:I

.field attImg:Ljava/lang/String;

.field attInfo:Landroid/widget/TextView;

.field attThumb:Landroid/graphics/Bitmap;

.field backBtn:Landroid/widget/Button;

.field backdrop:Lcom/mimax/ai/Backdrop;

.field busy:Z

.field cancel:[Z

.field chats:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimax/ai/Store$Chat;",
            ">;"
        }
    .end annotation
.end field

.field content:Landroid/widget/FrameLayout;

.field cur:Lcom/mimax/ai/Store$Chat;

.field curNav:I

.field dark:Z

.field draft:Ljava/lang/String;

.field fAudio:Landroid/widget/EditText;

.field fModel:Landroid/widget/EditText;

.field fetchingModels:Z

.field files:Lcom/mimax/ai/FileScreen;

.field input:Landroid/widget/EditText;

.field installer:Lcom/mimax/ai/ApkInstaller;

.field lastTv:Landroid/widget/TextView;

.field lens:Landroid/view/View;

.field lensReady:Z

.field media:Lcom/mimax/ai/MediaUi;

.field mem:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field micBtn:Landroid/widget/Button;

.field msgBox:Landroid/widget/LinearLayout;

.field msgScroll:Landroid/widget/ScrollView;

.field navBtns:[Landroid/widget/Button;

.field navFrame:Landroid/widget/FrameLayout;

.field navRow:Landroid/widget/LinearLayout;

.field newBtn:Landroid/widget/Button;

.field oBubA:I

.field oBubU:I

.field oGlass:I

.field oNav:I

.field oTop:I

.field pendingSpeak:Ljava/lang/String;

.field prompt:Ljava/lang/String;

.field rec:Lcom/mimax/ai/MainActivity$Rec;

.field recTick:Ljava/lang/Runnable;

.field final screens:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/mimax/ai/MainActivity$Scr;",
            ">;"
        }
    .end annotation
.end field

.field sendBtn:Landroid/widget/Button;

.field style:I

.field sub:Ljava/lang/String;

.field tab:Ljava/lang/String;

.field th:Lcom/mimax/ai/Theme;

.field title:Landroid/widget/TextView;

.field tts:Landroid/speech/tts/TextToSpeech;

.field final ui:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 79
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mimax/ai/MainActivity;->toSettings:Z

    .line 100
    sput-boolean v0, Lcom/mimax/ai/MainActivity;->reopenLook:Z

    sput-boolean v0, Lcom/mimax/ai/MainActivity;->reopenDev:Z

    .line 101
    sput-boolean v0, Lcom/mimax/ai/MainActivity;->extensionThemeChanged:Z

    .line 105
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v1, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    .line 106
    sput v0, Lcom/mimax/ai/MainActivity;->devTaps:I

    .line 107
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/mimax/ai/MainActivity;->devTapT:J

    .line 1820
    const/16 v1, 0x8

    new-array v1, v1, [[Ljava/lang/String;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "\u0627\u0644\u0627\u0641\u062a\u0631\u0627\u0636\u064a"

    aput-object v4, v3, v0

    const-string v4, ""

    const/4 v5, 0x1

    aput-object v4, v3, v5

    aput-object v3, v1, v0

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "Sans Serif"

    aput-object v4, v3, v0

    const-string v4, "sans-serif"

    aput-object v4, v3, v5

    aput-object v3, v1, v5

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "Serif"

    aput-object v4, v3, v0

    const-string v4, "serif"

    aput-object v4, v3, v5

    aput-object v3, v1, v2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "Monospace"

    aput-object v4, v3, v0

    const-string v4, "monospace"

    aput-object v4, v3, v5

    const/4 v4, 0x3

    aput-object v3, v1, v4

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "Casual"

    aput-object v4, v3, v0

    const-string v4, "casual"

    aput-object v4, v3, v5

    const/4 v4, 0x4

    aput-object v3, v1, v4

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "Condensed"

    aput-object v4, v3, v0

    const-string v4, "sans-serif-condensed"

    aput-object v4, v3, v5

    const/4 v4, 0x5

    aput-object v3, v1, v4

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "Light"

    aput-object v4, v3, v0

    const-string v4, "sans-serif-light"

    aput-object v4, v3, v5

    const/4 v4, 0x6

    aput-object v3, v1, v4

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "Medium"

    aput-object v3, v2, v0

    const-string v0, "sans-serif-medium"

    aput-object v0, v2, v5

    const/4 v0, 0x7

    aput-object v2, v1, v0

    sput-object v1, Lcom/mimax/ai/MainActivity;->FONTS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 76
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 92
    const/4 v0, -0x1

    iput v0, p0, Lcom/mimax/ai/MainActivity;->ON:I

    .line 93
    const/4 v0, 0x0

    iput v0, p0, Lcom/mimax/ai/MainActivity;->curNav:I

    .line 94
    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity;->lensReady:Z

    .line 114
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    .line 122
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    .line 128
    const/4 v1, 0x5

    new-array v1, v1, [Landroid/widget/Button;

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    .line 129
    const-string v1, "chat"

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    .line 130
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    .line 133
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    .line 135
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    .line 136
    const-string v1, ""

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->prompt:Ljava/lang/String;

    .line 138
    const/4 v2, 0x1

    new-array v2, v2, [Z

    aput-boolean v0, v2, v0

    iput-object v2, p0, Lcom/mimax/ai/MainActivity;->cancel:[Z

    .line 153
    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->draft:Ljava/lang/String;

    .line 1712
    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity;->fetchingModels:Z

    return-void
.end method

.method static hexOf(I)Ljava/lang/String;
    .locals 2
    .param p0, "c"    # I

    .line 1886
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "#%08X"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$confirm$11(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "yes"    # Ljava/lang/Runnable;
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 611
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$input$10(Lcom/mimax/ai/MainActivity$Txt;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p0, "cb"    # Lcom/mimax/ai/MainActivity$Txt;
    .param p1, "e"    # Landroid/widget/EditText;
    .param p2, "d0"    # Landroid/content/DialogInterface;
    .param p3, "w0"    # I

    .line 561
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/mimax/ai/MainActivity$Txt;->on(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$pAi$72(Ljava/lang/String;)V
    .locals 2
    .param p0, "s"    # Ljava/lang/String;

    .line 1671
    const-string v0, "key"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$pAi$73(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0
    .param p0, "res"    # Landroid/widget/TextView;
    .param p1, "fm"    # Ljava/lang/String;

    .line 1679
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$pAi$77(Ljava/lang/String;)V
    .locals 2
    .param p0, "s"    # Ljava/lang/String;

    .line 1685
    const-string v0, "mediaModel"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$pDl$112(Ljava/lang/String;)V
    .locals 2
    .param p0, "s"    # Ljava/lang/String;

    .line 2157
    const-string v0, "dlApi"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$pDl$113(Ljava/lang/String;)V
    .locals 2
    .param p0, "s"    # Ljava/lang/String;

    .line 2159
    const-string v0, "dlKey"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$pModels$82(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0
    .param p0, "refresh"    # Ljava/lang/Runnable;
    .param p1, "v"    # Landroid/view/View;

    .line 1738
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$pPrompt$105(Landroid/widget/EditText;[Ljava/lang/String;ILandroid/view/View;)V
    .locals 1
    .param p0, "e"    # Landroid/widget/EditText;
    .param p1, "texts"    # [Ljava/lang/String;
    .param p2, "idx"    # I
    .param p3, "v"    # Landroid/view/View;

    .line 2107
    aget-object v0, p1, p2

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$pickColor$93(Lcom/mimax/ai/MainActivity$IntCb;[I[FLandroid/content/DialogInterface;I)V
    .locals 1
    .param p0, "cb"    # Lcom/mimax/ai/MainActivity$IntCb;
    .param p1, "al"    # [I
    .param p2, "hsv"    # [F
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 1960
    const/4 v0, 0x0

    aget v0, p1, v0

    invoke-static {v0, p2}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    invoke-interface {p0, v0}, Lcom/mimax/ai/MainActivity$IntCb;->on(I)V

    return-void
.end method

.method static synthetic lambda$recall$26([Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 2
    .param p0, "a"    # [Ljava/lang/Object;
    .param p1, "b"    # [Ljava/lang/Object;

    .line 1082
    const/4 v0, 0x0

    aget-object v1, p1, v0

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aget-object v0, p0, v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr v1, v0

    return v1
.end method

.method static synthetic lambda$runBg$2(Lcom/mimax/ai/engine/Io$Cancel;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p0, "cancel"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p1, "d0"    # Landroid/content/DialogInterface;
    .param p2, "w0"    # I

    .line 499
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/engine/Io$Cancel;->cancelled:Z

    return-void
.end method

.method static synthetic lambda$runBgP$5(Lcom/mimax/ai/engine/Io$Cancel;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p0, "cancel"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p1, "d0"    # Landroid/content/DialogInterface;
    .param p2, "w0"    # I

    .line 527
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/engine/Io$Cancel;->cancelled:Z

    return-void
.end method

.method static synthetic lambda$runBgP$6(Landroid/widget/TextView;ILjava/lang/String;)V
    .locals 2
    .param p0, "t"    # Landroid/widget/TextView;
    .param p1, "pct"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .line 538
    if-ltz p1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2014 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p2

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showVideo$45(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0
    .param p0, "iv"    # Landroid/widget/ImageView;
    .param p1, "b"    # Landroid/graphics/Bitmap;

    .line 1559
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$toggle$1(Ljava/lang/String;Landroid/widget/CompoundButton;Z)V
    .locals 0
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "cb"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 474
    invoke-static {p0, p2}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    return-void
.end method

.method private refreshHomeWidgets()V
    .locals 10

    .line 215
    const-string v0, "appWidgetIds"

    const-string v1, "android.appwidget.action.APPWIDGET_UPDATE"

    :try_start_0
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    .line 216
    .local v2, "manager":Landroid/appwidget/AppWidgetManager;
    new-instance v3, Landroid/content/ComponentName;

    const-class v4, Lcom/mimax/ai/SearchWidgetProvider;

    invoke-direct {v3, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 217
    .local v3, "search":Landroid/content/ComponentName;
    new-instance v4, Landroid/content/ComponentName;

    const-class v5, Lcom/mimax/ai/AskAiWidgetProvider;

    invoke-direct {v4, p0, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 218
    .local v4, "ask":Landroid/content/ComponentName;
    invoke-virtual {v2, v3}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v5

    .line 219
    .local v5, "searchIds":[I
    invoke-virtual {v2, v4}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v6

    .line 220
    .local v6, "askIds":[I
    new-instance v7, Landroid/content/Intent;

    const-class v8, Lcom/mimax/ai/SearchWidgetProvider;

    invoke-direct {v7, p0, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 221
    .local v7, "si":Landroid/content/Intent;
    invoke-virtual {v7, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 222
    invoke-virtual {v7, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 223
    invoke-virtual {p0, v7}, Lcom/mimax/ai/MainActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 224
    new-instance v8, Landroid/content/Intent;

    const-class v9, Lcom/mimax/ai/AskAiWidgetProvider;

    invoke-direct {v8, p0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 225
    .local v8, "ai":Landroid/content/Intent;
    invoke-virtual {v8, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 226
    invoke-virtual {v8, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    .line 227
    invoke-virtual {p0, v8}, Lcom/mimax/ai/MainActivity;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v2    # "manager":Landroid/appwidget/AppWidgetManager;
    .end local v3    # "search":Landroid/content/ComponentName;
    .end local v4    # "ask":Landroid/content/ComponentName;
    .end local v5    # "searchIds":[I
    .end local v6    # "askIds":[I
    .end local v7    # "si":Landroid/content/Intent;
    .end local v8    # "ai":Landroid/content/Intent;
    goto :goto_0

    .line 228
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 229
    return-void
.end method


# virtual methods
.method applyDev()V
    .locals 1

    .line 2020
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mimax/ai/MainActivity;->toSettings:Z

    .line 2021
    sput-boolean v0, Lcom/mimax/ai/MainActivity;->reopenDev:Z

    .line 2022
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->recreate()V

    .line 2023
    return-void
.end method

.method applyFonts(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 285
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->appFont:Landroid/graphics/Typeface;

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    .line 286
    :cond_0
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 287
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    .line 288
    .local v0, "t":Landroid/widget/TextView;
    sget v1, Lcom/mimax/ai/R$id;->mm_font:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    .line 289
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    .line 290
    .local v1, "cur":Landroid/graphics/Typeface;
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->appFont:Landroid/graphics/Typeface;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Typeface;->getStyle()I

    move-result v3

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 291
    sget v2, Lcom/mimax/ai/R$id;->mm_font:I

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTag(ILjava/lang/Object;)V

    .line 294
    .end local v0    # "t":Landroid/widget/TextView;
    .end local v1    # "cur":Landroid/graphics/Typeface;
    :cond_2
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 295
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    .line 296
    .local v0, "g":Landroid/view/ViewGroup;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->applyFonts(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 298
    .end local v0    # "g":Landroid/view/ViewGroup;
    .end local v1    # "i":I
    :cond_3
    return-void

    .line 285
    :cond_4
    :goto_2
    return-void
.end method

.method applyLook()V
    .locals 1

    .line 2026
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mimax/ai/MainActivity;->toSettings:Z

    .line 2027
    sput-boolean v0, Lcom/mimax/ai/MainActivity;->reopenLook:Z

    .line 2028
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->recreate()V

    .line 2029
    return-void
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 4
    .param p1, "base"    # Landroid/content/Context;

    .line 162
    invoke-static {p1}, Lcom/mimax/ai/Store;->init(Landroid/content/Context;)V

    .line 163
    const/16 v0, 0x64

    .line 164
    .local v0, "pct":I
    :try_start_0
    const-string v1, "fontScale"

    const-string v2, "100"

    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 165
    :goto_0
    const/16 v1, 0x64

    if-eq v0, v1, :cond_0

    .line 166
    new-instance v1, Landroid/content/res/Configuration;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 167
    .local v1, "c":Landroid/content/res/Configuration;
    iget v2, v1, Landroid/content/res/Configuration;->fontScale:F

    int-to-float v3, v0

    mul-float/2addr v2, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    iput v2, v1, Landroid/content/res/Configuration;->fontScale:F

    .line 168
    invoke-virtual {p1, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p1

    .line 170
    .end local v1    # "c":Landroid/content/res/Configuration;
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 171
    return-void
.end method

.method box(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5
    .param p1, "t"    # Ljava/lang/String;

    .line 397
    iget v0, p0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v1, 0x41580000    # 13.5f

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v0

    .line 398
    .local v0, "v":Landroid/widget/TextView;
    const/4 v1, 0x0

    const v2, 0x3fa66666    # 1.3f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 399
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 400
    iget v1, p0, Lcom/mimax/ai/MainActivity;->AC:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    const/high16 v2, 0x38000000

    or-int/2addr v1, v2

    const/16 v2, 0xe

    iget v3, p0, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {p0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 401
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 402
    .local v1, "p":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 403
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    return-object v0
.end method

.method btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 4
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "bg"    # I
    .param p3, "fg"    # I
    .param p4, "l"    # Landroid/view/View$OnClickListener;

    .line 375
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 376
    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 377
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 378
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setTextColor(I)V

    .line 379
    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 380
    const/16 v2, 0xc

    invoke-virtual {p0, p2, v2, v1}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 381
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 382
    invoke-virtual {v0, p4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 383
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 384
    .local v1, "p":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 385
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    return-object v0
.end method

.method bubble(Lcom/mimax/ai/Store$Msg;Z)V
    .locals 8
    .param p1, "m"    # Lcom/mimax/ai/Store$Msg;
    .param p2, "last"    # Z

    .line 989
    iget-object v0, p1, Lcom/mimax/ai/Store$Msg;->r:Ljava/lang/String;

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 990
    .local v0, "u":Z
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 991
    .local v1, "box":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 992
    const/16 v3, 0xd

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 993
    const/16 v3, 0x10

    if-eqz v0, :cond_1

    iget v4, p0, Lcom/mimax/ai/MainActivity;->oBubU:I

    if-eqz v4, :cond_0

    iget v4, p0, Lcom/mimax/ai/MainActivity;->oBubU:I

    goto :goto_0

    :cond_0
    iget v4, p0, Lcom/mimax/ai/MainActivity;->AC:I

    :goto_0
    const/4 v6, 0x0

    goto :goto_2

    :cond_1
    iget v4, p0, Lcom/mimax/ai/MainActivity;->oBubA:I

    if-eqz v4, :cond_2

    iget v4, p0, Lcom/mimax/ai/MainActivity;->oBubA:I

    goto :goto_1

    :cond_2
    iget v4, p0, Lcom/mimax/ai/MainActivity;->SF:I

    :goto_1
    iget v6, p0, Lcom/mimax/ai/MainActivity;->LN:I

    :goto_2
    invoke-virtual {p0, v4, v3, v6}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 994
    iget-object v3, p1, Lcom/mimax/ai/Store$Msg;->img:Landroid/graphics/Bitmap;

    const/4 v4, -0x2

    if-eqz v3, :cond_3

    .line 995
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 996
    .local v3, "iv":Landroid/widget/ImageView;
    iget-object v6, p1, Lcom/mimax/ai/Store$Msg;->img:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 997
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 998
    const/16 v6, 0x96

    invoke-virtual {p0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 999
    invoke-virtual {p0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setMaxWidth(I)V

    .line 1000
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1001
    .local v6, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, 0x6

    invoke-virtual {p0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1002
    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1004
    .end local v3    # "iv":Landroid/widget/ImageView;
    .end local v6    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    :cond_3
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1005
    .local v3, "t":Landroid/widget/TextView;
    const/high16 v6, 0x41780000    # 15.5f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1006
    const/4 v6, 0x0

    const/high16 v7, 0x3fa00000    # 1.25f

    invoke-virtual {v3, v6, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1007
    if-eqz v0, :cond_4

    iget v6, p0, Lcom/mimax/ai/MainActivity;->ON:I

    goto :goto_3

    :cond_4
    iget v6, p0, Lcom/mimax/ai/MainActivity;->TX:I

    :goto_3
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1008
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 1009
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v6, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v6

    float-to-int v2, v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 1010
    iget-object v2, p1, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_4

    :cond_5
    iget v6, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    invoke-static {v2, v6}, Lcom/mimax/ai/Md;->render(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v2

    :goto_4
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1011
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1012
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0, p1, p2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda36;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Msg;Z)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1013
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1014
    .local v2, "lp":Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v0, :cond_6

    const v4, 0x800003

    goto :goto_5

    :cond_6
    const v4, 0x800005

    :goto_5
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1015
    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1016
    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1017
    iput-object v3, p0, Lcom/mimax/ai/MainActivity;->lastTv:Landroid/widget/TextView;

    .line 1018
    return-void
.end method

.method buildRoot()V
    .locals 24

    .line 699
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 700
    .local v1, "dens":F
    iget v2, v0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v9, 0x0

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v9

    :goto_0
    move v10, v2

    .line 701
    .local v10, "fl":Z
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object v11, v2

    .line 702
    .local v11, "outer":Landroid/widget/FrameLayout;
    const/4 v12, -0x1

    if-eqz v10, :cond_1

    .line 703
    new-instance v2, Lcom/mimax/ai/Backdrop;

    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    const-string v5, "motion"

    invoke-static {v5, v3}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v5

    invoke-direct {v2, v0, v4, v5}, Lcom/mimax/ai/Backdrop;-><init>(Landroid/content/Context;Lcom/mimax/ai/Theme;Z)V

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->backdrop:Lcom/mimax/ai/Backdrop;

    .line 704
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->backdrop:Lcom/mimax/ai/Backdrop;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 706
    :cond_1
    iget v2, v0, Lcom/mimax/ai/MainActivity;->BG:I

    invoke-virtual {v11, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 709
    :goto_1
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v13, v2

    .line 710
    .local v13, "root":Landroid/widget/LinearLayout;
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 711
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 712
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    .line 714
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v14, v2

    .line 715
    .local v14, "top":Landroid/widget/LinearLayout;
    const/16 v2, 0x10

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 716
    if-eqz v10, :cond_3

    iget v2, v0, Lcom/mimax/ai/MainActivity;->oTop:I

    if-eqz v2, :cond_2

    iget v2, v0, Lcom/mimax/ai/MainActivity;->oTop:I

    goto :goto_2

    :cond_2
    iget v2, v0, Lcom/mimax/ai/MainActivity;->SF2:I

    :goto_2
    const/16 v4, 0x1a

    iget v5, v0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {v0, v2, v4, v5}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 717
    :cond_3
    iget v2, v0, Lcom/mimax/ai/MainActivity;->style:I

    if-nez v2, :cond_5

    iget v2, v0, Lcom/mimax/ai/MainActivity;->oTop:I

    if-eqz v2, :cond_4

    iget v2, v0, Lcom/mimax/ai/MainActivity;->oTop:I

    goto :goto_3

    :cond_4
    iget v2, v0, Lcom/mimax/ai/MainActivity;->SF:I

    :goto_3
    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    goto :goto_4

    .line 718
    :cond_5
    iget v2, v0, Lcom/mimax/ai/MainActivity;->oTop:I

    if-eqz v2, :cond_6

    iget v2, v0, Lcom/mimax/ai/MainActivity;->oTop:I

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 719
    :cond_6
    :goto_4
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "\u2192"

    invoke-virtual {v0, v4, v2}, Lcom/mimax/ai/MainActivity;->flat(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->backBtn:Landroid/widget/Button;

    .line 720
    iget v2, v0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v4, 0x41880000    # 17.0f

    const-string v5, "Mi_Max Ai"

    invoke-virtual {v0, v5, v2, v4}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->title:Landroid/widget/TextView;

    .line 721
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->title:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 722
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 723
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->title:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 724
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->title:Landroid/widget/TextView;

    const/16 v15, 0x8

    invoke-virtual {v0, v15}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v15}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v9, v5, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 725
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "+"

    invoke-virtual {v0, v4, v2}, Lcom/mimax/ai/MainActivity;->flat(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->newBtn:Landroid/widget/Button;

    .line 729
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->backBtn:Landroid/widget/Button;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x34

    invoke-virtual {v0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    const/4 v8, -0x2

    invoke-direct {v4, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 730
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->title:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 731
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->newBtn:Landroid/widget/Button;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 732
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v7, v2

    .line 733
    .local v7, "tp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v5, 0xa

    if-eqz v10, :cond_7

    invoke-virtual {v0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v15}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v15

    invoke-virtual {v7, v2, v4, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 734
    :cond_7
    invoke-virtual {v13, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 735
    iget v2, v0, Lcom/mimax/ai/MainActivity;->style:I

    if-nez v2, :cond_8

    .line 736
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 737
    .local v2, "d1":Landroid/view/View;
    iget v4, v0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 738
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v4, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    .end local v2    # "d1":Landroid/view/View;
    :cond_8
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    .line 742
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v12, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 744
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v15, v2

    .line 745
    .local v15, "mbp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x4

    if-eqz v10, :cond_9

    invoke-virtual {v0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v15, v2, v8, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 746
    :cond_9
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->media:Lcom/mimax/ai/MediaUi;

    invoke-virtual {v2}, Lcom/mimax/ai/MediaUi;->bar()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v13, v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 748
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    .line 749
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    const/4 v8, 0x6

    invoke-virtual {v0, v8}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v8}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v12, v5, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 750
    const/4 v2, 0x5

    new-array v5, v2, [Ljava/lang/String;

    const-string v6, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629"

    aput-object v6, v5, v9

    const-string v6, "\u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    aput-object v6, v5, v3

    const/4 v6, 0x2

    const-string v8, "\u0627\u0644\u0633\u062c\u0644"

    aput-object v8, v5, v6

    const/4 v6, 0x3

    const-string v8, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    aput-object v8, v5, v6

    const-string v6, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    aput-object v6, v5, v4

    move-object v12, v5

    .line 751
    .local v12, "names":[Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_5
    if-ge v5, v2, :cond_a

    .line 752
    move v6, v5

    .line 753
    .local v6, "idx":I
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 754
    .local v8, "b":Landroid/widget/Button;
    aget-object v2, v12, v5

    invoke-virtual {v8, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 755
    invoke-virtual {v8, v9}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 756
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v8, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 757
    invoke-virtual {v8, v9, v9, v9, v9}, Landroid/widget/Button;->setPadding(IIII)V

    .line 758
    invoke-virtual {v8, v9}, Landroid/widget/Button;->setMinWidth(I)V

    .line 759
    invoke-virtual {v8, v9}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 760
    invoke-virtual {v8, v9}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 761
    const/4 v2, 0x0

    invoke-virtual {v8, v2}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 762
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0, v6}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/MainActivity;I)V

    invoke-virtual {v8, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 763
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aput-object v8, v2, v5

    .line 764
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2e

    invoke-virtual {v0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 765
    .local v2, "np":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    move/from16 v21, v6

    .end local v6    # "idx":I
    .local v21, "idx":I
    invoke-virtual {v0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v3, v9, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 766
    iget-object v3, v0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 751
    .end local v2    # "np":Landroid/widget/LinearLayout$LayoutParams;
    .end local v8    # "b":Landroid/widget/Button;
    .end local v21    # "idx":I
    add-int/lit8 v5, v5, 0x1

    const/4 v2, 0x5

    const/4 v3, 0x1

    const/4 v4, 0x4

    goto :goto_5

    .line 768
    .end local v5    # "i":I
    :cond_a
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v8, -0x2

    invoke-direct {v2, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v6, v2

    .line 769
    .local v6, "navp":Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v10, :cond_d

    .line 770
    new-instance v2, Lcom/mimax/ai/MainActivity$2;

    invoke-direct {v2, v0, v0}, Lcom/mimax/ai/MainActivity$2;-><init>(Lcom/mimax/ai/MainActivity;Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->navFrame:Landroid/widget/FrameLayout;

    .line 798
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->navFrame:Landroid/widget/FrameLayout;

    iget v3, v0, Lcom/mimax/ai/MainActivity;->oNav:I

    if-eqz v3, :cond_b

    iget v3, v0, Lcom/mimax/ai/MainActivity;->oNav:I

    goto :goto_6

    :cond_b
    iget v3, v0, Lcom/mimax/ai/MainActivity;->SF2:I

    :goto_6
    const/16 v4, 0x1e

    iget v5, v0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {v0, v3, v4, v5}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 799
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    .line 800
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    new-instance v4, Lcom/mimax/ai/Glass;

    const/16 v2, 0x18

    invoke-virtual {v0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    int-to-float v3, v2

    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v2, v2, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v2, :cond_c

    const v2, 0x3affffff

    goto :goto_7

    :cond_c
    const v2, -0x19000001

    :goto_7
    move/from16 v16, v2

    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v2, v2, Lcom/mimax/ai/Theme;->dark:Z

    const v18, 0x3ff33333    # 1.9f

    const/16 v19, 0x0

    move/from16 v20, v2

    move-object v2, v4

    move-object v9, v4

    move/from16 v4, v16

    move-object/from16 v22, v5

    move/from16 v5, v19

    move-object/from16 v23, v6

    .end local v6    # "navp":Landroid/widget/LinearLayout$LayoutParams;
    .local v23, "navp":Landroid/widget/LinearLayout$LayoutParams;
    move/from16 v6, v20

    move-object/from16 v16, v7

    .end local v7    # "tp":Landroid/widget/LinearLayout$LayoutParams;
    .local v16, "tp":Landroid/widget/LinearLayout$LayoutParams;
    move v7, v1

    move/from16 v17, v1

    move v1, v8

    .end local v1    # "dens":F
    .local v17, "dens":F
    move/from16 v8, v18

    invoke-direct/range {v2 .. v8}, Lcom/mimax/ai/Glass;-><init>(FIZZFF)V

    move-object/from16 v2, v22

    invoke-virtual {v2, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 801
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 802
    .local v2, "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v4, 0x13

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 803
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->navFrame:Landroid/widget/FrameLayout;

    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v4, v5, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 804
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->navFrame:Landroid/widget/FrameLayout;

    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 805
    invoke-virtual {v0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    const/16 v5, 0x8

    invoke-virtual {v0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    move-object/from16 v6, v23

    .end local v23    # "navp":Landroid/widget/LinearLayout$LayoutParams;
    .restart local v6    # "navp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v6, v1, v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 806
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->navFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v13, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 807
    .end local v2    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -0x1

    goto :goto_a

    .line 808
    .end local v16    # "tp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v17    # "dens":F
    .restart local v1    # "dens":F
    .restart local v7    # "tp":Landroid/widget/LinearLayout$LayoutParams;
    :cond_d
    move/from16 v17, v1

    move-object/from16 v16, v7

    .end local v1    # "dens":F
    .end local v7    # "tp":Landroid/widget/LinearLayout$LayoutParams;
    .restart local v16    # "tp":Landroid/widget/LinearLayout$LayoutParams;
    .restart local v17    # "dens":F
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    iget v2, v0, Lcom/mimax/ai/MainActivity;->oNav:I

    if-eqz v2, :cond_e

    iget v2, v0, Lcom/mimax/ai/MainActivity;->oNav:I

    goto :goto_8

    :cond_e
    iget v2, v0, Lcom/mimax/ai/MainActivity;->SF:I

    :goto_8
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 809
    iget v1, v0, Lcom/mimax/ai/MainActivity;->style:I

    if-nez v1, :cond_f

    .line 810
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 811
    .local v1, "d2":Landroid/view/View;
    iget v2, v0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 812
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_9

    .line 809
    .end local v1    # "d2":Landroid/view/View;
    :cond_f
    const/4 v4, -0x1

    .line 814
    :goto_9
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 816
    :goto_a
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v13, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 817
    invoke-virtual {v0, v11}, Lcom/mimax/ai/MainActivity;->setContentView(Landroid/view/View;)V

    .line 818
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->appFont:Landroid/graphics/Typeface;

    if-eqz v1, :cond_10

    invoke-virtual {v11}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0, v11}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/FrameLayout;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 820
    :cond_10
    const/4 v1, 0x0

    .line 821
    .local v1, "f":I
    if-eqz v10, :cond_11

    .line 822
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 823
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 824
    const/16 v1, 0x700

    .line 825
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v2, v4, :cond_15

    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    goto :goto_d

    .line 827
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    iget v3, v0, Lcom/mimax/ai/MainActivity;->oTop:I

    if-eqz v3, :cond_12

    iget v3, v0, Lcom/mimax/ai/MainActivity;->oTop:I

    goto :goto_b

    :cond_12
    iget v3, v0, Lcom/mimax/ai/MainActivity;->style:I

    if-nez v3, :cond_13

    iget v3, v0, Lcom/mimax/ai/MainActivity;->SF:I

    goto :goto_b

    :cond_13
    iget v3, v0, Lcom/mimax/ai/MainActivity;->BG:I

    :goto_b
    invoke-virtual {v2, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 828
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    iget v3, v0, Lcom/mimax/ai/MainActivity;->oNav:I

    if-eqz v3, :cond_14

    iget v3, v0, Lcom/mimax/ai/MainActivity;->oNav:I

    goto :goto_c

    :cond_14
    iget v3, v0, Lcom/mimax/ai/MainActivity;->SF:I

    :goto_c
    invoke-virtual {v2, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 830
    :cond_15
    :goto_d
    iget-boolean v2, v0, Lcom/mimax/ai/MainActivity;->dark:Z

    if-nez v2, :cond_16

    or-int/lit16 v1, v1, 0x2010

    .line 831
    :cond_16
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 832
    return-void
.end method

.method buildSystem(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "q"    # Ljava/lang/String;

    .line 1088
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->prompt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u0623\u0646\u062a Mi_Max Ai\u060c \u0645\u0633\u0627\u0639\u062f \u0630\u0643\u064a \u0648\u062f\u0648\u062f \u0648\u0639\u0645\u0644\u064a. \u0623\u062c\u0628 \u0628\u0644\u063a\u0629 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645 (\u0648\u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0627\u0641\u062a\u0631\u0627\u0636\u064a\u0627\u064b) \u0628\u0648\u0636\u0648\u062d \u0648\u0625\u064a\u062c\u0627\u0632\u060c \u0648\u0642\u062f\u0651\u0645 \u062e\u0637\u0648\u0627\u062a \u0639\u0645\u0644\u064a\u0629 \u0639\u0646\u062f \u0627\u0644\u062d\u0627\u062c\u0629. \u0639\u0646\u062f \u0643\u062a\u0627\u0628\u0629 \u0643\u0648\u062f \u0636\u0639\u0647 \u062f\u0627\u062e\u0644 \u0643\u062a\u0644 \u0643\u0648\u062f. \u0625\u0646 \u0644\u0645 \u062a\u0643\u0646 \u0645\u062a\u0623\u0643\u062f\u0627\u064b \u0645\u0646 \u0645\u0639\u0644\u0648\u0645\u0629 \u0641\u0642\u0644 \u0630\u0644\u0643 \u0628\u0635\u0631\u0627\u062d\u0629."

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->prompt:Ljava/lang/String;

    :goto_0
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1089
    .local v0, "s":Ljava/lang/StringBuilder;
    const-string v1, "\n\u0627\u0644\u062a\u0627\u0631\u064a\u062e \u0627\u0644\u062d\u0627\u0644\u064a: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Locale;

    const-string v4, "ar"

    invoke-direct {v3, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    const-string v4, "EEEE d MMMM yyyy"

    invoke-direct {v2, v4, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 1090
    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1091
    invoke-static {}, Lcom/mimax/ai/Store;->profileName()Ljava/lang/String;

    move-result-object v1

    .line 1092
    .local v1, "u":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "\n\u0627\u0633\u0645 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1093
    :cond_1
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const-string v3, "\n- "

    if-nez v2, :cond_2

    .line 1094
    const-string v2, "\n\n\u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0645\u062d\u0641\u0648\u0638\u0629 \u0639\u0646 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645 (\u0627\u0633\u062a\u062e\u062f\u0645\u0647\u0627 \u0639\u0646\u062f \u0627\u0644\u0635\u0644\u0629 \u0641\u0642\u0637 \u0648\u0644\u0627 \u062a\u0630\u0643\u0631\u0647\u0627 \u0628\u0644\u0627 \u062f\u0627\u0639\u064d):"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1095
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .local v4, "m":Ljava/lang/String;
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1097
    .end local v4    # "m":Ljava/lang/String;
    :cond_2
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->recall(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 1098
    .local v2, "r":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 1099
    const-string v4, "\n\n\u0645\u0642\u062a\u0637\u0641\u0627\u062a \u0645\u0646 \u0645\u062d\u0627\u062f\u062b\u0627\u062a \u0633\u0627\u0628\u0642\u0629 \u0642\u062f \u062a\u0641\u064a\u062f:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1100
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .local v5, "x":Ljava/lang/String;
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1102
    .end local v5    # "x":Ljava/lang/String;
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method chatMenu(Lcom/mimax/ai/Store$Chat;)V
    .locals 3
    .param p1, "c"    # Lcom/mimax/ai/Store$Chat;

    .line 1490
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0641\u062a\u062d"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u0645\u0634\u0627\u0631\u0643\u0629 \u0643\u0646\u0635"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u062d\u0630\u0641"

    aput-object v2, v0, v1

    .line 1491
    .local v0, "it":[Ljava/lang/String;
    new-instance v1, Lcom/mimax/ai/MainActivity$GB;

    invoke-direct {v1, p0, p0}, Lcom/mimax/ai/MainActivity$GB;-><init>(Lcom/mimax/ai/MainActivity;Landroid/content/Context;)V

    iget-object v2, p1, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Chat;)V

    invoke-virtual {v1, v0, v2}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    .line 1509
    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 1510
    return-void
.end method

.method colorRow(Ljava/lang/String;Ljava/lang/String;IZ)Landroid/view/View;
    .locals 16
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "color"    # I
    .param p4, "elementOverride"    # Z

    .line 1965
    move-object/from16 v7, p0

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v8, v0

    .line 1966
    .local v8, "r":Landroid/widget/LinearLayout;
    const/16 v0, 0x10

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1967
    const/16 v0, 0xc

    invoke-virtual {v7, v0}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xa

    invoke-virtual {v7, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v7, v0}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v7, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v8, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1968
    iget v1, v7, Lcom/mimax/ai/MainActivity;->SF:I

    iget v2, v7, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {v7, v1, v0, v2}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1969
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move-object v9, v1

    .line 1970
    .local v9, "sw":Landroid/view/View;
    const/4 v1, 0x0

    if-nez p3, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move/from16 v2, p3

    :goto_0
    invoke-virtual {v7, v2}, Lcom/mimax/ai/MainActivity;->swatch(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1971
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x24

    invoke-virtual {v7, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v7, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1972
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v10, v2

    .line 1973
    .local v10, "m":Landroid/widget/LinearLayout;
    const/4 v2, 0x1

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1974
    iget v2, v7, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v3, 0x41600000    # 14.0f

    move-object/from16 v11, p2

    invoke-virtual {v7, v11, v2, v3}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1975
    if-nez p3, :cond_1

    const-string v2, "\u0627\u0641\u062a\u0631\u0627\u0636\u064a"

    goto :goto_1

    :cond_1
    invoke-static/range {p3 .. p3}, Lcom/mimax/ai/MainActivity;->hexOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_1
    iget v3, v7, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v7, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v12

    .line 1976
    .local v12, "hv":Landroid/widget/TextView;
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1977
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    invoke-direct {v2, v1, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object v14, v2

    .line 1978
    .local v14, "mp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v7, v0}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1979
    invoke-virtual {v8, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1980
    new-instance v15, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move/from16 v4, p3

    move-object v5, v9

    move-object v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda106;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1985
    if-eqz p4, :cond_2

    new-instance v0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;

    move-object/from16 v1, p1

    invoke-direct {v0, v7, v1, v9, v12}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda107;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_2

    :cond_2
    move-object/from16 v1, p1

    .line 1991
    :goto_2
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1992
    .local v0, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v2, 0x8

    invoke-virtual {v7, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1993
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1994
    return-object v8
.end method

.method colors()V
    .locals 9

    .line 241
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->base:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->BG:I

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->tx:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->TX:I

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->mut:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->ac:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->AC:I

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->er:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->ER:I

    .line 242
    iget v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_3

    .line 243
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v0, v0, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v0, :cond_0

    const v0, 0x1fffffff

    goto :goto_0

    :cond_0
    const v0, -0x66000001

    :goto_0
    iput v0, p0, Lcom/mimax/ai/MainActivity;->SF:I

    .line 244
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v0, v0, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v0, :cond_1

    const v0, 0x33ffffff

    goto :goto_1

    :cond_1
    const v0, -0x33000001    # -1.3421772E8f

    :goto_1
    iput v0, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    .line 245
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v0, v0, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v0, :cond_2

    const v0, 0x55ffffff    # 3.518437E13f

    goto :goto_2

    :cond_2
    move v0, v1

    :goto_2
    iput v0, p0, Lcom/mimax/ai/MainActivity;->LN:I

    goto/16 :goto_9

    .line 246
    :cond_3
    iget v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_b

    .line 247
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->base:I

    .local v0, "base":I
    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v4, v4, Lcom/mimax/ai/Theme;->ac:I

    .local v4, "acc":I
    iget-object v5, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v5, v5, Lcom/mimax/ai/Theme;->tx:I

    .local v5, "tx":I
    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v6, v6, Lcom/mimax/ai/Theme;->mut:I

    .line 248
    .local v6, "mu":I
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1f

    if-lt v7, v8, :cond_8

    const-string v7, "dynamic"

    invoke-static {v7, v3}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 250
    :try_start_0
    iget-object v7, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v7, v7, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v7, :cond_4

    const v7, 0x106003b

    goto :goto_3

    :cond_4
    const v7, 0x106003f

    :goto_3
    invoke-virtual {p0, v7}, Lcom/mimax/ai/MainActivity;->getColor(I)I

    move-result v7

    move v4, v7

    .line 251
    iget-object v7, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v7, v7, Lcom/mimax/ai/Theme;->dark:Z

    const v8, 0x1060028

    if-eqz v7, :cond_5

    move v7, v8

    goto :goto_4

    :cond_5
    const v7, 0x106001e

    :goto_4
    invoke-virtual {p0, v7}, Lcom/mimax/ai/MainActivity;->getColor(I)I

    move-result v7

    move v0, v7

    .line 252
    iget-object v7, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v7, v7, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v7, :cond_6

    const v8, 0x1060020

    :cond_6
    invoke-virtual {p0, v8}, Lcom/mimax/ai/MainActivity;->getColor(I)I

    move-result v7

    move v5, v7

    .line 253
    iget-object v7, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v7, v7, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v7, :cond_7

    const v7, 0x106002f

    goto :goto_5

    :cond_7
    const v7, 0x1060033

    :goto_5
    invoke-virtual {p0, v7}, Lcom/mimax/ai/MainActivity;->getColor(I)I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v6, v7

    goto :goto_6

    .line 254
    :catchall_0
    move-exception v7

    :goto_6
    nop

    .line 256
    :cond_8
    iput v0, p0, Lcom/mimax/ai/MainActivity;->BG:I

    iput v4, p0, Lcom/mimax/ai/MainActivity;->AC:I

    iput v5, p0, Lcom/mimax/ai/MainActivity;->TX:I

    iput v6, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    .line 257
    iget-object v7, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v7, v7, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v7, :cond_9

    const v7, 0x3dcccccd    # 0.1f

    goto :goto_7

    :cond_9
    const v7, 0x3d8f5c29    # 0.07f

    :goto_7
    invoke-static {v0, v4, v7}, Lcom/mimax/ai/Theme;->mix(IIF)I

    move-result v7

    iput v7, p0, Lcom/mimax/ai/MainActivity;->SF:I

    .line 258
    iget-object v7, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v7, v7, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v7, :cond_a

    const v7, 0x3e4ccccd    # 0.2f

    goto :goto_8

    :cond_a
    const v7, 0x3e23d70a    # 0.16f

    :goto_8
    invoke-static {v0, v4, v7}, Lcom/mimax/ai/Theme;->mix(IIF)I

    move-result v7

    iput v7, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    .line 259
    iput v2, p0, Lcom/mimax/ai/MainActivity;->LN:I

    .line 260
    .end local v0    # "base":I
    .end local v4    # "acc":I
    .end local v5    # "tx":I
    .end local v6    # "mu":I
    goto :goto_9

    .line 261
    :cond_b
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->surface:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->surface2:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v0, v0, Lcom/mimax/ai/Theme;->line:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->LN:I

    .line 263
    :goto_9
    iget v0, p0, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-static {v0}, Lcom/mimax/ai/Theme;->lum(I)F

    move-result v0

    const v4, 0x3f147ae1    # 0.58f

    cmpl-float v0, v0, v4

    if-lez v0, :cond_c

    const v1, -0xefece6

    :cond_c
    iput v1, p0, Lcom/mimax/ai/MainActivity;->ON:I

    .line 264
    iput v2, p0, Lcom/mimax/ai/MainActivity;->oBubU:I

    iput v2, p0, Lcom/mimax/ai/MainActivity;->oBubA:I

    iput v2, p0, Lcom/mimax/ai/MainActivity;->oTop:I

    iput v2, p0, Lcom/mimax/ai/MainActivity;->oNav:I

    iput v2, p0, Lcom/mimax/ai/MainActivity;->oGlass:I

    .line 265
    const-string v0, "ccOn"

    invoke-static {v0, v2}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 266
    const-string v0, "bubU"

    invoke-static {v0, v2}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimax/ai/MainActivity;->oBubU:I

    const-string v0, "bubA"

    invoke-static {v0, v2}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimax/ai/MainActivity;->oBubA:I

    const-string v0, "top"

    invoke-static {v0, v2}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimax/ai/MainActivity;->oTop:I

    const-string v0, "nav"

    invoke-static {v0, v2}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimax/ai/MainActivity;->oNav:I

    const-string v0, "glass"

    invoke-static {v0, v2}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimax/ai/MainActivity;->oGlass:I

    .line 267
    iget v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    if-ne v0, v3, :cond_d

    iget v0, p0, Lcom/mimax/ai/MainActivity;->oGlass:I

    if-eqz v0, :cond_d

    .line 268
    iget v0, p0, Lcom/mimax/ai/MainActivity;->oGlass:I

    iput v0, p0, Lcom/mimax/ai/MainActivity;->SF:I

    .line 269
    iget v0, p0, Lcom/mimax/ai/MainActivity;->oGlass:I

    ushr-int/lit8 v0, v0, 0x18

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0x5

    const/16 v1, 0xff

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    iget v1, p0, Lcom/mimax/ai/MainActivity;->oGlass:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    iput v0, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    .line 272
    :cond_d
    return-void
.end method

.method confirm(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "yes"    # Ljava/lang/Runnable;

    .line 610
    new-instance v0, Lcom/mimax/ai/MainActivity$GB;

    invoke-direct {v0, p0, p0}, Lcom/mimax/ai/MainActivity$GB;-><init>(Lcom/mimax/ai/MainActivity;Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/mimax/ai/MainActivity$GB;->setMessage(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v1, p2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda31;-><init>(Ljava/lang/Runnable;)V

    .line 611
    const-string v2, "\u062a\u0623\u0643\u064a\u062f"

    invoke-virtual {v0, v2, v1}, Lcom/mimax/ai/MainActivity$GB;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    .line 612
    const-string v1, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 613
    return-void
.end method

.method copy(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 1037
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1038
    .local v0, "cm":Landroid/content/ClipboardManager;
    const-string v1, "mimax"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1039
    const-string v1, "\u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1040
    return-void
.end method

.method cut(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "n"    # I

    .line 1116
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p2, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    return-object v0
.end method

.method dialogBg()I
    .locals 3

    .line 325
    iget v0, p0, Lcom/mimax/ai/MainActivity;->BG:I

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v1, v1, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v1, :cond_0

    const v1, 0x3df5c28f    # 0.12f

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v2, -0x1

    invoke-static {v0, v2, v1}, Lcom/mimax/ai/Theme;->mix(IIF)I

    move-result v0

    return v0
.end method

.method download(Lcom/mimax/ai/Api$Item;)V
    .locals 6
    .param p1, "it"    # Lcom/mimax/ai/Api$Item;

    .line 1577
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    .line 1578
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 1579
    new-array v1, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/mimax/ai/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 1580
    const-string v0, "\u0627\u0633\u0645\u062d \u0628\u0627\u0644\u062a\u062e\u0632\u064a\u0646 \u062b\u0645 \u0623\u0639\u062f \u0627\u0644\u0636\u063a\u0637"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1581
    return-void

    .line 1584
    :cond_0
    :try_start_0
    iget-object v0, p1, Lcom/mimax/ai/Api$Item;->file:Ljava/lang/String;

    const-string v1, "[\\\\/:*?\"<>|]"

    const-string v3, "_"

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1585
    .local v0, "name":Ljava/lang/String;
    const-string v1, "download"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/DownloadManager;

    .line 1586
    .local v1, "dm":Landroid/app/DownloadManager;
    new-instance v3, Landroid/app/DownloadManager$Request;

    iget-object v4, p1, Lcom/mimax/ai/Api$Item;->url:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 1587
    .local v3, "r":Landroid/app/DownloadManager$Request;
    invoke-virtual {v3, v0}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 1588
    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0"

    invoke-virtual {v3, v4, v5}, Landroid/app/DownloadManager$Request;->addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 1589
    invoke-virtual {v3, v2}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 1590
    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MiMaxAi/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/app/DownloadManager$Request;->setDestinationInExternalPublicDir(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 1591
    invoke-virtual {v1, v3}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    .line 1592
    const-string v2, "\u0628\u062f\u0623 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u2014 \u062a\u062c\u062f\u0647 \u0641\u064a Download/MiMaxAi"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1595
    .end local v0    # "name":Ljava/lang/String;
    .end local v1    # "dm":Landroid/app/DownloadManager;
    .end local v3    # "r":Landroid/app/DownloadManager$Request;
    goto :goto_0

    .line 1593
    :catch_0
    move-exception v0

    .line 1594
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "\u062a\u0639\u0630\u0631 \u0627\u0644\u062a\u0646\u0632\u064a\u0644. \u062c\u0631\u0651\u0628 \u0641\u062a\u062d \u0627\u0644\u0631\u0627\u0628\u0637 \u0641\u064a \u0627\u0644\u0645\u062a\u0635\u0641\u062d."

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1596
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method dp(I)I
    .locals 2
    .param p1, "v"    # I

    .line 308
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method drawHist(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 10
    .param p1, "list"    # Landroid/widget/LinearLayout;
    .param p2, "q"    # Ljava/lang/String;

    .line 1472
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1473
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    .line 1474
    new-instance v0, Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Locale;

    const-string v2, "ar"

    invoke-direct {v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    const-string v2, "d MMM yyyy\u060c h:mm a"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1475
    .local v0, "df":Ljava/text/SimpleDateFormat;
    const/4 v1, 0x0

    .line 1476
    .local v1, "n":I
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/Store$Chat;

    .line 1477
    .local v3, "c":Lcom/mimax/ai/Store$Chat;
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, v3, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v4, 0x1

    .line 1478
    .local v4, "ok":Z
    :goto_2
    if-nez v4, :cond_3

    iget-object v5, v3, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimax/ai/Store$Msg;

    .local v6, "m":Lcom/mimax/ai/Store$Msg;
    iget-object v7, v6, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    const/4 v4, 0x1

    goto :goto_4

    .end local v6    # "m":Lcom/mimax/ai/Store$Msg;
    :cond_2
    goto :goto_3

    .line 1479
    :cond_3
    :goto_4
    if-nez v4, :cond_4

    goto :goto_0

    .line 1480
    :cond_4
    add-int/lit8 v1, v1, 0x1

    .line 1481
    iget-object v5, v3, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v3, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u0631\u0633\u0627\u0644\u0629 \u2014 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    new-instance v7, Ljava/util/Date;

    iget-wide v8, v3, Lcom/mimax/ai/Store$Chat;->ts:J

    invoke-direct {v7, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v7, p0, v3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda48;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Chat;)V

    const-string v8, "\ud83d\udcac"

    invoke-virtual {p0, v8, v5, v6, v7}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    .line 1482
    .local v5, "r":Landroid/view/View;
    new-instance v6, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v6, p0, v3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda49;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Chat;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1483
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1484
    .end local v3    # "c":Lcom/mimax/ai/Store$Chat;
    .end local v4    # "ok":Z
    .end local v5    # "r":Landroid/view/View;
    goto/16 :goto_0

    .line 1485
    :cond_5
    if-nez v1, :cond_7

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u062d\u0627\u062f\u062b\u0627\u062a \u0628\u0639\u062f. \u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u0627\u064b \u0639\u0644\u0649 \u0623\u064a \u0645\u062d\u0627\u062f\u062b\u0629 \u0644\u062e\u064a\u0627\u0631\u0627\u062a \u0627\u0644\u062d\u0630\u0641 \u0648\u0627\u0644\u062a\u0635\u062f\u064a\u0631."

    goto :goto_5

    :cond_6
    const-string v2, "\u0644\u0627 \u0646\u062a\u0627\u0626\u062c"

    :goto_5
    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_6

    .line 1486
    :cond_7
    const-string v2, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u0627\u064b \u0639\u0644\u0649 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0644\u0641\u062a\u062d \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u062e\u064a\u0627\u0631\u0627\u062a."

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1487
    :goto_6
    return-void
.end method

.method extractMem(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "u"    # Ljava/lang/String;
    .param p2, "a"    # Ljava/lang/String;

    .line 1119
    const-string v0, "autoMem"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1120
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda74;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda74;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1140
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1141
    return-void
.end method

.method field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;
    .locals 6
    .param p1, "p"    # Landroid/widget/LinearLayout;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "val"    # Ljava/lang/String;
    .param p4, "pwd"    # Z
    .param p5, "ltr"    # Z

    .line 443
    iget v0, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p0, p2, v0, v1}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v0

    .line 444
    .local v0, "l":Landroid/widget/TextView;
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 445
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 446
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 447
    .local v1, "e":Landroid/widget/EditText;
    invoke-virtual {v1, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 448
    iget v2, p0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 449
    iget v2, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 450
    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v3, p0, Lcom/mimax/ai/MainActivity;->LN:I

    const/16 v4, 0xa

    invoke-virtual {p0, v2, v4, v3}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 451
    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 452
    if-eqz p4, :cond_0

    const/16 v2, 0x81

    goto :goto_0

    .line 453
    :cond_0
    const/4 v2, 0x1

    .line 452
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 454
    if-eqz p5, :cond_1

    .line 455
    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 456
    const/16 v2, 0x13

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 458
    :cond_1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    return-object v1
.end method

.method fillMsgs()V
    .locals 15

    .line 953
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 954
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->lastTv:Landroid/widget/TextView;

    .line 955
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v1, v1, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 984
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v1, v1, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v1, v1, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/Store$Msg;

    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v4, v4, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v2

    if-ne v0, v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    invoke-virtual {p0, v1, v4}, Lcom/mimax/ai/MainActivity;->bubble(Lcom/mimax/ai/Store$Msg;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 985
    .end local v0    # "i":I
    :cond_2
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->scrollEnd()V

    .line 986
    return-void

    .line 956
    :cond_3
    :goto_2
    iget v1, p0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v4, 0x41d00000    # 26.0f

    const-string v5, ""

    invoke-virtual {p0, v5, v1, v4}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v1

    .line 957
    .local v1, "h":Landroid/widget/TextView;
    new-instance v4, Landroid/text/SpannableString;

    const-string v5, "Mi_Max Ai"

    invoke-direct {v4, v5}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 958
    .local v4, "ss":Landroid/text/SpannableString;
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    iget v6, p0, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-direct {v5, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 v6, 0x7

    const/16 v7, 0x9

    invoke-virtual {v4, v5, v6, v7, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 959
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 960
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 961
    const/16 v5, 0x11

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 962
    const/16 v6, 0x28

    invoke-virtual {p0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x6

    invoke-virtual {p0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v3, v6, v3, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 963
    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 964
    const-string v6, "\u0627\u0633\u0623\u0644\u0646\u064a \u0623\u064a \u0634\u064a\u0621\u060c \u0623\u0631\u0633\u0644 \u0635\u0648\u0631\u0629 \u0644\u0623\u0635\u0641\u0647\u0627\u060c \u0623\u0648 \u0633\u062c\u0651\u0644 \u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0629."

    iget v7, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v8, 0x41600000    # 14.0f

    invoke-virtual {p0, v6, v7, v8}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v6

    .line 965
    .local v6, "s":Landroid/widget/TextView;
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 966
    const/16 v5, 0xa

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    const/16 v9, 0x14

    invoke-virtual {p0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v6, v7, v3, v5, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 967
    iget-object v5, p0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 968
    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/String;

    const-string v7, "\u0644\u062e\u0651\u0635 \u0644\u064a \u0646\u0635\u0627\u064b"

    aput-object v7, v5, v3

    const-string v7, "\u0627\u0634\u0631\u062d \u0644\u064a \u0647\u0630\u0647 \u0627\u0644\u0635\u0648\u0631\u0629"

    aput-object v7, v5, v2

    const/4 v2, 0x2

    const-string v7, "\u0627\u0643\u062a\u0628 \u0644\u064a \u0643\u0648\u062f\u0627\u064b"

    aput-object v7, v5, v2

    const/4 v2, 0x3

    const-string v7, "\u062a\u0631\u062c\u0645 \u0625\u0644\u0649 \u0627\u0644\u0625\u0646\u062c\u0644\u064a\u0632\u064a\u0629"

    aput-object v7, v5, v2

    move-object v2, v5

    .line 969
    .local v2, "chips":[Ljava/lang/String;
    array-length v5, v2

    move v7, v3

    :goto_3
    if-ge v7, v5, :cond_4

    aget-object v10, v2, v7

    .line 970
    .local v10, "c":Ljava/lang/String;
    new-instance v11, Landroid/widget/Button;

    invoke-direct {v11, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 971
    .local v11, "b":Landroid/widget/Button;
    invoke-virtual {v11, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 972
    invoke-virtual {v11, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 973
    iget v12, p0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v11, v12}, Landroid/widget/Button;->setTextColor(I)V

    .line 974
    invoke-virtual {v11, v8}, Landroid/widget/Button;->setTextSize(F)V

    .line 975
    iget v12, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v13, p0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {p0, v12, v9, v13}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 976
    invoke-virtual {v11, v0}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 977
    new-instance v12, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda55;

    invoke-direct {v12, p0, v10}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda55;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 978
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x2c

    invoke-virtual {p0, v13}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    const/4 v14, -0x1

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 979
    .local v12, "p":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v13, 0x8

    invoke-virtual {p0, v13}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 980
    iget-object v13, p0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 969
    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "b":Landroid/widget/Button;
    .end local v12    # "p":Landroid/widget/LinearLayout$LayoutParams;
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 982
    :cond_4
    return-void
.end method

.method flat(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 3
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "l"    # Landroid/view/View$OnClickListener;

    .line 361
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 362
    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 363
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 364
    iget v2, p0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 365
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 366
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 367
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 368
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 369
    const/16 v1, 0x30

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 370
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 371
    return-object v0
.end method

.method gb()Lcom/mimax/ai/MainActivity$GB;
    .locals 1

    .line 482
    new-instance v0, Lcom/mimax/ai/MainActivity$GB;

    invoke-direct {v0, p0, p0}, Lcom/mimax/ai/MainActivity$GB;-><init>(Lcom/mimax/ai/MainActivity;Landroid/content/Context;)V

    return-object v0
.end method

.method goTab(I)V
    .locals 1
    .param p1, "i"    # I

    .line 835
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    .line 836
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 837
    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showChat()V

    goto :goto_0

    .line 838
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showFiles()V

    goto :goto_0

    .line 839
    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showHist()V

    goto :goto_0

    .line 840
    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showDl()V

    goto :goto_0

    .line 841
    :cond_3
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showSettings()V

    .line 842
    :goto_0
    return-void
.end method

.method header(Ljava/lang/String;ZZ)V
    .locals 3
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "back"    # Z
    .param p3, "showNew"    # Z

    .line 631
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 632
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->backBtn:Landroid/widget/Button;

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 633
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->newBtn:Landroid/widget/Button;

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x4

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 634
    return-void
.end method

.method input(Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/MainActivity$Txt;)V
    .locals 6
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "initial"    # Ljava/lang/String;
    .param p3, "cb"    # Lcom/mimax/ai/MainActivity$Txt;

    .line 552
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 553
    .local v0, "e":Landroid/widget/EditText;
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 554
    iget v1, p0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 555
    iget v1, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v2, p0, Lcom/mimax/ai/MainActivity;->LN:I

    const/16 v3, 0xc

    invoke-virtual {p0, v1, v3, v2}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 556
    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v1, v4, v3, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 557
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 558
    .local v1, "w":Landroid/widget/LinearLayout;
    const/16 v3, 0x14

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v2, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 559
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 560
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mimax/ai/MainActivity$GB;->setView(Landroid/view/View;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v2

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v3, p3, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/MainActivity$Txt;Landroid/widget/EditText;)V

    .line 561
    const-string v4, "\u0645\u0648\u0627\u0641\u0642"

    invoke-virtual {v2, v4, v3}, Lcom/mimax/ai/MainActivity$GB;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v2

    .line 562
    const-string v3, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/mimax/ai/MainActivity$GB;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 563
    return-void
.end method

.method jm(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 2
    .param p1, "role"    # Ljava/lang/String;
    .param p2, "content"    # Ljava/lang/Object;

    .line 1107
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1108
    .local v0, "o":Lorg/json/JSONObject;
    const-string v1, "role"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1109
    const-string v1, "content"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1110
    return-object v0

    .line 1111
    .end local v0    # "o":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    .line 1112
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    return-object v1
.end method

.method synthetic lambda$bubble$23$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Msg;ZLandroid/view/View;)Z
    .locals 1
    .param p1, "m"    # Lcom/mimax/ai/Store$Msg;
    .param p2, "last"    # Z
    .param p3, "v"    # Landroid/view/View;

    .line 1012
    invoke-virtual {p0, p1, p2}, Lcom/mimax/ai/MainActivity;->msgMenu(Lcom/mimax/ai/Store$Msg;Z)V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$buildRoot$13$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 719
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->onBackPressed()V

    return-void
.end method

.method synthetic lambda$buildRoot$14$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 726
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->attImg:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->attThumb:Landroid/graphics/Bitmap;

    .line 727
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showChat()V

    .line 728
    return-void
.end method

.method synthetic lambda$buildRoot$15$com-mimax-ai-MainActivity(ILandroid/view/View;)V
    .locals 0
    .param p1, "idx"    # I
    .param p2, "v"    # Landroid/view/View;

    .line 762
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->goTab(I)V

    return-void
.end method

.method synthetic lambda$buildRoot$16$com-mimax-ai-MainActivity(Landroid/widget/FrameLayout;)V
    .locals 0
    .param p1, "outer"    # Landroid/widget/FrameLayout;

    .line 818
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->applyFonts(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$chatMenu$39$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Chat;)V
    .locals 1
    .param p1, "c"    # Lcom/mimax/ai/Store$Chat;

    .line 1502
    iget-object v0, p1, Lcom/mimax/ai/Store$Chat;->id:Ljava/lang/String;

    invoke-static {v0}, Lcom/mimax/ai/Store;->markChatDeleted(Ljava/lang/String;)V

    .line 1503
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1504
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    if-ne v0, p1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    .line 1505
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/mimax/ai/Store;->saveChats(Ljava/util/List;)V

    .line 1506
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showHist()V

    .line 1507
    return-void
.end method

.method synthetic lambda$chatMenu$40$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Chat;Landroid/content/DialogInterface;I)V
    .locals 6
    .param p1, "c"    # Lcom/mimax/ai/Store$Chat;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 1492
    if-nez p3, :cond_0

    iput-object p1, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showChat()V

    goto :goto_2

    .line 1493
    :cond_0
    const/4 v0, 0x1

    if-ne p3, v0, :cond_3

    .line 1494
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1495
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget-object v2, p1, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/Store$Msg;

    .local v3, "m":Lcom/mimax/ai/Store$Msg;
    iget-object v4, v3, Lcom/mimax/ai/Store$Msg;->r:Ljava/lang/String;

    const-string v5, "user"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "\u0623\u0646\u0627"

    goto :goto_1

    :cond_1
    const-string v4, "Mi_Max Ai"

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v3, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1496
    .end local v3    # "m":Lcom/mimax/ai/Store$Msg;
    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1497
    .local v1, "i":Landroid/content/Intent;
    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1498
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1499
    const-string v2, "\u0645\u0634\u0627\u0631\u0643\u0629"

    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 1500
    .end local v0    # "sb":Ljava/lang/StringBuilder;
    .end local v1    # "i":Landroid/content/Intent;
    goto :goto_2

    .line 1501
    :cond_3
    new-instance v0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda62;

    invoke-direct {v0, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda62;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Chat;)V

    const-string v1, "\u062d\u0630\u0641 \u0647\u0630\u0647 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629\u061f"

    invoke-virtual {p0, v1, v0}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1509
    :goto_2
    return-void
.end method

.method synthetic lambda$colorRow$94$com-mimax-ai-MainActivity(Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;I)V
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "sw"    # Landroid/view/View;
    .param p3, "hv"    # Landroid/widget/TextView;
    .param p4, "c"    # I

    .line 1981
    sget-object v0, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1982
    invoke-virtual {p0, p4}, Lcom/mimax/ai/MainActivity;->swatch(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1983
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p4}, Lcom/mimax/ai/MainActivity;->hexOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (\u063a\u064a\u0631 \u0645\u0637\u0628\u064e\u0651\u0642)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1984
    return-void
.end method

.method synthetic lambda$colorRow$95$com-mimax-ai-MainActivity(Ljava/lang/String;Ljava/lang/String;ILandroid/view/View;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "color"    # I
    .param p4, "sw"    # Landroid/view/View;
    .param p5, "hv"    # Landroid/widget/TextView;
    .param p6, "v"    # Landroid/view/View;

    .line 1980
    sget-object v0, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    if-nez p3, :cond_1

    iget v0, p0, Lcom/mimax/ai/MainActivity;->AC:I

    goto :goto_0

    :cond_1
    move v0, p3

    :goto_0
    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0, p2, p4, p5}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda37;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimax/ai/MainActivity;->pickColor(Ljava/lang/String;ILcom/mimax/ai/MainActivity$IntCb;)V

    return-void
.end method

.method synthetic lambda$colorRow$96$com-mimax-ai-MainActivity(Ljava/lang/String;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;)Z
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "sw"    # Landroid/view/View;
    .param p3, "hv"    # Landroid/widget/TextView;
    .param p4, "v"    # Landroid/view/View;

    .line 1986
    sget-object v0, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1987
    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->swatch(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1988
    const-string v0, "\u0627\u0641\u062a\u0631\u0627\u0636\u064a (\u063a\u064a\u0631 \u0645\u0637\u0628\u064e\u0651\u0642)"

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1989
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$drawHist$37$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Chat;Landroid/view/View;)V
    .locals 0
    .param p1, "c"    # Lcom/mimax/ai/Store$Chat;
    .param p2, "v"    # Landroid/view/View;

    .line 1481
    iput-object p1, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showChat()V

    return-void
.end method

.method synthetic lambda$drawHist$38$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Chat;Landroid/view/View;)Z
    .locals 1
    .param p1, "c"    # Lcom/mimax/ai/Store$Chat;
    .param p2, "v"    # Landroid/view/View;

    .line 1482
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->chatMenu(Lcom/mimax/ai/Store$Chat;)V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$extractMem$27$com-mimax-ai-MainActivity(Lorg/json/JSONArray;)V
    .locals 5
    .param p1, "arr"    # Lorg/json/JSONArray;

    .line 1132
    const/4 v0, 0x0

    .line 1133
    .local v0, "ch":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    .line 1134
    const-string v3, ""

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1135
    .local v3, "t":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v2, :cond_0

    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v4, 0x64

    if-ge v2, v4, :cond_0

    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    .line 1133
    .end local v3    # "t":Ljava/lang/String;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1137
    .end local v1    # "i":I
    :cond_1
    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/mimax/ai/Store;->saveMem(Ljava/util/List;)V

    .line 1138
    :cond_2
    return-void
.end method

.method synthetic lambda$extractMem$28$com-mimax-ai-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .param p1, "u"    # Ljava/lang/String;
    .param p2, "a"    # Ljava/lang/String;

    .line 1122
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1123
    .local v0, "ms":Lorg/json/JSONArray;
    const-string v1, "system"

    const-string v2, "\u0627\u0633\u062a\u062e\u0631\u062c \u0645\u0646 \u0627\u0644\u062d\u0648\u0627\u0631 \u062d\u0642\u0627\u0626\u0642 \u062b\u0627\u0628\u062a\u0629 \u0648\u0645\u0641\u064a\u062f\u0629 \u0639\u0646 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645 (\u0627\u0633\u0645\u0647\u060c \u0627\u0647\u062a\u0645\u0627\u0645\u0627\u062a\u0647\u060c \u062a\u0641\u0636\u064a\u0644\u0627\u062a\u0647\u060c \u0645\u0634\u0627\u0631\u064a\u0639\u0647\u060c \u0644\u063a\u062a\u0647). \u0623\u0639\u062f \u0645\u0635\u0641\u0648\u0641\u0629 JSON \u0641\u0642\u0637 \u0645\u0646 \u062c\u0645\u0644 \u0639\u0631\u0628\u064a\u0629 \u0642\u0635\u064a\u0631\u0629\u060c \u0623\u0648 [] \u0625\u0646 \u0644\u0645 \u064a\u0648\u062c\u062f \u0634\u064a\u0621. \u0644\u0627 \u062a\u064f\u062f\u0631\u062c \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u062d\u0633\u0627\u0633\u0629 \u0645\u062b\u0644 \u0627\u0644\u0635\u062d\u0629 \u0623\u0648 \u0627\u0644\u0645\u0627\u0644 \u0623\u0648 \u0643\u0644\u0645\u0627\u062a \u0627\u0644\u0633\u0631."

    invoke-virtual {p0, v1, v2}, Lcom/mimax/ai/MainActivity;->jm(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1126
    const-string v1, "user"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x320

    invoke-virtual {p0, p1, v3}, Lcom/mimax/ai/MainActivity;->cut(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n\u0627\u0644\u0645\u0633\u0627\u0639\u062f: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0, p2, v3}, Lcom/mimax/ai/MainActivity;->cut(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/mimax/ai/MainActivity;->jm(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1127
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mimax/ai/Models;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide v4, 0x3fc999999999999aL    # 0.2

    const/4 v6, 0x0

    move-object v3, v0

    invoke-static/range {v1 .. v8}, Lcom/mimax/ai/Api;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;

    move-result-object v1

    .line 1128
    .local v1, "r":Ljava/lang/String;
    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .local v2, "st":I
    const/16 v3, 0x5d

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 1129
    .local v3, "en":I
    if-ltz v2, :cond_1

    if-ge v3, v2, :cond_0

    goto :goto_0

    .line 1130
    :cond_0
    new-instance v4, Lorg/json/JSONArray;

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1131
    .local v4, "arr":Lorg/json/JSONArray;
    iget-object v5, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v6, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0, v4}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/MainActivity;Lorg/json/JSONArray;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1139
    nop

    .end local v0    # "ms":Lorg/json/JSONArray;
    .end local v1    # "r":Ljava/lang/String;
    .end local v2    # "st":I
    .end local v3    # "en":I
    .end local v4    # "arr":Lorg/json/JSONArray;
    goto :goto_1

    .line 1129
    .restart local v0    # "ms":Lorg/json/JSONArray;
    .restart local v1    # "r":Ljava/lang/String;
    .restart local v2    # "st":I
    .restart local v3    # "en":I
    :cond_1
    :goto_0
    return-void

    .line 1139
    .end local v0    # "ms":Lorg/json/JSONArray;
    .end local v1    # "r":Ljava/lang/String;
    .end local v2    # "st":I
    .end local v3    # "en":I
    :catch_0
    move-exception v0

    .line 1140
    :goto_1
    return-void
.end method

.method synthetic lambda$fillMsgs$22$com-mimax-ai-MainActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 3
    .param p1, "c"    # Ljava/lang/String;
    .param p2, "v"    # Landroid/view/View;

    .line 977
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method synthetic lambda$msgMenu$24$com-mimax-ai-MainActivity([Ljava/lang/String;Lcom/mimax/ai/Store$Msg;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "arr"    # [Ljava/lang/String;
    .param p2, "m"    # Lcom/mimax/ai/Store$Msg;
    .param p3, "d"    # Landroid/content/DialogInterface;
    .param p4, "w"    # I

    .line 1029
    aget-object v0, p1, p4

    .line 1030
    .local v0, "s":Ljava/lang/String;
    const-string v1, "\u0646\u0633\u062e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p2, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->copy(Ljava/lang/String;)V

    goto :goto_0

    .line 1031
    :cond_0
    const-string v1, "\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p2, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->speak(Ljava/lang/String;)V

    goto :goto_0

    .line 1032
    :cond_1
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->send(Z)V

    .line 1033
    :goto_0
    return-void
.end method

.method synthetic lambda$onActivityResult$33$com-mimax-ai-MainActivity([Ljava/lang/Object;)V
    .locals 1
    .param p1, "r"    # [Ljava/lang/Object;

    .line 1285
    const/4 v0, 0x0

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->attImg:Ljava/lang/String;

    const/4 v0, 0x1

    aget-object v0, p1, v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->attThumb:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->updateAtt()V

    return-void
.end method

.method synthetic lambda$onActivityResult$34$com-mimax-ai-MainActivity()V
    .locals 1

    .line 1287
    const-string v0, "\u062a\u0639\u0630\u0631 \u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0635\u0648\u0631\u0629"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$35$com-mimax-ai-MainActivity(Landroid/net/Uri;)V
    .locals 3
    .param p1, "u"    # Landroid/net/Uri;

    .line 1284
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->loadImage(Landroid/net/Uri;)[Ljava/lang/Object;

    move-result-object v0

    .line 1285
    .local v0, "r":[Ljava/lang/Object;
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda75;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda75;-><init>(Lcom/mimax/ai/MainActivity;[Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1288
    nop

    .end local v0    # "r":[Ljava/lang/Object;
    goto :goto_0

    .line 1286
    :catch_0
    move-exception v0

    .line 1287
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda76;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda76;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1289
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$0$com-mimax-ai-MainActivity()V
    .locals 3

    .line 204
    :try_start_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    .line 205
    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 206
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 207
    return-void
.end method

.method synthetic lambda$pAi$74$com-mimax-ai-MainActivity(Landroid/widget/TextView;)V
    .locals 4
    .param p1, "res"    # Landroid/widget/TextView;

    .line 1677
    :try_start_0
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/Api;->keyInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v0, "m":Ljava/lang/String;
    goto :goto_0

    .end local v0    # "m":Ljava/lang/String;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 1678
    .local v0, "m":Ljava/lang/String;
    :goto_0
    move-object v1, v0

    .line 1679
    .local v1, "fm":Ljava/lang/String;
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda67;

    invoke-direct {v3, p1, v1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda67;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1680
    return-void
.end method

.method synthetic lambda$pAi$75$com-mimax-ai-MainActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2
    .param p1, "res"    # Landroid/widget/TextView;
    .param p2, "v"    # Landroid/view/View;

    .line 1674
    const-string v0, "\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u062e\u062a\u0628\u0627\u0631\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1675
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda35;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/TextView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1680
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1681
    return-void
.end method

.method synthetic lambda$pAi$76$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1683
    const-string v0, "models"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$pDev$114$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 2180
    new-instance v0, Landroid/content/Intent;

    const-string v1, "mailto:mmgg3yn@gmail.com"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.SENDTO"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2181
    .local v0, "i":Landroid/content/Intent;
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "\u0644\u0627 \u064a\u0648\u062c\u062f \u062a\u0637\u0628\u064a\u0642 \u0628\u0631\u064a\u062f"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 2182
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$pDev$115$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 2184
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://www.tiktok.com/@xiaomi_12o"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2185
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0631\u0627\u0628\u0637"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 2186
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$pDev$116$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .line 2190
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 2191
    .local v0, "now":J
    sget-wide v2, Lcom/mimax/ai/MainActivity;->devTapT:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-lez v2, :cond_0

    sput v3, Lcom/mimax/ai/MainActivity;->devTaps:I

    .line 2192
    :cond_0
    sput-wide v0, Lcom/mimax/ai/MainActivity;->devTapT:J

    .line 2193
    sget v2, Lcom/mimax/ai/MainActivity;->devTaps:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    sput v2, Lcom/mimax/ai/MainActivity;->devTaps:I

    const/4 v5, 0x7

    if-lt v2, v5, :cond_1

    const-string v2, "devOpts"

    invoke-static {v2, v3}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    .line 2194
    invoke-static {v2, v4}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    .line 2195
    const-string v2, "\u062e\u064a\u0627\u0631\u0627\u062a \u0627\u0644\u0645\u0637\u0648\u0631 \u0645\u0641\u0639\u0651\u0644\u0629"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 2197
    :cond_1
    return-void
.end method

.method synthetic lambda$pDevOpts$100$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 2016
    new-instance v0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda77;

    invoke-direct {v0, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda77;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v1, "\u062d\u0630\u0641 \u0643\u0644 \u0627\u0644\u0623\u0644\u0648\u0627\u0646 \u0627\u0644\u0645\u062e\u0635\u0635\u0629 \u0648\u0627\u0644\u0639\u0648\u062f\u0629 \u0644\u0644\u062b\u064a\u0645\u061f"

    invoke-virtual {p0, v1, v0}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$pDevOpts$97$com-mimax-ai-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 1
    .param p1, "cb"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 1999
    const-string v0, "ccOn"

    invoke-static {v0, p2}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->applyDev()V

    return-void
.end method

.method synthetic lambda$pDevOpts$98$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 2011
    sget-object v0, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .local v1, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/mimax/ai/Store;->setCc(Ljava/lang/String;I)V

    .end local v1    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    goto :goto_0

    .line 2012
    :cond_0
    sget-object v0, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 2013
    const-string v0, "ccOn"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    .line 2014
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->applyDev()V

    .line 2015
    return-void
.end method

.method synthetic lambda$pDevOpts$99$com-mimax-ai-MainActivity()V
    .locals 1

    .line 2016
    sget-object v0, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    invoke-static {}, Lcom/mimax/ai/Store;->clearCc()V

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->applyDev()V

    return-void
.end method

.method synthetic lambda$pFont$87$com-mimax-ai-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 1833
    sget-object v0, Lcom/mimax/ai/MainActivity;->FONTS:[[Ljava/lang/String;

    array-length v0, v0

    if-ge p2, v0, :cond_0

    sget-object v0, Lcom/mimax/ai/MainActivity;->FONTS:[[Ljava/lang/String;

    aget-object v0, v0, p2

    const/4 v1, 0x1

    aget-object v0, v0, v1

    const-string v1, "fontFam"

    invoke-static {v1, v0}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->applyLook()V

    goto :goto_0

    .line 1834
    :cond_0
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->pickFontFile()V

    .line 1835
    :goto_0
    return-void
.end method

.method synthetic lambda$pFont$88$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 7
    .param p1, "v"    # Landroid/view/View;

    .line 1829
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1830
    .local v0, "labels":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v1, Lcom/mimax/ai/MainActivity;->FONTS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    .local v5, "f":[Ljava/lang/String;
    aget-object v6, v5, v3

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v5    # "f":[Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1831
    :cond_0
    const-string v1, "\u062e\u0637 \u0645\u0646 \u0645\u0644\u0641 (ttf / otf)\u2026"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1832
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    const-string v2, "\u0646\u0648\u0639 \u0627\u0644\u062e\u0637"

    invoke-virtual {v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda70;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda70;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-virtual {v1, v2, v3}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    .line 1835
    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 1836
    return-void
.end method

.method synthetic lambda$pLook$101$com-mimax-ai-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p1, "cb"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 2034
    const/4 v0, 0x1

    if-eqz p2, :cond_0

    :goto_0
    invoke-static {v0}, Lcom/mimax/ai/Store;->setStyle(I)V

    goto :goto_1

    :cond_0
    iget v1, p0, Lcom/mimax/ai/MainActivity;->style:I

    if-ne v1, v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 2035
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->applyLook()V

    .line 2036
    return-void
.end method

.method synthetic lambda$pLook$102$com-mimax-ai-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p1, "cb"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 2038
    const/4 v0, 0x2

    if-eqz p2, :cond_0

    :goto_0
    invoke-static {v0}, Lcom/mimax/ai/Store;->setStyle(I)V

    goto :goto_1

    :cond_0
    iget v1, p0, Lcom/mimax/ai/MainActivity;->style:I

    if-ne v1, v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 2039
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->applyLook()V

    .line 2040
    return-void
.end method

.method synthetic lambda$pLook$103$com-mimax-ai-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 1
    .param p1, "cb"    # Landroid/widget/CompoundButton;
    .param p2, "c"    # Z

    .line 2043
    const-string v0, "dynamic"

    invoke-static {v0, p2}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    .line 2044
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->applyLook()V

    .line 2045
    return-void
.end method

.method synthetic lambda$pMem$108$com-mimax-ai-MainActivity(Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 2
    .param p1, "e"    # Landroid/widget/EditText;
    .param p2, "p"    # Landroid/widget/LinearLayout;
    .param p3, "v"    # Landroid/view/View;

    .line 2128
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2129
    .local v0, "t":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 2130
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2131
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/mimax/ai/Store;->saveMem(Ljava/util/List;)V

    .line 2132
    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->pMem(Landroid/widget/LinearLayout;)V

    .line 2133
    return-void
.end method

.method synthetic lambda$pMem$109$com-mimax-ai-MainActivity(Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 1
    .param p1, "m"    # Ljava/lang/String;
    .param p2, "p"    # Landroid/widget/LinearLayout;
    .param p3, "v"    # Landroid/view/View;

    .line 2140
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2141
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/mimax/ai/Store;->saveMem(Ljava/util/List;)V

    .line 2142
    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->pMem(Landroid/widget/LinearLayout;)V

    .line 2143
    return-void
.end method

.method synthetic lambda$pMem$110$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;)V
    .locals 1
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 2147
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2148
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/mimax/ai/Store;->saveMem(Ljava/util/List;)V

    .line 2149
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->pMem(Landroid/widget/LinearLayout;)V

    .line 2150
    return-void
.end method

.method synthetic lambda$pMem$111$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 2
    .param p1, "p"    # Landroid/widget/LinearLayout;
    .param p2, "v"    # Landroid/view/View;

    .line 2146
    new-instance v0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda101;

    invoke-direct {v0, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda101;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;)V

    const-string v1, "\u0645\u0633\u062d \u0643\u0644 \u0627\u0644\u0630\u0627\u0643\u0631\u0629\u061f"

    invoke-virtual {p0, v1, v0}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$pModels$78$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;)V
    .locals 2
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 1731
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity;->fetchingModels:Z

    const-string v0, "models"

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->pModels(Landroid/widget/LinearLayout;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$pModels$79$com-mimax-ai-MainActivity(Ljava/lang/String;)V
    .locals 2
    .param p1, "m"    # Ljava/lang/String;

    .line 1734
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity;->fetchingModels:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062a\u0639\u0630\u0631 \u062c\u0644\u0628 \u0627\u0644\u0642\u0627\u0626\u0645\u0629: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$pModels$80$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;)V
    .locals 4
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 1728
    :try_start_0
    invoke-static {}, Lcom/mimax/ai/Api;->models()Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/mimax/ai/Models;->parseFree(Lorg/json/JSONArray;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1729
    .local v0, "l":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/Models$M;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1730
    invoke-static {v0}, Lcom/mimax/ai/Models;->save(Ljava/util/List;)V

    .line 1731
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1735
    nop

    .end local v0    # "l":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/Models$M;>;"
    goto :goto_0

    .line 1729
    .restart local v0    # "l":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/Models$M;>;"
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u0644\u0645 \u064a\u0631\u062c\u0639 \u0627\u0644\u0645\u0648\u0642\u0639 \u0623\u064a \u0646\u0645\u0648\u0630\u062c \u0645\u062c\u0627\u0646\u064a"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local p1    # "p":Landroid/widget/LinearLayout;
    throw v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1732
    .end local v0    # "l":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/Models$M;>;"
    .restart local p1    # "p":Landroid/widget/LinearLayout;
    :catch_0
    move-exception v0

    .line 1733
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1734
    .local v1, "m":Ljava/lang/String;
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v3, p0, v1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1736
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "m":Ljava/lang/String;
    :goto_0
    return-void
.end method

.method synthetic lambda$pModels$81$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;)V
    .locals 2
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 1723
    iget-boolean v0, p0, Lcom/mimax/ai/MainActivity;->fetchingModels:Z

    if-eqz v0, :cond_0

    return-void

    .line 1724
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity;->fetchingModels:Z

    .line 1725
    const-string v0, "\u062c\u0627\u0631\u064d \u062c\u0644\u0628 \u0627\u0644\u0642\u0627\u0626\u0645\u0629\u2026"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1726
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda38;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1736
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1737
    return-void
.end method

.method synthetic lambda$pModels$83$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 2
    .param p1, "p"    # Landroid/widget/LinearLayout;
    .param p2, "v"    # Landroid/view/View;

    .line 1746
    const-string v0, "model"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1747
    const-string v0, "autoModel"

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1748
    const-string v0, "\u062a\u0645: \u0627\u062e\u062a\u064a\u0627\u0631 \u062a\u0644\u0642\u0627\u0626\u064a"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1749
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->pModels(Landroid/widget/LinearLayout;)V

    .line 1750
    return-void
.end method

.method synthetic lambda$pModels$84$com-mimax-ai-MainActivity(Lcom/mimax/ai/Models$M;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 2
    .param p1, "m"    # Lcom/mimax/ai/Models$M;
    .param p2, "p"    # Landroid/widget/LinearLayout;
    .param p3, "v"    # Landroid/view/View;

    .line 1773
    const-string v0, "model"

    iget-object v1, p1, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1774
    const-string v0, "modelChosen"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->setFlag(Ljava/lang/String;Z)V

    .line 1775
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062a\u0645 \u0627\u062e\u062a\u064a\u0627\u0631: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/mimax/ai/Models$M;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1776
    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->pModels(Landroid/widget/LinearLayout;)V

    .line 1777
    return-void
.end method

.method synthetic lambda$pModels$85$com-mimax-ai-MainActivity(Lcom/mimax/ai/Models$M;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 2
    .param p1, "m"    # Lcom/mimax/ai/Models$M;
    .param p2, "p"    # Landroid/widget/LinearLayout;
    .param p3, "v"    # Landroid/view/View;

    .line 1781
    const-string v0, "mediaModel"

    iget-object v1, p1, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1782
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062a\u0645 \u0627\u062e\u062a\u064a\u0627\u0631 \u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0648\u0633\u0627\u0626\u0637: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/mimax/ai/Models$M;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1783
    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->pModels(Landroid/widget/LinearLayout;)V

    .line 1784
    return-void
.end method

.method synthetic lambda$pModels$86$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;Ljava/util/List;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 14
    .param p1, "listBox"    # Landroid/widget/LinearLayout;
    .param p2, "all"    # Ljava/util/List;
    .param p3, "p"    # Landroid/widget/LinearLayout;
    .param p4, "q"    # Ljava/lang/String;

    .line 1765
    move-object v6, p0

    move-object v7, p1

    move-object/from16 v8, p3

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1766
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    .line 1767
    .local v9, "qq":Ljava/lang/String;
    const/4 v0, 0x0

    .line 1768
    .local v0, "shown":I
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/mimax/ai/Models$M;

    .line 1769
    .local v11, "m":Lcom/mimax/ai/Models$M;
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v11, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v11, Lcom/mimax/ai/Models$M;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1770
    :cond_0
    add-int/lit8 v12, v0, 0x1

    .line 1771
    .end local v0    # "shown":I
    .local v12, "shown":I
    iget-object v0, v11, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    .line 1772
    .local v13, "sel":Z
    iget-object v1, v11, Lcom/mimax/ai/Models$M;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v11, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v11, Lcom/mimax/ai/Models$M;->desc:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11}, Lcom/mimax/ai/Models;->features(Lcom/mimax/ai/Models$M;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda68;

    invoke-direct {v5, p0, v11, v8}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda68;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Models$M;Landroid/widget/LinearLayout;)V

    move-object v0, p0

    move v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/mimax/ai/MainActivity;->modelCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1778
    iget-boolean v0, v11, Lcom/mimax/ai/Models$M;->image:Z

    if-nez v0, :cond_1

    iget-boolean v0, v11, Lcom/mimax/ai/Models$M;->audio:Z

    if-eqz v0, :cond_5

    .line 1779
    :cond_1
    iget-object v0, v11, Lcom/mimax/ai/Models$M;->id:Ljava/lang/String;

    invoke-static {}, Lcom/mimax/ai/Store;->mediaModel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1780
    .local v0, "mediaSelected":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_2

    const-string v2, "\u2713 "

    goto :goto_1

    :cond_2
    const-string v2, ""

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0644\u0644\u0635\u0648\u0631 \u0648\u0627\u0644\u0635\u0648\u062a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_3

    iget v2, v6, Lcom/mimax/ai/MainActivity;->SF2:I

    goto :goto_2

    :cond_3
    iget v2, v6, Lcom/mimax/ai/MainActivity;->SF:I

    :goto_2
    if-eqz v0, :cond_4

    iget v3, v6, Lcom/mimax/ai/MainActivity;->AC:I

    goto :goto_3

    :cond_4
    iget v3, v6, Lcom/mimax/ai/MainActivity;->TX:I

    :goto_3
    new-instance v4, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda69;

    invoke-direct {v4, p0, v11, v8}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda69;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Models$M;Landroid/widget/LinearLayout;)V

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1786
    .end local v0    # "mediaSelected":Z
    .end local v11    # "m":Lcom/mimax/ai/Models$M;
    .end local v13    # "sel":Z
    :cond_5
    move v0, v12

    goto/16 :goto_0

    .line 1787
    .end local v12    # "shown":I
    .local v0, "shown":I
    :cond_6
    if-nez v0, :cond_7

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "\u0644\u0627 \u0646\u062a\u0627\u0626\u062c"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1788
    :cond_7
    return-void
.end method

.method synthetic lambda$pProfile$69$com-mimax-ai-MainActivity(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 2
    .param p1, "displayName"    # Landroid/widget/EditText;
    .param p2, "v"    # Landroid/view/View;

    .line 1654
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1655
    .local v0, "chosen":Ljava/lang/String;
    invoke-static {v0}, Lcom/mimax/ai/Store;->setProfileName(Ljava/lang/String;)V

    .line 1656
    const-string v1, "\u062a\u0645 \u062d\u0641\u0638 \u0627\u0644\u0627\u0633\u0645 \u0639\u0644\u0649 \u0647\u0630\u0627 \u0627\u0644\u062c\u0647\u0627\u0632"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1657
    return-void
.end method

.method synthetic lambda$pProfile$70$com-mimax-ai-MainActivity()V
    .locals 0

    .line 1662
    invoke-static {}, Lcom/mimax/ai/Store;->clearLocalData()V

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->reload()V

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showSettings()V

    return-void
.end method

.method synthetic lambda$pProfile$71$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1660
    new-instance v0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda100;

    invoke-direct {v0, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda100;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v1, "\u0633\u064a\u062a\u0645 \u062d\u0630\u0641 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u0648\u0627\u0644\u0630\u0627\u0643\u0631\u0629 \u0648\u0627\u0644\u0628\u0631\u0645\u0628\u062a \u0648\u0627\u0644\u0627\u0633\u0645 \u0627\u0644\u0645\u062d\u0644\u064a \u0641\u0642\u0637. \u0647\u0644 \u062a\u0631\u064a\u062f \u0627\u0644\u0645\u062a\u0627\u0628\u0639\u0629\u061f"

    invoke-virtual {p0, v1, v0}, Lcom/mimax/ai/MainActivity;->confirm(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$pPrompt$106$com-mimax-ai-MainActivity(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 1
    .param p1, "e"    # Landroid/widget/EditText;
    .param p2, "v"    # Landroid/view/View;

    .line 2110
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->prompt:Ljava/lang/String;

    .line 2111
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->prompt:Ljava/lang/String;

    invoke-static {v0}, Lcom/mimax/ai/Store;->setPrompt(Ljava/lang/String;)V

    .line 2112
    const-string v0, "\u062a\u0645 \u0627\u0644\u062d\u0641\u0638"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 2113
    return-void
.end method

.method synthetic lambda$pPrompt$107$com-mimax-ai-MainActivity(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 1
    .param p1, "e"    # Landroid/widget/EditText;
    .param p2, "v"    # Landroid/view/View;

    .line 2115
    const-string v0, ""

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->prompt:Ljava/lang/String;

    .line 2116
    invoke-static {v0}, Lcom/mimax/ai/Store;->setPrompt(Ljava/lang/String;)V

    .line 2117
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2118
    const-string v0, "\u062a\u0645\u062a \u0627\u0644\u0627\u0633\u062a\u0639\u0627\u062f\u0629"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 2119
    return-void
.end method

.method synthetic lambda$pTheme$104$com-mimax-ai-MainActivity(ILandroid/view/View;)V
    .locals 1
    .param p1, "idx"    # I
    .param p2, "v"    # Landroid/view/View;

    .line 2082
    invoke-static {p1}, Lcom/mimax/ai/Store;->setTheme(I)V

    .line 2083
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mimax/ai/MainActivity;->toSettings:Z

    .line 2084
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->recreate()V

    .line 2085
    return-void
.end method

.method synthetic lambda$pickColor$91$com-mimax-ai-MainActivity([I[FLandroid/view/View;[ZLandroid/widget/EditText;)V
    .locals 3
    .param p1, "al"    # [I
    .param p2, "hsv"    # [F
    .param p3, "prev"    # Landroid/view/View;
    .param p4, "lock"    # [Z
    .param p5, "hex"    # Landroid/widget/EditText;

    .line 1917
    const/4 v0, 0x0

    aget v1, p1, v0

    invoke-static {v1, p2}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v1

    .line 1918
    .local v1, "c":I
    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->swatch(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1919
    aget-boolean v2, p4, v0

    if-nez v2, :cond_0

    const/4 v2, 0x1

    aput-boolean v2, p4, v0

    invoke-static {v1}, Lcom/mimax/ai/MainActivity;->hexOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p5, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    aput-boolean v0, p4, v0

    .line 1920
    :cond_0
    return-void
.end method

.method synthetic lambda$pickColor$92$com-mimax-ai-MainActivity([Z[F[I[Landroid/widget/SeekBar;Landroid/view/View;Ljava/lang/String;)V
    .locals 8
    .param p1, "lock"    # [Z
    .param p2, "hsv"    # [F
    .param p3, "al"    # [I
    .param p4, "bars"    # [Landroid/widget/SeekBar;
    .param p5, "prev"    # Landroid/view/View;
    .param p6, "s"    # Ljava/lang/String;

    .line 1944
    const/4 v0, 0x0

    aget-boolean v1, p1, v0

    if-eqz v1, :cond_0

    return-void

    .line 1945
    :cond_0
    invoke-virtual {p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1946
    .local v1, "t":Ljava/lang/String;
    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 1948
    :cond_1
    const/16 v2, 0x10

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    .line 1949
    .local v4, "v":J
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v6, 0x6

    if-gt v2, v6, :cond_2

    const/high16 v2, -0x1000000

    long-to-int v7, v4

    or-int/2addr v2, v7

    goto :goto_0

    :cond_2
    long-to-int v2, v4

    .line 1950
    .local v2, "c":I
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-eq v7, v6, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x8

    if-eq v6, v7, :cond_3

    return-void

    .line 1951
    :cond_3
    invoke-static {v2, p2}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 1952
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v6

    aput v6, p3, v0

    .line 1953
    aput-boolean v3, p1, v0

    .line 1954
    aget-object v6, p4, v0

    aget v7, p2, v0

    float-to-int v7, v7

    invoke-virtual {v6, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    aget-object v6, p4, v3

    aget v3, p2, v3

    const/high16 v7, 0x42c80000    # 100.0f

    mul-float/2addr v3, v7

    float-to-int v3, v3

    invoke-virtual {v6, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v3, 0x2

    aget-object v6, p4, v3

    aget v3, p2, v3

    mul-float/2addr v3, v7

    float-to-int v3, v3

    invoke-virtual {v6, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v3, 0x3

    aget-object v3, p4, v3

    aget v6, p3, v0

    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1955
    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->swatch(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p5, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1956
    aput-boolean v0, p1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v2    # "c":I
    .end local v4    # "v":J
    goto :goto_1

    .line 1957
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 1958
    return-void
.end method

.method synthetic lambda$pickFontFile$89$com-mimax-ai-MainActivity(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 1864
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->useFont(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$pickFontFile$90$com-mimax-ai-MainActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "found"    # Ljava/util/List;
    .param p2, "d"    # Landroid/content/DialogInterface;
    .param p3, "w"    # I

    .line 1867
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->useFont(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$runBg$3$com-mimax-ai-MainActivity(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "dlg"    # Landroid/app/AlertDialog;
    .param p2, "fe"    # Ljava/lang/String;
    .param p3, "ok"    # Ljava/lang/Runnable;

    .line 508
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 509
    :goto_0
    if-eqz p2, :cond_0

    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    if-eqz p3, :cond_1

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 510
    :cond_1
    :goto_1
    return-void
.end method

.method synthetic lambda$runBg$4$com-mimax-ai-MainActivity(Lcom/mimax/ai/MainActivity$Job;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 4
    .param p1, "job"    # Lcom/mimax/ai/MainActivity$Job;
    .param p2, "dlg"    # Landroid/app/AlertDialog;
    .param p3, "ok"    # Ljava/lang/Runnable;

    .line 502
    const/4 v0, 0x0

    .line 503
    .local v0, "err":Ljava/lang/String;
    :try_start_0
    invoke-interface {p1}, Lcom/mimax/ai/MainActivity$Job;->run()V
    :try_end_0
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 505
    :goto_0
    goto :goto_2

    :catchall_0
    move-exception v1

    .local v1, "e":Ljava/lang/Throwable;
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_1
    move-object v0, v2

    goto :goto_2

    .line 504
    .end local v1    # "e":Ljava/lang/Throwable;
    :catch_0
    move-exception v1

    .local v1, "e":Lcom/mimax/ai/engine/Io$CancelledException;
    const-string v0, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0639\u0645\u0644\u064a\u0629"

    .end local v1    # "e":Lcom/mimax/ai/engine/Io$CancelledException;
    goto :goto_0

    .line 506
    :goto_2
    move-object v1, v0

    .line 507
    .local v1, "fe":Ljava/lang/String;
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda54;

    invoke-direct {v3, p0, p2, v1, p3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda54;-><init>(Lcom/mimax/ai/MainActivity;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 511
    return-void
.end method

.method synthetic lambda$runBgP$7$com-mimax-ai-MainActivity([JLandroid/widget/TextView;Ljava/lang/String;JJ)V
    .locals 7
    .param p1, "last"    # [J
    .param p2, "t"    # Landroid/widget/TextView;
    .param p3, "msg"    # Ljava/lang/String;
    .param p4, "d"    # J
    .param p6, "tot"    # J

    .line 534
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 535
    .local v0, "now":J
    const/4 v2, 0x0

    aget-wide v3, p1, v2

    sub-long v3, v0, v3

    const-wide/16 v5, 0x12c

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    return-void

    .line 536
    :cond_0
    aput-wide v0, p1, v2

    .line 537
    const-wide/16 v2, 0x0

    cmp-long v2, p6, v2

    if-lez v2, :cond_1

    const-wide/16 v2, 0x64

    mul-long v4, p4, v2

    div-long/2addr v4, p6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    .line 538
    .local v2, "pct":I
    :goto_0
    iget-object v3, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v4, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda58;

    invoke-direct {v4, p2, v2, p3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda58;-><init>(Landroid/widget/TextView;ILjava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 539
    return-void
.end method

.method synthetic lambda$runBgP$8$com-mimax-ai-MainActivity(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "dlg"    # Landroid/app/AlertDialog;
    .param p2, "fe"    # Ljava/lang/String;
    .param p3, "ok"    # Ljava/lang/Runnable;

    .line 544
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 545
    :goto_0
    if-eqz p2, :cond_0

    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    if-eqz p3, :cond_1

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 546
    :cond_1
    :goto_1
    return-void
.end method

.method synthetic lambda$runBgP$9$com-mimax-ai-MainActivity(Lcom/mimax/ai/MainActivity$PJob;[JLandroid/widget/TextView;Ljava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 4
    .param p1, "job"    # Lcom/mimax/ai/MainActivity$PJob;
    .param p2, "last"    # [J
    .param p3, "t"    # Landroid/widget/TextView;
    .param p4, "msg"    # Ljava/lang/String;
    .param p5, "dlg"    # Landroid/app/AlertDialog;
    .param p6, "ok"    # Ljava/lang/Runnable;

    .line 531
    const/4 v0, 0x0

    .line 533
    .local v0, "err":Ljava/lang/String;
    :try_start_0
    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;

    invoke-direct {v1, p0, p2, p3, p4}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda71;-><init>(Lcom/mimax/ai/MainActivity;[JLandroid/widget/TextView;Ljava/lang/String;)V

    invoke-interface {p1, v1}, Lcom/mimax/ai/MainActivity$PJob;->run(Lcom/mimax/ai/engine/Io$Progress;)V
    :try_end_0
    .catch Lcom/mimax/ai/engine/Io$CancelledException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 541
    :catchall_0
    move-exception v1

    .local v1, "e":Ljava/lang/Throwable;
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_0
    move-object v0, v2

    goto :goto_2

    .line 540
    .end local v1    # "e":Ljava/lang/Throwable;
    :catch_0
    move-exception v1

    .local v1, "e":Lcom/mimax/ai/engine/Io$CancelledException;
    const-string v0, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0639\u0645\u0644\u064a\u0629 (\u0644\u0645 \u064a\u064f\u062a\u0631\u0643 \u0623\u064a \u0646\u0627\u062a\u062c \u0646\u0627\u0642\u0635)"

    .line 541
    .end local v1    # "e":Lcom/mimax/ai/engine/Io$CancelledException;
    :goto_1
    nop

    .line 542
    :goto_2
    move-object v1, v0

    .line 543
    .local v1, "fe":Ljava/lang/String;
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda73;

    invoke-direct {v3, p0, p5, v1, p6}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda73;-><init>(Lcom/mimax/ai/MainActivity;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 547
    return-void
.end method

.method synthetic lambda$scrollEnd$21$com-mimax-ai-MainActivity()V
    .locals 2

    .line 949
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->msgScroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$selNav$12$com-mimax-ai-MainActivity(I)V
    .locals 1
    .param p1, "idx"    # I

    .line 643
    iget-boolean v0, p0, Lcom/mimax/ai/MainActivity;->lensReady:Z

    invoke-virtual {p0, p1, v0}, Lcom/mimax/ai/MainActivity;->lensTo(IZ)V

    return-void
.end method

.method synthetic lambda$send$29$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Msg;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 1
    .param p1, "am"    # Lcom/mimax/ai/Store$Msg;
    .param p2, "full"    # Ljava/lang/String;
    .param p3, "tvv"    # Landroid/widget/TextView;

    .line 1234
    iput-object p2, p1, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    iget v0, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    invoke-static {p2, v0}, Lcom/mimax/ai/Md;->render(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->scrollEnd()V

    return-void
.end method

.method synthetic lambda$send$30$com-mimax-ai-MainActivity(Lcom/mimax/ai/Store$Msg;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2
    .param p1, "am"    # Lcom/mimax/ai/Store$Msg;
    .param p2, "tvv"    # Landroid/widget/TextView;
    .param p3, "full"    # Ljava/lang/String;

    .line 1234
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda56;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Msg;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$send$31$com-mimax-ai-MainActivity(Ljava/lang/String;Lcom/mimax/ai/Store$Msg;Ljava/lang/String;[ZZLcom/mimax/ai/Store$Msg;)V
    .locals 4
    .param p1, "fe"    # Ljava/lang/String;
    .param p2, "am"    # Lcom/mimax/ai/Store$Msg;
    .param p3, "fr"    # Ljava/lang/String;
    .param p4, "cn"    # [Z
    .param p5, "regen"    # Z
    .param p6, "um"    # Lcom/mimax/ai/Store$Msg;

    .line 1242
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p2, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p2, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u26a0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    goto :goto_2

    .line 1243
    :cond_1
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    aget-boolean v1, p4, v0

    if-eqz v1, :cond_2

    const-string v1, "(\u062a\u0645 \u0627\u0644\u0625\u064a\u0642\u0627\u0641)"

    goto :goto_1

    :cond_2
    const-string v1, "(\u0644\u0627 \u064a\u0648\u062c\u062f \u0631\u062f)"

    goto :goto_1

    :cond_3
    move-object v1, p3

    :goto_1
    iput-object v1, p2, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    .line 1244
    :goto_2
    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity;->busy:Z

    .line 1245
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/mimax/ai/Store;->saveChats(Ljava/util/List;)V

    .line 1246
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    const-string v1, "chat"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showChat()V

    .line 1247
    :cond_4
    if-nez p1, :cond_5

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    if-nez p5, :cond_5

    iget-object v0, p6, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    iget-object v1, p2, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/MainActivity;->extractMem(Ljava/lang/String;Ljava/lang/String;)V

    .line 1248
    :cond_5
    return-void
.end method

.method synthetic lambda$send$32$com-mimax-ai-MainActivity(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Store$Msg;Landroid/widget/TextView;[ZZLcom/mimax/ai/Store$Msg;)V
    .locals 18
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "model"    # Ljava/lang/String;
    .param p3, "fm"    # Lorg/json/JSONArray;
    .param p4, "temp"    # D
    .param p6, "stream"    # Z
    .param p7, "am"    # Lcom/mimax/ai/Store$Msg;
    .param p8, "tvv"    # Landroid/widget/TextView;
    .param p9, "cn"    # [Z
    .param p10, "regen"    # Z
    .param p11, "um"    # Lcom/mimax/ai/Store$Msg;

    .line 1230
    move-object/from16 v9, p0

    const-string v1, ""

    .line 1231
    .local v1, "res":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1233
    .local v2, "err":Ljava/lang/String;
    :try_start_0
    invoke-static/range {p2 .. p2}, Lcom/mimax/ai/Models;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/mimax/ai/FreeLlmRouter;->resolve(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11

    new-instance v0, Lcom/mimax/ai/MainActivity$ExternalSyntheticLambda90;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v8, p7

    move-object/from16 v7, p8

    :try_start_1
    invoke-direct {v0, v9, v8, v7}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda90;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Store$Msg;Landroid/widget/TextView;)V

    move-object/from16 v10, p1

    move-object/from16 v12, p3

    move-wide/from16 v13, p4

    move/from16 v15, p6

    move-object/from16 v16, v0

    move-object/from16 v17, p9

    invoke-static/range {v10 .. v17}, Lcom/mimax/ai/FreeLlmRouter;->chat(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Api$Delta;[Z)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v1, v0

    .line 1239
    move-object v10, v2

    goto :goto_1

    .line 1235
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object/from16 v8, p7

    move-object/from16 v7, p8

    .line 1236
    .local v0, "e":Ljava/lang/Exception;
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 1237
    if-nez v2, :cond_0

    const-string v2, "\u062e\u0637\u0623 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    .line 1238
    :cond_0
    const-string v3, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "autoModel"

    const-string v4, ""

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1240
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    move-object v0, v1

    move-object v10, v2

    .end local v1    # "res":Ljava/lang/String;
    .end local v2    # "err":Ljava/lang/String;
    .local v0, "res":Ljava/lang/String;
    .local v10, "err":Ljava/lang/String;
    :goto_1
    move-object v5, v0

    .local v5, "fr":Ljava/lang/String;
    move-object v3, v10

    .line 1241
    .local v3, "fe":Ljava/lang/String;
    iget-object v11, v9, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v12, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;

    move-object v1, v12

    move-object/from16 v2, p0

    move-object/from16 v4, p7

    move-object/from16 v6, p9

    move/from16 v7, p10

    move-object/from16 v8, p11

    invoke-direct/range {v1 .. v8}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda91;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Lcom/mimax/ai/Store$Msg;Ljava/lang/String;[ZZLcom/mimax/ai/Store$Msg;)V

    invoke-virtual {v11, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1249
    return-void
.end method

.method synthetic lambda$showChat$17$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 889
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    iget-boolean v0, v0, Lcom/mimax/ai/MainActivity$Rec;->on:Z

    if-eqz v0, :cond_0

    return-void

    .line 890
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->attImg:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->attThumb:Landroid/graphics/Bitmap;

    .line 891
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->updateAtt()V

    .line 892
    return-void
.end method

.method synthetic lambda$showChat$18$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 905
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->pickImage()V

    return-void
.end method

.method synthetic lambda$showChat$19$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 910
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->toggleMic()V

    return-void
.end method

.method synthetic lambda$showChat$20$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 939
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->send(Z)V

    return-void
.end method

.method synthetic lambda$showDl$41$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;Lcom/mimax/ai/Api$Video;)V
    .locals 0
    .param p1, "res"    # Landroid/widget/LinearLayout;
    .param p2, "vd"    # Lcom/mimax/ai/Api$Video;

    .line 1534
    invoke-virtual {p0, p1, p2}, Lcom/mimax/ai/MainActivity;->showVideo(Landroid/widget/LinearLayout;Lcom/mimax/ai/Api$Video;)V

    return-void
.end method

.method synthetic lambda$showDl$42$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 1
    .param p1, "res"    # Landroid/widget/LinearLayout;
    .param p2, "m"    # Ljava/lang/String;

    .line 1537
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->box(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showDl$43$com-mimax-ai-MainActivity(Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 4
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "res"    # Landroid/widget/LinearLayout;

    .line 1533
    const-string v0, ""

    :try_start_0
    const-string v1, "dlApi"

    invoke-static {v1, v0}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dlKey"

    invoke-static {v2, v0}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/mimax/ai/Api;->resolve(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/mimax/ai/Api$Video;

    move-result-object v0

    .line 1534
    .local v0, "vd":Lcom/mimax/ai/Api$Video;
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;

    invoke-direct {v2, p0, p2, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda92;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;Lcom/mimax/ai/Api$Video;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1538
    nop

    .end local v0    # "vd":Lcom/mimax/ai/Api$Video;
    goto :goto_1

    .line 1535
    :catch_0
    move-exception v0

    .line 1536
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, "\u0641\u0634\u0644 \u0627\u0644\u062c\u0644\u0628"

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 1537
    .local v1, "m":Ljava/lang/String;
    :goto_0
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda93;

    invoke-direct {v3, p0, p2, v1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda93;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1539
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "m":Ljava/lang/String;
    :goto_1
    return-void
.end method

.method synthetic lambda$showDl$44$com-mimax-ai-MainActivity(Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 3
    .param p1, "u"    # Landroid/widget/EditText;
    .param p2, "res"    # Landroid/widget/LinearLayout;
    .param p3, "v"    # Landroid/view/View;

    .line 1527
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1528
    .local v0, "url":Ljava/lang/String;
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "\u0627\u0644\u0635\u0642 \u0631\u0627\u0628\u0637\u0627\u064b \u0635\u062d\u064a\u062d\u0627\u064b"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 1529
    :cond_0
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1530
    const-string v1, "\u062c\u0627\u0631\u064d \u0627\u0644\u062c\u0644\u0628\u2026"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1531
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda82;

    invoke-direct {v2, p0, v0, p2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda82;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1539
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1540
    return-void
.end method

.method synthetic lambda$showHist$36$com-mimax-ai-MainActivity(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0
    .param p1, "list"    # Landroid/widget/LinearLayout;
    .param p2, "q"    # Ljava/lang/String;

    .line 1466
    invoke-virtual {p0, p1, p2}, Lcom/mimax/ai/MainActivity;->drawHist(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$49$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1607
    const-string v0, "profile"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$50$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1608
    const-string v0, "ai"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$51$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1609
    const-string v0, "models"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$52$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1610
    const-string v0, "prompt"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$53$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1611
    const-string v0, "mem"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$54$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1612
    const-string v0, "dl"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$55$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1613
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/BrowserActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$56$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 1614
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/BrowserActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .local v0, "bi":Landroid/content/Intent;
    const-string v1, "manage_shortcuts"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$57$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1615
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/TerminalActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$58$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1616
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/AgentActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$59$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1617
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionManagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$60$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1618
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ExtensionActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$61$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1619
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/CapabilityActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$62$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1620
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/DeveloperStudioActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$63$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1621
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/ThemeStudioActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$64$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1622
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/RemotePcActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$65$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 1623
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimax/ai/BackupActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showSettings$66$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1624
    const-string v0, "look"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$67$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1625
    const-string v0, "dev"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$68$com-mimax-ai-MainActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1626
    const-string v0, "devopts"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showVideo$46$com-mimax-ai-MainActivity(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 4
    .param p1, "cu"    # Ljava/lang/String;
    .param p2, "iv"    # Landroid/widget/ImageView;

    .line 1556
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    .line 1557
    .local v0, "in":Ljava/io/InputStream;
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1558
    .local v1, "b":Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1559
    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda115;

    invoke-direct {v3, p2, v1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda115;-><init>(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1560
    .end local v0    # "in":Ljava/io/InputStream;
    .end local v1    # "b":Landroid/graphics/Bitmap;
    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    .line 1561
    return-void
.end method

.method synthetic lambda$showVideo$47$com-mimax-ai-MainActivity(Lcom/mimax/ai/Api$Item;Landroid/view/View;)V
    .locals 0
    .param p1, "it"    # Lcom/mimax/ai/Api$Item;
    .param p2, "v"    # Landroid/view/View;

    .line 1568
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->download(Lcom/mimax/ai/Api$Item;)V

    return-void
.end method

.method synthetic lambda$showVideo$48$com-mimax-ai-MainActivity(Lcom/mimax/ai/Api$Item;Landroid/view/View;)V
    .locals 3
    .param p1, "it"    # Lcom/mimax/ai/Api$Item;
    .param p2, "v"    # Landroid/view/View;

    .line 1570
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p1, Lcom/mimax/ai/Api$Item;->url:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1571
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0631\u0627\u0628\u0637"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1572
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$speak$25$com-mimax-ai-MainActivity(I)V
    .locals 5
    .param p1, "st"    # I

    .line 1046
    if-nez p1, :cond_0

    .line 1047
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    new-instance v1, Ljava/util/Locale;

    const-string v2, "ar"

    invoke-direct {v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 1048
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->pendingSpeak:Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "mm"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    goto :goto_0

    .line 1049
    :cond_0
    const-string v0, "\u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d \u0639\u0644\u0649 \u0647\u0630\u0627 \u0627\u0644\u062c\u0647\u0627\u0632"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1050
    :goto_0
    return-void
.end method

.method lensDrag(F)V
    .locals 8
    .param p1, "x"    # F

    .line 682
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/widget/Button;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 683
    :cond_0
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .local v0, "minL":F
    const v2, -0x800001

    .line 684
    .local v2, "maxL":F
    iget-object v3, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    array-length v4, v3

    :goto_0
    if-ge v1, v4, :cond_1

    aget-object v5, v3, v1

    .line 685
    .local v5, "b":Landroid/widget/Button;
    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v6

    invoke-virtual {v5}, Landroid/widget/Button;->getLeft()I

    move-result v7

    add-int/2addr v6, v7

    const/4 v7, 0x3

    invoke-virtual {p0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    add-int/2addr v6, v7

    int-to-float v6, v6

    .line 686
    .local v6, "l":F
    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 684
    .end local v5    # "b":Landroid/widget/Button;
    .end local v6    # "l":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 688
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    iget-object v3, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, p1, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setTranslationX(F)V

    .line 689
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->nearestTab(F)I

    move-result v1

    .line 690
    .local v1, "n":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    array-length v4, v4

    if-ge v3, v4, :cond_3

    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aget-object v4, v4, v3

    if-ne v3, v1, :cond_2

    iget v5, p0, Lcom/mimax/ai/MainActivity;->AC:I

    goto :goto_2

    :cond_2
    iget v5, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    :goto_2
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setTextColor(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 691
    .end local v3    # "i":I
    :cond_3
    return-void

    .line 682
    .end local v0    # "minL":F
    .end local v1    # "n":I
    .end local v2    # "maxL":F
    :cond_4
    :goto_3
    return-void
.end method

.method lensGrab()V
    .locals 3

    .line 676
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 677
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 678
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f970a3d    # 1.18f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f8f5c29    # 1.12f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 679
    return-void
.end method

.method lensRelease(F)V
    .locals 3
    .param p1, "x"    # F

    .line 694
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->nearestTab(F)I

    move-result v0

    .line 695
    .local v0, "n":I
    iget v1, p0, Lcom/mimax/ai/MainActivity;->curNav:I

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->goTab(I)V

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/mimax/ai/MainActivity;->curNav:I

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lcom/mimax/ai/MainActivity;->lensTo(IZ)V

    .line 696
    :goto_0
    return-void
.end method

.method lensTo(IZ)V
    .locals 8
    .param p1, "idx"    # I
    .param p2, "animate"    # Z

    .line 648
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Landroid/widget/Button;->getWidth()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 649
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aget-object v0, v0, p1

    .line 650
    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0}, Landroid/widget/Button;->getWidth()I

    move-result v1

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    sub-int/2addr v1, v2

    .local v1, "w":I
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    sub-int/2addr v2, v3

    .line 651
    .local v2, "h":I
    iget-object v3, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 652
    .local v3, "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget v4, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v4, v1, :cond_1

    iget v4, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-eq v4, v2, :cond_2

    :cond_1
    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 653
    :cond_2
    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v4

    invoke-virtual {v0}, Landroid/widget/Button;->getLeft()I

    move-result v5

    add-int/2addr v4, v5

    const/4 v5, 0x3

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    .line 654
    .local v4, "tx":F
    iget-object v5, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 655
    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz p2, :cond_3

    .line 656
    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    const-wide/16 v6, 0x154

    invoke-virtual {v5, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    new-instance v6, Landroid/view/animation/OvershootInterpolator;

    const v7, 0x3f933333    # 1.15f

    invoke-direct {v6, v7}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 657
    invoke-virtual {v5, v6}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 659
    :cond_3
    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v6, v4}, Landroid/view/View;->setTranslationX(F)V

    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v6, v5}, Landroid/view/View;->setScaleX(F)V

    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->lens:Landroid/view/View;

    invoke-virtual {v6, v5}, Landroid/view/View;->setScaleY(F)V

    .line 661
    :goto_0
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/mimax/ai/MainActivity;->lensReady:Z

    .line 662
    return-void

    .line 648
    .end local v0    # "b":Landroid/widget/Button;
    .end local v1    # "w":I
    .end local v2    # "h":I
    .end local v3    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    .end local v4    # "tx":F
    :cond_4
    :goto_1
    return-void
.end method

.method loadFont()V
    .locals 3

    .line 276
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->appFont:Landroid/graphics/Typeface;

    .line 277
    const-string v1, "fontFam"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 279
    .local v1, "f":Ljava/lang/String;
    :try_start_0
    const-string v2, "file:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v2

    iput-object v2, p0, Lcom/mimax/ai/MainActivity;->appFont:Landroid/graphics/Typeface;

    goto :goto_0

    .line 280
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    iput-object v2, p0, Lcom/mimax/ai/MainActivity;->appFont:Landroid/graphics/Typeface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 281
    :cond_1
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->appFont:Landroid/graphics/Typeface;

    .line 282
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method loadImage(Landroid/net/Uri;)[Ljava/lang/Object;
    .locals 14
    .param p1, "u"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1300
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1301
    .local v0, "o":Landroid/graphics/BitmapFactory$Options;
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1302
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 1303
    .local v2, "in":Ljava/io/InputStream;
    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1304
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 1305
    const/4 v4, 0x1

    .line 1306
    .local v4, "s":I
    :goto_0
    iget v5, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    div-int/2addr v5, v4

    const/16 v6, 0xa00

    if-le v5, v6, :cond_0

    mul-int/lit8 v4, v4, 0x2

    goto :goto_0

    .line 1307
    :cond_0
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1308
    .local v5, "o2":Landroid/graphics/BitmapFactory$Options;
    iput v4, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1309
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-virtual {v6, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    .line 1310
    invoke-static {v2, v3, v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1311
    .local v3, "b":Landroid/graphics/Bitmap;
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 1312
    if-eqz v3, :cond_5

    .line 1313
    const/4 v6, 0x0

    .line 1315
    .local v6, "rot":I
    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    invoke-virtual {v7, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v7

    move-object v2, v7

    .line 1316
    new-instance v7, Landroid/media/ExifInterface;

    invoke-direct {v7, v2}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    .line 1317
    .local v7, "ex":Landroid/media/ExifInterface;
    const-string v8, "Orientation"

    invoke-virtual {v7, v8, v1}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v1

    .line 1318
    .local v1, "ori":I
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1319
    const/4 v8, 0x6

    if-ne v1, v8, :cond_1

    const/16 v6, 0x5a

    goto :goto_1

    :cond_1
    const/4 v8, 0x3

    if-ne v1, v8, :cond_2

    const/16 v6, 0xb4

    goto :goto_1

    :cond_2
    const/16 v8, 0x8

    if-ne v1, v8, :cond_3

    const/16 v6, 0x10e

    goto :goto_1

    .line 1320
    .end local v1    # "ori":I
    .end local v7    # "ex":Landroid/media/ExifInterface;
    :catch_0
    move-exception v1

    :cond_3
    :goto_1
    move v1, v6

    .line 1321
    .end local v6    # "rot":I
    .local v1, "rot":I
    if-eqz v1, :cond_4

    .line 1322
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    move-object v13, v6

    .line 1323
    .local v13, "mx":Landroid/graphics/Matrix;
    int-to-float v6, v1

    invoke-virtual {v13, v6}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 1324
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    const/4 v12, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v3

    move-object v11, v13

    invoke-static/range {v6 .. v12}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1326
    .end local v13    # "mx":Landroid/graphics/Matrix;
    :cond_4
    const/16 v6, 0x500

    invoke-virtual {p0, v3, v6}, Lcom/mimax/ai/MainActivity;->scale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 1327
    .local v6, "big":Landroid/graphics/Bitmap;
    const/16 v7, 0xb4

    invoke-virtual {p0, v3, v7}, Lcom/mimax/ai/MainActivity;->scale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 1328
    .local v7, "th":Landroid/graphics/Bitmap;
    new-instance v8, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v8}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1329
    .local v8, "bo":Ljava/io/ByteArrayOutputStream;
    sget-object v9, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v10, 0x55

    invoke-virtual {v6, v9, v10, v8}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1330
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "data:image/jpeg;base64,"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    const/4 v11, 0x2

    invoke-static {v10, v11}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    filled-new-array {v9, v7}, [Ljava/lang/Object;

    move-result-object v9

    return-object v9

    .line 1312
    .end local v1    # "rot":I
    .end local v6    # "big":Landroid/graphics/Bitmap;
    .end local v7    # "th":Landroid/graphics/Bitmap;
    .end local v8    # "bo":Ljava/io/ByteArrayOutputStream;
    :cond_5
    new-instance v1, Ljava/lang/Exception;

    const-string v6, "bad image"

    invoke-direct {v1, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method modelCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 9
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "sub1"    # Ljava/lang/String;
    .param p3, "feats"    # Ljava/lang/String;
    .param p4, "selected"    # Z
    .param p5, "l"    # Landroid/view/View$OnClickListener;

    .line 1794
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1795
    .local v0, "c":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1796
    const/16 v2, 0xe

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1797
    if-eqz p4, :cond_0

    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF:I

    :goto_0
    const/16 v3, 0x12

    iget v4, p0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {p0, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1798
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p4, :cond_1

    const-string v3, "\u2713 "

    goto :goto_1

    :cond_1
    const-string v3, ""

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz p4, :cond_2

    iget v3, p0, Lcom/mimax/ai/MainActivity;->AC:I

    goto :goto_2

    :cond_2
    iget v3, p0, Lcom/mimax/ai/MainActivity;->TX:I

    :goto_2
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {p0, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v2

    .line 1799
    .local v2, "n":Landroid/widget/TextView;
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1800
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 1801
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1802
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const v4, 0x3f99999a    # 1.2f

    const/4 v5, 0x0

    if-nez v3, :cond_3

    .line 1803
    iget v3, p0, Lcom/mimax/ai/MainActivity;->AC:I

    const/high16 v6, 0x41480000    # 12.5f

    invoke-virtual {p0, p3, v3, v6}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v3

    .line 1804
    .local v3, "ft":Landroid/widget/TextView;
    const/4 v6, 0x4

    invoke-virtual {p0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x2

    invoke-virtual {p0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v3, v8, v6, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1805
    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1806
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1808
    .end local v3    # "ft":Landroid/widget/TextView;
    :cond_3
    iget v3, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, p2, v3, v6}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v3

    .line 1809
    .local v3, "d":Landroid/widget/TextView;
    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1810
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 1811
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1812
    invoke-virtual {v0, p5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1813
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1814
    .local v1, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1815
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1816
    return-object v0
.end method

.method msgMenu(Lcom/mimax/ai/Store$Msg;Z)V
    .locals 4
    .param p1, "m"    # Lcom/mimax/ai/Store$Msg;
    .param p2, "last"    # Z

    .line 1021
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1022
    .local v0, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "\u0646\u0633\u062e"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1023
    iget-object v1, p1, Lcom/mimax/ai/Store$Msg;->r:Ljava/lang/String;

    const-string v2, "assistant"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1024
    const-string v1, "\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1025
    if-eqz p2, :cond_0

    const-string v1, "\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u0631\u062f"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1027
    :cond_0
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 1028
    .local v1, "arr":[Ljava/lang/String;
    new-instance v2, Lcom/mimax/ai/MainActivity$GB;

    invoke-direct {v2, p0, p0}, Lcom/mimax/ai/MainActivity$GB;-><init>(Lcom/mimax/ai/MainActivity;Landroid/content/Context;)V

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0, v1, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/MainActivity;[Ljava/lang/String;Lcom/mimax/ai/Store$Msg;)V

    invoke-virtual {v2, v1, v3}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v2

    .line 1033
    invoke-virtual {v2}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 1034
    return-void
.end method

.method nearestTab(F)I
    .locals 6
    .param p1, "x"    # F

    .line 665
    const/4 v0, 0x0

    .line 666
    .local v0, "best":I
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 667
    .local v1, "bd":F
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 668
    iget-object v3, p0, Lcom/mimax/ai/MainActivity;->navRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v3

    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Landroid/widget/Button;->getLeft()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Landroid/widget/Button;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 669
    .local v3, "c":F
    sub-float v4, v3, p1

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 670
    .local v4, "d":F
    cmpg-float v5, v4, v1

    if-gez v5, :cond_0

    move v1, v4

    move v0, v2

    .line 667
    .end local v3    # "c":F
    .end local v4    # "d":F
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 672
    .end local v2    # "i":I
    :cond_1
    return v0
.end method

.method note(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5
    .param p1, "t"    # Ljava/lang/String;

    .line 390
    iget v0, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v0

    .line 391
    .local v0, "v":Landroid/widget/TextView;
    const/4 v1, 0x0

    const v2, 0x3fa66666    # 1.3f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 392
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 393
    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3
    .param p1, "rq"    # I
    .param p2, "rs"    # I
    .param p3, "d"    # Landroid/content/Intent;

    .line 1279
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1280
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1281
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 1282
    .local v0, "u":Landroid/net/Uri;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda40;-><init>(Lcom/mimax/ai/MainActivity;Landroid/net/Uri;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1289
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1291
    .end local v0    # "u":Landroid/net/Uri;
    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 854
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 855
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 856
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/MainActivity$Scr;

    iget-object v0, v0, Lcom/mimax/ai/MainActivity$Scr;->build:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 857
    return-void

    .line 859
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showSettings()V

    goto :goto_0

    .line 860
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    const-string v1, "chat"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showChat()V

    goto :goto_0

    .line 861
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 862
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "b"    # Landroid/os/Bundle;

    .line 175
    invoke-static {p0}, Lcom/mimax/ai/Store;->init(Landroid/content/Context;)V

    .line 176
    new-instance v0, Lcom/mimax/ai/ExtensionEngine;

    invoke-direct {v0, p0}, Lcom/mimax/ai/ExtensionEngine;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/mimax/ai/ExtensionEngine;->applyEnabledThemes()V

    .line 177
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    .line 178
    const-string v0, "ccOn"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    invoke-static {v0}, Lcom/mimax/ai/Theme;->custom(Lcom/mimax/ai/Theme;)Lcom/mimax/ai/Theme;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v0, v0, Lcom/mimax/ai/Theme;->dark:Z

    iput-boolean v0, p0, Lcom/mimax/ai/MainActivity;->dark:Z

    .line 180
    invoke-static {}, Lcom/mimax/ai/Store;->style()I

    move-result v0

    iput v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    .line 181
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->loadFont()V

    .line 182
    iget-boolean v0, p0, Lcom/mimax/ai/MainActivity;->dark:Z

    if-eqz v0, :cond_1

    const v0, 0x1030129

    goto :goto_0

    .line 183
    :cond_1
    const v0, 0x103012c

    .line 182
    :goto_0
    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->setTheme(I)V

    .line 184
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 185
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->colors()V

    .line 186
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->reload()V

    .line 187
    new-instance v0, Lcom/mimax/ai/MediaUi;

    invoke-direct {v0, p0}, Lcom/mimax/ai/MediaUi;-><init>(Lcom/mimax/ai/MainActivity;)V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->media:Lcom/mimax/ai/MediaUi;

    .line 188
    new-instance v0, Lcom/mimax/ai/FileScreen;

    invoke-direct {v0, p0}, Lcom/mimax/ai/FileScreen;-><init>(Lcom/mimax/ai/MainActivity;)V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->files:Lcom/mimax/ai/FileScreen;

    .line 189
    new-instance v0, Lcom/mimax/ai/ApkInstaller;

    invoke-direct {v0, p0}, Lcom/mimax/ai/ApkInstaller;-><init>(Lcom/mimax/ai/MainActivity;)V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->installer:Lcom/mimax/ai/ApkInstaller;

    .line 190
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->installer:Lcom/mimax/ai/ApkInstaller;

    invoke-virtual {v0}, Lcom/mimax/ai/ApkInstaller;->register()V

    .line 191
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->buildRoot()V

    .line 192
    sget-boolean v0, Lcom/mimax/ai/MainActivity;->toSettings:Z

    if-eqz v0, :cond_3

    .line 193
    sput-boolean v1, Lcom/mimax/ai/MainActivity;->toSettings:Z

    .line 194
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showSettings()V

    .line 195
    sget-boolean v0, Lcom/mimax/ai/MainActivity;->reopenLook:Z

    if-eqz v0, :cond_2

    sput-boolean v1, Lcom/mimax/ai/MainActivity;->reopenLook:Z

    const-string v0, "look"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    .line 196
    :cond_2
    sget-boolean v0, Lcom/mimax/ai/MainActivity;->reopenDev:Z

    if-eqz v0, :cond_4

    sput-boolean v1, Lcom/mimax/ai/MainActivity;->reopenDev:Z

    const-string v0, "devopts"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->openSub(Ljava/lang/String;)V

    goto :goto_1

    .line 197
    :cond_3
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showChat()V

    .line 198
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "ask_widget"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 199
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    if-eqz v0, :cond_5

    .line 200
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    const-string v1, "\u0627\u0643\u062a\u0628 \u0633\u0624\u0627\u0644\u0643 \u0644\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a..."

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 201
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 202
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda57;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda57;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-wide/16 v3, 0x15e

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 209
    :cond_5
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 211
    :cond_6
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 233
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 234
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    .line 235
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->media:Lcom/mimax/ai/MediaUi;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->media:Lcom/mimax/ai/MediaUi;

    invoke-virtual {v0}, Lcom/mimax/ai/MediaUi;->release()V

    .line 236
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->installer:Lcom/mimax/ai/ApkInstaller;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->installer:Lcom/mimax/ai/ApkInstaller;

    invoke-virtual {v0}, Lcom/mimax/ai/ApkInstaller;->unregister()V

    .line 237
    :cond_2
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    if-eqz v0, :cond_3

    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$Rec;->stop()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 238
    :cond_3
    :goto_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2
    .param p1, "rq"    # I
    .param p2, "p"    # [Ljava/lang/String;
    .param p3, "r"    # [I

    .line 1436
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 1437
    array-length v0, p3

    const/4 v1, 0x0

    if-lez v0, :cond_0

    aget v0, p3, v1

    if-nez v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    move v0, v1

    .line 1438
    .local v0, "ok":Z
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 1439
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->startRec()V

    goto :goto_0

    :cond_1
    const-string v1, "\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0633\u0645\u0627\u062d \u0628\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0627\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646"

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1441
    :cond_2
    :goto_0
    const/4 v1, 0x4

    if-ne p1, v1, :cond_3

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showFiles()V

    .line 1442
    :cond_3
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 581
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 582
    invoke-direct {p0}, Lcom/mimax/ai/MainActivity;->refreshHomeWidgets()V

    .line 583
    sget-boolean v0, Lcom/mimax/ai/MainActivity;->extensionThemeChanged:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sput-boolean v1, Lcom/mimax/ai/MainActivity;->extensionThemeChanged:Z

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->recreate()V

    return-void

    .line 584
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    const-string v2, "files"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->files:Lcom/mimax/ai/FileScreen;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->files:Lcom/mimax/ai/FileScreen;

    iget-boolean v0, v0, Lcom/mimax/ai/FileScreen;->pendingPermission:Z

    if-eqz v0, :cond_1

    .line 585
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->files:Lcom/mimax/ai/FileScreen;

    iput-boolean v1, v0, Lcom/mimax/ai/FileScreen;->pendingPermission:Z

    .line 586
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->showFiles()V

    .line 588
    :cond_1
    return-void
.end method

.method openScreen(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "build"    # Ljava/lang/Runnable;

    .line 118
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    new-instance v1, Lcom/mimax/ai/MainActivity$Scr;

    invoke-direct {v1, p1, p2}, Lcom/mimax/ai/MainActivity$Scr;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 119
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 120
    return-void
.end method

.method openSub(Ljava/lang/String;)V
    .locals 5
    .param p1, "s"    # Ljava/lang/String;

    .line 1631
    iput-object p1, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    .line 1632
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1633
    .local v0, "p":Landroid/widget/LinearLayout;
    const-string v1, ""

    .line 1634
    .local v1, "t":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    sparse-switch v2, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v2, "devopts"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x7

    goto :goto_1

    :sswitch_1
    const-string v2, "look"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x6

    goto :goto_1

    :sswitch_2
    const-string v2, "mem"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto :goto_1

    :sswitch_3
    const-string v2, "dl"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_1

    :sswitch_4
    const-string v2, "ai"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_1

    :sswitch_5
    const-string v2, "profile"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_1

    :sswitch_6
    const-string v2, "prompt"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_1

    :sswitch_7
    const-string v2, "models"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x5

    goto :goto_1

    :goto_0
    const/4 v2, -0x1

    :goto_1
    packed-switch v2, :pswitch_data_0

    .line 1643
    const-string v1, "\u0627\u0644\u0645\u0637\u0648\u0631 \u0648\u0627\u0644\u0634\u0643\u0627\u0648\u0649"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pDev(Landroid/widget/LinearLayout;)V

    goto :goto_2

    .line 1642
    :pswitch_0
    const-string v1, "\u062e\u064a\u0627\u0631\u0627\u062a \u0627\u0644\u0645\u0637\u0648\u0631"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pDevOpts(Landroid/widget/LinearLayout;)V

    goto :goto_2

    .line 1641
    :pswitch_1
    const-string v1, "\u0627\u0644\u0645\u0638\u0647\u0631"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pLook(Landroid/widget/LinearLayout;)V

    goto :goto_2

    .line 1640
    :pswitch_2
    const-string v1, "\u0627\u0644\u0646\u0645\u0627\u0630\u062c \u0627\u0644\u0645\u062c\u0627\u0646\u064a\u0629"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pModels(Landroid/widget/LinearLayout;)V

    goto :goto_2

    .line 1639
    :pswitch_3
    const-string v1, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pDl(Landroid/widget/LinearLayout;)V

    goto :goto_2

    .line 1638
    :pswitch_4
    const-string v1, "\u0627\u0644\u0630\u0627\u0643\u0631\u0629"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pMem(Landroid/widget/LinearLayout;)V

    goto :goto_2

    .line 1637
    :pswitch_5
    const-string v1, "\u0627\u0644\u0628\u0631\u0645\u0628\u062a"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pPrompt(Landroid/widget/LinearLayout;)V

    goto :goto_2

    .line 1636
    :pswitch_6
    const-string v1, "\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pAi(Landroid/widget/LinearLayout;)V

    goto :goto_2

    .line 1635
    :pswitch_7
    const-string v1, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062e\u0635\u064a"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->pProfile(Landroid/widget/LinearLayout;)V

    .line 1645
    :goto_2
    invoke-virtual {p0, v1, v3, v4}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 1646
    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 1647
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x3fb49596 -> :sswitch_7
        -0x3a66a69c -> :sswitch_6
        -0x12717657 -> :sswitch_5
        0xc28 -> :sswitch_4
        0xc88 -> :sswitch_3
        0x1a5d5 -> :sswitch_2
        0x32c69f -> :sswitch_1
        0x5cfb99b5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method pAi(Landroid/widget/LinearLayout;)V
    .locals 10
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 1666
    invoke-static {}, Lcom/mimax/ai/Store;->hasCustomKey()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1667
    const-string v0, "\u062a\u0633\u062a\u062e\u062f\u0645 \u0645\u0641\u062a\u0627\u062d\u0643 \u0627\u0644\u062e\u0627\u0635 \u062d\u0627\u0644\u064a\u0627\u064b. \u0627\u0645\u0633\u062d\u0647 \u0645\u0646 \u0627\u0644\u062e\u0627\u0646\u0629 \u0644\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0627\u0644\u0645\u062f\u0645\u062c."

    goto :goto_0

    .line 1668
    :cond_0
    const-string v0, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u064a\u0639\u0645\u0644 \u0645\u0628\u0627\u0634\u0631\u0629 \u0628\u0645\u0641\u062a\u0627\u062d \u0645\u062f\u0645\u062c \u0648\u0645\u0634\u0641\u0651\u0631 \u0628\u062f\u0627\u062e\u0644\u0647\u060c \u0641\u0644\u0627 \u062a\u062d\u062a\u0627\u062c \u0644\u0625\u062f\u062e\u0627\u0644 \u0634\u064a\u0621. \u064a\u0645\u0643\u0646\u0643 \u0627\u062e\u062a\u064a\u0627\u0631\u064a\u0627\u064b \u0625\u0636\u0627\u0641\u0629 \u0645\u0641\u062a\u0627\u062d\u0643 \u0627\u0644\u062e\u0627\u0635 \u0644\u064a\u064f\u0633\u062a\u062e\u062f\u0645 \u0628\u062f\u0644\u0627\u064b \u0645\u0646\u0647."

    .line 1666
    :goto_0
    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->box(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1669
    const-string v0, "key"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x1

    const-string v4, "\u0645\u0641\u062a\u0627\u062d\u0643 \u0627\u0644\u062e\u0627\u0635 (\u0627\u062e\u062a\u064a\u0627\u0631\u064a)"

    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;

    move-result-object v0

    .line 1670
    .local v0, "k":Landroid/widget/EditText;
    const-string v2, "OpenRouter key / FreeLLMAPI token"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1671
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda44;-><init>()V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1672
    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 1673
    .local v1, "res":Landroid/widget/TextView;
    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    iget v3, p0, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v4, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v4, p0, v1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda45;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/TextView;)V

    const-string v5, "\u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    invoke-virtual {p0, v5, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1682
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1683
    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\u0627\u062e\u062a\u064a\u0627\u0631 \u062a\u0644\u0642\u0627\u0626\u064a \u0645\u0646 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u0627\u0644\u0645\u062c\u0627\u0646\u064a\u0629"

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v2

    :goto_1
    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda46;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "MDL"

    const-string v5, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u062d\u0627\u0644\u064a"

    invoke-virtual {p0, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1684
    invoke-static {}, Lcom/mimax/ai/Store;->mediaModel()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    const-string v5, "\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0635\u0648\u0631 \u0648\u0627\u0644\u0635\u0648\u062a (\u0641\u0627\u0631\u063a = \u0646\u0641\u0633 \u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0646\u0635)"

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;

    move-result-object v2

    iput-object v2, p0, Lcom/mimax/ai/MainActivity;->fAudio:Landroid/widget/EditText;

    .line 1685
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->fAudio:Landroid/widget/EditText;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda47;-><init>()V

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1686
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0627\u0644\u0625\u0628\u062f\u0627\u0639 (\u0627\u0644\u062d\u0631\u0627\u0631\u0629): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/mimax/ai/Store;->temp()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {p0, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v2

    .line 1687
    .local v2, "tl":Landroid/widget/TextView;
    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x4

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v4, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1688
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1689
    new-instance v4, Landroid/widget/SeekBar;

    invoke-direct {v4, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1690
    .local v4, "sb":Landroid/widget/SeekBar;
    const/16 v5, 0xf

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1691
    invoke-static {}, Lcom/mimax/ai/Store;->temp()D

    move-result-wide v5

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1692
    invoke-virtual {v4}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iget v6, p0, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 1693
    invoke-virtual {v4}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iget v6, p0, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 1694
    new-instance v5, Lcom/mimax/ai/MainActivity$4;

    invoke-direct {v5, p0, v2}, Lcom/mimax/ai/MainActivity$4;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1702
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1703
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v6, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1704
    const-string v3, "\u0639\u0631\u0636 \u0627\u0644\u0631\u062f \u062a\u062f\u0631\u064a\u062c\u064a\u0627\u064b \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0643\u062a\u0627\u0628\u0629"

    const-string v5, "stream"

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v7

    invoke-virtual {p0, v3, v7, v5}, Lcom/mimax/ai/MainActivity;->toggle(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1705
    const-string v3, "\u062d\u0641\u0638 \u0627\u0644\u0645\u0639\u0644\u0648\u0645\u0627\u062a \u062a\u0644\u0642\u0627\u0626\u064a\u0627\u064b \u0641\u064a \u0627\u0644\u0630\u0627\u0643\u0631\u0629"

    const-string v5, "autoMem"

    invoke-static {v5, v6}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v7

    invoke-virtual {p0, v3, v7, v5}, Lcom/mimax/ai/MainActivity;->toggle(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1706
    const-string v3, "\u062a\u0630\u0643\u0651\u0631 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u0627\u0644\u0633\u0627\u0628\u0642\u0629"

    const-string v5, "recall"

    invoke-static {v5, v6}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v7

    invoke-virtual {p0, v3, v7, v5}, Lcom/mimax/ai/MainActivity;->toggle(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "\u0627\u0644\u062a\u0628\u062f\u064a\u0644 \u0627\u0644\u062a\u0644\u0642\u0627\u0626\u064a \u0628\u064a\u0646 \u0627\u0644\u0646\u0645\u0627\u0630\u062c (FreeLLMAPI)"
    const-string v1, "freellmapi"
    const/4 v2, 0x0
    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z
    move-result v2
    invoke-virtual {p0, v0, v2, v1}, Lcom/mimax/ai/MainActivity;->toggle(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "FreeLLMAPI Gateway URL (full /v1/chat/completions URL)"
    const-string v1, "freeApiUrl"
    const-string v2, ""
    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    move-object v4, p0
    move-object v5, p1
    move-object v6, v0
    move-object v7, v3
    const/4 v8, 0x0
    const/4 v9, 0x1
    invoke-virtual/range {v4 .. v9}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;
    move-result-object v0
    new-instance v1, Lcom/mimax/ai/MainActivity$FreeApiWatcher;
    const-string v2, "freeApiUrl"
    invoke-direct {v1, v2}, Lcom/mimax/ai/MainActivity$FreeApiWatcher;-><init>(Ljava/lang/String;)V
    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const-string v0, "FreeLLMAPI model (auto or auto:profile)"
    const-string v1, "freeApiModel"
    const-string v2, "auto"
    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    move-object v4, p0
    move-object v5, p1
    move-object v6, v0
    move-object v7, v3
    const/4 v8, 0x0
    const/4 v0, 0x1
    invoke-virtual/range {v4 .. v8}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;
    move-result-object v0
    new-instance v1, Lcom/mimax/ai/MainActivity$FreeApiWatcher;
    const-string v2, "freeApiModel"
    invoke-direct {v1, v2}, Lcom/mimax/ai/MainActivity$FreeApiWatcher;-><init>(Ljava/lang/String;)V
    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const-string v0, "\u0639\u0646\u062f \u062a\u0641\u0639\u064a\u0644 FreeLLMAPI: \u0623\u062f\u062e\u0644 \u0631\u0627\u0628\u0637 \u0627\u0644\u0628\u0648\u0627\u0628\u0629 \u0648\u0627\u0644\u0631\u0645\u0632 \u0627\u0644\u0645\u0648\u062d\u0651\u062f \u0641\u064a \u062e\u0627\u0646\u0629 \u0627\u0644\u0645\u0641\u062a\u0627\u062d. \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u064a\u0631\u0633\u0644 \u0633\u062c\u0644 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0629 \u0643\u0627\u0645\u0644\u0627\u064b\u060c \u0648\u0627\u0644\u0628\u0648\u0627\u0628\u0629 \u062a\u062a\u0648\u0644\u0649 \u0627\u0644\u062a\u0628\u062f\u064a\u0644 \u0648\u0627\u0644\u062d\u0635\u0635. \u064a\u062c\u0628 \u0623\u0646 \u062a\u0643\u0648\u0646 \u0627\u0644\u0628\u0648\u0627\u0628\u0629 \u0645\u0634\u063a\u0651\u0644\u0629 \u0645\u0633\u0628\u0642\u0627\u064b."
    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1707
    const-string v3, "\u062d\u0631\u0643\u0629 \u0627\u0644\u062e\u0644\u0641\u064a\u0629 (\u062a\u064f\u0637\u0628\u064e\u0651\u0642 \u0639\u0646\u062f \u0625\u0639\u0627\u062f\u0629 \u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642)"

    const-string v5, "motion"

    invoke-static {v5, v6}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {p0, v3, v6, v5}, Lcom/mimax/ai/MainActivity;->toggle(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1708
    const-string v3, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0646\u0645\u0648\u0630\u062c \u063a\u064a\u0631 \u0645\u062c\u0627\u0646\u064a \u064a\u0633\u062a\u0647\u0644\u0643 \u0645\u0646 \u0631\u0635\u064a\u062f \u0627\u0644\u0645\u0641\u062a\u0627\u062d. \u0627\u0644\u062d\u0641\u0638 \u0627\u0644\u062a\u0644\u0642\u0627\u0626\u064a \u0644\u0644\u0630\u0627\u0643\u0631\u0629 \u064a\u0631\u0633\u0644 \u0645\u0642\u0637\u0639\u0627\u064b \u0642\u0635\u064a\u0631\u0627\u064b \u0645\u0646 \u0643\u0644 \u062d\u0648\u0627\u0631 \u0625\u0644\u0649 \u0627\u0644\u0646\u0645\u0648\u0630\u062c."

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1709
    return-void
.end method

.method pDev(Landroid/widget/LinearLayout;)V
    .locals 9
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 2163
    iget v0, p0, Lcom/mimax/ai/MainActivity;->ON:I

    const/high16 v1, 0x42080000    # 34.0f

    const-string v2, "M"

    invoke-virtual {p0, v2, v0, v1}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v0

    .line 2164
    .local v0, "av":Landroid/widget/TextView;
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 2165
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2166
    iget v2, p0, Lcom/mimax/ai/MainActivity;->AC:I

    const/16 v3, 0x2a

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2167
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x54

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2168
    .local v2, "ap":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, 0x1

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2169
    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2170
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2171
    iget v3, p0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v5, 0x41a00000    # 20.0f

    const-string v6, "\u0645\u062d\u0645\u062f \u0627\u0644\u0633\u0639\u064a\u062f \u0639\u0644\u064a"

    invoke-virtual {p0, v6, v3, v5}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v3

    .line 2172
    .local v3, "n":Landroid/widget/TextView;
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 2173
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2174
    const/16 v5, 0xa

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x2

    invoke-virtual {p0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v4, v5, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2175
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2176
    const-string v4, "\u0645\u0637\u0648\u0651\u0631 Mi_Max Ai"

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 2177
    .local v4, "s":Landroid/widget/TextView;
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 2178
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2179
    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda87;

    invoke-direct {v5, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda87;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v6, "MAIL"

    const-string v7, "\u0644\u0644\u0634\u0643\u0627\u0648\u0649 \u0648\u0627\u0644\u0627\u0642\u062a\u0631\u0627\u062d\u0627\u062a"

    const-string v8, "mmgg3yn@gmail.com"

    invoke-virtual {p0, v6, v7, v8, v5}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2183
    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda88;

    invoke-direct {v5, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda88;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v6, "TT"

    const-string v7, "\u0642\u0646\u0627\u0629 \u062a\u064a\u0643 \u062a\u0648\u0643"

    const-string v8, "@xiaomi_12o"

    invoke-virtual {p0, v6, v7, v8, v5}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2187
    const-string v5, "\u0627\u0644\u0625\u0635\u062f\u0627\u0631 3.0.0"

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 2188
    .local v5, "ver":Landroid/widget/TextView;
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 2189
    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda89;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda89;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2198
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2199
    return-void
.end method

.method pDevOpts(Landroid/widget/LinearLayout;)V
    .locals 23
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 1998
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "\u062e\u064a\u0627\u0631\u0627\u062a \u0645\u062a\u0642\u062f\u0645\u0629 \u0644\u0644\u0645\u0637\u0648\u0631. \u0627\u0636\u063a\u0637 \u0639\u0644\u0649 \u0623\u064a \u0644\u0648\u0646 \u0644\u062a\u063a\u064a\u064a\u0631\u0647 \u062b\u0645 \u00ab\u062a\u0637\u0628\u064a\u0642 \u0648\u0625\u0639\u0627\u062f\u0629 \u062a\u062d\u0645\u064a\u0644\u00bb. \u0627\u0644\u0636\u063a\u0637 \u0627\u0644\u0645\u0637\u0648\u0651\u0644 \u0639\u0644\u0649 \u0644\u0648\u0646 \u0639\u0646\u0635\u0631 \u064a\u0639\u064a\u062f\u0647 \u0644\u0644\u0627\u0641\u062a\u0631\u0627\u0636\u064a."

    invoke-virtual {v0, v2}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1999
    const-string v2, "ccOn"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v2

    new-instance v4, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda96;

    invoke-direct {v4, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda96;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v5, "\u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0623\u0644\u0648\u0627\u0646 \u0627\u0644\u0645\u062e\u0635\u0635\u0629"

    invoke-virtual {v0, v5, v2, v4}, Lcom/mimax/ai/MainActivity;->toggleCb(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2000
    const-string v2, "\u0623\u0644\u0648\u0627\u0646 \u0627\u0644\u062b\u064a\u0645"

    invoke-virtual {v0, v2}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2001
    const/16 v2, 0xc

    new-array v4, v2, [Ljava/lang/String;

    const-string v5, "base"

    aput-object v5, v4, v3

    const-string v5, "surface"

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-string v5, "surface2"

    const/4 v7, 0x2

    aput-object v5, v4, v7

    const-string v5, "line"

    const/4 v8, 0x3

    aput-object v5, v4, v8

    const-string v5, "tx"

    const/4 v9, 0x4

    aput-object v5, v4, v9

    const-string v5, "mut"

    const/4 v10, 0x5

    aput-object v5, v4, v10

    const-string v5, "ac"

    const/4 v11, 0x6

    aput-object v5, v4, v11

    const-string v5, "er"

    const/4 v12, 0x7

    aput-object v5, v4, v12

    const-string v5, "b0"

    const/16 v13, 0x8

    aput-object v5, v4, v13

    const-string v5, "b1"

    const/16 v14, 0x9

    aput-object v5, v4, v14

    const-string v5, "b2"

    const/16 v15, 0xa

    aput-object v5, v4, v15

    const-string v5, "b3"

    const/16 v16, 0xb

    aput-object v5, v4, v16

    .line 2002
    .local v4, "keys":[Ljava/lang/String;
    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "\u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    aput-object v5, v2, v3

    const-string v5, "\u0627\u0644\u0633\u0637\u062d (\u0627\u0644\u0628\u0637\u0627\u0642\u0627\u062a)"

    aput-object v5, v2, v6

    const-string v5, "\u0627\u0644\u0633\u0637\u062d \u0627\u0644\u0642\u0648\u064a (\u0627\u0644\u0623\u0634\u0631\u0637\u0629 \u0648\u0627\u0644\u0646\u0648\u0627\u0641\u0630)"

    aput-object v5, v2, v7

    const-string v5, "\u0627\u0644\u062d\u062f\u0648\u062f \u0648\u0627\u0644\u062e\u0637\u0648\u0637"

    aput-object v5, v2, v8

    const-string v5, "\u0644\u0648\u0646 \u0627\u0644\u0646\u0635"

    aput-object v5, v2, v9

    const-string v5, "\u0627\u0644\u0646\u0635 \u0627\u0644\u062b\u0627\u0646\u0648\u064a"

    aput-object v5, v2, v10

    const-string v5, "\u0644\u0648\u0646 \u0627\u0644\u062a\u0645\u064a\u064a\u0632"

    aput-object v5, v2, v11

    const-string v5, "\u0644\u0648\u0646 \u0627\u0644\u062e\u0637\u0623"

    aput-object v5, v2, v12

    const-string v5, "\u0628\u0642\u0639\u0629 \u0627\u0644\u0636\u0648\u0621 1 (\u0632\u062c\u0627\u062c)"

    aput-object v5, v2, v13

    const-string v5, "\u0628\u0642\u0639\u0629 \u0627\u0644\u0636\u0648\u0621 2"

    aput-object v5, v2, v14

    const-string v5, "\u0628\u0642\u0639\u0629 \u0627\u0644\u0636\u0648\u0621 3"

    aput-object v5, v2, v15

    const-string v5, "\u0628\u0642\u0639\u0629 \u0627\u0644\u0636\u0648\u0621 4"

    aput-object v5, v2, v16

    .line 2004
    .local v2, "labels":[Ljava/lang/String;
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v11, v5, Lcom/mimax/ai/Theme;->base:I

    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v12, v5, Lcom/mimax/ai/Theme;->surface:I

    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v13, v5, Lcom/mimax/ai/Theme;->surface2:I

    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v14, v5, Lcom/mimax/ai/Theme;->line:I

    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v15, v5, Lcom/mimax/ai/Theme;->tx:I

    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v5, v5, Lcom/mimax/ai/Theme;->mut:I

    iget-object v9, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v9, v9, Lcom/mimax/ai/Theme;->ac:I

    iget-object v10, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget v10, v10, Lcom/mimax/ai/Theme;->er:I

    iget-object v8, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-object v8, v8, Lcom/mimax/ai/Theme;->blobs:[I

    aget v19, v8, v3

    iget-object v8, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-object v8, v8, Lcom/mimax/ai/Theme;->blobs:[I

    aget v20, v8, v6

    iget-object v8, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-object v8, v8, Lcom/mimax/ai/Theme;->blobs:[I

    aget v21, v8, v7

    iget-object v8, v0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-object v8, v8, Lcom/mimax/ai/Theme;->blobs:[I

    const/16 v16, 0x3

    aget v22, v8, v16

    move/from16 v16, v5

    move/from16 v17, v9

    move/from16 v18, v10

    filled-new-array/range {v11 .. v22}, [I

    move-result-object v5

    .line 2005
    .local v5, "cur":[I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    array-length v9, v4

    if-ge v8, v9, :cond_1

    aget-object v9, v4, v8

    aget-object v10, v2, v8

    sget-object v11, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    aget-object v12, v4, v8

    invoke-virtual {v11, v12}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    sget-object v11, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    aget-object v12, v4, v8

    invoke-virtual {v11, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_1

    :cond_0
    aget v11, v5, v8

    :goto_1
    invoke-virtual {v0, v9, v10, v11, v3}, Lcom/mimax/ai/MainActivity;->colorRow(Ljava/lang/String;Ljava/lang/String;IZ)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 2006
    .end local v8    # "i":I
    :cond_1
    const-string v8, "\u0623\u0644\u0648\u0627\u0646 \u0639\u0646\u0627\u0635\u0631 \u0645\u062d\u062f\u062f\u0629"

    invoke-virtual {v0, v8}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2007
    const/4 v8, 0x5

    new-array v9, v8, [Ljava/lang/String;

    const-string v8, "bubU"

    aput-object v8, v9, v3

    const-string v8, "bubA"

    aput-object v8, v9, v6

    const-string v8, "top"

    aput-object v8, v9, v7

    const-string v8, "nav"

    const/4 v10, 0x3

    aput-object v8, v9, v10

    const-string v8, "glass"

    const/4 v10, 0x4

    aput-object v8, v9, v10

    move-object v8, v9

    .line 2008
    .local v8, "k2":[Ljava/lang/String;
    const/4 v9, 0x5

    new-array v9, v9, [Ljava/lang/String;

    const-string v10, "\u0641\u0642\u0627\u0639\u0629 \u0631\u0633\u0627\u0626\u0644\u064a"

    aput-object v10, v9, v3

    const-string v10, "\u0641\u0642\u0627\u0639\u0629 \u0631\u062f\u0648\u062f \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    aput-object v10, v9, v6

    const-string v10, "\u0627\u0644\u0634\u0631\u064a\u0637 \u0627\u0644\u0639\u0644\u0648\u064a"

    aput-object v10, v9, v7

    const-string v7, "\u0627\u0644\u0634\u0631\u064a\u0637 \u0627\u0644\u0633\u0641\u0644\u064a"

    const/4 v10, 0x3

    aput-object v7, v9, v10

    const-string v7, "\u0644\u0648\u0646 \u0627\u0644\u0632\u062c\u0627\u062c (\u0644\u0644\u0646\u0645\u0637 \u0627\u0644\u0632\u062c\u0627\u062c\u064a)"

    const/4 v10, 0x4

    aput-object v7, v9, v10

    move-object v7, v9

    .line 2009
    .local v7, "l2":[Ljava/lang/String;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    array-length v10, v8

    if-ge v9, v10, :cond_3

    aget-object v10, v8, v9

    aget-object v11, v7, v9

    sget-object v12, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    aget-object v13, v8, v9

    invoke-virtual {v12, v13}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    sget-object v12, Lcom/mimax/ai/MainActivity;->pend:Ljava/util/LinkedHashMap;

    aget-object v13, v8, v9

    invoke-virtual {v12, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_3

    :cond_2
    aget-object v12, v8, v9

    invoke-static {v12, v3}, Lcom/mimax/ai/Store;->cc(Ljava/lang/String;I)I

    move-result v12

    :goto_3
    invoke-virtual {v0, v10, v11, v12, v6}, Lcom/mimax/ai/MainActivity;->colorRow(Ljava/lang/String;Ljava/lang/String;IZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 2010
    .end local v9    # "i":I
    :cond_3
    iget v3, v0, Lcom/mimax/ai/MainActivity;->AC:I

    iget v6, v0, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v9, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda97;

    invoke-direct {v9, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda97;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v10, "\u062a\u0637\u0628\u064a\u0642 \u0648\u0625\u0639\u0627\u062f\u0629 \u062a\u062d\u0645\u064a\u0644"

    invoke-virtual {v0, v10, v3, v6, v9}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2016
    iget v3, v0, Lcom/mimax/ai/MainActivity;->SF2:I

    iget v6, v0, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v9, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda98;

    invoke-direct {v9, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda98;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v10, "\u0625\u0639\u0627\u062f\u0629 \u0636\u0628\u0637 \u0643\u0644 \u0627\u0644\u0623\u0644\u0648\u0627\u0646"

    invoke-virtual {v0, v10, v3, v6, v9}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2017
    return-void
.end method

.method pDl(Landroid/widget/LinearLayout;)V
    .locals 9
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 2154
    const-string v0, "\u062a\u064a\u0643 \u062a\u0648\u0643 \u064a\u0639\u0645\u0644 \u0645\u0628\u0627\u0634\u0631\u0629. \u064a\u0648\u062a\u064a\u0648\u0628 \u0648\u0645\u0648\u0627\u0642\u0639 \u0623\u062e\u0631\u0649 \u062a\u062d\u062a\u0627\u062c \u062e\u0627\u062f\u0645 \u062a\u0646\u0632\u064a\u0644 \u062e\u0627\u0631\u062c\u064a\u0627\u064b (\u0645\u062a\u0648\u0627\u0641\u0642 \u0645\u0639 Cobalt API) \u0644\u0623\u0646 \u0627\u0644\u0647\u0627\u062a\u0641 \u0648\u062d\u062f\u0647 \u0644\u0627 \u064a\u0633\u062a\u0637\u064a\u0639 \u062a\u0646\u0632\u064a\u0644\u0647\u0627."

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->box(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2155
    const-string v0, "dlApi"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    const-string v4, "\u0631\u0627\u0628\u0637 \u062e\u0627\u062f\u0645 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 (\u0627\u062e\u062a\u064a\u0627\u0631\u064a)"

    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;

    move-result-object v0

    .line 2156
    .local v0, "a":Landroid/widget/EditText;
    const-string v2, "https://your-server.example/"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2157
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda32;-><init>()V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2158
    const-string v2, "dlKey"

    invoke-static {v2, v1}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x1

    const-string v5, "\u0645\u0641\u062a\u0627\u062d \u0627\u0644\u062e\u0627\u062f\u0645 (\u0625\u0646 \u0648\u064f\u062c\u062f)"

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;

    move-result-object v1

    .line 2159
    .local v1, "k":Landroid/widget/EditText;
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda33;-><init>()V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2160
    return-void
.end method

.method pFont(Landroid/widget/LinearLayout;)V
    .locals 8
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 1824
    const-string v0, "\u0627\u0644\u062e\u0637"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1825
    const-string v0, "fontFam"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1826
    .local v0, "cur":Ljava/lang/String;
    const-string v1, "file:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u062e\u0637 \u0645\u062e\u0635\u0635 \u0645\u0646 \u0645\u0644\u0641"

    goto :goto_0

    :cond_0
    const-string v1, "\u0627\u0644\u0627\u0641\u062a\u0631\u0627\u0636\u064a"

    .line 1827
    .local v1, "curName":Ljava/lang/String;
    :goto_0
    sget-object v2, Lcom/mimax/ai/MainActivity;->FONTS:[[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    if-ge v5, v3, :cond_2

    aget-object v6, v2, v5

    .local v6, "f":[Ljava/lang/String;
    const/4 v7, 0x1

    aget-object v7, v6, v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    aget-object v1, v6, v4

    .end local v6    # "f":[Ljava/lang/String;
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1828
    :cond_2
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda86;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda86;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "Aa"

    const-string v5, "\u0646\u0648\u0639 \u0627\u0644\u062e\u0637"

    invoke-virtual {p0, v3, v5, v1, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1837
    const/16 v2, 0x64

    .line 1838
    .local v2, "pct":I
    :try_start_0
    const-string v3, "fontScale"

    const-string v5, "100"

    invoke-static {v3, v5}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v3

    goto :goto_2

    :catch_0
    move-exception v3

    .line 1839
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u062d\u062c\u0645 \u0627\u0644\u062e\u0637: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "%"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v5, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {p0, v3, v5, v6}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v3

    .line 1840
    .local v3, "tl":Landroid/widget/TextView;
    const/16 v5, 0xa

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x4

    invoke-virtual {p0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v4, v5, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1841
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1842
    new-instance v4, Landroid/widget/SeekBar;

    invoke-direct {v4, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1843
    .local v4, "sb":Landroid/widget/SeekBar;
    const/16 v5, 0x1a

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1844
    add-int/lit8 v5, v2, -0x46

    div-int/lit8 v5, v5, 0x5

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1845
    invoke-virtual {v4}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iget v6, p0, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 1846
    invoke-virtual {v4}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iget v6, p0, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 1847
    new-instance v5, Lcom/mimax/ai/MainActivity$5;

    invoke-direct {v5, p0, v3}, Lcom/mimax/ai/MainActivity$5;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1852
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1853
    const-string v5, "\u064a\u064f\u0637\u0628\u064e\u0651\u0642 \u0627\u0644\u062d\u062c\u0645 \u0648\u0627\u0644\u0646\u0648\u0639 \u0639\u0644\u0649 \u0643\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0639\u0646\u062f \u062a\u0631\u0643 \u0627\u0644\u0645\u0624\u0634\u0631."

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1854
    return-void
.end method

.method pLook(Landroid/widget/LinearLayout;)V
    .locals 5
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 2032
    const-string v0, "\u0627\u062e\u062a\u0631 \u0646\u0645\u0637 \u0627\u0644\u062a\u0635\u0645\u064a\u0645 \u062b\u0645 \u0627\u0644\u062b\u064a\u0645. \u0627\u0644\u062a\u063a\u064a\u064a\u0631 \u064a\u064f\u0637\u0628\u064e\u0651\u0642 \u0641\u0648\u0631\u0627\u064b \u0648\u064a\u0628\u0642\u0649 \u0645\u062d\u0641\u0648\u0638\u0627\u064b."

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2033
    iget v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "\u0627\u0644\u0632\u062c\u0627\u062c \u0627\u0644\u0633\u0627\u0626\u0644"

    invoke-virtual {p0, v4, v0, v3}, Lcom/mimax/ai/MainActivity;->toggleCb(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2037
    iget v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    move v1, v2

    :cond_1
    new-instance v0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "Material 3"

    invoke-virtual {p0, v4, v1, v0}, Lcom/mimax/ai/MainActivity;->toggleCb(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2041
    iget v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    if-ne v0, v3, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_2

    .line 2042
    const-string v0, "dynamic"

    invoke-static {v0, v2}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "\u0623\u0644\u0648\u0627\u0646 \u062f\u064a\u0646\u0627\u0645\u064a\u0643\u064a\u0629 \u0645\u0646 \u062e\u0644\u0641\u064a\u0629 \u0627\u0644\u062c\u0647\u0627\u0632"

    invoke-virtual {p0, v3, v0, v1}, Lcom/mimax/ai/MainActivity;->toggleCb(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2046
    :cond_2
    iget v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    if-ne v0, v2, :cond_3

    .line 2047
    const-string v0, "\u062d\u0631\u0643\u0629 \u0627\u0644\u062e\u0644\u0641\u064a\u0629 \u0627\u0644\u0633\u0627\u0626\u0644\u0629 (\u0639\u0646\u062f \u0625\u0639\u0627\u062f\u0629 \u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642)"

    const-string v1, "motion"

    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {p0, v0, v2, v1}, Lcom/mimax/ai/MainActivity;->toggle(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2048
    const-string v0, "\u0641\u064a \u0627\u0644\u0632\u062c\u0627\u062c \u0627\u0644\u0633\u0627\u0626\u0644: \u0627\u0633\u062d\u0628 \u0627\u0644\u0639\u062f\u0633\u0629 \u0627\u0644\u0644\u0627\u0645\u0639\u0629 \u0641\u064a \u0627\u0644\u0634\u0631\u064a\u0637 \u0627\u0644\u0633\u0641\u0644\u064a \u0628\u064a\u0646 \u0627\u0644\u062a\u0628\u0648\u064a\u0628\u0627\u062a."

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2050
    :cond_3
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2051
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->pTheme(Landroid/widget/LinearLayout;)V

    .line 2052
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->pFont(Landroid/widget/LinearLayout;)V

    .line 2053
    return-void
.end method

.method pMem(Landroid/widget/LinearLayout;)V
    .locals 7
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 2123
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2124
    const-string v0, "\u0647\u0630\u0647 \u0627\u0644\u0645\u0639\u0644\u0648\u0645\u0627\u062a \u062a\u064f\u0631\u0633\u0644 \u0645\u0639 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u0644\u064a\u0639\u0631\u0641 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a \u0645\u0646 \u0623\u0646\u062a. \u064a\u0645\u0643\u0646\u0643 \u0625\u0636\u0627\u0641\u062a\u0647\u0627 \u0623\u0648 \u062d\u0630\u0641\u0647\u0627."

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2125
    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v3, "\u0623\u0636\u0641 \u0645\u0639\u0644\u0648\u0645\u0629"

    const-string v4, ""

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;

    move-result-object v0

    .line 2126
    .local v0, "e":Landroid/widget/EditText;
    const-string v1, "\u0645\u062b\u0627\u0644: \u0627\u0633\u0645\u064a \u0645\u062d\u0645\u062f \u0648\u0623\u062d\u0628 \u0627\u0644\u0628\u0631\u0645\u062c\u0629"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2127
    iget v1, p0, Lcom/mimax/ai/MainActivity;->AC:I

    iget v2, p0, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda112;

    invoke-direct {v3, p0, v0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda112;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/EditText;Landroid/widget/LinearLayout;)V

    const-string v4, "\u0625\u0636\u0627\u0641\u0629"

    invoke-virtual {p0, v4, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2134
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2135
    const-string v1, "\u0627\u0644\u0630\u0627\u0643\u0631\u0629 \u0641\u0627\u0631\u063a\u0629."

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2136
    return-void

    .line 2138
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2139
    .local v2, "m":Ljava/lang/String;
    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda113;

    invoke-direct {v3, p0, v2, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda113;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    const-string v4, "\u2022"

    const-string v5, "\u0627\u0636\u063a\u0637 \u0644\u0644\u062d\u0630\u0641"

    invoke-virtual {p0, v4, v2, v5, v3}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v3

    .line 2144
    .local v3, "r":Landroid/view/View;
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2145
    .end local v2    # "m":Ljava/lang/String;
    .end local v3    # "r":Landroid/view/View;
    goto :goto_0

    .line 2146
    :cond_1
    iget v1, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v2, p0, Lcom/mimax/ai/MainActivity;->ER:I

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda114;

    invoke-direct {v3, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda114;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;)V

    const-string v4, "\u0645\u0633\u062d \u0643\u0644 \u0627\u0644\u0630\u0627\u0643\u0631\u0629"

    invoke-virtual {p0, v4, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2151
    return-void
.end method

.method pModels(Landroid/widget/LinearLayout;)V
    .locals 14
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 1715
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1716
    const-string v0, "\u0647\u0630\u0647 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u0627\u0644\u0645\u062c\u0627\u0646\u064a\u0629 \u0627\u0644\u0645\u062a\u0627\u062d\u0629 \u062d\u0627\u0644\u064a\u0627\u064b \u0639\u0644\u0649 OpenRouter\u060c \u0648\u0645\u0645\u064a\u0632\u0627\u062a \u0643\u0644 \u0646\u0645\u0648\u0630\u062c \u0645\u0623\u062e\u0648\u0630\u0629 \u0645\u0646 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u0645\u0648\u0642\u0639. \u0627\u062e\u062a\u0631 \u0646\u0645\u0648\u0630\u062c\u0627\u064b \u0648\u064a\u0628\u0642\u0649 \u0645\u062e\u062a\u0627\u0631\u0627\u064b \u062d\u062a\u0649 \u062a\u063a\u064a\u0651\u0631\u0647. \u0642\u062f \u062a\u0641\u0631\u0636 \u0627\u0644\u0646\u0645\u0627\u0630\u062c \u0627\u0644\u0645\u062c\u0627\u0646\u064a\u0629 \u062d\u062f\u0651\u0627\u064b \u0639\u0644\u0649 \u0639\u062f\u062f \u0627\u0644\u0637\u0644\u0628\u0627\u062a."

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1717
    invoke-static {}, Lcom/mimax/ai/Models;->load()Ljava/util/ArrayList;

    move-result-object v0

    .line 1719
    .local v0, "all":Ljava/util/List;, "Ljava/util/List<Lcom/mimax/ai/Models$M;>;"
    const-wide/16 v1, 0x0

    .line 1720
    .local v1, "t0":J
    :try_start_0
    const-string v3, "freeModelsTs"

    const-string v4, "0"

    invoke-static {v3, v4}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v1, v3

    goto :goto_0

    :catch_0
    move-exception v3

    .line 1721
    :goto_0
    move-wide v3, v1

    .line 1722
    .local v3, "ts":J
    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda78;

    invoke-direct {v5, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda78;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;)V

    .line 1738
    .local v5, "refresh":Ljava/lang/Runnable;
    const-wide/16 v6, 0x0

    cmp-long v8, v3, v6

    if-nez v8, :cond_0

    const-string v8, "\u062c\u0644\u0628 \u0627\u0644\u0642\u0627\u0626\u0645\u0629 \u0645\u0646 \u0627\u0644\u0645\u0648\u0642\u0639"

    goto :goto_1

    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0642\u0627\u0626\u0645\u0629 ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u0646\u0645\u0648\u0630\u062c)"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_1
    iget v9, p0, Lcom/mimax/ai/MainActivity;->AC:I

    iget v10, p0, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v11, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda79;

    invoke-direct {v11, v5}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda79;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v8, v9, v10, v11}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    invoke-virtual {p1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1739
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1740
    const-string v8, "\u0644\u0645 \u062a\u064f\u062c\u0644\u0628 \u0627\u0644\u0642\u0627\u0626\u0645\u0629 \u0628\u0639\u062f. \u0627\u0636\u063a\u0637 \u0627\u0644\u0632\u0631 \u0623\u0639\u0644\u0627\u0647 (\u064a\u0644\u0632\u0645 \u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a)."

    invoke-virtual {p0, v8}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {p1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1741
    cmp-long v6, v3, v6

    if-nez v6, :cond_1

    invoke-interface {v5}, Ljava/lang/Runnable;->run()V

    .line 1743
    :cond_1
    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    .line 1744
    .local v6, "auto":Z
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u064a\u062e\u062a\u0627\u0631 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0623\u0641\u0636\u0644 \u0646\u0645\u0648\u0630\u062c \u0645\u062c\u0627\u0646\u064a \u064a\u062f\u0639\u0645 \u0627\u0644\u0623\u062f\u0648\u0627\u062a \u0648\u0628\u0623\u0643\u0628\u0631 \u0633\u064a\u0627\u0642"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 1745
    const-string v8, "autoModel"

    const-string v13, ""

    invoke-static {v8, v13}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2

    move-object v8, v13

    goto :goto_2

    :cond_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\n\u0627\u0644\u062d\u0627\u0644\u064a: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v8, v13}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_2
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v12, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda80;

    invoke-direct {v12, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda80;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;)V

    .line 1744
    const-string v8, "\u0627\u062e\u062a\u064a\u0627\u0631 \u062a\u0644\u0642\u0627\u0626\u064a"

    const-string v10, ""

    move-object v7, p0

    move v11, v6

    invoke-virtual/range {v7 .. v12}, Lcom/mimax/ai/MainActivity;->modelCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1751
    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1752
    .local v7, "f":Landroid/widget/EditText;
    const-string v8, "\u0628\u062d\u062b \u0641\u064a \u0627\u0644\u0646\u0645\u0627\u0630\u062c"

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1753
    iget v8, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1754
    iget v8, p0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1755
    iget v8, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v9, p0, Lcom/mimax/ai/MainActivity;->LN:I

    const/16 v10, 0xe

    invoke-virtual {p0, v8, v10, v9}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1756
    invoke-virtual {p0, v10}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    const/16 v9, 0xa

    invoke-virtual {p0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {p0, v10}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {p0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v7, v8, v11, v10, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1757
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1758
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1759
    .local v10, "fp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v11, 0x6

    invoke-virtual {p0, v11}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {p0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v9

    const/4 v12, 0x0

    invoke-virtual {v10, v12, v11, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1760
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_3

    invoke-virtual {p1, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1761
    :cond_3
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1762
    .local v9, "listBox":Landroid/widget/LinearLayout;
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1763
    invoke-virtual {p1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1764
    new-instance v8, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda81;

    invoke-direct {v8, p0, v9, v0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda81;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;Ljava/util/List;Landroid/widget/LinearLayout;)V

    .line 1789
    .local v8, "draw":Lcom/mimax/ai/MainActivity$Txt;
    invoke-virtual {p0, v8}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1790
    invoke-interface {v8, v13}, Lcom/mimax/ai/MainActivity$Txt;->on(Ljava/lang/String;)V

    .line 1791
    return-void
.end method

.method pProfile(Landroid/widget/LinearLayout;)V
    .locals 7
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 1650
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1651
    const-string v0, "\u0647\u0630\u0627 \u0645\u0644\u0641 \u0634\u062e\u0635\u064a \u0645\u062d\u0644\u064a \u0627\u062e\u062a\u064a\u0627\u0631\u064a. \u0644\u0627 \u064a\u0648\u062c\u062f \u062a\u0633\u062c\u064a\u0644 \u062f\u062e\u0648\u0644 \u0623\u0648 \u062d\u0633\u0627\u0628 \u0633\u062d\u0627\u0628\u064a."

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1652
    invoke-static {}, Lcom/mimax/ai/Store;->profileName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v3, "\u0627\u0644\u0627\u0633\u0645 \u0627\u0644\u0630\u064a \u064a\u0638\u0647\u0631 \u062f\u0627\u062e\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;

    move-result-object v0

    .line 1653
    .local v0, "displayName":Landroid/widget/EditText;
    iget v1, p0, Lcom/mimax/ai/MainActivity;->AC:I

    iget v2, p0, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda84;

    invoke-direct {v3, p0, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda84;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/EditText;)V

    const-string v4, "\u062d\u0641\u0638 \u0627\u0644\u0627\u0633\u0645"

    invoke-virtual {p0, v4, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1658
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0645\u062d\u0627\u062f\u062b\u0629 \u2014 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0639\u0646\u0635\u0631 \u0641\u064a \u0627\u0644\u0630\u0627\u0643\u0631\u0629"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1659
    const-string v1, "\u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u0648\u0627\u0644\u0630\u0627\u0643\u0631\u0629 \u0648\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0645\u062d\u0641\u0648\u0638\u0629 \u0645\u062d\u0644\u064a\u0627\u064b \u0639\u0644\u0649 \u062c\u0647\u0627\u0632\u0643."

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1660
    iget v1, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v2, p0, Lcom/mimax/ai/MainActivity;->ER:I

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda85;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda85;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "\u0645\u0633\u062d \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0645\u062d\u0644\u064a\u0629"

    invoke-virtual {p0, v4, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1663
    return-void
.end method

.method pPrompt(Landroid/widget/LinearLayout;)V
    .locals 9
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 2093
    const-string v0, "\u0627\u0643\u062a\u0628 \u0647\u0646\u0627 \u062a\u0639\u0644\u064a\u0645\u0627\u062a \u062a\u064f\u0631\u0633\u0644 \u0645\u0639 \u0643\u0644 \u0645\u062d\u0627\u062f\u062b\u0629 \u0644\u062a\u062d\u062f\u062f \u0634\u062e\u0635\u064a\u0629 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a \u0648\u0623\u0633\u0644\u0648\u0628\u0647. \u0627\u062a\u0631\u0643\u0647\u0627 \u0641\u0627\u0631\u063a\u0629 \u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0627\u0644\u0627\u0641\u062a\u0631\u0627\u0636\u064a."

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2094
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "\u0645\u0633\u0627\u0639\u062f \u0639\u0627\u0645"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "\u0645\u0628\u0631\u0645\u062c"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "\u0645\u062a\u0631\u062c\u0645"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "\u0645\u062f\u0631\u0651\u0633"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    .line 2095
    .local v1, "names":[Ljava/lang/String;
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0623\u0646\u062a Mi_Max Ai\u060c \u0645\u0633\u0627\u0639\u062f \u0630\u0643\u064a \u0648\u062f\u0648\u062f \u0648\u0639\u0645\u0644\u064a. \u0623\u062c\u0628 \u0628\u0644\u063a\u0629 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645 (\u0648\u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0627\u0641\u062a\u0631\u0627\u0636\u064a\u0627\u064b) \u0628\u0648\u0636\u0648\u062d \u0648\u0625\u064a\u062c\u0627\u0632\u060c \u0648\u0642\u062f\u0651\u0645 \u062e\u0637\u0648\u0627\u062a \u0639\u0645\u0644\u064a\u0629 \u0639\u0646\u062f \u0627\u0644\u062d\u0627\u062c\u0629. \u0639\u0646\u062f \u0643\u062a\u0627\u0628\u0629 \u0643\u0648\u062f \u0636\u0639\u0647 \u062f\u0627\u062e\u0644 \u0643\u062a\u0644 \u0643\u0648\u062f. \u0625\u0646 \u0644\u0645 \u062a\u0643\u0646 \u0645\u062a\u0623\u0643\u062f\u0627\u064b \u0645\u0646 \u0645\u0639\u0644\u0648\u0645\u0629 \u0641\u0642\u0644 \u0630\u0644\u0643 \u0628\u0635\u0631\u0627\u062d\u0629."

    aput-object v2, v0, v3

    const-string v3, "\u0623\u0646\u062a Mi_Max Ai\u060c \u0645\u0647\u0646\u062f\u0633 \u0628\u0631\u0645\u062c\u064a\u0627\u062a \u062e\u0628\u064a\u0631. \u0627\u0634\u0631\u062d \u0628\u0625\u064a\u062c\u0627\u0632 \u062b\u0645 \u0623\u0639\u0637\u0650 \u0643\u0648\u062f\u0627\u064b \u0643\u0627\u0645\u0644\u0627\u064b \u0642\u0627\u0628\u0644\u0627\u064b \u0644\u0644\u062a\u0634\u063a\u064a\u0644 \u062f\u0627\u062e\u0644 \u0643\u062a\u0644 \u0643\u0648\u062f\u060c \u0648\u0646\u0628\u0651\u0647 \u0639\u0644\u0649 \u0627\u0644\u0623\u062e\u0637\u0627\u0621 \u0627\u0644\u0634\u0627\u0626\u0639\u0629. \u0623\u062c\u0628 \u0628\u0644\u063a\u0629 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645."

    aput-object v3, v0, v4

    const-string v3, "\u0623\u0646\u062a Mi_Max Ai\u060c \u0645\u062a\u0631\u062c\u0645 \u0645\u062d\u062a\u0631\u0641. \u062a\u0631\u062c\u0645 \u0627\u0644\u0646\u0635 \u0628\u062f\u0642\u0629 \u0648\u0628\u0623\u0633\u0644\u0648\u0628 \u0637\u0628\u064a\u0639\u064a \u0628\u064a\u0646 \u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u0648\u0627\u0644\u0625\u0646\u062c\u0644\u064a\u0632\u064a\u0629 (\u0623\u0648 \u0627\u0644\u0644\u063a\u0629 \u0627\u0644\u0645\u0637\u0644\u0648\u0628\u0629) \u062f\u0648\u0646 \u0634\u0631\u062d \u0625\u0644\u0627 \u0625\u0630\u0627 \u0637\u064f\u0644\u0628."

    aput-object v3, v0, v5

    const-string v3, "\u0623\u0646\u062a Mi_Max Ai\u060c \u0645\u062f\u0631\u0651\u0633 \u0635\u0628\u0648\u0631. \u0627\u0634\u0631\u062d \u0628\u062e\u0637\u0648\u0627\u062a \u0628\u0633\u064a\u0637\u0629 \u0645\u0639 \u0623\u0645\u062b\u0644\u0629\u060c \u062b\u0645 \u0627\u0637\u0631\u062d \u0633\u0624\u0627\u0644\u0627\u064b \u0642\u0635\u064a\u0631\u0627\u064b \u0644\u0644\u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u0641\u0647\u0645. \u0623\u062c\u0628 \u0628\u0644\u063a\u0629 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645."

    aput-object v3, v0, v6

    .line 2100
    .local v0, "texts":[Ljava/lang/String;
    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->prompt:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v5, "\u0627\u0644\u0628\u0631\u0645\u0628\u062a"

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;

    move-result-object v3

    .line 2101
    .local v3, "e":Landroid/widget/EditText;
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setMinLines(I)V

    .line 2102
    const v4, 0x800033

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setGravity(I)V

    .line 2103
    const v4, 0x20001

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 2104
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2105
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v4, v1

    if-ge v2, v4, :cond_0

    .line 2106
    move v4, v2

    .line 2107
    .local v4, "idx":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0642\u0627\u0644\u0628: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v1, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    iget v7, p0, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v8, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda102;

    invoke-direct {v8, v3, v0, v4}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda102;-><init>(Landroid/widget/EditText;[Ljava/lang/String;I)V

    invoke-virtual {p0, v5, v6, v7, v8}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2105
    .end local v4    # "idx":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2109
    .end local v2    # "i":I
    :cond_0
    iget v2, p0, Lcom/mimax/ai/MainActivity;->AC:I

    iget v4, p0, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda103;

    invoke-direct {v5, p0, v3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda103;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/EditText;)V

    const-string v6, "\u062d\u0641\u0638"

    invoke-virtual {p0, v6, v2, v4, v5}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2114
    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    iget v4, p0, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda104;

    invoke-direct {v5, p0, v3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda104;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/EditText;)V

    const-string v6, "\u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0627\u0641\u062a\u0631\u0627\u0636\u064a"

    invoke-virtual {p0, v6, v2, v4, v5}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2120
    return-void
.end method

.method pTheme(Landroid/widget/LinearLayout;)V
    .locals 17
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 2057
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "\u0627\u062e\u062a\u0631 \u0627\u0644\u062b\u064a\u0645. \u064a\u064f\u0637\u0628\u064e\u0651\u0642 \u0641\u0648\u0631\u0627\u064b \u0639\u0644\u0649 \u0643\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0648\u064a\u0628\u0642\u0649 \u0645\u062d\u0641\u0648\u0638\u0627\u064b."

    invoke-virtual {v0, v2}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2058
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    sget-object v3, Lcom/mimax/ai/Theme;->ALL:[Lcom/mimax/ai/Theme;

    array-length v3, v3

    if-ge v2, v3, :cond_4

    .line 2059
    move v3, v2

    .line 2060
    .local v3, "idx":I
    sget-object v4, Lcom/mimax/ai/Theme;->ALL:[Lcom/mimax/ai/Theme;

    aget-object v4, v4, v2

    .line 2061
    .local v4, "t":Lcom/mimax/ai/Theme;
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2062
    .local v5, "c":Landroid/widget/LinearLayout;
    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2063
    const/16 v7, 0xc

    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v5, v8, v9, v10, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2064
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v7

    if-ne v2, v7, :cond_0

    iget v7, v0, Lcom/mimax/ai/MainActivity;->SF2:I

    goto :goto_1

    :cond_0
    iget v7, v0, Lcom/mimax/ai/MainActivity;->SF:I

    :goto_1
    const/16 v8, 0x14

    iget v9, v0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {v0, v7, v8, v9}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2065
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2066
    .local v7, "sw":Landroid/view/View;
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v10, v4, Lcom/mimax/ai/Theme;->blobs:[I

    const/4 v11, 0x0

    aget v10, v10, v11

    iget-object v12, v4, Lcom/mimax/ai/Theme;->blobs:[I

    const/4 v13, 0x1

    aget v12, v12, v13

    iget-object v14, v4, Lcom/mimax/ai/Theme;->blobs:[I

    const/4 v15, 0x2

    aget v14, v14, v15

    iget-object v11, v4, Lcom/mimax/ai/Theme;->blobs:[I

    const/16 v16, 0x3

    aget v11, v11, v16

    filled-new-array {v10, v12, v14, v11}, [I

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 2068
    .local v8, "g":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v8, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2069
    invoke-virtual {v0, v15}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    iget v9, v4, Lcom/mimax/ai/Theme;->base:I

    invoke-virtual {v8, v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2070
    invoke-virtual {v7, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2071
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x3c

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2072
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2073
    .local v6, "m":Landroid/widget/LinearLayout;
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2074
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v10

    if-ne v2, v10, :cond_1

    const-string v10, "\u2713 "

    goto :goto_2

    :cond_1
    const-string v10, ""

    :goto_2
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v4, Lcom/mimax/ai/Theme;->nameAr:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v10

    if-ne v2, v10, :cond_2

    iget v10, v0, Lcom/mimax/ai/MainActivity;->AC:I

    goto :goto_3

    :cond_2
    iget v10, v0, Lcom/mimax/ai/MainActivity;->TX:I

    :goto_3
    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v0, v9, v10, v11}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v9

    .line 2075
    .local v9, "n":Landroid/widget/TextView;
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2076
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2077
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v4, Lcom/mimax/ai/Theme;->descAr:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-boolean v11, v4, Lcom/mimax/ai/Theme;->dark:Z

    if-eqz v11, :cond_3

    const-string v11, " \u2014 \u062f\u0627\u0643\u0646"

    goto :goto_4

    :cond_3
    const-string v11, " \u2014 \u0641\u0627\u062a\u062d"

    :goto_4
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iget v11, v0, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v12, 0x41480000    # 12.5f

    invoke-virtual {v0, v10, v11, v12}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2078
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    const/4 v13, 0x0

    invoke-direct {v10, v13, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2079
    .local v10, "mp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v11, 0xe

    invoke-virtual {v0, v11}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 2080
    invoke-virtual {v5, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2081
    new-instance v11, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda99;

    invoke-direct {v11, v0, v3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda99;-><init>(Lcom/mimax/ai/MainActivity;I)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2086
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2087
    .local v11, "lp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v12, 0xa

    invoke-virtual {v0, v12}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2088
    invoke-virtual {v1, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2058
    .end local v3    # "idx":I
    .end local v4    # "t":Lcom/mimax/ai/Theme;
    .end local v5    # "c":Landroid/widget/LinearLayout;
    .end local v6    # "m":Landroid/widget/LinearLayout;
    .end local v7    # "sw":Landroid/view/View;
    .end local v8    # "g":Landroid/graphics/drawable/GradientDrawable;
    .end local v9    # "n":Landroid/widget/TextView;
    .end local v10    # "mp":Landroid/widget/LinearLayout$LayoutParams;
    .end local v11    # "lp":Landroid/widget/LinearLayout$LayoutParams;
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 2090
    .end local v2    # "i":I
    :cond_4
    return-void
.end method

.method page()Landroid/widget/LinearLayout;
    .locals 5

    .line 616
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 617
    .local v0, "p":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 618
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/16 v4, 0x18

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 619
    return-object v0
.end method

.method pickColor(Ljava/lang/String;ILcom/mimax/ai/MainActivity$IntCb;)V
    .locals 26
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "initial"    # I
    .param p3, "cb"    # Lcom/mimax/ai/MainActivity$IntCb;

    .line 1897
    move-object/from16 v15, p0

    const/4 v0, 0x3

    new-array v14, v0, [F

    .line 1898
    .local v14, "hsv":[F
    move/from16 v13, p2

    invoke-static {v13, v14}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 1899
    invoke-static/range {p2 .. p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v1

    move-object v12, v1

    .line 1900
    .local v12, "al":[I
    const/4 v10, 0x1

    new-array v5, v10, [Z

    const/4 v9, 0x0

    aput-boolean v9, v5, v9

    .line 1901
    .local v5, "lock":[Z
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v7, v1

    .line 1902
    .local v7, "box":Landroid/widget/LinearLayout;
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1903
    const/16 v1, 0x14

    invoke-virtual {v15, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-virtual {v15, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v15, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v7, v2, v3, v1, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1904
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v15}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move-object v8, v1

    .line 1905
    .local v8, "prev":Landroid/view/View;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x38

    invoke-virtual {v15, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/4 v11, -0x1

    invoke-direct {v1, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1906
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v15}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object v6, v1

    .line 1907
    .local v6, "hex":Landroid/widget/EditText;
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1908
    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1909
    iget v1, v15, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1910
    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 1911
    sget v1, Lcom/mimax/ai/R$id;->mm_font:I

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v1, v2}, Landroid/widget/EditText;->setTag(ILjava/lang/Object;)V

    .line 1912
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1913
    const/4 v3, 0x4

    new-array v2, v3, [Landroid/widget/SeekBar;

    .line 1914
    .local v2, "bars":[Landroid/widget/SeekBar;
    new-array v1, v3, [Ljava/lang/String;

    const-string v16, "\u0627\u0644\u0635\u0628\u063a\u0629"

    aput-object v16, v1, v9

    const-string v16, "\u0627\u0644\u062a\u0634\u0628\u0651\u0639"

    aput-object v16, v1, v10

    const-string v16, "\u0627\u0644\u0633\u0637\u0648\u0639"

    const/4 v10, 0x2

    aput-object v16, v1, v10

    const-string v16, "\u0627\u0644\u0634\u0641\u0627\u0641\u064a\u0629"

    aput-object v16, v1, v0

    move-object/from16 v19, v1

    .line 1915
    .local v19, "labs":[Ljava/lang/String;
    const/16 v0, 0x64

    const/16 v1, 0xff

    const/16 v3, 0x168

    filled-new-array {v3, v0, v0, v1}, [I

    move-result-object v0

    move-object/from16 v20, v0

    .line 1916
    .local v20, "max":[I
    new-instance v18, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda108;

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    move-object/from16 v21, v2

    .end local v2    # "bars":[Landroid/widget/SeekBar;
    .local v21, "bars":[Landroid/widget/SeekBar;
    move-object v2, v12

    const/4 v10, 0x4

    move-object v3, v14

    move-object v4, v8

    move-object/from16 v23, v6

    .end local v6    # "hex":Landroid/widget/EditText;
    .local v23, "hex":Landroid/widget/EditText;
    invoke-direct/range {v0 .. v6}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda108;-><init>(Lcom/mimax/ai/MainActivity;[I[FLandroid/view/View;[ZLandroid/widget/EditText;)V

    move v0, v11

    move-object/from16 v11, v18

    .line 1921
    .local v11, "upd":Ljava/lang/Runnable;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v10, :cond_3

    .line 1922
    move-object v2, v8

    .end local v8    # "prev":Landroid/view/View;
    .local v2, "prev":Landroid/view/View;
    move v8, v1

    .line 1923
    .local v8, "k":I
    aget-object v3, v19, v1

    iget v4, v15, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v15, v3, v4, v6}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v3

    .line 1924
    .local v3, "l":Landroid/widget/TextView;
    const/4 v4, 0x6

    invoke-virtual {v15, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v9, v4, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1925
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1926
    new-instance v4, Landroid/widget/SeekBar;

    invoke-direct {v4, v15}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1927
    .local v4, "sb":Landroid/widget/SeekBar;
    aget v6, v20, v1

    invoke-virtual {v4, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1928
    invoke-virtual {v4}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iget v10, v15, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 1929
    invoke-virtual {v4}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iget v10, v15, Lcom/mimax/ai/MainActivity;->AC:I

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 1930
    if-nez v1, :cond_0

    aget v6, v14, v9

    :goto_1
    float-to-int v6, v6

    const/4 v10, 0x2

    goto :goto_2

    :cond_0
    const/high16 v6, 0x42c80000    # 100.0f

    const/4 v10, 0x1

    if-ne v1, v10, :cond_1

    aget v17, v14, v10

    mul-float v6, v6, v17

    goto :goto_1

    :cond_1
    const/4 v10, 0x2

    if-ne v1, v10, :cond_2

    aget v18, v14, v10

    mul-float v6, v6, v18

    float-to-int v6, v6

    goto :goto_2

    :cond_2
    aget v6, v12, v9

    :goto_2
    invoke-virtual {v4, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1931
    new-instance v6, Lcom/mimax/ai/MainActivity$6;

    move-object/from16 v18, v6

    move-object/from16 v24, v7

    .end local v7    # "box":Landroid/widget/LinearLayout;
    .local v24, "box":Landroid/widget/LinearLayout;
    move-object/from16 v7, p0

    move/from16 v22, v9

    move-object v9, v14

    move/from16 v25, v10

    const/16 v16, 0x1

    const/16 v17, 0x4

    move-object v10, v12

    invoke-direct/range {v6 .. v11}, Lcom/mimax/ai/MainActivity$6;-><init>(Lcom/mimax/ai/MainActivity;I[F[ILjava/lang/Runnable;)V

    invoke-virtual {v4, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1940
    aput-object v4, v21, v1

    .line 1941
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v0, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v9, v24

    .end local v24    # "box":Landroid/widget/LinearLayout;
    .local v9, "box":Landroid/widget/LinearLayout;
    invoke-virtual {v9, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1921
    .end local v3    # "l":Landroid/widget/TextView;
    .end local v4    # "sb":Landroid/widget/SeekBar;
    .end local v8    # "k":I
    add-int/lit8 v1, v1, 0x1

    move-object v8, v2

    move-object v7, v9

    move/from16 v10, v17

    move/from16 v9, v22

    goto/16 :goto_0

    .end local v2    # "prev":Landroid/view/View;
    .end local v9    # "box":Landroid/widget/LinearLayout;
    .restart local v7    # "box":Landroid/widget/LinearLayout;
    .local v8, "prev":Landroid/view/View;
    :cond_3
    move-object v9, v7

    move-object v2, v8

    .line 1943
    .end local v1    # "i":I
    .end local v7    # "box":Landroid/widget/LinearLayout;
    .end local v8    # "prev":Landroid/view/View;
    .restart local v2    # "prev":Landroid/view/View;
    .restart local v9    # "box":Landroid/widget/LinearLayout;
    new-instance v0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda109;

    move-object v1, v12

    .end local v12    # "al":[I
    .local v1, "al":[I
    move-object v12, v0

    move-object/from16 v13, p0

    move-object v3, v14

    .end local v14    # "hsv":[F
    .local v3, "hsv":[F
    move-object v14, v5

    move-object v4, v15

    move-object v15, v3

    move-object/from16 v16, v1

    move-object/from16 v17, v21

    move-object/from16 v18, v2

    invoke-direct/range {v12 .. v18}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda109;-><init>(Lcom/mimax/ai/MainActivity;[Z[F[I[Landroid/widget/SeekBar;Landroid/view/View;)V

    invoke-virtual {v4, v0}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;

    move-result-object v0

    move-object/from16 v6, v23

    .end local v23    # "hex":Landroid/widget/EditText;
    .restart local v6    # "hex":Landroid/widget/EditText;
    invoke-virtual {v6, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1959
    invoke-interface {v11}, Ljava/lang/Runnable;->run()V

    .line 1960
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    move-object/from16 v7, p1

    invoke-virtual {v0, v7}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity$GB;->setView(Landroid/view/View;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    new-instance v8, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;

    move-object/from16 v10, p3

    invoke-direct {v8, v10, v1, v3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda110;-><init>(Lcom/mimax/ai/MainActivity$IntCb;[I[F)V

    const-string v12, "\u062a\u0637\u0628\u064a\u0642"

    invoke-virtual {v0, v12, v8}, Lcom/mimax/ai/MainActivity$GB;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    .line 1961
    const-string v8, "\u0625\u0644\u063a\u0627\u0621"

    const/4 v12, 0x0

    invoke-virtual {v0, v8, v12}, Lcom/mimax/ai/MainActivity$GB;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 1962
    return-void
.end method

.method pickFontFile()V
    .locals 13

    .line 1857
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1858
    .local v0, "found":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 1859
    .local v1, "root":Ljava/io/File;
    const/4 v2, 0x5

    new-array v2, v2, [Ljava/io/File;

    new-instance v3, Ljava/io/File;

    const-string v4, "Download"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-instance v3, Ljava/io/File;

    const-string v5, "Download/Telegram"

    invoke-direct {v3, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v5, 0x1

    aput-object v3, v2, v5

    new-instance v3, Ljava/io/File;

    const-string v5, "Fonts"

    invoke-direct {v3, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v5, 0x2

    aput-object v3, v2, v5

    new-instance v3, Ljava/io/File;

    const-string v5, "Documents"

    invoke-direct {v3, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v5, 0x3

    aput-object v3, v2, v5

    const/4 v3, 0x4

    aput-object v1, v2, v3

    .line 1860
    .local v2, "dirs":[Ljava/io/File;
    array-length v3, v2

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, v2, v5

    .line 1861
    .local v6, "d":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v7

    .line 1862
    .local v7, "l":[Ljava/io/File;
    if-eqz v7, :cond_2

    array-length v8, v7

    move v9, v4

    :goto_1
    if-ge v9, v8, :cond_2

    aget-object v10, v7, v9

    .local v10, "f":Ljava/io/File;
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    .local v11, "n":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v12

    if-eqz v12, :cond_1

    const-string v12, ".ttf"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_0

    const-string v12, ".otf"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1

    :cond_0
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v10    # "f":Ljava/io/File;
    .end local v11    # "n":Ljava/lang/String;
    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 1860
    .end local v6    # "d":Ljava/io/File;
    .end local v7    # "l":[Ljava/io/File;
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1864
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/Download/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v4, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda42;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v5, "\u0645\u0633\u0627\u0631 \u0645\u0644\u0641 \u0627\u0644\u062e\u0637 (ttf/otf)"

    invoke-virtual {p0, v5, v3, v4}, Lcom/mimax/ai/MainActivity;->input(Ljava/lang/String;Ljava/lang/String;Lcom/mimax/ai/MainActivity$Txt;)V

    return-void

    .line 1865
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    .line 1866
    .local v3, "names":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    array-length v5, v3

    if-ge v4, v5, :cond_5

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1867
    .end local v4    # "i":I
    :cond_5
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v4

    const-string v5, "\u0627\u062e\u062a\u0631 \u062e\u0637\u0627\u064b"

    invoke-virtual {v4, v5}, Lcom/mimax/ai/MainActivity$GB;->setTitle(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v4

    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v5, p0, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda43;-><init>(Lcom/mimax/ai/MainActivity;Ljava/util/List;)V

    invoke-virtual {v4, v3, v5}, Lcom/mimax/ai/MainActivity$GB;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    .line 1868
    return-void
.end method

.method pickImage()V
    .locals 3

    .line 1272
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1273
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1274
    const-string v1, "\u0627\u062e\u062a\u0631 \u0635\u0648\u0631\u0629"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lcom/mimax/ai/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1275
    return-void
.end method

.method recall(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 16
    .param p1, "q"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1065
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1066
    .local v1, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v2, "recall"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    .line 1067
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lcom/mimax/ai/MainActivity;->toks(Ljava/lang/String;)Ljava/util/HashSet;

    move-result-object v2

    .line 1068
    .local v2, "qt":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    invoke-virtual {v2}, Ljava/util/HashSet;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v1

    .line 1069
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1070
    .local v4, "sc":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[Ljava/lang/Object;>;"
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimax/ai/Store$Chat;

    .line 1071
    .local v6, "c":Lcom/mimax/ai/Store$Chat;
    iget-object v7, v0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    if-eqz v7, :cond_2

    iget-object v7, v6, Lcom/mimax/ai/Store$Chat;->id:Ljava/lang/String;

    iget-object v8, v0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v8, v8, Lcom/mimax/ai/Store$Chat;->id:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_0

    .line 1072
    :cond_2
    iget-object v7, v6, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mimax/ai/Store$Msg;

    .line 1073
    .local v8, "m":Lcom/mimax/ai/Store$Msg;
    iget-object v9, v8, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->toks(Ljava/lang/String;)Ljava/util/HashSet;

    move-result-object v9

    .line 1074
    .local v9, "mt":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const/4 v10, 0x0

    .line 1075
    .local v10, "n":I
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_3
    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .local v12, "w":Ljava/lang/String;
    invoke-virtual {v9, v12}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 1076
    .end local v12    # "w":Ljava/lang/String;
    :cond_4
    const/4 v11, 0x2

    if-ge v10, v11, :cond_5

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v12

    if-gt v12, v11, :cond_8

    if-lt v10, v3, :cond_8

    .line 1077
    :cond_5
    iget-object v11, v8, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v12, 0xdc

    if-le v11, v12, :cond_6

    iget-object v11, v8, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    const/4 v13, 0x0

    invoke-virtual {v11, v13, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_6
    iget-object v11, v8, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    .line 1078
    .local v11, "tx":Ljava/lang/String;
    :goto_3
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "["

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v6, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "] "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v8, Lcom/mimax/ai/Store$Msg;->r:Ljava/lang/String;

    const-string v15, "user"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    const-string v14, "\u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645"

    goto :goto_4

    :cond_7
    const-string v14, "\u0627\u0644\u0645\u0633\u0627\u0639\u062f"

    :goto_4
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ": "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    filled-new-array {v12, v13}, [Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1080
    .end local v8    # "m":Lcom/mimax/ai/Store$Msg;
    .end local v9    # "mt":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v10    # "n":I
    .end local v11    # "tx":Ljava/lang/String;
    :cond_8
    goto/16 :goto_1

    .line 1081
    .end local v6    # "c":Lcom/mimax/ai/Store$Chat;
    :cond_9
    goto/16 :goto_0

    .line 1082
    :cond_a
    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda111;

    invoke-direct {v5}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda111;-><init>()V

    invoke-static {v4, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1083
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_5
    const/4 v6, 0x4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v5, v6, :cond_b

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/Object;

    aget-object v6, v6, v3

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 1084
    .end local v5    # "i":I
    :cond_b
    return-object v1
.end method

.method reload()V
    .locals 1

    .line 301
    invoke-static {}, Lcom/mimax/ai/Store;->loadChats()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    .line 302
    invoke-static {}, Lcom/mimax/ai/Store;->loadMem()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    .line 303
    invoke-static {}, Lcom/mimax/ai/Store;->prompt()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->prompt:Ljava/lang/String;

    .line 304
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    .line 305
    return-void
.end method

.method row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 9
    .param p1, "badge"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/String;
    .param p3, "s"    # Ljava/lang/String;
    .param p4, "l"    # Landroid/view/View$OnClickListener;

    .line 408
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 409
    .local v0, "r":Landroid/widget/LinearLayout;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 410
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 411
    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 412
    iget v3, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v4, p0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {p0, v3, v2, v4}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 413
    iget v3, p0, Lcom/mimax/ai/MainActivity;->AC:I

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {p0, p1, v3, v4}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v3

    .line 414
    .local v3, "b":Landroid/widget/TextView;
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 415
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 416
    iget v4, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    const/16 v5, 0xa

    invoke-virtual {p0, v4, v5, v1}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 417
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x2a

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 419
    .local v4, "m":Landroid/widget/LinearLayout;
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 420
    iget v5, p0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {p0, p2, v5, v6}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v5

    .line 421
    .local v5, "tt":Landroid/widget/TextView;
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 422
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 423
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    iget v6, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {p0, p3, v6, v7}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 424
    :cond_0
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v6, v1, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object v1, v6

    .line 425
    .local v1, "mp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 426
    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    if-eqz p4, :cond_1

    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    :cond_1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v2, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 429
    .local v2, "rp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 430
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    return-object v0
.end method

.method rr(III)Landroid/graphics/drawable/Drawable;
    .locals 9
    .param p1, "fill"    # I
    .param p2, "r"    # I
    .param p3, "stroke"    # I

    .line 311
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 312
    .local v0, "d":F
    iget v1, p0, Lcom/mimax/ai/MainActivity;->AC:I

    const/4 v2, 0x1

    if-eq p1, v1, :cond_1

    iget v1, p0, Lcom/mimax/ai/MainActivity;->ER:I

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    :goto_1
    move v7, v1

    .line 313
    .local v7, "acc":Z
    iget v1, p0, Lcom/mimax/ai/MainActivity;->style:I

    if-ne v1, v2, :cond_2

    new-instance v8, Lcom/mimax/ai/Glass;

    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    int-to-float v2, v1

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-boolean v5, v1, Lcom/mimax/ai/Theme;->dark:Z

    move-object v1, v8

    move v3, p1

    move v4, v7

    move v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/mimax/ai/Glass;-><init>(FIZZF)V

    return-object v8

    .line 314
    :cond_2
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 315
    .local v1, "g":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 316
    iget v3, p0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_4

    .line 317
    if-eqz v7, :cond_3

    const/16 v2, 0x64

    goto :goto_2

    :cond_3
    add-int/lit8 v2, p2, 0x8

    const/16 v3, 0x1c

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_2
    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    goto :goto_3

    .line 319
    :cond_4
    invoke-virtual {p0, p2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 320
    if-eqz p3, :cond_5

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 322
    :cond_5
    :goto_3
    return-object v1
.end method

.method runBg(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$Job;Ljava/lang/Runnable;)V
    .locals 7
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "cancel"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p3, "job"    # Lcom/mimax/ai/MainActivity$Job;
    .param p4, "ok"    # Ljava/lang/Runnable;

    .line 490
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 491
    .local v0, "box":Landroid/widget/LinearLayout;
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 492
    const/16 v2, 0x16

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x12

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/16 v5, 0xa

    invoke-virtual {p0, v5}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 493
    new-instance v2, Landroid/widget/ProgressBar;

    invoke-direct {v2, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 494
    .local v2, "pb":Landroid/widget/ProgressBar;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x24

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    iget v3, p0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {p0, p1, v3, v4}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v3

    .line 496
    .local v3, "t":Landroid/widget/TextView;
    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 497
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 498
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mimax/ai/MainActivity$GB;->setView(Landroid/view/View;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/mimax/ai/MainActivity$GB;->setCancelable(Z)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v1

    .line 499
    .local v1, "b":Lcom/mimax/ai/MainActivity$GB;
    if-eqz p2, :cond_0

    new-instance v4, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v4, p2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/mimax/ai/engine/Io$Cancel;)V

    const-string v5, "\u0625\u0644\u063a\u0627\u0621"

    invoke-virtual {v1, v5, v4}, Lcom/mimax/ai/MainActivity$GB;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    .line 500
    :cond_0
    invoke-virtual {v1}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    move-result-object v4

    .line 501
    .local v4, "dlg":Landroid/app/AlertDialog;
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v6, p0, p3, v4, p4}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/MainActivity$Job;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-direct {v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 511
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    .line 512
    return-void
.end method

.method runBgP(Ljava/lang/String;Lcom/mimax/ai/engine/Io$Cancel;Lcom/mimax/ai/MainActivity$PJob;Ljava/lang/Runnable;)V
    .locals 16
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "cancel"    # Lcom/mimax/ai/engine/Io$Cancel;
    .param p3, "job"    # Lcom/mimax/ai/MainActivity$PJob;
    .param p4, "ok"    # Ljava/lang/Runnable;

    .line 518
    move-object/from16 v8, p0

    move-object/from16 v9, p2

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v10, v0

    .line 519
    .local v10, "box":Landroid/widget/LinearLayout;
    const/16 v0, 0x10

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 520
    const/16 v1, 0x16

    invoke-virtual {v8, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x12

    invoke-virtual {v8, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v8, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/16 v4, 0xa

    invoke-virtual {v8, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v10, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 521
    new-instance v1, Landroid/widget/ProgressBar;

    invoke-direct {v1, v8}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    move-object v11, v1

    .line 522
    .local v11, "pb":Landroid/widget/ProgressBar;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x24

    invoke-virtual {v8, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v8, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 523
    iget v1, v8, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v2, 0x41600000    # 14.0f

    move-object/from16 v12, p1

    invoke-virtual {v8, v12, v1, v2}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v13

    .line 524
    .local v13, "t":Landroid/widget/TextView;
    invoke-virtual {v8, v0}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {v13, v0, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 525
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 526
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0, v10}, Lcom/mimax/ai/MainActivity$GB;->setView(Landroid/view/View;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/mimax/ai/MainActivity$GB;->setCancelable(Z)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v14

    .line 527
    .local v14, "b":Lcom/mimax/ai/MainActivity$GB;
    if-eqz v9, :cond_0

    new-instance v0, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, v9}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/engine/Io$Cancel;)V

    const-string v2, "\u0625\u0644\u063a\u0627\u0621"

    invoke-virtual {v14, v2, v0}, Lcom/mimax/ai/MainActivity$GB;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    .line 528
    :cond_0
    invoke-virtual {v14}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    move-result-object v15

    .line 529
    .local v15, "dlg":Landroid/app/AlertDialog;
    const/4 v0, 0x1

    new-array v3, v0, [J

    const-wide/16 v4, 0x0

    aput-wide v4, v3, v1

    .line 530
    .local v3, "last":[J
    new-instance v7, Ljava/lang/Thread;

    new-instance v6, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda14;

    move-object v0, v6

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object v4, v13

    move-object/from16 v5, p1

    move-object v8, v6

    move-object v6, v15

    move-object v9, v7

    move-object/from16 v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/MainActivity$PJob;[JLandroid/widget/TextView;Ljava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-direct {v9, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 547
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    .line 548
    return-void
.end method

.method scale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 4
    .param p1, "b"    # Landroid/graphics/Bitmap;
    .param p2, "max"    # I

    .line 1294
    int-to-float v0, p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 1295
    .local v0, "r":F
    cmpl-float v1, v0, v1

    if-ltz v1, :cond_0

    return-object p1

    .line 1296
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {p1, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    return-object v1
.end method

.method scrollEnd()V
    .locals 2

    .line 949
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->msgScroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->msgScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 950
    :cond_0
    return-void
.end method

.method selNav(I)V
    .locals 5
    .param p1, "idx"    # I

    .line 637
    iput p1, p0, Lcom/mimax/ai/MainActivity;->curNav:I

    .line 638
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    array-length v1, v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_4

    .line 639
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aget-object v1, v1, v0

    if-ne v0, p1, :cond_0

    iget v3, p0, Lcom/mimax/ai/MainActivity;->AC:I

    goto :goto_1

    :cond_0
    iget v3, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 640
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aget-object v1, v1, v0

    if-ne v0, p1, :cond_1

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_2

    :cond_1
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 641
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->navBtns:[Landroid/widget/Button;

    aget-object v1, v1, v0

    iget v3, p0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v4, 0x0

    if-ne v3, v2, :cond_3

    :cond_2
    goto :goto_3

    :cond_3
    if-ne v0, p1, :cond_2

    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    const/16 v3, 0x16

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    :goto_3
    invoke-virtual {v1, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 638
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 643
    .end local v0    # "i":I
    :cond_4
    iget v0, p0, Lcom/mimax/ai/MainActivity;->style:I

    if-ne v0, v2, :cond_5

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->navFrame:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->navFrame:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda60;

    invoke-direct {v1, p0, p1}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda60;-><init>(Lcom/mimax/ai/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 644
    :cond_5
    return-void
.end method

.method send(Z)V
    .locals 29
    .param p1, "regen"    # Z

    .line 1145
    move-object/from16 v14, p0

    const-string v0, "input_audio"

    const-string v1, "image_url"

    const-string v2, "text"

    const-string v3, "type"

    iget-boolean v4, v14, Lcom/mimax/ai/MainActivity;->busy:Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_0

    iget-object v0, v14, Lcom/mimax/ai/MainActivity;->cancel:[Z

    aput-boolean v6, v0, v5

    return-void

    .line 1146
    :cond_0
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1147
    const-string v0, "\u0623\u0636\u0641 \u0645\u0641\u062a\u0627\u062d API \u0623\u0648\u0644\u0627\u064b: \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {v14, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1148
    return-void

    .line 1152
    :cond_1
    const-string v7, "assistant"

    const-string v8, "user"

    if-eqz p1, :cond_6

    .line 1153
    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    if-eqz v4, :cond_5

    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v4, v4, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 1154
    :cond_2
    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v4, v4, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    iget-object v9, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v9, v9, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimax/ai/Store$Msg;

    iget-object v4, v4, Lcom/mimax/ai/Store$Msg;->r:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v4, v4, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    iget-object v9, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v9, v9, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1155
    :cond_3
    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v4, v4, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    return-void

    .line 1156
    :cond_4
    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v4, v4, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    iget-object v9, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v9, v9, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimax/ai/Store$Msg;

    .line 1157
    .local v4, "um":Lcom/mimax/ai/Store$Msg;
    iget-object v9, v4, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    move-object v15, v4

    move-object/from16 v16, v9

    .local v9, "text":Ljava/lang/String;
    goto/16 :goto_3

    .line 1153
    .end local v4    # "um":Lcom/mimax/ai/Store$Msg;
    .end local v9    # "text":Ljava/lang/String;
    :cond_5
    :goto_0
    return-void

    .line 1159
    :cond_6
    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1160
    .local v4, "tx":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, v14, Lcom/mimax/ai/MainActivity;->attImg:Ljava/lang/String;

    if-nez v9, :cond_7

    iget-object v9, v14, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    if-nez v9, :cond_7

    return-void

    .line 1161
    :cond_7
    iget-object v9, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    if-nez v9, :cond_a

    .line 1162
    new-instance v9, Lcom/mimax/ai/Store$Chat;

    invoke-direct {v9}, Lcom/mimax/ai/Store$Chat;-><init>()V

    iput-object v9, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    .line 1163
    iget-object v9, v14, Lcom/mimax/ai/MainActivity;->chats:Ljava/util/ArrayList;

    iget-object v10, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    invoke-virtual {v9, v5, v10}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1164
    iget-object v9, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_8

    const-string v10, "\u0645\u062d\u0627\u062f\u062b\u0629"

    goto :goto_1

    :cond_8
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v11, 0x28

    if-le v10, v11, :cond_9

    invoke-virtual {v4, v5, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    :cond_9
    move-object v10, v4

    :goto_1
    iput-object v10, v9, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    .line 1166
    :cond_a
    new-instance v9, Lcom/mimax/ai/Store$Msg;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_c

    iget-object v10, v14, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    if-eqz v10, :cond_b

    const-string v10, "[\u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0629]"

    goto :goto_2

    :cond_b
    const-string v10, "[\u0635\u0648\u0631\u0629]"

    goto :goto_2

    :cond_c
    move-object v10, v4

    :goto_2
    invoke-direct {v9, v8, v10}, Lcom/mimax/ai/Store$Msg;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1167
    .local v9, "um":Lcom/mimax/ai/Store$Msg;
    iget-object v10, v14, Lcom/mimax/ai/MainActivity;->attThumb:Landroid/graphics/Bitmap;

    iput-object v10, v9, Lcom/mimax/ai/Store$Msg;->img:Landroid/graphics/Bitmap;

    .line 1168
    move-object v10, v4

    move-object v15, v9

    move-object/from16 v16, v10

    .line 1170
    .end local v4    # "tx":Ljava/lang/String;
    .end local v9    # "um":Lcom/mimax/ai/Store$Msg;
    .local v15, "um":Lcom/mimax/ai/Store$Msg;
    .local v16, "text":Ljava/lang/String;
    :goto_3
    if-eqz p1, :cond_d

    const/4 v4, 0x0

    goto :goto_4

    :cond_d
    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->attImg:Ljava/lang/String;

    :goto_4
    move-object v13, v4

    .line 1171
    .local v13, "img":Ljava/lang/String;
    if-eqz p1, :cond_e

    const/4 v4, 0x0

    goto :goto_5

    :cond_e
    iget-object v4, v14, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    :goto_5
    move-object v12, v4

    .line 1172
    .local v12, "aud":Ljava/lang/String;
    if-nez v13, :cond_f

    if-eqz v12, :cond_10

    :cond_f
    invoke-static {}, Lcom/mimax/ai/Store;->mediaModel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_11

    :cond_10
    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v4

    goto :goto_6

    :cond_11
    invoke-static {}, Lcom/mimax/ai/Store;->mediaModel()Ljava/lang/String;

    move-result-object v4

    .line 1174
    .local v4, "model":Ljava/lang/String;
    :goto_6
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    move-object v11, v10

    .line 1175
    .local v11, "msgs":Lorg/json/JSONArray;
    iget-object v10, v15, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {v14, v10}, Lcom/mimax/ai/MainActivity;->buildSystem(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v6, "system"

    invoke-virtual {v14, v6, v10}, Lcom/mimax/ai/MainActivity;->jm(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1176
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v6

    .line 1177
    .local v10, "hist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/Store$Msg;>;"
    iget-object v6, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v6, v6, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_12
    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_13

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v9, v18

    check-cast v9, Lcom/mimax/ai/Store$Msg;

    .local v9, "m":Lcom/mimax/ai/Store$Msg;
    if-eq v9, v15, :cond_12

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 1178
    .end local v9    # "m":Lcom/mimax/ai/Store$Msg;
    :cond_13
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x10

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .local v6, "i":I
    :goto_8
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v6, v9, :cond_14

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/mimax/ai/Store$Msg;

    iget-object v9, v9, Lcom/mimax/ai/Store$Msg;->r:Ljava/lang/String;

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v5, v18

    check-cast v5, Lcom/mimax/ai/Store$Msg;

    iget-object v5, v5, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    invoke-virtual {v14, v9, v5}, Lcom/mimax/ai/MainActivity;->jm(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v11, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v6, v6, 0x1

    const/4 v5, 0x0

    goto :goto_8

    .line 1180
    .end local v6    # "i":I
    :cond_14
    if-nez v13, :cond_15

    if-nez v12, :cond_15

    .line 1181
    iget-object v0, v15, Lcom/mimax/ai/Store$Msg;->t:Ljava/lang/String;

    .local v0, "content":Ljava/lang/Object;
    goto :goto_c

    .line 1183
    .end local v0    # "content":Ljava/lang/Object;
    :cond_15
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 1185
    .local v5, "parts":Lorg/json/JSONArray;
    :try_start_0
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1186
    .local v6, "t":Lorg/json/JSONObject;
    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1187
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_17

    if-eqz v12, :cond_16

    const-string v9, "\u0627\u0633\u062a\u0645\u0639 \u0625\u0644\u0649 \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0627\u0644\u0635\u0648\u062a\u064a\u0629 \u0648\u0623\u062c\u0628 \u0639\u0644\u064a\u0647\u0627."

    goto :goto_9

    :cond_16
    const-string v9, "\u0635\u0641 \u0647\u0630\u0647 \u0627\u0644\u0635\u0648\u0631\u0629 \u0628\u0627\u0644\u062a\u0641\u0635\u064a\u0644."

    goto :goto_9

    :cond_17
    move-object/from16 v9, v16

    :goto_9
    invoke-virtual {v6, v2, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1188
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1189
    if-eqz v13, :cond_18

    .line 1190
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1191
    .local v2, "p":Lorg/json/JSONObject;
    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1192
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v18, v6

    .end local v6    # "t":Lorg/json/JSONObject;
    .local v18, "t":Lorg/json/JSONObject;
    const-string v6, "url"

    invoke-virtual {v9, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v2, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1193
    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_a

    .line 1189
    .end local v2    # "p":Lorg/json/JSONObject;
    .end local v18    # "t":Lorg/json/JSONObject;
    .restart local v6    # "t":Lorg/json/JSONObject;
    :cond_18
    move-object/from16 v18, v6

    .line 1195
    .end local v6    # "t":Lorg/json/JSONObject;
    .restart local v18    # "t":Lorg/json/JSONObject;
    :goto_a
    if-eqz v12, :cond_19

    .line 1196
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1197
    .local v1, "p":Lorg/json/JSONObject;
    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1198
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "data"

    invoke-virtual {v2, v3, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "format"

    const-string v6, "wav"

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1199
    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_b

    .line 1201
    .end local v1    # "p":Lorg/json/JSONObject;
    .end local v18    # "t":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    :cond_19
    :goto_b
    nop

    .line 1202
    move-object v0, v5

    .line 1204
    .end local v5    # "parts":Lorg/json/JSONArray;
    .restart local v0    # "content":Ljava/lang/Object;
    :goto_c
    invoke-virtual {v14, v8, v0}, Lcom/mimax/ai/MainActivity;->jm(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v11, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1206
    const-string v1, ""

    if-nez p1, :cond_1a

    .line 1207
    iget-object v2, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v2, v2, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1208
    iget-object v2, v14, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1209
    iput-object v1, v14, Lcom/mimax/ai/MainActivity;->draft:Ljava/lang/String;

    .line 1210
    const/4 v2, 0x0

    iput-object v2, v14, Lcom/mimax/ai/MainActivity;->attImg:Ljava/lang/String;

    iput-object v2, v14, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    iput-object v2, v14, Lcom/mimax/ai/MainActivity;->attThumb:Landroid/graphics/Bitmap;

    .line 1212
    :cond_1a
    new-instance v2, Lcom/mimax/ai/Store$Msg;

    invoke-direct {v2, v7, v1}, Lcom/mimax/ai/Store$Msg;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v9, v2

    .line 1213
    .local v9, "am":Lcom/mimax/ai/Store$Msg;
    iget-object v1, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v1, v1, Lcom/mimax/ai/Store$Chat;->msgs:Ljava/util/ArrayList;

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1214
    iget-object v1, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/mimax/ai/Store$Chat;->ts:J

    .line 1215
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->fillMsgs()V

    .line 1216
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->updateAtt()V

    .line 1217
    iget-object v1, v14, Lcom/mimax/ai/MainActivity;->title:Landroid/widget/TextView;

    iget-object v2, v14, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v2, v2, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1218
    iget-object v8, v14, Lcom/mimax/ai/MainActivity;->lastTv:Landroid/widget/TextView;

    .line 1219
    .local v8, "tvv":Landroid/widget/TextView;
    const-string v1, "\u2026"

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1220
    const/4 v1, 0x1

    iput-boolean v1, v14, Lcom/mimax/ai/MainActivity;->busy:Z

    .line 1221
    new-array v2, v1, [Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v3

    iput-object v2, v14, Lcom/mimax/ai/MainActivity;->cancel:[Z

    .line 1222
    iget-object v6, v14, Lcom/mimax/ai/MainActivity;->cancel:[Z

    .line 1223
    .local v6, "cn":[Z
    iget-object v2, v14, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    const-string v3, "\u0625\u064a\u0642\u0627\u0641"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1224
    const-string v2, "stream"

    invoke-static {v2, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v17

    .line 1225
    .local v17, "stream":Z
    invoke-static {}, Lcom/mimax/ai/Store;->key()Ljava/lang/String;

    move-result-object v18

    .line 1226
    .local v18, "key":Ljava/lang/String;
    invoke-static {}, Lcom/mimax/ai/Store;->temp()D

    move-result-wide v19

    .line 1227
    .local v19, "temp":D
    move-object v5, v11

    .line 1229
    .local v5, "fm":Lorg/json/JSONArray;
    new-instance v7, Ljava/lang/Thread;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;

    move-object v1, v3

    move-object/from16 v2, p0

    move-object/from16 v21, v0

    move-object v0, v3

    .end local v0    # "content":Ljava/lang/Object;
    .local v21, "content":Ljava/lang/Object;
    move-object/from16 v3, v18

    move-object/from16 v22, v6

    move-object v14, v7

    .end local v6    # "cn":[Z
    .local v22, "cn":[Z
    move-wide/from16 v6, v19

    move-object/from16 v23, v8

    .end local v8    # "tvv":Landroid/widget/TextView;
    .local v23, "tvv":Landroid/widget/TextView;
    move/from16 v8, v17

    move-object/from16 v24, v9

    .end local v9    # "am":Lcom/mimax/ai/Store$Msg;
    .local v24, "am":Lcom/mimax/ai/Store$Msg;
    move-object/from16 v25, v10

    .end local v10    # "hist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/Store$Msg;>;"
    .local v25, "hist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mimax/ai/Store$Msg;>;"
    move-object/from16 v10, v23

    move-object/from16 v26, v11

    .end local v11    # "msgs":Lorg/json/JSONArray;
    .local v26, "msgs":Lorg/json/JSONArray;
    move-object/from16 v11, v22

    move-object/from16 v27, v12

    .end local v12    # "aud":Ljava/lang/String;
    .local v27, "aud":Ljava/lang/String;
    move/from16 v12, p1

    move-object/from16 v28, v13

    .end local v13    # "img":Ljava/lang/String;
    .local v28, "img":Ljava/lang/String;
    move-object v13, v15

    invoke-direct/range {v1 .. v13}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda59;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;DZLcom/mimax/ai/Store$Msg;Landroid/widget/TextView;[ZZLcom/mimax/ai/Store$Msg;)V

    invoke-direct {v14, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1249
    invoke-virtual {v14}, Ljava/lang/Thread;->start()V

    .line 1250
    return-void
.end method

.method setPage(Landroid/widget/LinearLayout;)V
    .locals 4
    .param p1, "p"    # Landroid/widget/LinearLayout;

    .line 623
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 624
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 625
    .local v0, "sv":Landroid/widget/ScrollView;
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 626
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    invoke-virtual {p0, p1}, Lcom/mimax/ai/MainActivity;->applyFonts(Landroid/view/View;)V

    .line 628
    return-void
.end method

.method showChat()V
    .locals 16

    .line 868
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mimax/ai/MainActivity;->draft:Ljava/lang/String;

    .line 869
    :cond_0
    const-string v1, "chat"

    iput-object v1, v0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    .line 870
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    .line 871
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/mimax/ai/MainActivity;->selNav(I)V

    .line 872
    iget-object v3, v0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/mimax/ai/MainActivity;->cur:Lcom/mimax/ai/Store$Chat;

    iget-object v3, v3, Lcom/mimax/ai/Store$Chat;->title:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v3, "Mi_Max Ai"

    :goto_0
    const/4 v4, 0x1

    invoke-virtual {v0, v3, v2, v4}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 873
    iget-object v3, v0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 875
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 876
    .local v3, "col":Landroid/widget/LinearLayout;
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 877
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/mimax/ai/MainActivity;->msgScroll:Landroid/widget/ScrollView;

    .line 878
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    .line 879
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 880
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    const/16 v6, 0xc

    invoke-virtual {v0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    const/16 v9, 0x8

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v5, v7, v8, v6, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 881
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->msgScroll:Landroid/widget/ScrollView;

    iget-object v6, v0, Lcom/mimax/ai/MainActivity;->msgBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 882
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->msgScroll:Landroid/widget/ScrollView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 884
    iget v5, v0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v6, 0x41500000    # 13.0f

    const-string v10, ""

    invoke-virtual {v0, v10, v5, v6}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    .line 885
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    const/16 v6, 0xe

    invoke-virtual {v0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v0, v6}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v5, v10, v11, v6, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 886
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    iget v6, v0, Lcom/mimax/ai/MainActivity;->SF2:I

    const/16 v10, 0xa

    invoke-virtual {v0, v6, v10, v2}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 887
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 888
    iget-object v5, v0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    new-instance v6, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda63;

    invoke-direct {v6, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda63;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 893
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 894
    .local v5, "ap":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v0, v10}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v11

    const/4 v12, 0x4

    invoke-virtual {v0, v12}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v0, v10}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v5, v11, v12, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 895
    iget-object v11, v0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    invoke-virtual {v3, v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 897
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 898
    .local v11, "bar":Landroid/widget/LinearLayout;
    const/16 v12, 0x50

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 899
    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v0, v9}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v11, v12, v13, v14, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 900
    new-instance v9, Landroid/widget/Button;

    invoke-direct {v9, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 901
    .local v9, "pic":Landroid/widget/Button;
    const-string v12, "\ud83d\udcf7"

    invoke-virtual {v9, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 902
    const/high16 v12, 0x41900000    # 18.0f

    invoke-virtual {v9, v12}, Landroid/widget/Button;->setTextSize(F)V

    .line 903
    iget v13, v0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v14, v0, Lcom/mimax/ai/MainActivity;->LN:I

    const/16 v15, 0x16

    invoke-virtual {v0, v13, v15, v14}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 904
    invoke-virtual {v9, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 905
    new-instance v13, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda64;

    invoke-direct {v13, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda64;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-virtual {v9, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 906
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x2e

    invoke-virtual {v0, v14}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v0, v14}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v13, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 907
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    .line 908
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    invoke-virtual {v2, v12}, Landroid/widget/Button;->setTextSize(F)V

    .line 909
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 910
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    new-instance v7, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda65;

    invoke-direct {v7, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda65;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 911
    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    iget-boolean v2, v2, Lcom/mimax/ai/MainActivity$Rec;->on:Z

    if-eqz v2, :cond_2

    move v2, v4

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 912
    .local v2, "recording":Z
    :goto_1
    iget-object v7, v0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    if-eqz v2, :cond_3

    const-string v12, "\u25a0"

    goto :goto_2

    :cond_3
    const-string v12, "\ud83c\udfa4"

    :goto_2
    invoke-virtual {v7, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 913
    iget-object v7, v0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    if-eqz v2, :cond_4

    iget v12, v0, Lcom/mimax/ai/MainActivity;->ON:I

    goto :goto_3

    :cond_4
    iget v12, v0, Lcom/mimax/ai/MainActivity;->TX:I

    :goto_3
    invoke-virtual {v7, v12}, Landroid/widget/Button;->setTextColor(I)V

    .line 914
    iget-object v7, v0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    if-eqz v2, :cond_5

    iget v12, v0, Lcom/mimax/ai/MainActivity;->ER:I

    goto :goto_4

    :cond_5
    iget v12, v0, Lcom/mimax/ai/MainActivity;->SF:I

    :goto_4
    if-eqz v2, :cond_6

    const/4 v13, 0x0

    goto :goto_5

    :cond_6
    iget v13, v0, Lcom/mimax/ai/MainActivity;->LN:I

    :goto_5
    invoke-virtual {v0, v12, v15, v13}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 915
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v14}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v0, v14}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v7, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 916
    .local v7, "mp":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v12, 0x6

    invoke-virtual {v0, v12}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 917
    iget-object v13, v0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    invoke-virtual {v11, v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 918
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    .line 919
    iget-object v13, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    const-string v14, "\u0627\u0643\u062a\u0628 \u0631\u0633\u0627\u0644\u062a\u0643\u2026"

    invoke-virtual {v13, v14}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 920
    iget-object v13, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    iget v14, v0, Lcom/mimax/ai/MainActivity;->MUT:I

    invoke-virtual {v13, v14}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 921
    iget-object v13, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    iget v14, v0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v13, v14}, Landroid/widget/EditText;->setTextColor(I)V

    .line 922
    iget-object v13, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    const/high16 v14, 0x41780000    # 15.5f

    invoke-virtual {v13, v14}, Landroid/widget/EditText;->setTextSize(F)V

    .line 923
    iget-object v13, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    iget v14, v0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v1, v0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {v0, v14, v15, v1}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 924
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    const/16 v13, 0x10

    invoke-virtual {v0, v13}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v0, v10}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v15

    invoke-virtual {v0, v13}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v0, v10}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v1, v14, v15, v13, v10}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 925
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    const/4 v10, 0x5

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 926
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 927
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    const v4, 0x24001

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 929
    iget-object v1, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->draft:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 930
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    invoke-direct {v1, v4, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 931
    .local v1, "ip":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v0, v12}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v12}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v1, v8, v4, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 932
    iget-object v8, v0, Lcom/mimax/ai/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v11, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 933
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    .line 934
    iget-object v8, v0, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    invoke-virtual {v8, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 935
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    iget v8, v0, Lcom/mimax/ai/MainActivity;->ON:I

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setTextColor(I)V

    .line 936
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    iget-boolean v8, v0, Lcom/mimax/ai/MainActivity;->busy:Z

    if-eqz v8, :cond_7

    const-string v8, "\u0625\u064a\u0642\u0627\u0641"

    goto :goto_6

    :cond_7
    const-string v8, "\u0625\u0631\u0633\u0627\u0644"

    :goto_6
    invoke-virtual {v4, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 937
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    iget v8, v0, Lcom/mimax/ai/MainActivity;->AC:I

    const/16 v10, 0x16

    const/4 v12, 0x0

    invoke-virtual {v0, v8, v10, v12}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 938
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 939
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    new-instance v8, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda66;

    invoke-direct {v8, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda66;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 940
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->sendBtn:Landroid/widget/Button;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x2e

    invoke-virtual {v0, v10}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v8, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 941
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v4, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 943
    iget-object v4, v0, Lcom/mimax/ai/MainActivity;->content:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 944
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->fillMsgs()V

    .line 945
    invoke-virtual/range {p0 .. p0}, Lcom/mimax/ai/MainActivity;->updateAtt()V

    .line 946
    return-void
.end method

.method showDl()V
    .locals 8

    .line 1516
    const-string v0, "dl"

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    .line 1517
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    .line 1518
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->selNav(I)V

    .line 1519
    const-string v0, "\u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 1520
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1521
    .local v0, "p":Landroid/widget/LinearLayout;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u0635\u0642 \u0631\u0627\u0628\u0637 \u0641\u064a\u062f\u064a\u0648 \u0645\u0646 \u062a\u064a\u0643 \u062a\u0648\u0643"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "dlApi"

    const-string v3, ""

    invoke-static {v2, v3}, Lcom/mimax/ai/Store;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v3, " \u0623\u0648 \u0623\u064a \u0645\u0648\u0642\u0639 \u064a\u062f\u0639\u0645\u0647 \u062e\u0627\u062f\u0645 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u0630\u064a \u0623\u0636\u0641\u062a\u0647"

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". \u062d\u0645\u0651\u0644 \u0641\u0642\u0637 \u0645\u0627 \u064a\u062d\u0642 \u0644\u0643 \u062a\u0646\u0632\u064a\u0644\u0647."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1523
    const/4 v6, 0x0

    const/4 v7, 0x1

    const-string v4, "\u0631\u0627\u0628\u0637 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    const-string v5, ""

    move-object v2, p0

    move-object v3, v0

    invoke-virtual/range {v2 .. v7}, Lcom/mimax/ai/MainActivity;->field(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/widget/EditText;

    move-result-object v1

    .line 1524
    .local v1, "u":Landroid/widget/EditText;
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1525
    .local v2, "res":Landroid/widget/LinearLayout;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1526
    iget v3, p0, Lcom/mimax/ai/MainActivity;->AC:I

    iget v4, p0, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0, v1, v2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/EditText;Landroid/widget/LinearLayout;)V

    const-string v6, "\u062c\u0644\u0628 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    invoke-virtual {p0, v6, v3, v4, v5}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1541
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1542
    .local v3, "rp":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v4, 0xc

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1543
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1544
    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 1545
    return-void
.end method

.method showError(Ljava/lang/String;)V
    .locals 3
    .param p1, "m"    # Ljava/lang/String;

    .line 486
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->gb()Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimax/ai/MainActivity$GB;->setMessage(Ljava/lang/CharSequence;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    const-string v1, "\u062d\u0633\u0646\u0627\u064b"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mimax/ai/MainActivity$GB;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Lcom/mimax/ai/MainActivity$GB;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$GB;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method showFiles()V
    .locals 1

    .line 845
    const-string v0, "files"

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    .line 846
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    .line 847
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->selNav(I)V

    .line 848
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->screens:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 849
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->files:Lcom/mimax/ai/FileScreen;

    invoke-virtual {v0}, Lcom/mimax/ai/FileScreen;->openRoot()V

    .line 850
    return-void
.end method

.method showHist()V
    .locals 7

    .line 1448
    const-string v0, "hist"

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    .line 1449
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    .line 1450
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->selNav(I)V

    .line 1451
    const-string v0, "\u0633\u062c\u0644 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 1452
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1453
    .local v0, "p":Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1454
    .local v1, "s":Landroid/widget/EditText;
    const-string v2, "\u0628\u062d\u062b \u0641\u064a \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1455
    iget v2, p0, Lcom/mimax/ai/MainActivity;->MUT:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1456
    iget v2, p0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1457
    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v3, p0, Lcom/mimax/ai/MainActivity;->LN:I

    const/16 v4, 0xa

    invoke-virtual {p0, v2, v4, v3}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1458
    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {p0, v4}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v5, v6, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1459
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1460
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1461
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1462
    .local v4, "list":Landroid/widget/LinearLayout;
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1463
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1464
    .local v3, "lp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1465
    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1466
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0, v4}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda34;-><init>(Lcom/mimax/ai/MainActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1467
    const-string v2, ""

    invoke-virtual {p0, v4, v2}, Lcom/mimax/ai/MainActivity;->drawHist(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 1468
    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 1469
    return-void
.end method

.method showSettings()V
    .locals 6

    .line 1602
    const-string v0, "set"

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->tab:Ljava/lang/String;

    .line 1603
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->sub:Ljava/lang/String;

    .line 1604
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->selNav(I)V

    .line 1605
    const-string v0, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/mimax/ai/MainActivity;->header(Ljava/lang/String;ZZ)V

    .line 1606
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->page()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1607
    .local v0, "p":Landroid/widget/LinearLayout;
    invoke-static {}, Lcom/mimax/ai/Store;->profileName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\u0627\u0633\u0645 \u0645\u062d\u0644\u064a \u0627\u062e\u062a\u064a\u0627\u0631\u064a"

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/mimax/ai/Store;->profileName()Ljava/lang/String;

    move-result-object v2

    :goto_0
    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda39;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "USR"

    const-string v5, "\u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062e\u0635\u064a"

    invoke-virtual {p0, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1608
    invoke-static {}, Lcom/mimax/ai/Store;->hasCustomKey()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\u062a\u0633\u062a\u062e\u062f\u0645 \u0645\u0641\u062a\u0627\u062d\u0643 \u0627\u0644\u062e\u0627\u0635"

    goto :goto_1

    :cond_1
    const-string v2, "\u064a\u0639\u0645\u0644 \u0628\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0627\u0644\u0645\u062f\u0645\u062c"

    :goto_1
    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "API"

    const-string v5, "\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {p0, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1609
    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "\u0627\u062e\u062a\u064a\u0627\u0631 \u062a\u0644\u0642\u0627\u0626\u064a"

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/mimax/ai/Store;->model()Ljava/lang/String;

    move-result-object v2

    :goto_2
    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "MDL"

    const-string v5, "\u0627\u0644\u0646\u0645\u0627\u0630\u062c \u0627\u0644\u0645\u062c\u0627\u0646\u064a\u0629"

    invoke-virtual {p0, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1610
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda23;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "TXT"

    const-string v4, "\u0627\u0644\u0628\u0631\u0645\u0628\u062a"

    const-string v5, "\u062a\u0639\u0644\u064a\u0645\u0627\u062a \u062a\u062d\u0633\u0651\u0646 \u0623\u0633\u0644\u0648\u0628 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1611
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0645\u0627 \u064a\u062a\u0630\u0643\u0631\u0647 \u0639\u0646\u0643 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mimax/ai/MainActivity;->mem:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "MEM"

    const-string v5, "\u0627\u0644\u0630\u0627\u0643\u0631\u0629"

    invoke-virtual {p0, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1612
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "DL"

    const-string v4, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    const-string v5, "\u062e\u0627\u062f\u0645 \u062a\u0646\u0632\u064a\u0644 \u0644\u0645\u0648\u0627\u0642\u0639 \u0645\u062b\u0644 \u064a\u0648\u062a\u064a\u0648\u0628"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1613
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda26;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "WEB"

    const-string v4, "\u0627\u0644\u0645\u062a\u0635\u0641\u062d \u0627\u0644\u0645\u062f\u0645\u062c"

    const-string v5, "\u062a\u0635\u0641\u062d \u0627\u0644\u0645\u0648\u0627\u0642\u0639 \u0648\u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a \u062f\u0627\u062e\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1614
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "WEB+"

    const-string v4, "\u0627\u062e\u062a\u0635\u0627\u0631\u0627\u062a \u0627\u0644\u0645\u0648\u0627\u0642\u0639"

    const-string v5, "\u0639\u0631\u0636 \u0648\u0625\u062f\u0627\u0631\u0629 \u0623\u0633\u0645\u0627\u0621 \u0627\u0644\u0645\u0648\u0627\u0642\u0639 \u0627\u0644\u0645\u062d\u0641\u0648\u0638\u0629 \u0641\u064a \u0627\u0644\u0645\u062a\u0635\u0641\u062d"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1615
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "TERM"

    const-string v4, "Terminal \u0645\u062d\u0644\u064a"

    const-string v5, "\u062a\u0634\u063a\u064a\u0644 pkg \u0648apt \u0648pip \u0648npm \u0639\u0628\u0631 Termux \u0628\u0639\u062f \u0627\u0644\u0631\u0628\u0637"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1616
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "AGENT"

    const-string v4, "AI Agent"

    const-string v5, "\u062a\u062d\u0644\u064a\u0644 \u0645\u0644\u0641\u0627\u062a \u0645\u0633\u0627\u062d\u0629 \u0627\u0644\u0639\u0645\u0644 \u0648\u0625\u0646\u0634\u0627\u0621 \u062a\u0639\u062f\u064a\u0644\u0627\u062a \u0628\u0645\u0648\u0627\u0641\u0642\u062a\u0643"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1617
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda50;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda50;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "MT1"

    const-string v4, "\u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a \u0648AI Extension Creator"

    const-string v5, "\u0645\u062a\u062c\u0631 \u0627\u0644\u0625\u0636\u0627\u0641\u0627\u062a \u0648\u0627\u0644\u0635\u0644\u0627\u062d\u064a\u0627\u062a \u0648\u0627\u0644\u062a\u062d\u062f\u064a\u062b \u0648\u0627\u0644\u0627\u0633\u062a\u0639\u0627\u062f\u0629"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1618
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda61;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda61;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "MT1+"

    const-string v4, "AI Extension Creator"

    const-string v5, "\u0625\u0646\u0634\u0627\u0621 \u0625\u0636\u0627\u0641\u0627\u062a \u0628\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1619
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda72;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda72;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "LAB"

    const-string v4, "Device Lab"

    const-string v5, "\u0641\u062d\u0635 ABI \u0648Android \u0648ADB \u0648\u0642\u062f\u0631\u0627\u062a \u0627\u0644\u062c\u0647\u0627\u0632"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1620
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda83;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda83;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "IDE"

    const-string v4, "Developer Studio"

    const-string v5, "\u0645\u062d\u0631\u0631\u0627\u062a HTML \u0648Python \u0648\u062a\u062d\u0648\u064a\u0644 \u0627\u0644\u0645\u0634\u0627\u0631\u064a\u0639 \u0625\u0644\u0649 APK"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1621
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda94;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda94;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "THEME"

    const-string v4, "Theme Studio"

    const-string v5, "\u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0648\u0625\u0646\u0634\u0627\u0621 \u062b\u064a\u0645\u0627\u062a \u0645\u0633\u062a\u0642\u0644\u0629 \u0628\u0635\u064a\u063a\u0629 .mt_1"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1622
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda105;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda105;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "PC"

    const-string v4, "\u0627\u062a\u0635\u0627\u0644 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631"

    const-string v5, "ADB \u0648Fastboot \u0639\u0628\u0631 \u0627\u0644\u0643\u0645\u0628\u064a\u0648\u062a\u0631 \u0639\u0644\u0649 \u0646\u0641\u0633 \u0627\u0644\u0634\u0628\u0643\u0629"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1623
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda116;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda116;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "BACKUP"

    const-string v4, "\u0627\u0644\u0646\u0633\u062e \u0627\u0644\u0627\u062d\u062a\u064a\u0627\u0637\u064a"

    const-string v5, "\u062a\u0635\u062f\u064a\u0631 \u0648\u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u0648\u0627\u0644\u0630\u0627\u0643\u0631\u0629 \u0648\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1624
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    const-string v3, "\u0632\u062c\u0627\u062c \u0633\u0627\u0626\u0644"

    goto :goto_3

    :cond_3
    iget v3, p0, Lcom/mimax/ai/MainActivity;->style:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_4

    const-string v3, "Material 3"

    goto :goto_3

    :cond_4
    const-string v3, "\u0639\u0627\u062f\u064a"

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2014 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mimax/ai/MainActivity;->th:Lcom/mimax/ai/Theme;

    iget-object v3, v3, Lcom/mimax/ai/Theme;->nameAr:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v4, "UI"

    const-string v5, "\u0627\u0644\u0645\u0638\u0647\u0631"

    invoke-virtual {p0, v4, v5, v2, v3}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1625
    new-instance v2, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v3, "DEV"

    const-string v4, "\u0627\u0644\u0645\u0637\u0648\u0631 \u0648\u0627\u0644\u0634\u0643\u0627\u0648\u0649"

    const-string v5, "\u0645\u062d\u0645\u062f \u0627\u0644\u0633\u0639\u064a\u062f \u0639\u0644\u064a"

    invoke-virtual {p0, v3, v4, v5, v2}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1626
    const-string v2, "devOpts"

    invoke-static {v2, v1}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/mimax/ai/MainActivity;)V

    const-string v2, "DEV+"

    const-string v3, "\u062e\u064a\u0627\u0631\u0627\u062a \u0627\u0644\u0645\u0637\u0648\u0631"

    const-string v4, "\u0623\u0644\u0648\u0627\u0646 \u0645\u062e\u0635\u0635\u0629 \u0644\u0643\u0644 \u0639\u0646\u0635\u0631"

    invoke-virtual {p0, v2, v3, v4, v1}, Lcom/mimax/ai/MainActivity;->row(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1627
    :cond_5
    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->setPage(Landroid/widget/LinearLayout;)V

    .line 1628
    return-void
.end method

.method showVideo(Landroid/widget/LinearLayout;Lcom/mimax/ai/Api$Video;)V
    .locals 7
    .param p1, "res"    # Landroid/widget/LinearLayout;
    .param p2, "vd"    # Lcom/mimax/ai/Api$Video;

    .line 1548
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1549
    iget-object v0, p2, Lcom/mimax/ai/Api$Video;->cover:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1550
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1551
    .local v0, "iv":Landroid/widget/ImageView;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 1552
    const/16 v1, 0xf0

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 1553
    iget-object v1, p2, Lcom/mimax/ai/Api$Video;->cover:Ljava/lang/String;

    .line 1554
    .local v1, "cu":Ljava/lang/String;
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda51;

    invoke-direct {v3, p0, v1, v0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda51;-><init>(Lcom/mimax/ai/MainActivity;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1561
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 1562
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1564
    .end local v0    # "iv":Landroid/widget/ImageView;
    .end local v1    # "cu":Ljava/lang/String;
    :cond_0
    iget-object v0, p2, Lcom/mimax/ai/Api$Video;->title:Ljava/lang/String;

    if-nez v0, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    iget-object v0, p2, Lcom/mimax/ai/Api$Video;->title:Ljava/lang/String;

    :goto_0
    iget v1, p0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {p0, v0, v1, v2}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v0

    .line 1565
    .local v0, "t":Landroid/widget/TextView;
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1566
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1567
    iget-object v1, p2, Lcom/mimax/ai/Api$Video;->items:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/Api$Item;

    .line 1568
    .local v2, "it":Lcom/mimax/ai/Api$Item;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062a\u0646\u0632\u064a\u0644: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/mimax/ai/Api$Item;->label:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/mimax/ai/MainActivity;->AC:I

    iget v5, p0, Lcom/mimax/ai/MainActivity;->ON:I

    new-instance v6, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda52;

    invoke-direct {v6, p0, v2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda52;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Api$Item;)V

    invoke-virtual {p0, v3, v4, v5, v6}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1569
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0641\u062a\u062d \u0641\u064a \u0627\u0644\u0645\u062a\u0635\u0641\u062d: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/mimax/ai/Api$Item;->label:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    iget v5, p0, Lcom/mimax/ai/MainActivity;->TX:I

    new-instance v6, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda53;

    invoke-direct {v6, p0, v2}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda53;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/Api$Item;)V

    invoke-virtual {p0, v3, v4, v5, v6}, Lcom/mimax/ai/MainActivity;->btn(Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1573
    .end local v2    # "it":Lcom/mimax/ai/Api$Item;
    goto :goto_1

    .line 1574
    :cond_2
    return-void
.end method

.method small(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 4
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "l"    # Landroid/view/View$OnClickListener;

    .line 566
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 567
    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 568
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 569
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 570
    iget v2, p0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 571
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 572
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 573
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 574
    iget v1, p0, Lcom/mimax/ai/MainActivity;->SF2:I

    const/16 v2, 0xe

    iget v3, p0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {p0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 575
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 576
    return-object v0
.end method

.method speak(Ljava/lang/String;)V
    .locals 5
    .param p1, "t"    # Ljava/lang/String;

    .line 1043
    const-string v0, "```[\\s\\S]*?```"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->pendingSpeak:Ljava/lang/String;

    .line 1044
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_0

    .line 1045
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    new-instance v1, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda41;-><init>(Lcom/mimax/ai/MainActivity;)V

    invoke-direct {v0, p0, v1}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    goto :goto_0

    .line 1052
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->pendingSpeak:Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "mm"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    .line 1054
    :goto_0
    return-void
.end method

.method startRec()V
    .locals 4

    .line 1400
    new-instance v0, Lcom/mimax/ai/MainActivity$Rec;

    invoke-direct {v0}, Lcom/mimax/ai/MainActivity$Rec;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    .line 1401
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$Rec;->start()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "\u062a\u0639\u0630\u0631 \u0628\u062f\u0621 \u0627\u0644\u062a\u0633\u062c\u064a\u0644"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    return-void

    .line 1402
    :cond_0
    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    .line 1403
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    const-string v1, "\u25a0"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1404
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    iget v1, p0, Lcom/mimax/ai/MainActivity;->ON:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 1405
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    iget v1, p0, Lcom/mimax/ai/MainActivity;->ER:I

    const/16 v2, 0x16

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1406
    new-instance v0, Lcom/mimax/ai/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/mimax/ai/MainActivity$3;-><init>(Lcom/mimax/ai/MainActivity;)V

    iput-object v0, p0, Lcom/mimax/ai/MainActivity;->recTick:Ljava/lang/Runnable;

    .line 1414
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->recTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1415
    return-void
.end method

.method stopRec()V
    .locals 6

    .line 1418
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    if-nez v0, :cond_0

    return-void

    .line 1419
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    .line 1420
    .local v0, "r":Lcom/mimax/ai/MainActivity$Rec;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    .line 1421
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->recTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1422
    invoke-virtual {v0}, Lcom/mimax/ai/MainActivity$Rec;->stop()[B

    move-result-object v1

    .line 1423
    .local v1, "wav":[B
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/mimax/ai/MainActivity$Rec;->t0:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int v2, v2

    iput v2, p0, Lcom/mimax/ai/MainActivity;->attDur:I

    .line 1424
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    if-eqz v2, :cond_1

    .line 1425
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    const-string v3, "\ud83c\udfa4"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1426
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    iget v3, p0, Lcom/mimax/ai/MainActivity;->TX:I

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 1427
    iget-object v2, p0, Lcom/mimax/ai/MainActivity;->micBtn:Landroid/widget/Button;

    iget v3, p0, Lcom/mimax/ai/MainActivity;->SF:I

    const/16 v4, 0x16

    iget v5, p0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {p0, v3, v4, v5}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1429
    :cond_1
    if-eqz v1, :cond_2

    array-length v2, v1

    const/16 v3, 0x3eac

    if-le v2, v3, :cond_2

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    goto :goto_0

    .line 1430
    :cond_2
    const-string v2, "\u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0642\u0635\u064a\u0631 \u062c\u062f\u0627\u064b"

    invoke-virtual {p0, v2}, Lcom/mimax/ai/MainActivity;->toast(Ljava/lang/String;)V

    .line 1431
    :goto_0
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->updateAtt()V

    .line 1432
    return-void
.end method

.method swatch(I)Landroid/graphics/drawable/Drawable;
    .locals 3
    .param p1, "c"    # I

    .line 1889
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1890
    .local v0, "g":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1891
    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1892
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v1

    const v2, -0x77777778

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1893
    return-object v0
.end method

.method toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 358
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method toggle(Ljava/lang/String;ZLjava/lang/String;)Landroid/view/View;
    .locals 10
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "v"    # Z
    .param p3, "key"    # Ljava/lang/String;

    .line 463
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 464
    .local v0, "r":Landroid/widget/LinearLayout;
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 465
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 466
    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v4, p0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {p0, v2, v1, v4}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 467
    iget v1, p0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, p1, v1, v2}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v1

    .line 468
    .local v1, "l":Landroid/widget/TextView;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, -0x2

    invoke-direct {v2, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 469
    new-instance v2, Landroid/widget/Switch;

    invoke-direct {v2, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 470
    .local v2, "sw":Landroid/widget/Switch;
    invoke-virtual {v2, p2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 471
    const v4, 0x10100a0

    filled-new-array {v4}, [I

    move-result-object v4

    new-array v5, v5, [I

    filled-new-array {v4, v5}, [[I

    move-result-object v4

    .line 472
    .local v4, "sts":[[I
    new-instance v5, Landroid/content/res/ColorStateList;

    const v7, -0x19191a

    const/4 v8, -0x1

    filled-new-array {v8, v7}, [I

    move-result-object v7

    invoke-direct {v5, v4, v7}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v2, v5}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 473
    new-instance v5, Landroid/content/res/ColorStateList;

    iget v7, p0, Lcom/mimax/ai/MainActivity;->AC:I

    const v9, 0x66888888

    filled-new-array {v7, v9}, [I

    move-result-object v7

    invoke-direct {v5, v4, v7}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v2, v5}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V

    .line 474
    new-instance v5, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda95;

    invoke-direct {v5, p3}, Lcom/mimax/ai/MainActivity$$ExternalSyntheticLambda95;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 475
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 476
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 477
    .local v5, "p":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 478
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    return-object v0
.end method

.method toggleCb(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/view/View;
    .locals 9
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "v"    # Z
    .param p3, "l"    # Landroid/widget/CompoundButton$OnCheckedChangeListener;

    .line 591
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 592
    .local v0, "r":Landroid/widget/LinearLayout;
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 593
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 594
    iget v2, p0, Lcom/mimax/ai/MainActivity;->SF:I

    iget v4, p0, Lcom/mimax/ai/MainActivity;->LN:I

    invoke-virtual {p0, v2, v1, v4}, Lcom/mimax/ai/MainActivity;->rr(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 595
    iget v1, p0, Lcom/mimax/ai/MainActivity;->TX:I

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, p1, v1, v2}, Lcom/mimax/ai/MainActivity;->tv(Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, -0x2

    invoke-direct {v2, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    new-instance v1, Landroid/widget/Switch;

    invoke-direct {v1, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 597
    .local v1, "sw":Landroid/widget/Switch;
    invoke-virtual {v1, p2}, Landroid/widget/Switch;->setChecked(Z)V

    .line 598
    const v2, 0x10100a0

    filled-new-array {v2}, [I

    move-result-object v2

    new-array v4, v5, [I

    filled-new-array {v2, v4}, [[I

    move-result-object v2

    .line 599
    .local v2, "sts":[[I
    new-instance v4, Landroid/content/res/ColorStateList;

    const v5, -0x19191a

    const/4 v7, -0x1

    filled-new-array {v7, v5}, [I

    move-result-object v5

    invoke-direct {v4, v2, v5}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 600
    new-instance v4, Landroid/content/res/ColorStateList;

    iget v5, p0, Lcom/mimax/ai/MainActivity;->AC:I

    const v8, 0x66888888

    filled-new-array {v5, v8}, [I

    move-result-object v5

    invoke-direct {v4, v2, v5}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setTrackTintList(Landroid/content/res/ColorStateList;)V

    .line 601
    invoke-virtual {v1, p3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 602
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 603
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 604
    .local v4, "p":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0, v3}, Lcom/mimax/ai/MainActivity;->dp(I)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 605
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 606
    return-object v0
.end method

.method toggleMic()V
    .locals 3

    .line 1391
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    iget-boolean v0, v0, Lcom/mimax/ai/MainActivity$Rec;->on:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->stopRec()V

    return-void

    .line 1392
    :cond_0
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/mimax/ai/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 1393
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x2

    invoke-virtual {p0, v1, v0}, Lcom/mimax/ai/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 1394
    return-void

    .line 1396
    :cond_1
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->startRec()V

    .line 1397
    return-void
.end method

.method toks(Ljava/lang/String;)Ljava/util/HashSet;
    .locals 3
    .param p1, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1058
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1059
    .local v0, "h":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const-string v1, "[\\p{L}\\p{N}]{3,}"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 1060
    .local v1, "m":Ljava/util/regex/Matcher;
    :goto_0
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1061
    :cond_0
    return-object v0
.end method

.method tv(Ljava/lang/String;IF)Landroid/widget/TextView;
    .locals 1
    .param p1, "t"    # Ljava/lang/String;
    .param p2, "color"    # I
    .param p3, "sp"    # F

    .line 351
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 352
    .local v0, "v":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 354
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 355
    return-object v0
.end method

.method updateAtt()V
    .locals 8

    .line 1256
    iget-object v0, p0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 1257
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1258
    .local v0, "p":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->attImg:Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v1, "\u0635\u0648\u0631\u0629"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1259
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->attAud:Ljava/lang/String;

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0631\u0633\u0627\u0644\u0629 \u0635\u0648\u062a\u064a\u0629 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mimax/ai/MainActivity;->attDur:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u062b)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1260
    :cond_2
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    iget-boolean v1, v1, Lcom/mimax/ai/MainActivity$Rec;->on:Z

    if-eqz v1, :cond_3

    .line 1261
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0633\u062c\u064a\u0644\u2026 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v6, p0, Lcom/mimax/ai/MainActivity;->rec:Lcom/mimax/ai/MainActivity$Rec;

    iget-wide v6, v6, Lcom/mimax/ai/MainActivity$Rec;->t0:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u062b"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1262
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1263
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1264
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1266
    :cond_4
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0627\u0644\u0645\u0631\u0641\u0642\u0627\u062a: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " + "

    invoke-static {v4, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  \u2014 \u0627\u0636\u063a\u0637 \u0644\u0644\u0625\u0632\u0627\u0644\u0629"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1267
    iget-object v1, p0, Lcom/mimax/ai/MainActivity;->attInfo:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1269
    :goto_0
    return-void
.end method

.method useFont(Ljava/io/File;)V
    .locals 6
    .param p1, "f"    # Ljava/io/File;

    .line 1872
    :try_start_0
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 1873
    .local v0, "t":Landroid/graphics/Typeface;
    if-eqz v0, :cond_0

    .line 1874
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "font_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".ttf"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1875
    .local v1, "dst":Ljava/io/File;
    invoke-static {p1, v1}, Lcom/mimax/ai/ZipScreen;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 1876
    const-string v2, "fontFam"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "file:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mimax/ai/Store;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1877
    invoke-virtual {p0}, Lcom/mimax/ai/MainActivity;->applyLook()V

    .line 1880
    .end local v0    # "t":Landroid/graphics/Typeface;
    .end local v1    # "dst":Ljava/io/File;
    goto :goto_1

    .line 1873
    .restart local v0    # "t":Landroid/graphics/Typeface;
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "\u0645\u0644\u0641 \u062e\u0637 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local p1    # "f":Ljava/io/File;
    throw v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1878
    .end local v0    # "t":Landroid/graphics/Typeface;
    .restart local p1    # "f":Ljava/io/File;
    :catchall_0
    move-exception v0

    .line 1879
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u062a\u0639\u0630\u0631 \u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0627\u0644\u062e\u0637: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, "\u0627\u0644\u0645\u0644\u0641 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d \u0623\u0648 \u0644\u0627 \u064a\u0645\u0643\u0646 \u0642\u0631\u0627\u0621\u062a\u0647"

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mimax/ai/MainActivity;->showError(Ljava/lang/String;)V

    .line 1881
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_1
    return-void
.end method

.method watcher(Lcom/mimax/ai/MainActivity$Txt;)Landroid/text/TextWatcher;
    .locals 1
    .param p1, "t"    # Lcom/mimax/ai/MainActivity$Txt;

    .line 435
    new-instance v0, Lcom/mimax/ai/MainActivity$1;

    invoke-direct {v0, p0, p1}, Lcom/mimax/ai/MainActivity$1;-><init>(Lcom/mimax/ai/MainActivity;Lcom/mimax/ai/MainActivity$Txt;)V

    return-object v0
.end method
