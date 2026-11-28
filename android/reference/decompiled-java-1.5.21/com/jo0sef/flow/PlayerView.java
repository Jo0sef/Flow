package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class PlayerView extends android.widget.FrameLayout {
    static final float[] SPEEDS = {1.0f, 1.25f, 1.5f, 2.0f, 0.5f, 0.75f};
    final com.jo0sef.flow.MainActivity a;
    android.widget.ImageView art;
    android.widget.TextView cur;
    boolean dead;
    boolean dragging;
    boolean landscape;
    final java.lang.Runnable listener;
    android.widget.ImageView playBtn;
    android.widget.TextView rem;
    android.widget.ImageView repeatBtn;
    android.widget.SeekBar seek;
    android.widget.TextView speedBtn;
    android.view.TextureView tex;
    android.widget.TextView titleBig;
    android.widget.TextView titleTop;

    /* JADX INFO: Access modifiers changed from: package-private */
    public PlayerView(final com.jo0sef.flow.MainActivity mainActivity) {
        super(mainActivity);
        this.a = mainActivity;
        setBackgroundColor(-16777216);
        setClickable(true);
        android.view.View view = new android.view.View(mainActivity);
        view.setBackground(new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-15722956, -16447985}));
        addView(view, new android.widget.FrameLayout.LayoutParams(-1, -1));
        if (com.jo0sef.flow.Player.audio) {
            android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(mainActivity);
            com.jo0sef.flow.Ui.glass(frameLayout, 34.0f);
            frameLayout.setClipToOutline(true);
            frameLayout.setOutlineProvider(new android.view.ViewOutlineProvider() { // from class: com.jo0sef.flow.PlayerView.1
                @Override // android.view.ViewOutlineProvider
                public void getOutline(android.view.View view2, android.graphics.Outline outline) {
                    outline.setRoundRect(0, 0, view2.getWidth(), view2.getHeight(), com.jo0sef.flow.Ui.dp(34.0f));
                }
            });
            frameLayout.addView(com.jo0sef.flow.Ui.icon(mainActivity, com.jo0sef.flow.R.drawable.ic_music, 110.0f, -1711276033), new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(110.0f), com.jo0sef.flow.Ui.dp(110.0f), 17));
            android.widget.ImageView imageView = new android.widget.ImageView(mainActivity);
            this.art = imageView;
            imageView.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
            frameLayout.addView(this.art, new android.widget.FrameLayout.LayoutParams(-1, -1));
            android.widget.FrameLayout.LayoutParams layoutParams = new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(260.0f), com.jo0sef.flow.Ui.dp(260.0f), 49);
            layoutParams.topMargin = mainActivity.topInset + com.jo0sef.flow.Ui.dp(110.0f);
            addView(frameLayout, layoutParams);
            android.widget.TextView tv = com.jo0sef.flow.Ui.tv(mainActivity, com.jo0sef.flow.Player.title, 20.0f, true, -1);
            this.titleBig = tv;
            tv.setGravity(17);
            this.titleBig.setMaxLines(2);
            android.widget.FrameLayout.LayoutParams layoutParams2 = new android.widget.FrameLayout.LayoutParams(-1, -2, 48);
            layoutParams2.topMargin = mainActivity.topInset + com.jo0sef.flow.Ui.dp(396.0f);
            layoutParams2.leftMargin = com.jo0sef.flow.Ui.dp(30.0f);
            layoutParams2.rightMargin = com.jo0sef.flow.Ui.dp(30.0f);
            addView(this.titleBig, layoutParams2);
        } else {
            android.view.TextureView textureView = new android.view.TextureView(mainActivity);
            this.tex = textureView;
            textureView.setSurfaceTextureListener(new android.view.TextureView.SurfaceTextureListener() { // from class: com.jo0sef.flow.PlayerView.2
                android.view.Surface s;

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureSizeChanged(android.graphics.SurfaceTexture surfaceTexture, int i, int i2) {
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureUpdated(android.graphics.SurfaceTexture surfaceTexture) {
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureAvailable(android.graphics.SurfaceTexture surfaceTexture, int i, int i2) {
                    android.view.Surface surface = new android.view.Surface(surfaceTexture);
                    this.s = surface;
                    com.jo0sef.flow.Player.setSurface(surface);
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public boolean onSurfaceTextureDestroyed(android.graphics.SurfaceTexture surfaceTexture) {
                    com.jo0sef.flow.Player.setSurface(null);
                    android.view.Surface surface = this.s;
                    if (surface != null) {
                        surface.release();
                        return true;
                    }
                    return true;
                }
            });
            addView(this.tex, new android.widget.FrameLayout.LayoutParams(-1, -1, 17));
            com.jo0sef.flow.Player.onSize = new java.lang.Runnable() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.PlayerView.this.fit();
                }
            };
        }
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(mainActivity);
        linearLayout.setGravity(16);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(6.0f), 0, com.jo0sef.flow.Ui.dp(6.0f), 0);
        com.jo0sef.flow.Ui.glass(linearLayout, 26.0f);
        linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_chevdown, 48.0f, 26.0f, -1, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.MainActivity.this.minimizePlayer();
            }
        }));
        android.widget.TextView tv2 = com.jo0sef.flow.Ui.tv(mainActivity, com.jo0sef.flow.Player.title, 15.0f, true, -1);
        this.titleTop = tv2;
        tv2.setMaxLines(1);
        this.titleTop.setEllipsize(android.text.TextUtils.TruncateAt.MIDDLE);
        this.titleTop.setGravity(17);
        linearLayout.addView(this.titleTop, com.jo0sef.flow.Ui.lpw(1.0f));
        if (!com.jo0sef.flow.Player.audio) {
            linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_rotate, 48.0f, 22.0f, -1, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view2) {
                    com.jo0sef.flow.PlayerView.this.m80lambda$new$1$comjo0sefflowPlayerView(view2);
                }
            }));
        }
        linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_close, 48.0f, 22.0f, -1, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.MainActivity.this.stopPlayer();
            }
        }));
        android.widget.FrameLayout.LayoutParams layoutParams3 = new android.widget.FrameLayout.LayoutParams(-1, com.jo0sef.flow.Ui.dp(52.0f), 48);
        layoutParams3.setMargins(com.jo0sef.flow.Ui.dp(14.0f), mainActivity.topInset + com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(14.0f), 0);
        addView(linearLayout, layoutParams3);
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(mainActivity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(22.0f), com.jo0sef.flow.Ui.dp(18.0f), com.jo0sef.flow.Ui.dp(22.0f), com.jo0sef.flow.Ui.dp(16.0f));
        com.jo0sef.flow.Ui.glass(linearLayout2, 34.0f);
        android.widget.SeekBar seekBar = new android.widget.SeekBar(mainActivity);
        this.seek = seekBar;
        seekBar.setMax(1000);
        this.seek.setProgressTintList(android.content.res.ColorStateList.valueOf(com.jo0sef.flow.S.accent()));
        this.seek.setThumbTintList(android.content.res.ColorStateList.valueOf(-1));
        this.seek.setProgressBackgroundTintList(android.content.res.ColorStateList.valueOf(1090519039));
        this.seek.setOnSeekBarChangeListener(new android.widget.SeekBar.OnSeekBarChangeListener() { // from class: com.jo0sef.flow.PlayerView.3
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(android.widget.SeekBar seekBar2, int i, boolean z) {
                if (!z || com.jo0sef.flow.Player.dur() <= 0) {
                    return;
                }
                com.jo0sef.flow.PlayerView.this.cur.setText(com.jo0sef.flow.S.dur(((i / 1000.0d) * com.jo0sef.flow.Player.dur()) / 1000.0d));
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(android.widget.SeekBar seekBar2) {
                com.jo0sef.flow.PlayerView.this.dragging = true;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(android.widget.SeekBar seekBar2) {
                com.jo0sef.flow.PlayerView.this.dragging = false;
                if (com.jo0sef.flow.Player.dur() > 0) {
                    com.jo0sef.flow.Player.seek((int) ((seekBar2.getProgress() / 1000.0d) * com.jo0sef.flow.Player.dur()));
                }
            }
        });
        linearLayout2.addView(this.seek, com.jo0sef.flow.Ui.lp(-1, com.jo0sef.flow.Ui.dp(32.0f)));
        android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(mainActivity);
        this.cur = com.jo0sef.flow.Ui.tv(mainActivity, "0:00", 12.0f, true, -855638017);
        android.widget.TextView tv3 = com.jo0sef.flow.Ui.tv(mainActivity, "0:00", 12.0f, true, -855638017);
        this.rem = tv3;
        tv3.setGravity(8388613);
        linearLayout3.addView(this.cur, com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout3.addView(this.rem, com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout2.addView(linearLayout3);
        android.widget.LinearLayout linearLayout4 = new android.widget.LinearLayout(mainActivity);
        linearLayout4.setGravity(17);
        android.widget.TextView tv4 = com.jo0sef.flow.Ui.tv(mainActivity, "1x", 16.0f, true, -1);
        this.speedBtn = tv4;
        tv4.setGravity(17);
        this.speedBtn.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.PlayerView.lambda$new$3(view2);
            }
        });
        linearLayout4.addView(this.speedBtn, com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(54.0f), com.jo0sef.flow.Ui.dp(54.0f)));
        android.widget.TextView tv5 = com.jo0sef.flow.Ui.tv(mainActivity, "-10", 17.0f, true, -1);
        tv5.setGravity(17);
        tv5.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.Player.skip(-10000);
            }
        });
        linearLayout4.addView(tv5, com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(54.0f), com.jo0sef.flow.Ui.dp(54.0f)));
        android.widget.ImageView imageView2 = new android.widget.ImageView(mainActivity);
        this.playBtn = imageView2;
        imageView2.setPaddingRelative(com.jo0sef.flow.Ui.dp(22.0f), com.jo0sef.flow.Ui.dp(22.0f), com.jo0sef.flow.Ui.dp(22.0f), com.jo0sef.flow.Ui.dp(22.0f));
        this.playBtn.setColorFilter(-1);
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.TL_BR, new int[]{com.jo0sef.flow.S.accent(), com.jo0sef.flow.S.accent2()});
        gradientDrawable.setShape(1);
        this.playBtn.setBackground(gradientDrawable);
        this.playBtn.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.Player.toggle();
            }
        });
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(76.0f), com.jo0sef.flow.Ui.dp(76.0f));
        lp.setMargins(com.jo0sef.flow.Ui.dp(6.0f), 0, com.jo0sef.flow.Ui.dp(6.0f), 0);
        linearLayout4.addView(this.playBtn, lp);
        android.widget.TextView tv6 = com.jo0sef.flow.Ui.tv(mainActivity, "+10", 17.0f, true, -1);
        tv6.setGravity(17);
        tv6.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.Player.skip(10000);
            }
        });
        linearLayout4.addView(tv6, com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(54.0f), com.jo0sef.flow.Ui.dp(54.0f)));
        android.widget.ImageView iconBtn = com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_repeat, 54.0f, 24.0f, 2013265919, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.PlayerView.this.m81lambda$new$7$comjo0sefflowPlayerView(view2);
            }
        });
        this.repeatBtn = iconBtn;
        linearLayout4.addView(iconBtn);
        linearLayout2.addView(linearLayout4, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, -2), 0.0f, 10.0f, 0.0f, 0.0f));
        android.widget.FrameLayout.LayoutParams layoutParams4 = new android.widget.FrameLayout.LayoutParams(-1, -2, 80);
        layoutParams4.setMargins(com.jo0sef.flow.Ui.dp(14.0f), 0, com.jo0sef.flow.Ui.dp(14.0f), mainActivity.bottomInset + com.jo0sef.flow.Ui.dp(14.0f));
        addView(linearLayout2, layoutParams4);
        java.lang.Runnable runnable = new java.lang.Runnable() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.PlayerView.this.refresh();
            }
        };
        this.listener = runnable;
        com.jo0sef.flow.Player.listeners.add(runnable);
        refresh();
        tick();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$1$com-jo0sef-flow-PlayerView  reason: not valid java name */
    public /* synthetic */ void m80lambda$new$1$comjo0sefflowPlayerView(android.view.View view) {
        rotate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$new$3(android.view.View view) {
        int i = 0;
        int i2 = 0;
        while (true) {
            float[] fArr = SPEEDS;
            if (i >= fArr.length) {
                com.jo0sef.flow.Player.setSpeed(fArr[(i2 + 1) % fArr.length]);
                return;
            }
            if (fArr[i] == com.jo0sef.flow.Player.speed) {
                i2 = i;
            }
            i++;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$7$com-jo0sef-flow-PlayerView  reason: not valid java name */
    public /* synthetic */ void m81lambda$new$7$comjo0sefflowPlayerView(android.view.View view) {
        com.jo0sef.flow.Player.loop = !com.jo0sef.flow.Player.loop;
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void fit() {
        if (this.tex == null || com.jo0sef.flow.Player.vw <= 0 || com.jo0sef.flow.Player.vh <= 0 || getWidth() == 0) {
            return;
        }
        float f = com.jo0sef.flow.Player.vw / com.jo0sef.flow.Player.vh;
        int width = getWidth();
        int height = getHeight();
        int i = (int) (width / f);
        if (i > height) {
            width = (int) (height * f);
        } else {
            height = i;
        }
        android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) this.tex.getLayoutParams();
        layoutParams.width = width;
        layoutParams.height = height;
        layoutParams.gravity = 17;
        this.tex.setLayoutParams(layoutParams);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        fit();
    }

    void rotate() {
        boolean z = !this.landscape;
        this.landscape = z;
        this.a.setRequestedOrientation(z ? 6 : -1);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void refresh() {
        this.playBtn.setImageResource(com.jo0sef.flow.Player.playing() ? com.jo0sef.flow.R.drawable.ic_pause : com.jo0sef.flow.R.drawable.ic_play);
        this.repeatBtn.setColorFilter(com.jo0sef.flow.Player.loop ? com.jo0sef.flow.S.accent() : 2013265919);
        android.widget.TextView textView = this.speedBtn;
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(com.jo0sef.flow.Player.speed == ((float) ((int) com.jo0sef.flow.Player.speed)) ? java.lang.String.valueOf((int) com.jo0sef.flow.Player.speed) : java.lang.String.valueOf(com.jo0sef.flow.Player.speed));
        sb.append("x");
        textView.setText(sb.toString());
        android.widget.ImageView imageView = this.art;
        if (imageView != null) {
            imageView.setImageBitmap(com.jo0sef.flow.Player.cover);
        }
        android.widget.TextView textView2 = this.titleBig;
        if (textView2 != null && !java.lang.String.valueOf(textView2.getText()).equals(com.jo0sef.flow.Player.title)) {
            this.titleBig.setText(com.jo0sef.flow.Player.title);
        }
        android.widget.TextView textView3 = this.titleTop;
        if (textView3 != null && !java.lang.String.valueOf(textView3.getText()).equals(com.jo0sef.flow.Player.title)) {
            this.titleTop.setText(com.jo0sef.flow.Player.title);
        }
        if (com.jo0sef.flow.Player.active()) {
            return;
        }
        this.a.closeOverlay(this);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void tick() {
        if (this.dead) {
            return;
        }
        if (!this.dragging && com.jo0sef.flow.Player.dur() > 0) {
            this.seek.setProgress((int) ((com.jo0sef.flow.Player.pos() * 1000) / com.jo0sef.flow.Player.dur()));
            this.cur.setText(com.jo0sef.flow.S.dur(com.jo0sef.flow.Player.pos() / 1000.0d));
            android.widget.TextView textView = this.rem;
            textView.setText("-" + com.jo0sef.flow.S.dur((com.jo0sef.flow.Player.dur() - com.jo0sef.flow.Player.pos()) / 1000.0d));
        }
        postDelayed(new java.lang.Runnable() { // from class: com.jo0sef.flow.PlayerView$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.PlayerView.this.tick();
            }
        }, 300L);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void detach() {
        this.dead = true;
        com.jo0sef.flow.Player.listeners.remove(this.listener);
        if (com.jo0sef.flow.Player.onSize != null) {
            com.jo0sef.flow.Player.onSize = null;
        }
        if (this.landscape) {
            this.landscape = false;
            this.a.setRequestedOrientation(-1);
        }
        com.jo0sef.flow.Player.setSurface(null);
    }
}
