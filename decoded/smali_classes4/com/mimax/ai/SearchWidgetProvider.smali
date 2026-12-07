.class public Lcom/mimax/ai/SearchWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "SearchWidgetProvider.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "manager"    # Landroid/appwidget/AppWidgetManager;
    .param p3, "ids"    # [I

    .line 13
    invoke-static {p1}, Lcom/mimax/ai/Store;->init(Landroid/content/Context;)V

    .line 14
    invoke-static {}, Lcom/mimax/ai/Store;->theme()I

    move-result v0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->get(I)Lcom/mimax/ai/Theme;

    move-result-object v0

    .local v0, "t":Lcom/mimax/ai/Theme;
    const-string v1, "ccOn"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/mimax/ai/Store;->flag(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/mimax/ai/Theme;->custom(Lcom/mimax/ai/Theme;)Lcom/mimax/ai/Theme;

    move-result-object v0

    .line 15
    :cond_0
    array-length v1, p3

    :goto_0
    if-ge v2, v1, :cond_2

    aget v3, p3, v2

    .line 16
    .local v3, "id":I
    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    sget v6, Lcom/mimax/ai/R$layout;->widget_search:I

    invoke-direct {v4, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 17
    .local v4, "v":Landroid/widget/RemoteViews;
    sget v5, Lcom/mimax/ai/R$id;->search_widget_root:I

    iget v6, v0, Lcom/mimax/ai/Theme;->surface:I

    const-string v7, "setBackgroundColor"

    invoke-virtual {v4, v5, v7, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 18
    sget v5, Lcom/mimax/ai/R$id;->search_widget_label:I

    iget v6, v0, Lcom/mimax/ai/Theme;->tx:I

    invoke-virtual {v4, v5, v6}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 19
    sget v5, Lcom/mimax/ai/R$id;->search_widget_button:I

    iget v6, v0, Lcom/mimax/ai/Theme;->ac:I

    invoke-virtual {v4, v5, v7, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 20
    sget v5, Lcom/mimax/ai/R$id;->search_widget_button:I

    iget v6, v0, Lcom/mimax/ai/Theme;->ac:I

    invoke-static {v6}, Lcom/mimax/ai/Theme;->lum(I)F

    move-result v6

    const v7, 0x3f147ae1    # 0.58f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_1

    const v6, -0xefece6

    goto :goto_1

    :cond_1
    const/4 v6, -0x1

    :goto_1
    invoke-virtual {v4, v5, v6}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 21
    new-instance v5, Landroid/content/Intent;

    const-class v6, Lcom/mimax/ai/BrowserActivity;

    invoke-direct {v5, p1, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 22
    .local v5, "open":Landroid/content/Intent;
    const-string v6, "search_widget"

    const/4 v7, 0x1

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 23
    const/16 v6, 0x1005

    const/high16 v7, 0xc000000

    invoke-static {p1, v6, v5, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    .line 24
    .local v6, "pi":Landroid/app/PendingIntent;
    sget v7, Lcom/mimax/ai/R$id;->search_widget_button:I

    invoke-virtual {v4, v7, v6}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 25
    sget v7, Lcom/mimax/ai/R$id;->search_widget_label:I

    invoke-virtual {v4, v7, v6}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 26
    invoke-virtual {p2, v3, v4}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    .line 15
    .end local v3    # "id":I
    .end local v4    # "v":Landroid/widget/RemoteViews;
    .end local v5    # "open":Landroid/content/Intent;
    .end local v6    # "pi":Landroid/app/PendingIntent;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 28
    :cond_2
    return-void
.end method
