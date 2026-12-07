package com.mimax.ai;

import android.app.Dialog;
import android.content.DialogInterface;
import android.media.MediaPlayer;
import android.text.TextUtils;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.MediaController;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.VideoView;
import java.io.File;

/* loaded from: classes4.dex */
class MediaUi {
    final MainActivity a;
    LinearLayout bar;
    MediaPlayer mp;
    TextView name;
    Button play;
    SeekBar seek;
    final Runnable tick = new Runnable() { // from class: com.mimax.ai.MediaUi.1
        @Override // java.lang.Runnable
        public void run() {
            if (MediaUi.this.mp == null) {
                return;
            }
            try {
                if (MediaUi.this.mp.isPlaying() && !MediaUi.this.tracking) {
                    MediaUi.this.seek.setProgress(MediaUi.this.mp.getCurrentPosition());
                }
            } catch (Exception e) {
            }
            MediaUi.this.a.ui.postDelayed(this, 500L);
        }
    };
    boolean tracking;

    MediaUi(MainActivity a) {
        this.a = a;
    }

    static boolean isAudio(String n) {
        return n.toLowerCase().matches(".*\\.(mp3|m4a|aac|wav|ogg|oga|opus|flac|amr|mid|midi|wma)$");
    }

    static boolean isVideo(String n) {
        return n.toLowerCase().matches(".*\\.(mp4|mkv|3gp|webm|avi|mov|m4v|ts|flv)$");
    }

    View bar() {
        this.bar = new LinearLayout(this.a);
        this.bar.setGravity(16);
        this.bar.setPadding(this.a.dp(8), this.a.dp(6), this.a.dp(8), this.a.dp(6));
        this.bar.setBackground(this.a.rr(this.a.SF2, 22, this.a.LN));
        this.play = this.a.small("▶", new View.OnClickListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MediaUi.this.m359lambda$bar$0$commimaxaiMediaUi(view);
            }
        });
        this.bar.addView(this.play, new LinearLayout.LayoutParams(this.a.dp(46), this.a.dp(40)));
        LinearLayout mid = new LinearLayout(this.a);
        mid.setOrientation(1);
        this.name = this.a.tv("", this.a.TX, 13.0f);
        this.name.setSingleLine(true);
        this.name.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        mid.addView(this.name);
        this.seek = new SeekBar(this.a);
        this.seek.getProgressDrawable().setTint(this.a.AC);
        this.seek.getThumb().setTint(this.a.AC);
        this.seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: com.mimax.ai.MediaUi.2
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar s, int v, boolean fromUser) {
                if (!fromUser || MediaUi.this.mp == null) {
                    return;
                }
                try {
                    MediaUi.this.mp.seekTo(v);
                } catch (Exception e) {
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar s) {
                MediaUi.this.tracking = true;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar s) {
                MediaUi.this.tracking = false;
            }
        });
        mid.addView(this.seek, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout.LayoutParams mp0 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        mp0.setMargins(this.a.dp(8), 0, this.a.dp(8), 0);
        this.bar.addView(mid, mp0);
        this.bar.addView(this.a.small("✕", new View.OnClickListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MediaUi.this.m360lambda$bar$1$commimaxaiMediaUi(view);
            }
        }), new LinearLayout.LayoutParams(this.a.dp(46), this.a.dp(40)));
        this.bar.setVisibility(8);
        return this.bar;
    }

    /* renamed from: lambda$bar$0$com-mimax-ai-MediaUi, reason: not valid java name */
    /* synthetic */ void m359lambda$bar$0$commimaxaiMediaUi(View v) {
        toggle();
    }

    /* renamed from: lambda$bar$1$com-mimax-ai-MediaUi, reason: not valid java name */
    /* synthetic */ void m360lambda$bar$1$commimaxaiMediaUi(View v) {
        stopAudio();
    }

    void playAudio(File f) {
        stopAudio();
        try {
            this.mp = new MediaPlayer();
            this.mp.setDataSource(f.getPath());
            this.mp.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda2
                @Override // android.media.MediaPlayer.OnPreparedListener
                public final void onPrepared(MediaPlayer mediaPlayer) {
                    MediaUi.this.m361lambda$playAudio$2$commimaxaiMediaUi(mediaPlayer);
                }
            });
            this.mp.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda3
                @Override // android.media.MediaPlayer.OnCompletionListener
                public final void onCompletion(MediaPlayer mediaPlayer) {
                    MediaUi.this.m362lambda$playAudio$3$commimaxaiMediaUi(mediaPlayer);
                }
            });
            this.mp.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda4
                @Override // android.media.MediaPlayer.OnErrorListener
                public final boolean onError(MediaPlayer mediaPlayer, int i, int i2) {
                    return MediaUi.this.m363lambda$playAudio$4$commimaxaiMediaUi(mediaPlayer, i, i2);
                }
            });
            this.name.setText(f.getName());
            this.seek.setProgress(0);
            this.play.setText("▶");
            this.bar.setVisibility(0);
            this.mp.prepareAsync();
        } catch (Exception e) {
            this.a.toast("تعذر تشغيل الملف");
            stopAudio();
        }
    }

    /* renamed from: lambda$playAudio$2$com-mimax-ai-MediaUi, reason: not valid java name */
    /* synthetic */ void m361lambda$playAudio$2$commimaxaiMediaUi(MediaPlayer m) {
        this.seek.setMax(m.getDuration());
        m.start();
        this.play.setText("⏸");
        this.a.ui.removeCallbacks(this.tick);
        this.a.ui.post(this.tick);
    }

    /* renamed from: lambda$playAudio$3$com-mimax-ai-MediaUi, reason: not valid java name */
    /* synthetic */ void m362lambda$playAudio$3$commimaxaiMediaUi(MediaPlayer m) {
        this.play.setText("▶");
        this.seek.setProgress(0);
    }

    /* renamed from: lambda$playAudio$4$com-mimax-ai-MediaUi, reason: not valid java name */
    /* synthetic */ boolean m363lambda$playAudio$4$commimaxaiMediaUi(MediaPlayer m, int w, int x) {
        this.a.toast("تعذر تشغيل الملف (صيغة غير مدعومة؟)");
        stopAudio();
        return true;
    }

    void toggle() {
        Button button;
        String str;
        if (this.mp == null) {
            return;
        }
        try {
            if (this.mp.isPlaying()) {
                this.mp.pause();
                button = this.play;
                str = "▶";
            } else {
                this.mp.start();
                button = this.play;
                str = "⏸";
            }
            button.setText(str);
        } catch (Exception e) {
        }
    }

    void stopAudio() {
        this.a.ui.removeCallbacks(this.tick);
        if (this.mp != null) {
            try {
                this.mp.stop();
            } catch (Exception e) {
            }
            this.mp.release();
            this.mp = null;
        }
        if (this.bar != null) {
            this.bar.setVisibility(8);
        }
    }

    void release() {
        stopAudio();
    }

    void playVideo(File f) {
        stopAudio();
        final Dialog dialog = new Dialog(this.a, android.R.style.Theme.Black.NoTitleBar.Fullscreen);
        FrameLayout root = new FrameLayout(this.a);
        root.setBackgroundColor(-16777216);
        final VideoView vv = new VideoView(this.a);
        MediaController mc = new MediaController(this.a);
        mc.setAnchorView(vv);
        vv.setMediaController(mc);
        vv.setVideoPath(f.getPath());
        vv.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda5
            @Override // android.media.MediaPlayer.OnPreparedListener
            public final void onPrepared(MediaPlayer mediaPlayer) {
                vv.start();
            }
        });
        vv.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda6
            @Override // android.media.MediaPlayer.OnErrorListener
            public final boolean onError(MediaPlayer mediaPlayer, int i, int i2) {
                return MediaUi.this.m364lambda$playVideo$6$commimaxaiMediaUi(dialog, mediaPlayer, i, i2);
            }
        });
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-1, -1);
        lp.gravity = 17;
        root.addView(vv, lp);
        Button close = this.a.small("✕", new View.OnClickListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        });
        FrameLayout.LayoutParams cp = new FrameLayout.LayoutParams(this.a.dp(48), this.a.dp(44));
        cp.gravity = 51;
        cp.setMargins(this.a.dp(8), this.a.dp(28), 0, 0);
        root.addView(close, cp);
        dialog.setContentView(root);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.mimax.ai.MediaUi$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                vv.stopPlayback();
            }
        });
        dialog.show();
    }

    /* renamed from: lambda$playVideo$6$com-mimax-ai-MediaUi, reason: not valid java name */
    /* synthetic */ boolean m364lambda$playVideo$6$commimaxaiMediaUi(Dialog d, MediaPlayer m, int w, int x) {
        this.a.toast("تعذر تشغيل الفيديو (صيغة أو ترميز غير مدعوم)");
        d.dismiss();
        return true;
    }
}
