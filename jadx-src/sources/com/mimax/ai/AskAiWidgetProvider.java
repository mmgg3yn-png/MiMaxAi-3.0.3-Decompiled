package com.mimax.ai;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.widget.RemoteViews;

/* loaded from: classes4.dex */
public class AskAiWidgetProvider extends AppWidgetProvider {
    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(Context context, AppWidgetManager manager, int[] ids) {
        Store.init(context);
        Theme t = Theme.get(Store.theme());
        if (Store.flag("ccOn", false)) {
            t = Theme.custom(t);
        }
        for (int id : ids) {
            RemoteViews v = new RemoteViews(context.getPackageName(), R.layout.widget_ask_ai);
            v.setInt(R.id.ask_widget_root, "setBackgroundColor", t.surface);
            v.setTextColor(R.id.ask_widget_title, t.tx);
            v.setTextColor(R.id.ask_widget_subtitle, t.mut);
            v.setInt(R.id.ask_widget_button, "setBackgroundColor", t.ac);
            v.setTextColor(R.id.ask_widget_button, Theme.lum(t.ac) > 0.58f ? -15723750 : -1);
            Intent open = new Intent(context, (Class<?>) MainActivity.class);
            open.putExtra("ask_widget", true);
            PendingIntent pi = PendingIntent.getActivity(context, 4102, open, 201326592);
            v.setOnClickPendingIntent(R.id.ask_widget_root, pi);
            manager.updateAppWidget(id, v);
        }
    }
}
