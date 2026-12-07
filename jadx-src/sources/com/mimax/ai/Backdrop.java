package com.mimax.ai;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.view.View;
import android.view.animation.LinearInterpolator;

/* loaded from: classes4.dex */
public class Backdrop extends View {
    private static final float[][] B = {new float[]{0.15f, 0.18f, 0.22f, 0.0f}, new float[]{0.85f, 0.3f, 0.2f, 1.7f}, new float[]{0.25f, 0.8f, 0.24f, 3.1f}, new float[]{0.8f, 0.88f, 0.18f, 4.6f}};
    private static final int[] SPEED = {1, 2, 3, 2};
    private ValueAnimator anim;
    private final boolean motion;
    private final Paint p;
    private float phase;
    private float radius;
    private final RadialGradient[] sh;
    private final Theme t;
    private int tick;

    public Backdrop(Context c, Theme t, boolean motion) {
        super(c);
        this.p = new Paint(1);
        this.sh = new RadialGradient[4];
        this.t = t;
        this.motion = motion;
    }

    @Override // android.view.View
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        float r = Math.max(w, h) * 0.62f;
        for (int i = 0; i < 4; i++) {
            int col = this.t.blobs[i] & 16777215;
            int a0 = (int) ((this.t.dark ? 160 : 144) * this.t.glow);
            int a1 = (int) ((this.t.dark ? 74 : 72) * this.t.glow);
            this.sh[i] = new RadialGradient(0.0f, 0.0f, r, new int[]{(a0 << 24) | col, (a1 << 24) | col, col}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP);
        }
        this.radius = r;
    }

    @Override // android.view.View
    protected void onDraw(Canvas c) {
        c.drawColor(this.t.base);
        int w = getWidth();
        int h = getHeight();
        for (int i = 0; i < 4 && this.sh[i] != null; i++) {
            float x = w * (B[i][0] + (B[i][2] * ((float) Math.sin((this.phase * SPEED[i]) + B[i][3]))));
            float y = h * (B[i][1] + (B[i][2] * ((float) Math.cos((this.phase * SPEED[i] * 0.8f) + B[i][3]))));
            c.save();
            c.translate(x, y);
            this.p.setShader(this.sh[i]);
            c.drawCircle(0.0f, 0.0f, this.radius, this.p);
            c.restore();
        }
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.motion && ValueAnimator.areAnimatorsEnabled()) {
            this.anim = ValueAnimator.ofFloat(0.0f, 6.2831855f);
            this.anim.setDuration(90000L);
            this.anim.setRepeatCount(-1);
            this.anim.setInterpolator(new LinearInterpolator());
            this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimax.ai.Backdrop$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    Backdrop.this.m22lambda$onAttachedToWindow$0$commimaxaiBackdrop(valueAnimator);
                }
            });
            this.anim.start();
        }
    }

    /* renamed from: lambda$onAttachedToWindow$0$com-mimax-ai-Backdrop, reason: not valid java name */
    /* synthetic */ void m22lambda$onAttachedToWindow$0$commimaxaiBackdrop(ValueAnimator a) {
        this.phase = ((Float) a.getAnimatedValue()).floatValue();
        int i = this.tick + 1;
        this.tick = i;
        if ((i & 1) == 0) {
            postInvalidateOnAnimation();
        }
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        if (this.anim != null) {
            this.anim.cancel();
        }
        super.onDetachedFromWindow();
    }
}
