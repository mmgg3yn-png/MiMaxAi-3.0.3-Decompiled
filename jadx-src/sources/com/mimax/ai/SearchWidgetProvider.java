package com.mimax.ai;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.widget.RemoteViews;

/* loaded from: classes4.dex */
public class SearchWidgetProvider extends AppWidgetProvider {
    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(Context context, AppWidgetManager manager, int[] ids) {
        Store.init(context);
        Theme t = Theme.get(Store.theme());
        if (Store.flag("ccOn", false)) {
            t = Theme.custom(t);
        }
        for (int id : ids) {
            RemoteViews v = new RemoteViews(context.getPackageName(), R.layout.widget_search);
            v.setInt(R.id.search_widget_root, "setBackgroundColor", t.surface);
            v.setTextColor(R.id.search_widget_label, t.tx);
            v.setInt(R.id.search_widget_button, "setBackgroundColor", t.ac);
            v.setTextColor(R.id.search_widget_button, Theme.lum(t.ac) > 0.58f ? -15723750 : -1);
            Intent open = new Intent(context, (Class<?>) BrowserActivity.class);
            open.putExtra("search_widget", true);
            PendingIntent pi = PendingIntent.getActivity(context, 4101, open, 201326592);
            v.setOnClickPendingIntent(R.id.search_widget_button, pi);
            v.setOnClickPendingIntent(R.id.search_widget_label, pi);
            manager.updateAppWidget(id, v);
        }
    }
}
