.class public Lcom/mimax/ai/TerminalActivity;
.super Landroid/app/Activity;
.source "TerminalActivity.java"


# static fields
.field private static final REQUEST_IMPORT:I = 0x1c8e


# instance fields
.field private volatile commandRunning:Z

.field private input:Landroid/widget/EditText;

.field private log:Landroid/widget/LinearLayout;

.field private final records:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/TerminalSessionStore$Record;",
            ">;"
        }
    .end annotation
.end field

.field private resultReceiverRegistered:Z

.field private root:Landroid/widget/LinearLayout;

.field private scroll:Landroid/widget/ScrollView;

.field private selected:I

.field private final shells:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimax/ai/engine/Shell;",
            ">;"
        }
    .end annotation
.end field

.field private store:Lcom/mimax/ai/TerminalSessionStore;

.field private tabs:Landroid/widget/LinearLayout;

.field private final termuxResultEvents:Landroid/content/BroadcastReceiver;

.field private title:Landroid/widget/TextView;

.field private workspace:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimax/ai/TerminalActivity;->shells:Ljava/util/List;

    .line 44
    const/4 v0, -0x1

    iput v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    .line 51
    new-instance v0, Lcom/mimax/ai/TerminalActivity$1;

    invoke-direct {v0, p0}, Lcom/mimax/ai/TerminalActivity$1;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    iput-object v0, p0, Lcom/mimax/ai/TerminalActivity;->termuxResultEvents:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/mimax/ai/TerminalActivity;)V
    .locals 0
    .param p0, "x0"    # Lcom/mimax/ai/TerminalActivity;

    .line 38
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->drainTermuxResults()V

    return-void
.end method

.method private addSession()V
    .locals 3

    .line 162
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xc

    if-lt v0, v1, :cond_0

    .line 163
    const-string v0, "\u0627\u0644\u062d\u062f \u0627\u0644\u0623\u0642\u0635\u0649 12 \u062c\u0644\u0633\u0629 \u0645\u062d\u0641\u0648\u0638\u0629"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 164
    return-void

    .line 166
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u062c\u0644\u0633\u0629 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->workspace:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/mimax/ai/TerminalSessionStore;->create(Ljava/lang/String;Ljava/io/File;)Lcom/mimax/ai/TerminalSessionStore$Record;

    move-result-object v0

    .line 167
    .local v0, "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    invoke-static {p0}, Lcom/mimax/ai/TermuxBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/mimax/ai/TermuxBridge;->home()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    .line 168
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->shells:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/mimax/ai/TerminalActivity;->restoreShell(Lcom/mimax/ai/TerminalSessionStore$Record;)Lcom/mimax/ai/engine/Shell;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 171
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-direct {p0, v1}, Lcom/mimax/ai/TerminalActivity;->select(I)V

    .line 172
    return-void
.end method

.method private appendLine(Ljava/lang/String;IZ)V
    .locals 5
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "color"    # I
    .param p3, "save"    # Z

    .line 203
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 204
    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 207
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 208
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 209
    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 210
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->log:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->log:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/16 v2, 0x1f4

    if-le v1, v2, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->log:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_0

    .line 212
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v4, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda7;

    invoke-direct {v4, p0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda7;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 213
    if-eqz p3, :cond_1

    iget v1, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ltz v1, :cond_1

    iget v1, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    iget-object v4, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_1

    .line 214
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    iget v4, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/TerminalSessionStore$Record;

    .line 215
    .local v1, "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    iget-object v4, v1, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    iget-object v4, v1, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v2, :cond_1

    iget-object v2, v1, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 218
    .end local v1    # "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    :cond_1
    return-void
.end method

.method private build()V
    .locals 16

    .line 84
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    .line 85
    iget-object v1, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    iget-object v1, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    const/16 v3, 0x9

    invoke-direct {v0, v3}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x7

    invoke-direct {v0, v5}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v5}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 87
    iget-object v1, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    const/16 v3, 0x12

    const/16 v4, 0x18

    const/16 v5, 0xe

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 89
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    .local v1, "header":Landroid/widget/LinearLayout;
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 91
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/mimax/ai/TerminalActivity;->title:Landroid/widget/TextView;

    .line 92
    iget-object v4, v0, Lcom/mimax/ai/TerminalActivity;->title:Landroid/widget/TextView;

    const-string v5, "Mi_Max Ai \u2022 Terminal"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v4, v0, Lcom/mimax/ai/TerminalActivity;->title:Landroid/widget/TextView;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    iget-object v4, v0, Lcom/mimax/ai/TerminalActivity;->title:Landroid/widget/TextView;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 95
    iget-object v4, v0, Lcom/mimax/ai/TerminalActivity;->title:Landroid/widget/TextView;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 96
    iget-object v4, v0, Lcom/mimax/ai/TerminalActivity;->title:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2a

    invoke-direct {v0, v7}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v8

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v9, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    const-string v4, "+ \u062c\u0644\u0633\u0629"

    invoke-direct {v0, v4}, Lcom/mimax/ai/TerminalActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 98
    .local v4, "add":Landroid/widget/Button;
    new-instance v6, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda14;

    invoke-direct {v6, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda14;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    const-string v6, "\u0627\u0633\u062a\u064a\u0631\u0627\u062f"

    invoke-direct {v0, v6}, Lcom/mimax/ai/TerminalActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    .line 101
    .local v6, "importer":Landroid/widget/Button;
    new-instance v8, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda15;

    invoke-direct {v8, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda15;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    const-string v8, "\u062d\u0630\u0641"

    invoke-direct {v0, v8}, Lcom/mimax/ai/TerminalActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v8

    .line 104
    .local v8, "delete":Landroid/widget/Button;
    new-instance v11, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda1;

    invoke-direct {v11, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda1;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v8, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    const-string v11, "\u0627\u0644\u0645\u062d\u0631\u0643"

    invoke-direct {v0, v11}, Lcom/mimax/ai/TerminalActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v11

    .line 107
    .local v11, "engine":Landroid/widget/Button;
    new-instance v12, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda2;

    invoke-direct {v12, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda2;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v11, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    iget-object v12, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    new-instance v12, Landroid/widget/HorizontalScrollView;

    invoke-direct {v12, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 112
    .local v12, "tabScroll":Landroid/widget/HorizontalScrollView;
    invoke-virtual {v12, v9}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 113
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/mimax/ai/TerminalActivity;->tabs:Landroid/widget/LinearLayout;

    .line 114
    iget-object v13, v0, Lcom/mimax/ai/TerminalActivity;->tabs:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    iget-object v13, v0, Lcom/mimax/ai/TerminalActivity;->tabs:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v13}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 116
    iget-object v13, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v7

    invoke-direct {v14, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/mimax/ai/TerminalActivity;->scroll:Landroid/widget/ScrollView;

    .line 119
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/mimax/ai/TerminalActivity;->log:Landroid/widget/LinearLayout;

    .line 120
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->log:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->log:Landroid/widget/LinearLayout;

    const/4 v13, 0x4

    invoke-direct {v0, v13}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v14

    const/4 v15, 0x6

    invoke-direct {v0, v15}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v13

    const/16 v2, 0xa

    invoke-direct {v0, v2}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v3

    invoke-virtual {v7, v14, v15, v13, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 122
    iget-object v3, v0, Lcom/mimax/ai/TerminalActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->log:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 123
    iget-object v3, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 126
    .local v3, "commandBar":Landroid/widget/LinearLayout;
    const/16 v7, 0x10

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 127
    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    .line 128
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    const/4 v13, 0x1

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 129
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v7, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 130
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    const v13, -0x766a5b

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 131
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    const-string v13, "\u0627\u0643\u062a\u0628 \u0627\u0644\u0623\u0645\u0631..."

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 132
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setTextSize(F)V

    .line 133
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    const v13, -0xdfd6ca

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 134
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    invoke-direct {v0, v2}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v2}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v2

    invoke-virtual {v7, v13, v9, v2, v9}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 135
    iget-object v2, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    const v7, 0x80001

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 136
    iget-object v2, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x2f

    invoke-direct {v0, v13}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v13

    invoke-direct {v7, v9, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    const-string v2, "\u062a\u0646\u0641\u064a\u0630"

    invoke-direct {v0, v2}, Lcom/mimax/ai/TerminalActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 138
    .local v2, "run":Landroid/widget/Button;
    new-instance v7, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda3;

    invoke-direct {v7, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda3;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x4e

    invoke-direct {v0, v9}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v9

    const/16 v10, 0x2c

    invoke-direct {v0, v10}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v10

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    new-instance v9, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda4;

    invoke-direct {v9, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda4;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v7, v9}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 141
    iget-object v7, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    const-string v7, "\u0627\u0644\u0639\u0648\u062f\u0629 \u0625\u0644\u0649 Mi_Max Ai"

    invoke-direct {v0, v7}, Lcom/mimax/ai/TerminalActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v7

    .line 144
    .local v7, "back":Landroid/widget/Button;
    new-instance v9, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda5;

    invoke-direct {v9, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda5;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    iget-object v9, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x27

    invoke-direct {v0, v13}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v13

    invoke-direct {v10, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    iget-object v5, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Lcom/mimax/ai/TerminalActivity;->setContentView(Landroid/view/View;)V

    .line 147
    iget-object v5, v0, Lcom/mimax/ai/TerminalActivity;->root:Landroid/widget/LinearLayout;

    invoke-static {v0, v5}, Lcom/mimax/ai/AppPalette;->apply(Landroid/app/Activity;Landroid/view/View;)V

    .line 148
    return-void
.end method

.method private button(Ljava/lang/String;)Landroid/widget/Button;
    .locals 4
    .param p1, "text"    # Ljava/lang/String;

    .line 151
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 152
    .local v0, "b":Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 153
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 154
    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 155
    const/16 v2, 0x2e

    invoke-direct {p0, v2}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinWidth(I)V

    .line 156
    const/16 v2, 0x24

    invoke-direct {p0, v2}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 157
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/mimax/ai/TerminalActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v1, v2, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 158
    return-object v0
.end method

.method private deleteSession()V
    .locals 2

    .line 373
    iget v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ltz v0, :cond_2

    iget v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_1

    .line 374
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    iget v1, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 375
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->shells:Ljava/util/List;

    iget v1, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 376
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 377
    const/4 v0, -0x1

    iput v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    .line 378
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->addSession()V

    goto :goto_0

    .line 379
    :cond_1
    iget v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mimax/ai/TerminalActivity;->select(I)V

    .line 380
    :goto_0
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 381
    return-void

    .line 373
    :cond_2
    :goto_1
    return-void
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;

    .line 423
    const-string v0, "imported_file"

    .line 424
    .local v0, "name":Ljava/lang/String;
    :try_start_0
    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 425
    .local v1, "c":Landroid/database/Cursor;
    if-eqz v1, :cond_1

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 426
    const-string v2, "_display_name"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 427
    .local v2, "col":I
    if-ltz v2, :cond_1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v3

    goto :goto_1

    .line 424
    .end local v2    # "col":I
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_0

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_3
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "name":Ljava/lang/String;
    .end local p1    # "uri":Landroid/net/Uri;
    :cond_0
    :goto_0
    throw v2

    .line 429
    .restart local v0    # "name":Ljava/lang/String;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    .end local v1    # "c":Landroid/database/Cursor;
    :catch_0
    move-exception v1

    .line 430
    :cond_2
    :goto_2
    return-object v0
.end method

.method private dp(I)I
    .locals 2
    .param p1, "n"    # I

    .line 57
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private drainTermuxResults()V
    .locals 12

    .line 340
    invoke-static {p0}, Lcom/mimax/ai/TermuxBridge;->consumeResults(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/TermuxBridge$Result;

    .line 341
    .local v1, "result":Lcom/mimax/ai/TermuxBridge$Result;
    const/4 v2, -0x1

    .line 342
    .local v2, "index":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget-object v4, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 343
    iget-object v4, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimax/ai/TerminalSessionStore$Record;

    iget-object v4, v4, Lcom/mimax/ai/TerminalSessionStore$Record;->id:Ljava/lang/String;

    iget-object v5, v1, Lcom/mimax/ai/TermuxBridge$Result;->sessionId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v2, v3

    goto :goto_2

    .line 342
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 345
    .end local v3    # "i":I
    :cond_1
    :goto_2
    if-gez v2, :cond_2

    goto :goto_0

    .line 346
    :cond_2
    iget-object v3, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimax/ai/TerminalSessionStore$Record;

    .line 347
    .local v3, "record":Lcom/mimax/ai/TerminalSessionStore$Record;
    iget-object v4, v1, Lcom/mimax/ai/TermuxBridge$Result;->output:Ljava/lang/String;

    if-nez v4, :cond_3

    const-string v4, ""

    goto :goto_3

    :cond_3
    iget-object v4, v1, Lcom/mimax/ai/TermuxBridge$Result;->output:Ljava/lang/String;

    .line 348
    .local v4, "output":Ljava/lang/String;
    :goto_3
    const-string v5, "__MIMAX_CWD__"

    .line 349
    .local v5, "marker":Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    .line 350
    .local v6, "at":I
    const/4 v7, 0x0

    if-ltz v6, :cond_6

    .line 351
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v8, v6

    .line 352
    .local v8, "start":I
    const/16 v9, 0xa

    invoke-virtual {v4, v9, v8}, Ljava/lang/String;->indexOf(II)I

    move-result v9

    .line 353
    .local v9, "end":I
    if-gez v9, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    .line 354
    :cond_4
    invoke-virtual {v4, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 355
    .local v10, "cwd":Ljava/lang/String;
    invoke-static {v10}, Lcom/mimax/ai/TermuxBridge;->isTermuxPath(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    iput-object v10, v3, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    .line 356
    :cond_5
    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 358
    .end local v8    # "start":I
    .end local v9    # "end":I
    .end local v10    # "cwd":Ljava/lang/String;
    :cond_6
    iget v8, v1, Lcom/mimax/ai/TermuxBridge$Result;->exitCode:I

    if-eqz v8, :cond_8

    .line 359
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 360
    :cond_7
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "[exit "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v1, Lcom/mimax/ai/TermuxBridge$Result;->exitCode:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 362
    :cond_8
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_a

    .line 363
    iget-object v8, v3, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 364
    iget-object v8, v3, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    const/16 v9, 0x1f4

    if-le v8, v9, :cond_9

    iget-object v8, v3, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 365
    :cond_9
    iget v8, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ne v2, v8, :cond_a

    const v8, -0x19120d

    invoke-direct {p0, v4, v8, v7}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .line 367
    :cond_a
    iput-boolean v7, p0, Lcom/mimax/ai/TerminalActivity;->commandRunning:Z

    .line 368
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 369
    .end local v1    # "result":Lcom/mimax/ai/TermuxBridge$Result;
    .end local v2    # "index":I
    .end local v3    # "record":Lcom/mimax/ai/TerminalSessionStore$Record;
    .end local v4    # "output":Ljava/lang/String;
    .end local v5    # "marker":Ljava/lang/String;
    .end local v6    # "at":I
    goto/16 :goto_0

    .line 370
    :cond_b
    return-void
.end method

.method private execute()V
    .locals 13

    .line 221
    iget v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ltz v0, :cond_f

    iget-boolean v0, p0, Lcom/mimax/ai/TerminalActivity;->commandRunning:Z

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 222
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 223
    .local v0, "command":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 224
    :cond_1
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->input:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 225
    iget v7, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    .line 226
    .local v7, "sessionIndex":I
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->shells:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/mimax/ai/engine/Shell;

    .line 227
    .local v8, "shell":Lcom/mimax/ai/engine/Shell;
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/mimax/ai/TerminalSessionStore$Record;

    .line 228
    .local v9, "record":Lcom/mimax/ai/TerminalSessionStore$Record;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "$ "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, -0x83245b

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .line 229
    invoke-static {p0}, Lcom/mimax/ai/TermuxBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 230
    invoke-static {p0}, Lcom/mimax/ai/TermuxBridge;->hasRunPermission(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 231
    const-string v1, "\u064a\u0644\u0632\u0645 \u0645\u0646\u062d \u0625\u0630\u0646 RUN_COMMAND \u0644\u0640 Mi_Max Ai \u0648\u062a\u0641\u0639\u064a\u0644 allow-external-apps \u062f\u0627\u062e\u0644 Termux. \u0627\u0636\u063a\u0637 \u00ab\u0627\u0644\u0645\u062d\u0631\u0643\u00bb \u0644\u0645\u0639\u0631\u0641\u0629 \u0627\u0644\u062e\u0637\u0648\u0627\u062a."

    const/16 v2, -0x3b95

    invoke-direct {p0, v1, v2, v3}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .line 232
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 233
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->showTermuxSetup()V

    .line 234
    return-void

    .line 236
    :cond_2
    iget-object v1, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    invoke-static {v1}, Lcom/mimax/ai/TermuxBridge;->isTermuxPath(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {}, Lcom/mimax/ai/TermuxBridge;->home()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    .line 237
    :cond_3
    iget-object v1, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    iget-object v1, v8, Lcom/mimax/ai/engine/Shell;->history:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    const-string v1, "clear"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 240
    iget-object v1, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 241
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->renderTranscript()V

    .line 242
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 243
    return-void

    .line 245
    :cond_4
    const-string v1, "history"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, -0x19120d

    const/4 v4, 0x0

    if-eqz v1, :cond_6

    .line 246
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 247
    .local v1, "historyText":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v5, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_5

    .line 248
    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 249
    .end local v3    # "i":I
    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 250
    .local v3, "value":Ljava/lang/String;
    iget-object v5, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    invoke-direct {p0, v3, v2, v4}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .line 252
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 253
    return-void

    .line 255
    .end local v1    # "historyText":Ljava/lang/StringBuilder;
    .end local v3    # "value":Ljava/lang/String;
    :cond_6
    const-string v1, "export "

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 256
    const/4 v5, 0x7

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 257
    .local v5, "assignment":Ljava/lang/String;
    const/16 v6, 0x3d

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 258
    .local v6, "eq":I
    if-lez v6, :cond_9

    .line 259
    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 260
    .local v1, "key":Ljava/lang/String;
    add-int/lit8 v2, v6, 0x1

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 261
    .local v2, "value":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v10, 0x2

    if-lt v4, v10, :cond_7

    const-string v4, "\""

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 262
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 263
    :cond_7
    const-string v3, "[A-Za-z_][A-Za-z0-9_]*"

    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    iget-object v3, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "value":Ljava/lang/String;
    :cond_8
    goto :goto_2

    .line 265
    :cond_9
    iget-object v3, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .line 266
    .local v10, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v11, v2, v4}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .end local v10    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_1

    .line 268
    :cond_a
    :goto_2
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 269
    return-void

    .line 271
    .end local v5    # "assignment":Ljava/lang/String;
    .end local v6    # "eq":I
    :cond_b
    const-string v1, "unset "

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 272
    iget-object v1, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 274
    return-void

    .line 276
    :cond_c
    iput-boolean v3, p0, Lcom/mimax/ai/TerminalActivity;->commandRunning:Z

    .line 277
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 279
    :try_start_0
    iget-object v1, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->id:Ljava/lang/String;

    iget-object v2, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    iget-object v3, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    invoke-static {p0, v1, v2, v0, v3}, Lcom/mimax/ai/TermuxBridge;->run(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 286
    goto :goto_4

    .line 280
    :catch_0
    move-exception v1

    .line 281
    .local v1, "e":Ljava/lang/Exception;
    iput-boolean v4, p0, Lcom/mimax/ai/TerminalActivity;->commandRunning:Z

    .line 282
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u062a\u0639\u0630\u0631 \u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u0623\u0645\u0631 \u0625\u0644\u0649 Termux: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_d

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_d
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 283
    .local v2, "message":Ljava/lang/String;
    iget-object v3, v9, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 284
    const/16 v3, -0x7580

    invoke-direct {p0, v2, v3, v4}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .line 285
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 287
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v2    # "message":Ljava/lang/String;
    :goto_4
    return-void

    .line 289
    :cond_e
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 290
    iput-boolean v3, p0, Lcom/mimax/ai/TerminalActivity;->commandRunning:Z

    .line 291
    new-instance v10, Ljava/lang/Thread;

    new-instance v11, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;

    move-object v1, v11

    move-object v2, p0

    move-object v3, v8

    move-object v4, v0

    move-object v5, v9

    move v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda12;-><init>(Lcom/mimax/ai/TerminalActivity;Lcom/mimax/ai/engine/Shell;Ljava/lang/String;Lcom/mimax/ai/TerminalSessionStore$Record;I)V

    const-string v1, "MiMax-Terminal-Command"

    invoke-direct {v10, v11, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 318
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    .line 319
    return-void

    .line 221
    .end local v0    # "command":Ljava/lang/String;
    .end local v7    # "sessionIndex":I
    .end local v8    # "shell":Lcom/mimax/ai/engine/Shell;
    .end local v9    # "record":Lcom/mimax/ai/TerminalSessionStore$Record;
    :cond_f
    :goto_5
    return-void
.end method

.method static synthetic lambda$execute$10(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1
    .param p0, "output"    # Ljava/lang/StringBuilder;
    .param p1, "chunk"    # Ljava/lang/String;

    .line 296
    monitor-enter p0

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    monitor-exit p0

    .line 297
    return-void

    .line 296
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private openImporter()V
    .locals 2

    .line 384
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 385
    .local v0, "i":Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 386
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 387
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 388
    const/16 v1, 0x1c8e

    invoke-virtual {p0, v0, v1}, Lcom/mimax/ai/TerminalActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 389
    return-void
.end method

.method private persist()V
    .locals 5

    .line 434
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 435
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->shells:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimax/ai/engine/Shell;

    .line 436
    .local v1, "s":Lcom/mimax/ai/engine/Shell;
    iget-object v2, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/TerminalSessionStore$Record;

    .line 437
    .local v2, "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    iget-object v3, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    invoke-static {v3}, Lcom/mimax/ai/TermuxBridge;->isTermuxPath(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 438
    iget-object v3, v1, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    .line 439
    iget-object v3, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 440
    iget-object v3, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    iget-object v4, v1, Lcom/mimax/ai/engine/Shell;->history:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 441
    iget-object v3, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 442
    iget-object v3, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    iget-object v4, v1, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    invoke-interface {v3, v4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 434
    .end local v1    # "s":Lcom/mimax/ai/engine/Shell;
    .end local v2    # "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 445
    .end local v0    # "i":I
    :cond_1
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->store:Lcom/mimax/ai/TerminalSessionStore;

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mimax/ai/TerminalSessionStore;->save(Ljava/util/List;)V

    .line 446
    return-void
.end method

.method private refreshTabs()V
    .locals 4

    .line 184
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->tabs:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 185
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 186
    move v1, v0

    .line 187
    .local v1, "at":I
    iget-object v2, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/TerminalSessionStore$Record;

    iget-object v2, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->name:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/mimax/ai/TerminalActivity;->button(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 188
    .local v2, "tab":Landroid/widget/Button;
    iget v3, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ne v0, v3, :cond_0

    const/4 v3, -0x1

    goto :goto_1

    :cond_0
    const v3, -0x473d31

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 189
    iget v3, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ne v0, v3, :cond_1

    const v3, -0xcea5b6

    goto :goto_2

    :cond_1
    const v3, -0xdfd6ca

    :goto_2
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 190
    new-instance v3, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0, v1}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda11;-><init>(Lcom/mimax/ai/TerminalActivity;I)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    iget-object v3, p0, Lcom/mimax/ai/TerminalActivity;->tabs:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    .end local v1    # "at":I
    .end local v2    # "tab":Landroid/widget/Button;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 193
    .end local v0    # "i":I
    :cond_2
    return-void
.end method

.method private renderTranscript()V
    .locals 4

    .line 196
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->log:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 197
    iget v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ltz v0, :cond_3

    iget v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_2

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    iget v1, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/TerminalSessionStore$Record;

    iget-object v0, v0, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .local v1, "entry":Ljava/lang/String;
    const-string v2, "$ "

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const v2, -0x83245b

    goto :goto_1

    :cond_1
    const v2, -0x19120d

    :goto_1
    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .end local v1    # "entry":Ljava/lang/String;
    goto :goto_0

    .line 199
    :cond_2
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda8;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 200
    return-void

    .line 197
    :cond_3
    :goto_2
    return-void
.end method

.method private restoreShell(Lcom/mimax/ai/TerminalSessionStore$Record;)Lcom/mimax/ai/engine/Shell;
    .locals 7
    .param p1, "r"    # Lcom/mimax/ai/TerminalSessionStore$Record;

    .line 75
    iget-object v0, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    invoke-static {v0}, Lcom/mimax/ai/TermuxBridge;->isTermuxPath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->workspace:Ljava/io/File;

    .line 76
    .local v0, "cwd":Ljava/io/File;
    :goto_1
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->workspace:Ljava/io/File;

    .line 77
    :cond_2
    new-instance v1, Lcom/mimax/ai/engine/Shell;

    iget-object v2, p0, Lcom/mimax/ai/TerminalActivity;->workspace:Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "terminal/bin"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    const-string v6, "terminal/tmp"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v0, v2, v3, v4}, Lcom/mimax/ai/engine/Shell;-><init>(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;)V

    .line 78
    .local v1, "s":Lcom/mimax/ai/engine/Shell;
    iget-object v2, v1, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    iget-object v3, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 79
    iget-object v2, v1, Lcom/mimax/ai/engine/Shell;->history:Ljava/util/List;

    iget-object v3, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 80
    return-object v1
.end method

.method private select(I)V
    .locals 4
    .param p1, "index"    # I

    .line 175
    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 176
    :cond_0
    iput p1, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    .line 177
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mimax/ai/TerminalActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "active_session"

    iget v2, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 178
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->refreshTabs()V

    .line 179
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->renderTranscript()V

    .line 180
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->title:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Mi_Max Ai \u2022 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    iget v3, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/TerminalSessionStore$Record;

    iget-object v2, v2, Lcom/mimax/ai/TerminalSessionStore$Record;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    return-void

    .line 175
    :cond_1
    :goto_0
    return-void
.end method

.method private showTermuxSetup()V
    .locals 4

    .line 323
    invoke-static {p0}, Lcom/mimax/ai/TermuxBridge;->isInstalled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 324
    const-string v0, "\u0645\u062d\u0631\u0643 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u064a\u062d\u062a\u0627\u062c \u062a\u0637\u0628\u064a\u0642 Termux \u0645\u062b\u0628\u062a\u0627\u064b. \u0628\u0639\u062f \u062a\u062b\u0628\u064a\u062a\u0647 \u064a\u0645\u0643\u0646 \u062a\u0634\u063a\u064a\u0644 pkg \u0648apt \u0648pip \u0648npm \u0645\u0646 \u062f\u0627\u062e\u0644 \u0647\u0630\u0647 \u0627\u0644\u0648\u0627\u062c\u0647\u0629."

    .local v0, "message":Ljava/lang/String;
    goto :goto_0

    .line 325
    .end local v0    # "message":Ljava/lang/String;
    :cond_0
    invoke-static {p0}, Lcom/mimax/ai/TermuxBridge;->hasRunPermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 326
    const-string v0, "1) \u0627\u0641\u062a\u062d \u0623\u0630\u0648\u0646\u0627\u062a Mi_Max Ai \u0648\u0627\u0645\u0646\u062d \u0625\u0630\u0646 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0641\u064a \u0628\u064a\u0626\u0629 Termux (RUN_COMMAND).\n\n2) \u0627\u0641\u062a\u062d Termux \u0648\u0627\u062c\u0639\u0644 allow-external-apps = true \u062f\u0627\u062e\u0644 ~/.termux/termux.properties \u062b\u0645 \u0623\u0639\u062f \u062a\u062d\u0645\u064a\u0644 \u0625\u0639\u062f\u0627\u062f\u0627\u062a Termux.\n\n\u0647\u0630\u0627 \u0627\u0644\u0625\u0630\u0646 \u064a\u0633\u0645\u062d \u0644\u0640 Mi_Max Ai \u0628\u062a\u0646\u0641\u064a\u0630 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u062a\u064a \u062a\u0643\u062a\u0628\u0647\u0627 \u0641\u064a \u0627\u0644\u0637\u0631\u0641\u064a\u0629\u061b \u0644\u0627 \u062a\u0645\u0646\u062d\u0647 \u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0644\u0627 \u062a\u062b\u0642 \u0628\u0647\u0627."

    .restart local v0    # "message":Ljava/lang/String;
    goto :goto_0

    .line 328
    .end local v0    # "message":Ljava/lang/String;
    :cond_1
    const-string v0, "Termux \u0645\u062b\u0628\u062a \u0648\u0625\u0630\u0646 RUN_COMMAND \u0645\u062a\u0627\u062d. \u0625\u0630\u0627 \u0631\u0641\u0636 Termux \u062a\u0646\u0641\u064a\u0630 \u0627\u0644\u0623\u0645\u0631\u060c \u062a\u0623\u0643\u062f \u0623\u0646 allow-external-apps = true \u0645\u0641\u0639\u0651\u0644 \u0641\u064a ~/.termux/termux.properties."

    .line 330
    .restart local v0    # "message":Ljava/lang/String;
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0625\u0639\u062f\u0627\u062f \u0645\u062d\u0631\u0643 \u0627\u0644\u0637\u0631\u0641\u064a\u0629"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda6;-><init>(Lcom/mimax/ai/TerminalActivity;)V

    .line 331
    const-string v3, "\u0641\u062a\u062d \u0623\u0630\u0648\u0646\u0627\u062a Mi_Max Ai"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 336
    const-string v2, "\u0625\u063a\u0644\u0627\u0642"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 337
    return-void
.end method


# virtual methods
.method synthetic lambda$appendLine$9$com-mimax-ai-TerminalActivity()V
    .locals 2

    .line 212
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->scroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$build$0$com-mimax-ai-TerminalActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 98
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->addSession()V

    return-void
.end method

.method synthetic lambda$build$1$com-mimax-ai-TerminalActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 101
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->openImporter()V

    return-void
.end method

.method synthetic lambda$build$2$com-mimax-ai-TerminalActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 104
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->deleteSession()V

    return-void
.end method

.method synthetic lambda$build$3$com-mimax-ai-TerminalActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 107
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->showTermuxSetup()V

    return-void
.end method

.method synthetic lambda$build$4$com-mimax-ai-TerminalActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 138
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->execute()V

    return-void
.end method

.method synthetic lambda$build$5$com-mimax-ai-TerminalActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "v"    # Landroid/widget/TextView;
    .param p2, "action"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .line 140
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->execute()V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$build$6$com-mimax-ai-TerminalActivity(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .line 144
    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->finish()V

    return-void
.end method

.method synthetic lambda$execute$11$com-mimax-ai-TerminalActivity(Lcom/mimax/ai/TerminalSessionStore$Record;Lcom/mimax/ai/engine/Shell;Ljava/lang/String;I)V
    .locals 3
    .param p1, "record"    # Lcom/mimax/ai/TerminalSessionStore$Record;
    .param p2, "shell"    # Lcom/mimax/ai/engine/Shell;
    .param p3, "out"    # Ljava/lang/String;
    .param p4, "sessionIndex"    # I

    .line 305
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/TerminalActivity;->commandRunning:Z

    .line 306
    iget-object v1, p2, Lcom/mimax/ai/engine/Shell;->cwd:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->cwd:Ljava/lang/String;

    .line 307
    iget-object v1, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 308
    iget-object v1, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->history:Ljava/util/List;

    iget-object v2, p2, Lcom/mimax/ai/engine/Shell;->history:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 309
    iget-object v1, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 310
    iget-object v1, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->env:Ljava/util/Map;

    iget-object v2, p2, Lcom/mimax/ai/engine/Shell;->env:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 311
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 312
    iget-object v1, p1, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 313
    iget v1, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ne p4, v1, :cond_0

    const v1, -0x19120d

    invoke-direct {p0, p3, v1, v0}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .line 315
    :cond_0
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 316
    iget v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ne p4, v0, :cond_1

    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->refreshTabs()V

    .line 317
    :cond_1
    return-void
.end method

.method synthetic lambda$execute$12$com-mimax-ai-TerminalActivity(Lcom/mimax/ai/engine/Shell;Ljava/lang/String;Lcom/mimax/ai/TerminalSessionStore$Record;I)V
    .locals 11
    .param p1, "shell"    # Lcom/mimax/ai/engine/Shell;
    .param p2, "command"    # Ljava/lang/String;
    .param p3, "record"    # Lcom/mimax/ai/TerminalSessionStore$Record;
    .param p4, "sessionIndex"    # I

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 293
    .local v0, "output":Ljava/lang/StringBuilder;
    new-instance v1, Lcom/mimax/ai/engine/Io$Cancel;

    invoke-direct {v1}, Lcom/mimax/ai/engine/Io$Cancel;-><init>()V

    .line 295
    .local v1, "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    :try_start_0
    new-instance v2, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda9;-><init>(Ljava/lang/StringBuilder;)V

    invoke-virtual {p1, p2, v2, v1}, Lcom/mimax/ai/engine/Shell;->run(Ljava/lang/String;Lcom/mimax/ai/engine/Shell$Out;Lcom/mimax/ai/engine/Io$Cancel;)Lcom/mimax/ai/engine/Shell$Result;

    move-result-object v2

    .line 298
    .local v2, "result":Lcom/mimax/ai/engine/Shell$Result;
    iget v3, v2, Lcom/mimax/ai/engine/Shell$Result;->exit:I

    if-eqz v3, :cond_0

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v3, "\n[exit "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lcom/mimax/ai/engine/Shell$Result;->exit:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v3

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "output":Ljava/lang/StringBuilder;
    .end local v1    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .end local p1    # "shell":Lcom/mimax/ai/engine/Shell;
    .end local p2    # "command":Ljava/lang/String;
    .end local p3    # "record":Lcom/mimax/ai/TerminalSessionStore$Record;
    .end local p4    # "sessionIndex":I
    :try_start_2
    throw v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 301
    .end local v2    # "result":Lcom/mimax/ai/engine/Shell$Result;
    .restart local v0    # "output":Ljava/lang/StringBuilder;
    .restart local v1    # "cancel":Lcom/mimax/ai/engine/Io$Cancel;
    .restart local p1    # "shell":Lcom/mimax/ai/engine/Shell;
    .restart local p2    # "command":Ljava/lang/String;
    .restart local p3    # "record":Lcom/mimax/ai/TerminalSessionStore$Record;
    .restart local p4    # "sessionIndex":I
    :cond_0
    :goto_0
    goto :goto_1

    .line 299
    :catch_0
    move-exception v2

    .line 300
    .local v2, "e":Ljava/lang/Exception;
    monitor-enter v0

    :try_start_3
    const-string v3, "\u062e\u0637\u0623: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 303
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_1
    monitor-enter v0

    :try_start_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .local v9, "out":Ljava/lang/String;
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 304
    new-instance v2, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda10;

    move-object v5, v2

    move-object v6, p0

    move-object v7, p3

    move-object v8, p1

    move v10, p4

    invoke-direct/range {v5 .. v10}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda10;-><init>(Lcom/mimax/ai/TerminalActivity;Lcom/mimax/ai/TerminalSessionStore$Record;Lcom/mimax/ai/engine/Shell;Ljava/lang/String;I)V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/TerminalActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 318
    return-void

    .line 303
    .end local v9    # "out":Ljava/lang/String;
    :catchall_1
    move-exception v2

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v2

    .line 300
    .restart local v2    # "e":Ljava/lang/Exception;
    :catchall_2
    move-exception v3

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v3
.end method

.method synthetic lambda$onActivityResult$14$com-mimax-ai-TerminalActivity(Ljava/lang/String;)V
    .locals 2
    .param p1, "message"    # Ljava/lang/String;

    .line 413
    iget v0, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    if-ltz v0, :cond_0

    .line 414
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    iget v1, p0, Lcom/mimax/ai/TerminalActivity;->selected:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimax/ai/TerminalSessionStore$Record;

    iget-object v0, v0, Lcom/mimax/ai/TerminalSessionStore$Record;->transcript:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 415
    const v0, -0x83245b

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/mimax/ai/TerminalActivity;->appendLine(Ljava/lang/String;IZ)V

    .line 416
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 418
    :cond_0
    return-void
.end method

.method synthetic lambda$onActivityResult$15$com-mimax-ai-TerminalActivity(Landroid/net/Uri;)V
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;

    .line 398
    const-string v0, "_"

    :try_start_0
    invoke-direct {p0, p1}, Lcom/mimax/ai/TerminalActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[^A-Za-z0-9._ -]"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 399
    .local v1, "name":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/mimax/ai/TerminalActivity;->workspace:Ljava/io/File;

    const-string v4, "imports"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 400
    .local v2, "dir":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 401
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v3

    .line 402
    .local v0, "target":Ljava/io/File;
    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 403
    .local v3, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 404
    .local v4, "out":Ljava/io/FileOutputStream;
    if-eqz v3, :cond_2

    .line 405
    const/16 v5, 0x2000

    :try_start_2
    new-array v5, v5, [B

    .line 407
    .local v5, "buffer":[B
    :goto_0
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    const/4 v8, -0x1

    if-eq v6, v8, :cond_0

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v7}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 408
    .end local v5    # "buffer":[B
    .end local v7    # "n":I
    :cond_0
    :try_start_3
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v4    # "out":Ljava/io/FileOutputStream;
    if-eqz v3, :cond_1

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 409
    .end local v3    # "in":Ljava/io/InputStream;
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062a\u0645 \u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0627\u0644\u0645\u0644\u0641: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    move-object v0, v3

    .line 410
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "dir":Ljava/io/File;
    .local v0, "result":Ljava/lang/String;
    goto :goto_4

    .line 402
    .local v0, "target":Ljava/io/File;
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v2    # "dir":Ljava/io/File;
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local v4    # "out":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v5

    goto :goto_1

    .line 404
    :cond_2
    :try_start_5
    new-instance v5, Ljava/io/IOException;

    const-string v6, "\u062a\u0639\u0630\u0631 \u0641\u062a\u062d \u0627\u0644\u0645\u0644\u0641"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "target":Ljava/io/File;
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "dir":Ljava/io/File;
    .end local v3    # "in":Ljava/io/InputStream;
    .end local v4    # "out":Ljava/io/FileOutputStream;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 402
    .restart local v0    # "target":Ljava/io/File;
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v2    # "dir":Ljava/io/File;
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local v4    # "out":Ljava/io/FileOutputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :goto_1
    :try_start_6
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v6

    :try_start_7
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "target":Ljava/io/File;
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "dir":Ljava/io/File;
    .end local v3    # "in":Ljava/io/InputStream;
    .end local p1    # "uri":Landroid/net/Uri;
    :goto_2
    throw v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v4    # "out":Ljava/io/FileOutputStream;
    .restart local v0    # "target":Ljava/io/File;
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v2    # "dir":Ljava/io/File;
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_2
    move-exception v4

    if-eqz v3, :cond_3

    :try_start_8
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v5

    :try_start_9
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "uri":Landroid/net/Uri;
    :cond_3
    :goto_3
    throw v4
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 410
    .end local v0    # "target":Ljava/io/File;
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "dir":Ljava/io/File;
    .end local v3    # "in":Ljava/io/InputStream;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0634\u0644 \u0627\u0644\u0627\u0633\u062a\u064a\u0631\u0627\u062f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 411
    .local v0, "result":Ljava/lang/String;
    :goto_4
    move-object v1, v0

    .line 412
    .local v1, "message":Ljava/lang/String;
    new-instance v2, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, v1}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda13;-><init>(Lcom/mimax/ai/TerminalActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/mimax/ai/TerminalActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 419
    return-void
.end method

.method synthetic lambda$refreshTabs$7$com-mimax-ai-TerminalActivity(ILandroid/view/View;)V
    .locals 0
    .param p1, "at"    # I
    .param p2, "v"    # Landroid/view/View;

    .line 190
    invoke-direct {p0, p1}, Lcom/mimax/ai/TerminalActivity;->select(I)V

    return-void
.end method

.method synthetic lambda$renderTranscript$8$com-mimax-ai-TerminalActivity()V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->scroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$showTermuxSetup$13$com-mimax-ai-TerminalActivity(Landroid/content/DialogInterface;I)V
    .locals 4
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 333
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 334
    .local v0, "i":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lcom/mimax/ai/TerminalActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "i":Landroid/content/Intent;
    goto :goto_0

    .line 335
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 336
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 392
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 393
    const/16 v0, 0x1c8e

    if-ne p1, v0, :cond_1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 394
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 395
    .local v0, "uri":Landroid/net/Uri;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/mimax/ai/TerminalActivity$$ExternalSyntheticLambda0;-><init>(Lcom/mimax/ai/TerminalActivity;Landroid/net/Uri;)V

    const-string v3, "MiMax-Terminal-Import"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 419
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 420
    return-void

    .line 393
    .end local v0    # "uri":Landroid/net/Uri;
    :cond_1
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "state"    # Landroid/os/Bundle;

    .line 60
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0xe

    const/16 v2, 0x12

    const/16 v3, 0x18

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 62
    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 63
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mimax/ai/TerminalActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "terminal/workspace"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimax/ai/TerminalActivity;->workspace:Ljava/io/File;

    .line 64
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->workspace:Ljava/io/File;

    const-string v2, "imports"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 65
    .local v0, "imports":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 66
    new-instance v1, Lcom/mimax/ai/TerminalSessionStore;

    invoke-direct {v1, p0}, Lcom/mimax/ai/TerminalSessionStore;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimax/ai/TerminalActivity;->store:Lcom/mimax/ai/TerminalSessionStore;

    .line 67
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    iget-object v2, p0, Lcom/mimax/ai/TerminalActivity;->store:Lcom/mimax/ai/TerminalSessionStore;

    invoke-virtual {v2}, Lcom/mimax/ai/TerminalSessionStore;->load()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 68
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimax/ai/TerminalSessionStore$Record;

    .local v2, "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    iget-object v3, p0, Lcom/mimax/ai/TerminalActivity;->shells:Ljava/util/List;

    invoke-direct {p0, v2}, Lcom/mimax/ai/TerminalActivity;->restoreShell(Lcom/mimax/ai/TerminalSessionStore$Record;)Lcom/mimax/ai/engine/Shell;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 69
    .end local v2    # "r":Lcom/mimax/ai/TerminalSessionStore$Record;
    :cond_0
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->build()V

    .line 70
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->addSession()V

    goto :goto_1

    .line 71
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/mimax/ai/TerminalActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "active_session"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iget-object v3, p0, Lcom/mimax/ai/TerminalActivity;->records:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/mimax/ai/TerminalActivity;->select(I)V

    .line 72
    :goto_1
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 467
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 468
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 469
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 458
    iget-boolean v0, p0, Lcom/mimax/ai/TerminalActivity;->resultReceiverRegistered:Z

    if-eqz v0, :cond_0

    .line 459
    :try_start_0
    iget-object v0, p0, Lcom/mimax/ai/TerminalActivity;->termuxResultEvents:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/mimax/ai/TerminalActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 460
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mimax/ai/TerminalActivity;->resultReceiverRegistered:Z

    .line 462
    :cond_0
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->persist()V

    .line 463
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 464
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 449
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 450
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.mimax.ai.TERMUX_COMMAND_RESULT"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 451
    .local v0, "filter":Landroid/content/IntentFilter;
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->termuxResultEvents:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v0, v2}, Lcom/mimax/ai/TerminalActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    .line 452
    :cond_0
    iget-object v1, p0, Lcom/mimax/ai/TerminalActivity;->termuxResultEvents:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/mimax/ai/TerminalActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 453
    :goto_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mimax/ai/TerminalActivity;->resultReceiverRegistered:Z

    .line 454
    invoke-direct {p0}, Lcom/mimax/ai/TerminalActivity;->drainTermuxResults()V

    .line 455
    return-void
.end method
