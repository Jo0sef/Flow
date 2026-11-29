package com.jo0sef.flow;

import android.graphics.Outline;
import android.graphics.SurfaceTexture;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.content.res.ColorStateList;

/* Rewritten player overlay: same features as 1.5.21, plus a landscape layout. */
public class PlayerView extends FrameLayout {
    static final float[] SPEEDS = {0.5f, 0.75f, 1.0f, 1.25f, 1.5f, 2.0f};

    /* Sets the speed on the real MediaPlayer, reads it back, retries once, and tells the user if the device refuses. */
    static void applySpeed(final float f) {
        Player.speed = f;
        String err = tryApply(f);
        if (err != null) {
            /* retry once after a short delay (player may be mid-seek or buffering) */
            new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(new Runnable() {
                public void run() {
                    String e2 = tryApply(f);
                    if (e2 != null) {
                        try {
                            android.widget.Toast.makeText(S.ctx, "Speed not applied: " + e2, android.widget.Toast.LENGTH_LONG).show();
                        } catch (Throwable t) { }
                    }
                }
            }, 400);
        }
        try { Player.changed(); } catch (Throwable t) { }
    }

    static String tryApply(float f) {
        try {
            android.media.MediaPlayer m = Player.mp;
            if (m == null || !Player.prepared) return null; /* applied when playback is prepared */
            lastSpeedMs = System.currentTimeMillis();
            boolean was = m.isPlaying();
            android.media.PlaybackParams pp;
            try { pp = m.getPlaybackParams(); } catch (Throwable t) { pp = new android.media.PlaybackParams(); }
            if (pp == null) pp = new android.media.PlaybackParams();
            pp.setSpeed(f);
            m.setPlaybackParams(pp);
            if (!was && m.isPlaying()) m.pause();
            float got = m.getPlaybackParams().getSpeed();
            if (Math.abs(got - f) > 0.01f) return "player reports " + got + "x";
            return null;
        } catch (Throwable t) {
            return t.getClass().getSimpleName() + " " + t.getMessage();
        }
    }

    static float curSpeed = -1f;

    static long lastSpeedMs = 0L;

    /* Called from MediaPlayer onError. An error right after a speed change is swallowed (keeps the player state) and reported. */
    static boolean onPlayerError(final int what, final int extra) {
        if (System.currentTimeMillis() - lastSpeedMs > 3000L) return false;
        try {
            new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
                public void run() {
                    try {
                        android.widget.Toast.makeText(S.ctx, "This device rejected the speed change (error " + what + "/" + extra + ")", android.widget.Toast.LENGTH_LONG).show();
                    } catch (Throwable t) { }
                }
            });
        } catch (Throwable t) { }
        return true;
    }

    static void toastSpeed(float f) {
        try {
            String got = "no media";
            android.media.MediaPlayer m = Player.mp;
            if (m != null && Player.prepared) got = m.getPlaybackParams().getSpeed() + "x";
            android.widget.Toast.makeText(S.ctx, "Speed " + speedLabel(f) + " (player: " + got + ")", android.widget.Toast.LENGTH_SHORT).show();
        } catch (Throwable t) { }
    }

    static String speedLabel(float sp) {
        String t = (sp == (float) Math.round(sp)) ? String.valueOf(Math.round(sp)) : String.valueOf(sp);
        return t + "x";
    }
    final MainActivity a;
    ImageView art;
    TextView cur;
    boolean dead;
    boolean dragging;
    boolean landscape;
    final Runnable listener;
    ImageView playBtn;
    TextView rem;
    ImageView repeatBtn;
    SeekBar seek;
    TextView speedBtn;
    TextureView tex;
    TextView titleBig;
    TextView titleTop;

    LinearLayout topBar;
    LinearLayout panel;
    LinearLayout row;
    TextView skipBack;
    TextView skipFwd;
    boolean isLand;
    boolean controlsOn = true;
    boolean immersive;
    final Runnable hider = new Runnable() {
        @Override
        public void run() {
            if (dead || !isLand || Player.audio) return;
            if (dragging || !Player.playing()) {
                scheduleHide();
                return;
            }
            setControls(false);
        }
    };

    PlayerView(final MainActivity mainActivity) {
        super(mainActivity);
        this.a = mainActivity;
        setBackgroundColor(-16777216);
        setClickable(true);
        View bg = new View(mainActivity);
        bg.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-15722956, -16447985}));
        addView(bg, new FrameLayout.LayoutParams(-1, -1));
        if (Player.audio) {
            FrameLayout artBox = new FrameLayout(mainActivity);
            Ui.glass(artBox, 34.0f);
            artBox.setClipToOutline(true);
            artBox.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View v, Outline outline) {
                    outline.setRoundRect(0, 0, v.getWidth(), v.getHeight(), Ui.dp(34.0f));
                }
            });
            artBox.addView(Ui.icon(mainActivity, R.drawable.ic_music, 110.0f, -1711276033), new FrameLayout.LayoutParams(Ui.dp(110.0f), Ui.dp(110.0f), 17));
            this.art = new ImageView(mainActivity);
            this.art.setScaleType(ImageView.ScaleType.CENTER_CROP);
            artBox.addView(this.art, new FrameLayout.LayoutParams(-1, -1));
            FrameLayout.LayoutParams lpArt = new FrameLayout.LayoutParams(Ui.dp(260.0f), Ui.dp(260.0f), 49);
            lpArt.topMargin = mainActivity.topInset + Ui.dp(110.0f);
            addView(artBox, lpArt);
            this.titleBig = Ui.tv(mainActivity, Player.title, 20.0f, true, -1);
            this.titleBig.setGravity(17);
            this.titleBig.setMaxLines(2);
            FrameLayout.LayoutParams lpT = new FrameLayout.LayoutParams(-1, -2, 48);
            lpT.topMargin = mainActivity.topInset + Ui.dp(396.0f);
            lpT.leftMargin = Ui.dp(30.0f);
            lpT.rightMargin = Ui.dp(30.0f);
            addView(this.titleBig, lpT);
        } else {
            this.tex = new TextureView(mainActivity);
            this.tex.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() {
                Surface s;

                @Override
                public void onSurfaceTextureSizeChanged(SurfaceTexture st, int w, int h) {
                }

                @Override
                public void onSurfaceTextureUpdated(SurfaceTexture st) {
                }

                @Override
                public void onSurfaceTextureAvailable(SurfaceTexture st, int w, int h) {
                    Surface sf = new Surface(st);
                    this.s = sf;
                    Player.setSurface(sf);
                }

                @Override
                public boolean onSurfaceTextureDestroyed(SurfaceTexture st) {
                    Player.setSurface(null);
                    if (this.s != null) {
                        this.s.release();
                    }
                    return true;
                }
            });
            addView(this.tex, new FrameLayout.LayoutParams(-1, -1, 17));
            Player.onSize = new Runnable() {
                @Override
                public void run() {
                    PlayerView.this.fit();
                }
            };
            setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (isLand) {
                        setControls(!controlsOn);
                    }
                }
            });
        }
        topBar = new LinearLayout(mainActivity);
        topBar.setGravity(16);
        topBar.setPaddingRelative(Ui.dp(6.0f), 0, Ui.dp(6.0f), 0);
        Ui.glass(topBar, 26.0f);
        topBar.addView(Ui.iconBtn(mainActivity, R.drawable.ic_chevdown, 48.0f, 26.0f, -1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                a.minimizePlayer();
            }
        }));
        this.titleTop = Ui.tv(mainActivity, Player.title, 15.0f, true, -1);
        this.titleTop.setMaxLines(1);
        this.titleTop.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        this.titleTop.setGravity(17);
        topBar.addView(this.titleTop, Ui.lpw(1.0f));
        if (!Player.audio) {
            topBar.addView(Ui.iconBtn(mainActivity, R.drawable.ic_rotate, 48.0f, 22.0f, -1, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    rotate();
                }
            }));
        }
        topBar.addView(Ui.iconBtn(mainActivity, R.drawable.ic_close, 48.0f, 22.0f, -1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                a.stopPlayer();
            }
        }));
        FrameLayout.LayoutParams lpTop = new FrameLayout.LayoutParams(-1, Ui.dp(52.0f), 48);
        lpTop.setMargins(Ui.dp(14.0f), mainActivity.topInset + Ui.dp(8.0f), Ui.dp(14.0f), 0);
        addView(topBar, lpTop);

        panel = new LinearLayout(mainActivity);
        panel.setOrientation(1);
        panel.setPaddingRelative(Ui.dp(22.0f), Ui.dp(18.0f), Ui.dp(22.0f), Ui.dp(16.0f));
        Ui.glass(panel, 34.0f);
        this.seek = new SeekBar(mainActivity);
        this.seek.setMax(1000);
        this.seek.setProgressTintList(ColorStateList.valueOf(S.accent()));
        this.seek.setThumbTintList(ColorStateList.valueOf(-1));
        this.seek.setProgressBackgroundTintList(ColorStateList.valueOf(1090519039));
        this.seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar sb, int i, boolean fromUser) {
                if (!fromUser || Player.dur() <= 0) return;
                cur.setText(S.dur(((i / 1000.0d) * Player.dur()) / 1000.0d));
            }

            @Override
            public void onStartTrackingTouch(SeekBar sb) {
                dragging = true;
            }

            @Override
            public void onStopTrackingTouch(SeekBar sb) {
                dragging = false;
                if (Player.dur() > 0) {
                    Player.seek((int) ((sb.getProgress() / 1000.0d) * Player.dur()));
                }
                scheduleHide();
            }
        });
        panel.addView(this.seek, Ui.lp(-1, Ui.dp(32.0f)));
        LinearLayout times = new LinearLayout(mainActivity);
        this.cur = Ui.tv(mainActivity, "0:00", 12.0f, true, -855638017);
        this.rem = Ui.tv(mainActivity, "0:00", 12.0f, true, -855638017);
        this.rem.setGravity(8388613);
        times.addView(this.cur, Ui.lpw(1.0f));
        times.addView(this.rem, Ui.lpw(1.0f));
        panel.addView(times);
        row = new LinearLayout(mainActivity);
        row.setGravity(17);
        this.speedBtn = Ui.tv(mainActivity, "1x", 16.0f, true, -1);
        this.speedBtn.setGravity(17);
        this.speedBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                /* Next speed after the current one (nearest match, so odd saved values still work). */
                int idx = 0;
                float best = 99f;
                for (int i = 0; i < SPEEDS.length; i++) {
                    float d = Math.abs(SPEEDS[i] - (curSpeed > 0 ? curSpeed : Player.speed));
                    if (d < best) {
                        best = d;
                        idx = i;
                    }
                }
                float next = SPEEDS[(idx + 1) % SPEEDS.length];
                curSpeed = next;
                applySpeed(next);
                /* Update the label right here, not only through the listener. */
                speedBtn.setText(speedLabel(next));
                try {
                    S.sp.edit().putFloat("playspeed", next).apply();
                } catch (Throwable t) {
                }
                scheduleHide();
            }
        });
        row.addView(this.speedBtn, Ui.lp(Ui.dp(54.0f), Ui.dp(54.0f)));
        skipBack = Ui.tv(mainActivity, "-10", 17.0f, true, -1);
        skipBack.setGravity(17);
        skipBack.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Player.skip(-10000);
                scheduleHide();
            }
        });
        row.addView(skipBack, Ui.lp(Ui.dp(54.0f), Ui.dp(54.0f)));
        this.playBtn = new ImageView(mainActivity);
        this.playBtn.setPaddingRelative(Ui.dp(22.0f), Ui.dp(22.0f), Ui.dp(22.0f), Ui.dp(22.0f));
        this.playBtn.setColorFilter(-1);
        GradientDrawable pb = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{S.accent(), S.accent2()});
        pb.setShape(1);
        this.playBtn.setBackground(pb);
        this.playBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Player.toggle();
                scheduleHide();
            }
        });
        LinearLayout.LayoutParams lpPlay = Ui.lp(Ui.dp(76.0f), Ui.dp(76.0f));
        lpPlay.setMargins(Ui.dp(6.0f), 0, Ui.dp(6.0f), 0);
        row.addView(this.playBtn, lpPlay);
        skipFwd = Ui.tv(mainActivity, "+10", 17.0f, true, -1);
        skipFwd.setGravity(17);
        skipFwd.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Player.skip(10000);
                scheduleHide();
            }
        });
        row.addView(skipFwd, Ui.lp(Ui.dp(54.0f), Ui.dp(54.0f)));
        this.repeatBtn = Ui.iconBtn(mainActivity, R.drawable.ic_repeat, 54.0f, 24.0f, 2013265919, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Player.loop = !Player.loop;
                refresh();
                scheduleHide();
            }
        });
        row.addView(this.repeatBtn);
        panel.addView(row, Ui.margins(Ui.lp(-1, -2), 0.0f, 10.0f, 0.0f, 0.0f));
        FrameLayout.LayoutParams lpPanel = new FrameLayout.LayoutParams(-1, -2, 80);
        lpPanel.setMargins(Ui.dp(14.0f), 0, Ui.dp(14.0f), mainActivity.bottomInset + Ui.dp(14.0f));
        addView(panel, lpPanel);
        this.listener = new Runnable() {
            @Override
            public void run() {
                PlayerView.this.refresh();
            }
        };
        Player.listeners.add(this.listener);
        refresh();
        tick();
    }

    private void setSize(View v, float w, float h) {
        ViewGroup.LayoutParams p = v.getLayoutParams();
        p.width = Ui.dp(w);
        p.height = Ui.dp(h);
        v.setLayoutParams(p);
    }

    /* Re-lays out the controls for the current window shape. Safe to call any time. */
    void relayout() {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0 || topBar == null) return;
        boolean land = w > h && !Player.audio;
        isLand = land;
        FrameLayout.LayoutParams lt = (FrameLayout.LayoutParams) topBar.getLayoutParams();
        FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) panel.getLayoutParams();
        if (land) {
            int side = Ui.dp(44.0f);
            lt.height = Ui.dp(44.0f);
            lt.setMargins(side, Ui.dp(8.0f), side, 0);
            lp.setMargins(side, 0, side, Ui.dp(10.0f));
            panel.setPaddingRelative(Ui.dp(18.0f), Ui.dp(6.0f), Ui.dp(18.0f), Ui.dp(8.0f));
            ViewGroup.LayoutParams sp = seek.getLayoutParams();
            sp.height = Ui.dp(26.0f);
            seek.setLayoutParams(sp);
            LinearLayout.LayoutParams lr = (LinearLayout.LayoutParams) row.getLayoutParams();
            lr.topMargin = Ui.dp(2.0f);
            row.setLayoutParams(lr);
            setSize(speedBtn, 44.0f, 44.0f);
            setSize(skipBack, 44.0f, 44.0f);
            setSize(skipFwd, 44.0f, 44.0f);
            setSize(repeatBtn, 44.0f, 44.0f);
            setSize(playBtn, 54.0f, 54.0f);
            int pad = Ui.dp(16.0f);
            playBtn.setPaddingRelative(pad, pad, pad, pad);
        } else {
            lt.height = Ui.dp(52.0f);
            lt.setMargins(Ui.dp(14.0f), a.topInset + Ui.dp(8.0f), Ui.dp(14.0f), 0);
            lp.setMargins(Ui.dp(14.0f), 0, Ui.dp(14.0f), a.bottomInset + Ui.dp(14.0f));
            panel.setPaddingRelative(Ui.dp(22.0f), Ui.dp(18.0f), Ui.dp(22.0f), Ui.dp(16.0f));
            ViewGroup.LayoutParams sp = seek.getLayoutParams();
            sp.height = Ui.dp(32.0f);
            seek.setLayoutParams(sp);
            LinearLayout.LayoutParams lr = (LinearLayout.LayoutParams) row.getLayoutParams();
            lr.topMargin = Ui.dp(10.0f);
            row.setLayoutParams(lr);
            setSize(speedBtn, 54.0f, 54.0f);
            setSize(skipBack, 54.0f, 54.0f);
            setSize(skipFwd, 54.0f, 54.0f);
            setSize(repeatBtn, 54.0f, 54.0f);
            setSize(playBtn, 76.0f, 76.0f);
            int pad = Ui.dp(22.0f);
            playBtn.setPaddingRelative(pad, pad, pad, pad);
        }
        topBar.setLayoutParams(lt);
        panel.setLayoutParams(lp);
        applyUi(land);
        if (land) {
            if (controlsOn) scheduleHide();
        } else {
            setControls(true);
        }
        fit();
    }

    void setControls(boolean on) {
        controlsOn = on;
        int vis = on ? View.VISIBLE : View.GONE;
        if (topBar != null) topBar.setVisibility(vis);
        if (panel != null) panel.setVisibility(vis);
        if (on) scheduleHide();
    }

    void scheduleHide() {
        removeCallbacks(hider);
        if (isLand && controlsOn && !Player.audio && !dead) {
            postDelayed(hider, 3500L);
        }
    }

    /* Full screen in landscape: hide status and navigation bars, draw under the notch. */
    void applyUi(boolean land) {
        if (dead) return;
        try {
            if (land) {
                a.getWindow().getDecorView().setSystemUiVisibility(5894);
                if (Build.VERSION.SDK_INT >= 28) {
                    WindowManager.LayoutParams wl = a.getWindow().getAttributes();
                    if (wl.layoutInDisplayCutoutMode != 1) {
                        wl.layoutInDisplayCutoutMode = 1;
                        a.getWindow().setAttributes(wl);
                    }
                }
                immersive = true;
            } else if (immersive) {
                restoreUi();
            }
        } catch (Throwable t) {
        }
    }

    void restoreUi() {
        try {
            a.getWindow().getDecorView().setSystemUiVisibility((S.light() ? 8192 : 0) | 1792);
            if (Build.VERSION.SDK_INT >= 28) {
                WindowManager.LayoutParams wl = a.getWindow().getAttributes();
                if (wl.layoutInDisplayCutoutMode != 0) {
                    wl.layoutInDisplayCutoutMode = 0;
                    a.getWindow().setAttributes(wl);
                }
            }
        } catch (Throwable t) {
        }
        immersive = false;
    }

    @Override
    public void onWindowFocusChanged(boolean hasWindowFocus) {
        super.onWindowFocusChanged(hasWindowFocus);
        if (hasWindowFocus && isLand && !dead) applyUi(true);
    }

    void fit() {
        if (this.tex == null || Player.vw <= 0 || Player.vh <= 0 || getWidth() == 0) {
            return;
        }
        int W = getWidth();
        int H = getHeight();
        float sFit = Math.min(W / (float) Player.vw, H / (float) Player.vh);
        float sCover = Math.max(W / (float) Player.vw, H / (float) Player.vh);
        float sc = sFit;
        /* Landscape: fill the screen (no side bars) unless that would crop more than ~30% of the picture. */
        if (isLand && sFit > 0 && (sFit / sCover) >= 0.7f) {
            sc = sCover;
        }
        int width = Math.round(Player.vw * sc);
        int height = Math.round(Player.vh * sc);
        FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) this.tex.getLayoutParams();
        if (lp.width != width || lp.height != height) {
            lp.width = width;
            lp.height = height;
            lp.gravity = 17;
            this.tex.setLayoutParams(lp);
        }
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        relayout();
        post(new Runnable() {
            @Override
            public void run() {
                if (!dead) relayout();
            }
        });
    }

    void rotate() {
        boolean z = !this.landscape;
        this.landscape = z;
        this.a.setRequestedOrientation(z ? 6 : -1);
    }

    void refresh() {
        this.playBtn.setImageResource(Player.playing() ? R.drawable.ic_pause : R.drawable.ic_play);
        this.repeatBtn.setColorFilter(Player.loop ? S.accent() : 2013265919);
        this.speedBtn.setText(speedLabel(curSpeed > 0 ? curSpeed : Player.speed));
        if (this.art != null) {
            this.art.setImageBitmap(Player.cover);
        }
        if (this.titleBig != null && !String.valueOf(this.titleBig.getText()).equals(Player.title)) {
            this.titleBig.setText(Player.title);
        }
        if (this.titleTop != null && !String.valueOf(this.titleTop.getText()).equals(Player.title)) {
            this.titleTop.setText(Player.title);
        }
        if (Player.active()) {
            return;
        }
        this.a.closeOverlay(this);
    }

    void tick() {
        if (this.dead) {
            return;
        }
        if (!this.dragging && Player.dur() > 0) {
            this.seek.setProgress((int) ((Player.pos() * 1000L) / Player.dur()));
            this.cur.setText(S.dur(Player.pos() / 1000.0d));
            this.rem.setText("-" + S.dur((Player.dur() - Player.pos()) / 1000.0d));
        }
        postDelayed(new Runnable() {
            @Override
            public void run() {
                PlayerView.this.tick();
            }
        }, 300L);
    }

    void detach() {
        this.dead = true;
        removeCallbacks(hider);
        Player.listeners.remove(this.listener);
        if (Player.onSize != null) {
            Player.onSize = null;
        }
        if (this.landscape) {
            this.landscape = false;
            this.a.setRequestedOrientation(-1);
        }
        if (immersive) restoreUi();
        Player.setSurface(null);
    }
}
