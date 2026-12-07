package com.mimax.ai;

import android.app.Activity;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;

/* loaded from: classes4.dex */
public final class AppPalette {
    private AppPalette() {
    }

    private static Theme theme(Activity a) {
        Store.init(a);
        Theme t = Theme.get(Store.theme());
        return Store.flag("ccOn", false) ? Theme.custom(t) : t;
    }

    public static void apply(Activity activity, View root) {
        if (activity == null || root == null) {
            return;
        }
        Theme t = theme(activity);
        int base = t.base;
        int surface = t.surface;
        int surface2 = t.surface2;
        int text = t.tx;
        int muted = t.mut;
        int accent = t.ac;
        root.setBackgroundColor(base);
        activity.getWindow().setStatusBarColor(base);
        activity.getWindow().setNavigationBarColor(base);
        style(root, base, surface, surface2, text, muted, accent, Theme.lum(accent) > 0.58f ? -15723750 : -1);
    }

    private static void style(View v, int base, int surface, int surface2, int text, int muted, int accent, int onAccent) {
        int c;
        if (!(v instanceof Button)) {
            if (!(v instanceof EditText)) {
                if (v instanceof TextView) {
                    ((TextView) v).setTextColor(text);
                } else if ((v.getBackground() instanceof ColorDrawable) && ((c = ((ColorDrawable) v.getBackground()).getColor()) == -1 || c == -854793 || c == -920328 || c == -723208 || c == -15261395)) {
                    v.setBackgroundColor(surface);
                }
            } else {
                EditText e = (EditText) v;
                e.setTextColor(text);
                e.setHintTextColor(muted);
                GradientDrawable bg = new GradientDrawable();
                bg.setColor(surface2);
                bg.setCornerRadius(12.0f);
                bg.setStroke(1, 1442840575 & muted);
                e.setBackground(bg);
            }
        } else {
            Button b = (Button) v;
            b.setTextColor(onAccent);
            GradientDrawable bg2 = new GradientDrawable();
            bg2.setColor(accent);
            bg2.setCornerRadius(18.0f);
            b.setBackground(bg2);
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                style(g.getChildAt(i), base, surface, surface2, text, muted, accent, onAccent);
            }
        }
    }
}
