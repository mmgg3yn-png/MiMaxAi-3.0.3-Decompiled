package com.mimax.ai;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import org.mozilla.classfile.ByteCode;

/* loaded from: classes4.dex */
public class Glass extends Drawable {
    private final boolean accent;
    private final float boost;
    private final Paint borderP;
    private final boolean dark;
    private final Paint edgeP;
    private final Paint fillP;
    private final Paint glossP;
    private final float radius;
    private final RectF rect;
    private final float stroke;

    public Glass(float radiusPx, int fill, boolean accent, boolean dark, float density) {
        this(radiusPx, fill, accent, dark, density, 1.0f);
    }

    public Glass(float radiusPx, int fill, boolean accent, boolean dark, float density, float boost) {
        this.fillP = new Paint(1);
        this.glossP = new Paint(1);
        this.borderP = new Paint(1);
        this.edgeP = new Paint(1);
        this.rect = new RectF();
        this.boost = boost;
        this.radius = radiusPx;
        this.accent = accent;
        this.dark = dark;
        this.stroke = Math.max(1.0f, density);
        this.fillP.setStyle(Paint.Style.FILL);
        this.fillP.setColor(accent ? (16777215 & fill) | (-587202560) : fill);
        this.glossP.setStyle(Paint.Style.FILL);
        this.borderP.setStyle(Paint.Style.STROKE);
        this.borderP.setStrokeWidth(this.stroke);
        this.edgeP.setStyle(Paint.Style.STROKE);
        this.edgeP.setStrokeWidth(this.stroke);
        this.edgeP.setColor(dark ? 570425344 : 521874005);
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect b) {
        float h = b.height();
        this.rect.set(b.left + (this.stroke / 2.0f), b.top + (this.stroke / 2.0f), b.right - (this.stroke / 2.0f), b.bottom - (this.stroke / 2.0f));
        int g0 = a(this.accent ? 85 : this.dark ? 38 : 136);
        this.glossP.setShader(new LinearGradient(0.0f, b.top, 0.0f, b.top + (0.62f * h), g0, 16777215, Shader.TileMode.CLAMP));
        this.borderP.setShader(new LinearGradient(b.left, b.top, b.right, b.bottom, new int[]{a(160), a(26), a(12), a(80)}, new float[]{0.0f, 0.42f, 0.7f, 1.0f}, Shader.TileMode.CLAMP));
    }

    private int a(int alpha) {
        return (Math.min(ByteCode.IMPDEP2, (int) (alpha * this.boost)) << 24) | 16777215;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas c) {
        float r = Math.min(this.radius, Math.min(this.rect.width(), this.rect.height()) / 2.0f);
        c.drawRoundRect(this.rect, r, r, this.fillP);
        c.drawRoundRect(this.rect, r, r, this.glossP);
        c.drawRoundRect(this.rect, r, r, this.edgeP);
        c.drawRoundRect(this.rect, r, r, this.borderP);
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int alpha) {
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter cf) {
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }
}
